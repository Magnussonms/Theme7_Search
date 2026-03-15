unit uergin;

interface

uses Classes, utypes, udstring, usortprocs, urdt, idglobal;

Type

Terg2Tsp = class

  constructor create;
  destructor Destroy; override;

  function  Secs_of_HMSd( HMSd : Thmsd ) : longint;
  procedure HHMMSS( clockpart, decimalpart : string; var hmsd : thmsd );
  function  TimeCodeCheck( x : string ) : boolean;
  function  IsTimeReversed( tlast, now : longint; var xmessage : string): boolean;
  function  TreatTimeCode( var codebuf : string; var TRes : double; var T : longint ) : boolean;
  function  ErgText2TimeEventList : boolean;
  function  Erg2FileLarr( filnam : string ) : boolean;
//  procedure PosList2MpMt( symb : boolean );
//  function TimeEventList2Larr( dname : string ) : boolean;
//  procedure AddSeries2MpMt( series : Tppattab; var n : integer );

//  procedure Erg2MpMt( fname : string );
//  procedure Erg2Tsp( fname : string );

  private

   errorcount, ntimecodes, maxdeclength, last_T, BasicUnits : integer;
   hmsd : thmsd;
   timereversed : boolean;
   PosList, TextFileList : Tstringlist;

   serbuf : Tppattab;

  end;

var  vergin : Terg2tsp;

implementation
uses umystatsandstrings, udynsort, udataiotools, uobspertools, umpmtfunctions, uvariables, udatamodule,
SysUtils, Math, dialogs, udsort, ustringlist, urawdata, uio24,  uvarioustools, udynlists,
udaddmhs, umhs;



constructor Terg2tsp.create;
begin

  inherited create;

  errorcount   := 0;
  ntimecodes   := 0;
  maxdeclength := 0;
  last_T       := -1;
  BasicUnits   := 0;

  PosList  := Tstringlist.create;
  TextFileList := Tstringlist.create;
  PosList.Sorted := true;

  new(serbuf);

end;

destructor Terg2tsp.Destroy;
begin
  errorcount   := 0;
  ntimecodes   := 0;
  maxdeclength := 0;
  last_T       := 0;
  BasicUnits   := 0;

  dispose( serbuf );
  serbuf := nil;

  if assigned( wLarr ) then finalize( wLarr );

  inherited Destroy;
end;


PROCEDURE Terg2tsp.HHMMSS( clockpart, decimalpart : string; var hmsd : thmsd );
VAR i,  m : longint ;
    IntStr      : string;
    ind : integer;
begin

for i := 1 to 4 do HMSd[ i ] := 0 ;

{ while Find( ClockPart, ':', ind ) then Delete( ClockPart, ind, 1 ); }

IntStr := '000000' ;

m := length( ClockPart ) ;

for i := 1 to m do  IntStr[ 7 - i ] := ClockPart[ m+1 - i ] ;

{writeln('IntStr = ', IntStr ) ;}

for i := 1 to 3 do begin

  Val( copy( IntStr, ( i * 2 ) - 1, 2 ) , HMSd[ i ], Ind ) ;

end;

 HMSd[ 4 ] := 0;

 m := Length( DecimalPart );

 if m > 0 then  Val( DecimalPart , HMSd[ 4 ], Ind ) ;

end;


function Terg2tsp.TimeCodeCheck( x : string ) : boolean;
var i : integer;
begin
 TimeCodeCheck := true;
 for i := 1 to length(x) do
 if not CharInSet( x[i], [ '0'..'9', '.', '=', '#', '+' ] ) then
 begin
   TimeCodeCheck := false;
   inc( errorcount );
   exit;
  end;
end;

FUNCTION Terg2tsp.Secs_of_HMSd( HMSd : Thmsd ) : longint;
begin
 Secs_of_HMSd := HMSd[ 3 ] + ( 60 * HMSd[ 2 ] ) + ( 60 * 60 * HMSd[ 1] ) ;
