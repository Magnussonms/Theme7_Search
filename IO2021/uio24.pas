unit uio24;

interface

uses utypes, {ustringlist,} types,
     classes, sysutils;

function TxtOccs2Mpp( var x : tmpp; var ets : tstringlist ) : boolean;

function TxtFiles2AllSamples : boolean;

function GetEtList( sorted : boolean ): boolean;

function getOffset : integer;

function xVarselTranslate( s : string ): string;

procedure AddNewPeriod( starttime, endtime : longint );

function  fGetObsTime : longint;

function checkmpporder( x : tmpp ) : boolean;

function RemoveSortedRepeates( var x : Tintegerdynarray ) : boolean;
function RemoveRepeatsMPP( var x : Tmpp ) : boolean;

function Nemptyseries( const a : Tmpp ) : integer;

function xIsOrdered( x : tintegerdynarray ) : boolean;

function InVarvaldir( filnam : string ) : boolean;

function GetNmppDataPoints( const x : tmpp ): integer;

function CopyMppArray( const x : TMppArray ): TMppArray;

function GetMpparrayDataPoints( const x : Tmpparray ): integer;

var

  sslFilenames,  sslDatanames : tstringlist;

  sample : tmpp;

  AllSamples, rawAllSamples   : TMppArray;

  SamplesETs                  : Tlistlist;

  MPsample                    : TMpp;

  Nallsamples                 : integer;

  MPsegs                      : TMpp; //Tpairstable;

  slTxt  : Tstringlist;

  dversions : Tmpparray;

 offset, tstart, tend, xtstart, xtend : integer;

 etcounts, idcounts : tintegerdynarray;

 MatEts     : tstringlist;

 vvtclassnames : tstringlist;
 vvtitemslist  : Tstringlist;
   vvtfilelist : tstringlist;

 ClassSelectionArr : tbooleandynarray;
 varvaldir : Tvarvaldir;
 codeworklist : tstringlist;

 newtotobstime   : integer;

implementation
uses idglobal, dialogs, urawdata;

function UpAllData : boolean;
begin
result := false;
try
  { setlength( alldata, length( allsamples ), projectetlist.Count );
   for i := 0 to high( AllSamples ) do // each sample
    for j := 0 to high( AllSamples[ i ] ) do  // each series in sample
    begin
     id := projectetlist.IndexOf( samplesets[ i ][ j ] ); // project id of series
     alldata[ i, id ] := AllSamples[ i, j ];
    end;  }
except
  exit;
end;
result := true;
end;
procedure MergeSamplEts(lists: tlistlist; var mergedList: TStringList);
var
  i: Integer;
begin
  // Merge all the lists into the mergedList
  mergedList.free;
  mergedList := TStringList.create;
  mergedList.sorted := true;
  for i := 0 to Length(lists) - 1 do
  begin
    mergedList.AddStrings( lists[i] );
  end;
  // Sort the mergedList
  mergedList.Sort;
end;

function CopyMppArray( const x : TMppArray ): TMppArray;
var i, j, k :integer;
begin

finalize( result );

try

  if length( x ) = 0 then exit;

  setlength( result, length( x ));

  for I := 0 to High( x ) do
  begin

   setlength( result[ i ], length( x[ i ] ));

   for j := 0 to High( result[ i ] ) do

    setlength( result[ i, j ], length( x[ i, j ] ));
  end;

  for I := 0 to High( x ) do
     for j := 0 to High( x[ i ] ) do
       for k := 0 to High( x[ i, j ] ) do
        result[ i, j, k ] := x[ i, j, k ] ;

except
 exit
end;
end;


function GetNmppDataPoints( const x : tmpp ): integer;
var i :integer;
begin
result := 0;
try

  if length( x ) = 0 then exit;

  for I := 0 to High( x ) do
    if length( x[ i ] ) > 0 then
     inc( result, length( x[ i ] ));

except
 exit
end;
end;

function GetMpparrayDataPoints( const x : Tmpparray ): integer;
var i :integer;
begin
result := 0;
try

  if length( x ) = 0 then exit;

  for I := 0 to High( x ) do
    if length( x[ i ] ) > 0 then
     inc( result, GetNmppDataPoints( x[ i ] ));

except
 exit
end;
end;

function GetEtList( sorted : boolean ): boolean;
var i, t :integer; e : string;
begin
result := false;
try

 if slTxt.count > 0 then
 begin

  if lowercase( copy( slTxt[0], 1, pos( tab, slTxt[0] ) -1 )) = 'time'
   then slTxt.Delete(0);

  // get a sorted eventtypelist:

  for I := 0 to slTxt.count-1 do
   if trim( slTxt[ i ] ) <> '' then
   begin

       t := strtoint( copy( slTxt[i], 1, pos( #9, slTxt[i] ) -1 ));

       e := trim( copy( slTxt[i], pos( tab, slTxt[i] )+1, 999));

       if ( e = ':' ) or ( e = '&' ) then
       begin

         if e = ':' then
           tstart := t;

         if e = '&' then
           tend := t;

        end
        else
        begin

           if MatEts.indexof( e ) = -1 then
           begin
              MatEts.add( e );
             // setlength( etcounts, MatEts.Count );
             //  etcounts[ MatEts.Count-1 ] := 1;
           end;

          // k:= MatEts.indexof( e );
          // inc( etcounts[ k ] );

       end;
   end;
 end;

 if matets.Count = 0 then exit;

except
 exit
end;
result := true;
end;

function getOffset : integer;
var i, t :integer; e: string;
begin
result := -1;
try

if slTxt.count > 0 then
begin

  if lowercase( copy( slTxt[0], 1, pos( tab, slTxt[0] ) -1 )) = 'time'
   then slTxt.Delete(0);

  for I := 0 to slTxt.count-1 do
   if trim( slTxt[ i ] ) <> '' then
   begin

       t := strtoint( copy( slTxt[i], 1, pos( #9, slTxt[i] ) -1 ));

       e := trim( copy( slTxt[i], pos( tab, slTxt[i] )+1, 999));

       if ( e = ':' ) then
       begin
         result := t;
         break;
       end;

   end;
end;
except
 exit
end;
end;

function GetTimeAndEvent( s : string; var t: integer; var e : string ): boolean;
begin
result := false;
try

  t := strtoint( copy( s, 1, pos( #9, s ) -1 ));

  e := trim( copy( s, pos( tab, s ) + 1, 999));

except
 exit
end;
result := true;
end;

function InVarvaldir( filnam : string ) : boolean;
var i, ic : integer;  s : string;
begin
//count the classes:
result := false;
try

 vvtfilelist := tstringlist.Create;

 vvtfilelist.LoadFromFile( filnam );

 ic := 0;
 for I := 0 to vvtfilelist.Count-1 do
 begin
     s := lowercase( trimright( vvtfilelist[ i ] ) );
     if s <> '' then
        if s[ 1 ] <> ' ' then inc( ic );
 end;

 setlength( varvaldir, ic );
 for I := 0 to High( varvaldir) do
   varvaldir[ i ] := tstringlist.Create;

 // from file to xvvt
 vvtclassnames.Clear;
 vvtitemslist.Clear;
 for I := 0 to vvtfilelist.Count-1 do
 begin
     s := lowercase( trimright( vvtfilelist[ i ] ) );
     if s <> '' then
        if s[ 1 ] <> ' '
         then vvtclassnames.add( s )
         else
         begin
          varvaldir[ vvtclassnames.Count-1 ].Add( trim( s ));
          vvtitemslist.Add( trim( s ));
         end;
 end;

 setlength( classselectionarr, vvtclassnames.Count );
 for I := 0 to High( classselectionarr ) do
 classselectionarr[ i ] := true;


except
  exit;
end;
result := true;
end;

function xGetVarVal( item : string; var icol, irow : integer ): boolean;
var i, j : integer;
begin
 result := false;
 icol := -1;
 irow := -1;
 for i := 0 to high( varvaldir ) do
 begin
  j := varvaldir[i].indexof( item );
  if j > -1 then
  begin
   icol := i+1;
   irow := j+1;
   result := true;
   exit;
  end;
 end;
end;

procedure xSplitD(SourceStr: string; Delimiter: string;
                 var LeftPart, RightPart: string;
                 var Found: boolean);
var
   SourceLen, DelimLen, Position: byte;
begin
   SourceLen := length(SourceStr);
   DelimLen  := length(Delimiter);
   LeftPart  := '';
   RightPart := '';
   Found     := false;
   if (SourceLen = 0) or (DelimLen = 0) then
      exit;
   Position := pos(Delimiter, SourceStr);
   if Position > 0 then
      begin
         LeftPart  := copy(SourceStr, 1, Position - 1);
         RightPart := copy(SourceStr, Position + DelimLen,
                           SourceLen - Position - DelimLen + 1);
         Found     := true
      end
end;

procedure xDeleteAllCharOccs( ch : char; var str : string );
begin
 while pos( ch, str ) > 0 do delete( str, pos( ch,str), 1 )
end;

procedure xString2List( instring : string; delimiter : char;
                         var list : Tstringlist; add : boolean );
var x, firstpart, lastpart : string; found : boolean;
begin
if not add then list.clear;

x := instring;
x := trim( x );

if length( trim( x ) ) > 0 then
begin

 if x[ length(x) ] <> delimiter then x := x  + delimiter ;

   while length( x ) > 0 do
   begin
    xSplitD( x, delimiter, firstpart, lastpart, found );
    xdeleteallcharoccs( delimiter, firstpart );
    if found then
    begin
     if firstpart <> '' then list.add( trim(firstpart) );
     x := lastpart
    end else x := '' ;
   end;

 end;
end;

function xCode2EventArr( s : string; var e : Tintegerdynarray ) : boolean;
var i, ivar, ival : integer; r : string;
begin
result := false;
try

  for i := 0 to high( e ) do e[ i ] := 0;

  r := trim( s );
  if pos(',', r ) = 0 then
      r := r + ',';
  //extracttokenss( r, ',', '"', false, codeworklist );
  xstring2list( r, ',', codeworklist, false ); // Berlin
  for i := 0 to codeworklist.Count - 1 do
    if not xgetvarval( codeworklist[i], ivar, ival ) //and
            // SetIntegerList( e, ivar-1, ival ) )
              then showmessage('xCode2EventArr error: ' + codeworklist[i] + '  not found')
              else e[ ivar-1 ] := ival;
except
 exit
end;
result := true;
end;

function xGetVVTItem( icol, irow : integer ): string;
begin

 result := varvaldir[ icol ] [ irow-1 ] ;

end;

function xdynarr2eventtype( arr : TIntegerDynArray ): string;
var i : integer; s, x : string;
begin
s := '';
result := s;
if not assigned( arr ) then exit;

for i := 0 to high( arr ) do
if arr[ i ] > 0 then
begin
try
 x := xGetVVTItem( i, arr[ i ] ) + ',';
 except
  showmessage( x );
 end;
 if length(x) > 1 then if x[1] = '*' then delete( x, 1, 1 );
 s := s + x;
end;
if length(s) > 0 then delete( s, length(s), 1 );
result := s;
end;

function xVarselTranslate( s : string ): string;
var j :integer; earr : tintegerdynarray;
begin
result := trim( s );
try

  if length( classselectionarr ) < 1 then
  begin
   showmessage('length( classselectionarr ) < 1 ');
   exit;
  end;

 // 2017 des 5 if not AllValuesAreV( classselectionarr, true ) then exit;

  setlength( earr, length( varvaldir ));
 // fillchar( earr, sizeof(e), 0 );

  if not xCode2EventArr( result, earr ) then exit;

  for j := 0 to high( earr ) do  // apply class selection
     if ( classselectionarr[ j ] = false )
      then earr[ j ] := 0;

  result := xdynarr2eventtype( earr );

except
 exit
end;
end;

procedure AddNewPeriod( starttime, endtime : longint );
begin
  inc( n_periodes );
  periodetab[ n_periodes, 1 ] := starttime;
  periodetab[ n_periodes, 2 ] := endtime;
end;


function  fGetObsTime : longint;
var i : integer; time : longint;
begin
 result := 0;

  time := 0;
  for i := 1 to n_periodes do
    time := time + ( periodetab[ i, 2 ] - periodetab[ i, 1 ] + 1 );

 result := time;
end;

function GetETlistandPeriods( var slist : tstringlist; var etlist : tstringlist ): boolean;
var i, t :integer; e : string; per : array[ 1..2 ] of integer;
begin
result := false;
 try

  Offset := getoffset;

 // remove heading:
  if lowercase( copy( slist[0], 1, pos( tab, slist[0] ) -1 )) = 'time'
   then slist.Delete(0);

  per[ 1 ] := -1;
  per[ 2 ] := -1;

  if etlist = nil then etlist := tstringlist.Create;


  for I := 0 to slist.count-1  do
  begin

     if not GetTimeAndEvent( slist[i], t, e ) then exit;

  //   dec( t, offset);  // !!!  must not happen twice, that is, not if t is zero

     if t < 0 then
     begin
       showmessage( 'GetETlistandPeriods  t < 0');
       exit;
     end;

     if ( e = ':' ) or ( e = '&' ) then
     begin

         if e = ':' then
              per[ 1 ] := t;

         if e = '&' then
              per[ 2 ] := t;

     end
     else
     begin

          e := trim( xVarselTranslate( e ) ); // !!selection table/array must have been read!!

          slist[ i ] := inttostr( t ) + #9 + e;

          if etlist.indexof( e ) = -1 then
              etlist.add( e );

     end;
  end;

  if ( per[ 1 ] = -1 ) or ( per[ 2 ] = -1 ) then
  begin
    showmessage( 'GetETlistandPeriods: Error in periods');
    exit;
  end;

  AddNewPeriod( per[ 1 ], per[ 2 ] );

  newtotobstime := fgetobstime;

 except
  exit
 end;
result := true;
end;

function RemoveSortedRepeates( var x : Tintegerdynarray ) : boolean;
var i, j, n : integer;
begin
result := false;

try

 j := 0;
 n := 0;

 if length( x ) > 1 then
 begin
  for i := 0 to high( x ) do
   begin
    if ( i = high( x )) or
       ( x[ i ] <> x[ i+1 ] ) then
    begin
      x[ j ] := x[ i ];
      inc( j );
    end
    else inc( n );
   end;

   if ( n = 0 ) and ( j <> length( x )) then
   begin
     n := n * 1;
     exit;
   end;

   if n > 0 then
    setlength( x, j );

 end;

except
 exit
end;
result := true;
end;

function xIsOrdered( x : tintegerdynarray ) : boolean;
var i, q :integer;
begin
result := false;
try

   for I := 0 to High(x)-1 do
     if x[ i ] >= x[ i+1 ] then
     begin
      q := q * 1;
      exit;
     end;

except
  exit
end;
result := true;
end;

function RemoveRepeatsMPP( var x : Tmpp ) : boolean;
var i : integer;
begin
result := false;

try

 if length( x ) > 0 then
  for i := 0 to High( x ) do
    if not RemoveSortedRepeates( x[ i ] ) then exit;

except
 exit
end;
result := true;
end;

function Nemptyseries( const a : Tmpp ) : integer;
var i : integer;
begin
result := 0;

try

  for i := 0 to high( a ) do
   if length( a[ i ] ) < 1 then
    inc( result );

except
 exit
end;
end;

function checkmpporder( x : tmpp ) : boolean;
var
  I: Integer;
begin
result := false;
try

  for I := 0 to High( x ) do
  begin
   if length( x[ i ] ) > 1 then
   if not xIsOrdered( x[ i ] ) then
     begin
       x[0,0] := x[0,0] * 1;
       exit;
     end;
  end;

except
 exit
end;
result := true;
end;

function xAddInt( var x : Tintegerdynarray; v : integer ) : boolean;
begin
result := false;
try

 setlength( x, length( x ) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;

function TxtOccs2Mpp( var x : tmpp; var ets : tstringlist ) : boolean;
var i, t, id, offset : integer; e : string;
// Outputs xmat and xmpp for this sample
begin
result := false;
try

//  if not ResetClassSelection then exit;

  Offset := getOffset;

  if ets = nil then
   Ets := tstringlist.Create
   else ets.Clear;

  Ets.Sorted := true;

  if slTxt.count < 1 then
  begin
   showmessage( 'TxtOccs2Mpp: File is empty');
   exit;
  end;

  if lowercase( copy( slTxt[0], 1, pos( tab, slTxt[0] ) -1 )) = 'time'
   then slTxt.Delete(0);

  if not GetETlistandPeriods( slTxt, ets ) then exit;

  finalize( x );

  setlength( x, ets.Count );

  for I := 0 to slTxt.count-1 do
  if trim( slTxt[ i ] ) <> '' then
  begin

     if not GetTimeAndEvent( slTxt[i], t, e ) then exit;

     dec( t, offset );

     if t < 0 then
     begin
       showmessage('TxtOccs2Mpp:   t < 0 ');
       exit;
     end;

     if ( e <> ':' ) and ( e <> '&' ) then
     begin

       id := Ets.indexof( e );

       if id = -1 then
       begin
         showmessage('TxtOccs2Mpp: error 1');
         exit
       end;

       if not xaddint( x[ id ], t ) then exit;

     end;

  end;

  if length( x ) <> Ets.count then
  begin
   t := t * 1;
   exit;
  end;

  if not RemoveRepeatsMPP( x ) then
  begin
    t := t * 1;
    exit
  end;

  if Nemptyseries( x ) > 0 then
  begin
   showmessage('TxtOccs2Mpp: error empty series');
   t := t * 1;
  exit;
  end;

  if not checkmpporder( x ) then
  begin
   showmessage('TxtOccs2Mpp: error checkmpporder');
   t := t * 1;
   exit;
  end;

// if not xMatcheckStartStop then exit;

except
 exit;
end;
result := true;
end;

function TxtFiles2AllSamples : boolean;
var i, k : integer;
begin
result := false;
try

   finalize( allsamples );
   finalize( samplesets );

   finalize( mpsample );
   finalize( mpsegs );

   with sslfilenames do
   begin
     setlength( allsamples, count );
     setlength( samplesets, count );
   end;

   setcurrentdir( projectpath );

   newtotobstime := 0;
   n_periodes := 0;
   if sltxt = nil then sltxt := tstringlist.Create;

   for I := 0 to sslfilenames.count-1 do // through all samples
   begin

     slTxt.loadfromfile( sslfilenames[ i ] );

     if not TxtOccs2Mpp( allsamples[ i ], samplesets[ i ] ) then
     begin
      exit;
     end;

     k := samplesets[ i ].Count;

   end;

except
 exit;
end;
result := true;
end;

initialization

  codeworklist := Tstringlist.Create;

 vvtclassnames := tstringlist.Create;

  vvtitemslist := Tstringlist.create;

finalization

  freeandnil( vvtitemslist );
  freeandnil( vvtclassnames );

  codeworklist.Free;

end.