end;

function Terg2tsp.IsTimeReversed( tlast, now : longint; var xmessage : string): boolean;
begin

 IstimeReversed := false;

 if now < tlast then
 begin

  xmessage := 'Time reversal warning from : ' + int2str( tlast ) + ' to '
                                                   + int2str( now );
  inc( errorcount );
  IsTimeReversed := true;

 end;
end;


function Terg2tsp.TreatTimeCode( var codebuf : string; var TRes : double; var T : longint ) : boolean;
vaR ch  : char ;
     err, dt, dec : longint;
    clockpart, decimalpart, xmessage : string;
    found : boolean;
begin
TreatTimecode := false;

ReplaceChar( codebuf, 'o', '0' );
ReplaceChar( codebuf, 'O', '0' );

if TimeCodeCheck( codebuf ) then
begin

 inc( ntimecodes );

 if CharInSet( codebuf[1], ['0'..'9'] ) then codebuf := '#' + codebuf;

 ch := CodeBuf[ 1 ] ;

 if CharInSet( ch, [ '=', '#', '+' ] ) then Delete( CodeBuf, 1, 1 );

 ClockPart := CodeBuf ;
 DecimalPart := '' ;
 if pos( '.', CodeBuf ) > 0
  then SplitD( CodeBuf, '.', Clockpart, Decimalpart, found );
 if length(decimalpart) > maxdeclength then
 begin
  maxdeclength := length(decimalpart);
  TRes := 1 / Power( 10, maxdeclength );
 // showmessage( 'TimeResolution set to: ' + floattostr( Tres ));
 end;

 case ch of

  '=' :  begin
          last_t := T ;
          HHMMSS( clockpart, decimalpart, HMSd );
          BasicUnits := Secs_of_HMSd( hmsd );
          T := round( ( BasicUnits / TRes ) + (HMSd[ 4 ] * TRes));
          if IsTimeReversed( last_t, T, xmessage ) then
          begin
           TimeReversed := true;
           exit;
          end;
         end;

  '#' :  begin
           last_t := T ;
           Val( ClockPart , BasicUnits , err ) ;
           Val( DecimalPart , dec , err ) ;
           T :=  round( (BasicUnits / TRes) + ( dec * TRes ));
           if IsTimeReversed( last_t, T, xmessage ) then
           begin
            TimeReversed := true;
           end;
          end;

   '+' : begin
          last_t := T ;
          Val( ClockPart , dt , err ) ;
          Val( DecimalPart , dec , err ) ;
          inc( T, round(( dt / TRes ) + (dec * TRes)));
          if IsTimeReversed( last_t, T, xmessage ) then
          begin
           TimeReversed := true;
           halt;
          end;
         end;

  end;

  treattimecode := true;
 end;
end;


function Terg2tsp.ErgText2TimeEventList : boolean;
var i, mx, T, perstart, perend : integer; s, w : string;
{CharSet1 : DelimSetType;} TimeResolution : double;
list : Tstringlist;
begin
result := false;
if TextFileList.count <= 0 then exit;

EventTypeList.clear;
//CharSet1 := [ '0'..'9', 'a'..'z', 'A'..'Z', ',', ':', '&', '=', '#', ' ' ];
List := Tstringlist.create;
T := 0;
last_T := -1;
maxdeclength := -1;
TimeResolution := 1;
InitPeriods;
perstart := -1;
perend   := -1;

errorcount := 0;
ntimecodes := 0;

Headinglines.clear;

for mx := 0 to TextFileList.count-1 do
begin

   s := TextFileList[ mx ];
   s := lowercase( s );

  if pos('"', s ) > 0 then delete( s, pos('"', s ), 9999 );

  if ( s <> '' ) and ( s[1] = '>' ) then
  begin
   Headinglines.add( s );
   s := '';
  end;

  if (s <> '') then
  if s[1] <> '*' then
  begin

   if DeleteSetFromString( true, charset1, s ) > 0 then exit;  // ? ?

   if s <> '' then  String2List( s, ' ', list, false );

   if list.count > 0 then
    for i := 0 to list.count-1 do
    begin

     w := list[i];

     w := trim(w);

     while (length(w) > 0 ) and  ( w[1] = ',' ) do Delete( w, 1, 1 );
     while (length(w) > 0 ) and  ( w[ length(w) ] = ',' ) do Delete( w, length(w), 1 );

     if ( w <> '' ) and CharInSet( w[1], [':', '&'] ) then
     begin
       //treat period code
       if ( w[1] = ':' ) then perstart := T;
       if ( w[1] = '&' ) then perend   := T;
       if ( perstart <> -1 ) and ( perend <> -1 ) then
       begin
         AddNewPeriod( perstart, perend );
         perstart := -1;
         perend   := -1;
       end;
        w := '';
      end;

    if ( w <> '' ) and CharInSet( w[1], ['=', '#', '+', '0'..'9'] ) then
     begin
      if TreatTimeCode( w, TimeResolution, T ) then w := '' ;
      w := '';
     end;

     if ( perstart > -1 ) and ( w <> '' ) then
     begin
      PosList.add( w + ' ' + inttostr( T ) ) ;
      ToDiffStringList( EventTypeList, w );
     end;

     w := '';
     
    end;
  end;     
end;
EventTypeList.Sorted := true;
result := true;
end;

function Terg2tsp.Erg2FileLarr( filnam : string ) : boolean;
var mq, i, k, mx, T, loop : integer; s, w, dname : string;
{CharSet1 : DelimSetType;} TimeResolution : double; arec : trdtrec;
list : Tstringlist;
begin
result := false;
try

dname := justnameS( filnam );
if not fileexists( filnam ) then exit;
textfilelist.Clear;
TextFileList.LoadFromFile( filnam );
maxdeclength := -1;
if TextFileList.count <= 0 then exit;
List := Tstringlist.create;
T := 0;
k := -1;

for loop := 1 to 2 do
begin

  if loop = 2 then
  begin
   if k = -1 then exit;
   finalize( filedynrdt );
   setlength( filedynrdt, k+1 );

   arec.Dataname := '';
   arec.Tim := -1;
   arec.Event := '';

  end;

 k := -1;

 for mx := 0 to TextFileList.count-1 do
 begin

   s := TextFileList[ mx ];
   s := lowercase( s );
   mq := pos( tab, s );
   if mq  > 0 then s[mq] := ' '; 

  if pos('"', s ) > 0 then delete( s, pos('"', s ), 9999 );

  if ( s <> '' ) and ( s[1] = '>' ) then  s := '';

  if s <> '' then
  if s[1] <> '*' then  
  begin

   if DeleteSetFromString( true, charset1, s ) > 0 then exit; // ? ?

   if s <> '' then  String2List( s, ' ', list, false );

   if list.count > 0 then
   for i := 0 to list.count-1 do
    if trim(list[i]) <> '' then
    begin

     w :=  trim(list[i]);

//     w := trim(w);

     while (length(w) > 0 ) and  ( w[1] = ',' ) do Delete( w, 1, 1 );
     while (length(w) > 0 ) and  ( w[ length(w) ] = ',' ) do Delete( w, length(w), 1 );

     if w <> '' then
     begin

      if CharInSet( w[1], ['=', '#', '+', '0'..'9'] ) then
       begin
        TreatTimeCode( w, TimeResolution, T );
        w := '';
       end;

     end;

     if w <> '' then
     begin
      inc(k);
      if loop = 2 then
       with arec do
       begin
        dataname := lowercase( dname );
        Tim      := T;
        event    := ' ' + lowercase( w );
        if w[1] = ':' then event := '  :';
        if w[1] = '&' then event := '&';
        filedynrdt[ k ] := arec;
       end;
      end;

      w := '';

    end;
  end;
 end;
end;
setlength( filedynrdt, k+1 );
sortEventdynarr( filedynrdt, SortDname_T_Event );
except
 exit
end;
result := true;
end;



procedure DeleteRepeats( ser : Tppattab; var n : integer );
var i, j : integer;
begin
if n <= 1 then exit;
SortInt( ser, n );
j := 1;
for i := 2 to n do
 if ser[i] <> ser[i-1] then
 begin
  inc( j );
  ser[j] := ser[i];
 end;
n := j;
if n <= 0 then showmessage('error in DeleteRepeats');
end;

(*
  procedure Terg2tsp.AddSeries2MpMt( series : Tppattab; var n : integer );
  var i, k, i1 : integer;
  begin
     DeleteRepeats( series, n );
     Inc( Nseries );
     i1 := GetNseries;
     if i1 = 1 then mp[ 1 ] := 1;
     for i := 1 to n do
      SetIntegerList( xtimes, mp[ i1 ] + (i-1), series[ i ] );
      //ASSE( mp[ i1 ] + (i-1), series[ i ] );
     mp[ i1+1 ] := mp[ i1 ] + n;
  end;
*)


(*
  procedure Terg2tsp.PosList2MpMt( symb : boolean );
  var n, k, i , j, m, t , serid : integer; xname, s : string;
  begin
  if PosList.count < 1 then exit;
  //new( pMp );
  //new( pMt );
  xname := 'asfasdfasdfasdfasdf';
  i := 0;
  j := 0;
  n := 0;
  SetNseries(0);

  for k := 0 to PosList.count-1 do
  begin
    s := trim( PosList[k] );
    m := pos(' ', s);
    if m > 0 then
    begin
        inc( i );
        if copy( s, 1, m-1 ) <> xname then
        begin
         if n > 0 then Addseries2MpMt( serbuf, n );
         xname := copy( s, 1, m-1 );
         inc(j);
         n := 0;
        end;
         t := strtoint( copy( s, m+1, 999));
         inc( n );
         serbuf[ n ] := t;
    end;
  end;
  if n > 0 then
  begin
   DeleteRepeats( serbuf, n );
   Addseries2MpMt( serbuf, n );
  end;

   if GETnseries <> j then showmessage(' Nseries=' + inttostr( GETnseries)  + ' <> j=' + inttostr(j));
   //for i := 1 to getnseries do setidlist( i, i );
   nprim := getnseries;

  //for serid := 1 to j do SortSeries( serid );

  //edit1.text := inttostr( j );
  //edit2.text := inttostr( i );

  //with vtsp do MpMt2Listbox( j, mp[ getnseries+1 ] );
  //listbox1.Show;
  //listbox2.show;

  //if symb then CheckMpMtTotalstring( j, i );

  end;
*)
(*
function Terg2tsp.TimeEventList2Larr( dname : string ) : boolean;
var n, k, i , m, t  : integer; s : string;
list : Tstringlist;
begin
result := false;
list := Tstringlist.create;
if PosList.count < 1 then exit;

i := -1;

for k := 0 to PosList.count-1 do
begin
  ExtractTokensS( Poslist[k], ' ', '"', false, List );
  if list.count > 0 then
  begin
      arec.Dataname := dname;
      arec.Tim   := strtoint( list[1] );
      arec.Event    := list[0];
      inc( i );
      RdtLarr.Put( i, arec );
  end;
end;
RdtLarr.count := i+1;
FreeAndNil(list);
result := true;
end;
*)

(*
  procedure Terg2tsp.Erg2MpMt( fname : string );
  begin
   ErgText2TimeEventList;  //processing here
   PosList2MpMt( false );
  end;
*)

(*
  procedure Terg2tsp.Erg2Tsp( fname : string );
  begin
   //Erg2MpMt( fname );
   //outtsp( changefileext( fname, '.tsp' ));
  end;
*)

initialization


finalization

end.
