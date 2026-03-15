UNIT udpatout;
INTERFACE

uses

   Grids,   ComCtrls, dialogs, StdCtrls,

 utypes, udmictoo, {udtreeMa, } udiotool,  umathlog;

CONST

  EleWinMax = 7 ;

type

  tmat = array[ 0..maxpatoccs, 1..2 ] of integer;
  tpmat = ^tmat;

VAR   n_mat : integer;

 expand : boolean;

//Procedure NonTermParam2Memo( id : integer; var memo : tmemo; numparam : byte );
//procedure NonTermParam2SG( id : integer; numparam : string; name : string  );

//13.11.01 Procedure TermParam2Memo( id : integer; var memo : tmemo; numparam : byte );
//13.11.01 Procedure TermParam2SG( id : integer; SG : Tstringgrid; numparam : byte; name : string );

function GetTabValue( ptab : Tppattab; Rowlen, colnum, occnum : integer ) : integer ;

Procedure FastProb2Memo( id : integer; var memo : tmemo );
Procedure FastProb2SG( id : integer; SG : Tstringgrid; name : string  );

function InPatIntervals( idpat, t : integer ) : boolean;

PROCEDURE TransformPatTab( idpat : integer; var mat : tpmat );

function inpatoccmat( idpat, idprim , t : integer ) : boolean;

Function InTemoc( idprim, t, idpat : integer; var termpos, occnum : integer) : boolean;

PROCEDURE PatColsOut( ptab : tppattab; id, rowlength : integer; var memo : tmemo );

//Procedure PatternDurations( var tx : text );

PROCEDURE PatNonSeparDrop;
PROCEDURE PatLenFreq( dest : char; levlen : integer );

PROCEDURE PatVerticalGetString( Root : branch; var k, lastx, lasty : integer);
PROCEDURE PatVerticalEleString( nodeid : integer);

PROCEDURE PatIntCol( pTab : tppattab; nodeid , col : integer; var Data : TpRealArray );

PROCEDURE OutPatTab;

//PROCEDURE PatCOLStats( pTab : TpPattab; nodeid : integer );

Procedure PatOutInstruction;

//13.11.01Procedure WritePatternFile( id : integer );

IMPLEMENTATION
uses urawdata, uobspertools, umpmtfunctions, ubpfunctions, uvarioustools, uvariables,
SysUtils, udinbuf, udstatis, ustats, math, udaddmhs, umhs, utruth;

var

 NamePat, AbsBasic, AbsClock, AbsFraction, Intervals, IntStats : boolean;
   { statfile : text;}
    termbuf   : tptermlist;
    OccColBuf : tpidsarray;

    chan : text;

    pVarValFreq : ^VarValFreq ;

  Elepos, ElOccNum :  integer;

  CritParm, GraphTree   : boolean;

  mat : tpmat;


function GetTabValue( ptab : Tppattab; Rowlen, colnum, occnum : integer ) : integer ;
begin {first call PatUpTabs( id ) }
   result :=  PTab^[ ( (occnum-1) * rowlen ) + colnum ] ;
end;

function InPatIntervals( idpat, t : integer ) : boolean;
var i : integer;
begin
InPatIntervals := true;

//  with vtsp do
   with bp[ idpat ]^ do for i := 1 to n do

     if inrange( bt, sert( b_ser, i ), sert( e_ser, i )) then exit;

InPatIntervals := false;

end;

(*
  Procedure PatLocInSession( line, idpat : integer );
  var i, t1, t2, j , dur : integer;
  begin
  {window( 1, line, 80, line ); TextBackground( blue ); clrscr;
  textcolor( white );}

  {with vtsp do} dur := maxtime - mintime +1 ;

  //with vtsp do
  with bp[ idpat ]^ do for i := 1 to n  do
  begin

    t1 := xtimes[ mp[ b_ser ] ] ;
    t2 := xtimes[ mp[ e_ser ] ] ;

    t1 := round( (( t1 - mintime )   /   dur ) * 80 );
    t2 := round( (( t2 - mintime )   /   dur ) * 80 );

    for j := t1 to t2  do begin
                            {gotoxy( 1, j ); write( ' ' );}
                           end;

  end;
  end;
*)


(*
  FUNCTION InPatPeriod( t , id : integer; var occnum : integer ) : boolean;
  var i : integer;
  BEGIN

  {writeln( 'inpatperiod: t, id =', t, ' ', id  ); readln;}

  InPatPeriod := true;
  occnum := -1 ;
  //with vtsp do
  with bp[id]^ do

   For i := 0 to n - 1 do

   If ( bt >= xtimes[ mp[ b_ser ] + i ] ) and ( bt <= xtimes[ mp[ e_ser ] + i ] ) then
   begin
    occnum := i+1 ;
    exit;
   end;

   InPatPeriod := false;

  END;
*)


Function InTemoc( idprim, t, idpat : integer; var termpos, occnum : integer) : boolean;
var col,  m : integer;
    position : integer;
begin

    occnum := -1;
    position := -1;

    InTemoc := false;

     GetIdsInPat( idpat, termbuf, m );
    col :=  indextermbuf( termbuf, m, idprim ) ;

    if col <= 0 then exit;

//    PatColumn( col, idpat, OccColBuf );   //!!! 21.03.02 Temporary

    occnum := IndexInBuf( OccColBuf, nofnode( idpat ), t ) ;

{    writeln( 'occnum=',occnum);   }

    if occnum <= 0 then exit;

    InTemoc := true;

end;



PROCEDURE PatNonSeparDrop;
var i : integer;
begin
 for i := nprim+1 to nnodes do
  with bp[ i ]^ do
   if not separ then selected := false;
end;

PROCEDURE PatLenFreq( dest : char; levlen : integer );
var i, j , max, min : integer;
               work : array[ 1..2 ] of integer;
               kind : array[1..2] of string[10];
begin

min := 10000 ;
max := - min ;

kind[1] := 'LEVEL ' ;
kind[2] := 'LENGTH' ;

 for i := 1 to MaxTERminals do for j := 1 to 2 do LenfreqTAB[ i,j ] := 0;

// with vtsp do
 for i := nprim+1 to nnodes do with bp[ i ]^ do

  if isselected( i ) then begin
                               work[1] := level;
                               {write('id=',i, '   ');
                               writeln('level=', level ); }
                               if level < 1 then begin
                                                  writeln('PatLenFreq err lev<1');
                                                  halt(0);
                                                 end;
                               work[2] := len;
                               { writeln( 'len=',len ); }
                               inc( LenFreqTab[ work[ levlen ], 1 ] );
                               inc( LenFreqTab[ work[ levlen ], 2 ], n );
                               if work[levlen] > max then max := work[levlen];
                               if work[levlen] < min then min := work[levlen];
                              end;

 for i := 1 to 2 do LenFreqTAB[ max+1 , i ] := 0;
 for j := 1 to 2 do  for i := min to max do
  LenFreqTAB[ max+1, j ] := LenfreqTAB[ max+1, j ] + LenFreqTAB[ i,j ];

  if UpCase(dest) = 'S' then
  begin
    writeln( '       ', kind[levlen],'    PATTERNS   FREQUENCY'); writeln;
    for i := min to max do
     writeln( i :12, LenFreqTab[ i,1 ] :12, LenfreqTAB[ i,2 ] :12 ); writeln;
    writeln('TOTALS      ',LenFreqTAB[ max+1, 1 ] :12, LenFreqTAB[ max+1, 2 ] :12 );
    writeln;writeln('enter RETURN to continue'); readln;
  end;

 if UpCase(dest) = 'F' then
 begin
  writeln( '       ', kind[levlen],'    PATTERNS   FREQUENCY'); writeln(chan);
  for i := min to max do
    writeln(  i :12, LenFreqTab[ i,1 ] :12, LenfreqTAB[ i,2 ] :12 );writeln(chan);
  writeln( 'TOTALS      ',LenFreqTAB[ max+1, 1 ] :12, LenFreqTAB[ max+1, 2 ] :12 );
 end;

end;



PROCEDURE PatVERTICALGetString( Root : branch; var k, lastx, lasty : integer );
begin
if root = nil then exit ;

WITH Root^ do  begin

 if id <= nprim then begin {gotoxy( 60, k );} write( IdLabel( id ) );  end;


 if left <> nil then  begin
                           PatVERTICALGetString( left, k , lastx, lasty);
                          end;

 if id > nprim then begin
                       if  lasty  <  0  then  lasty  :=  k;
                       if  lastx  <  0  then  lastx  :=  60;
                       inc( k , 1 );
                       {gotoxy( 60-(level*9), k ); } write('*');
                       {line( lastx, lasty, ( 60 - (level*9) ), k );}
                       lastx := 60 - (level*9) ;
                       lasty := k ;
                       inc( k, 1 );
                     end;

 if right <> nil then begin
                           PatVERTICALGetString( right, k, lastx, lasty );
                          end;

end;
END;



PROCEDURE PatVerticalEleString( nodeid : integer );
{ Outputs tochanthe element string of  pattern  ID }
 var k, lastx, lasty : integer;
begin

   k := 4;
   lasty := -1;
   lastx := -1;
   PatVERTICALGetString( bp[ nodeid ], k, lastx, lasty );

end;



PROCEDURE PatAbsFractionOut( var tx : text; id : integer );
var  num, i, j :  integer;
     frac : real ;

BEGIN
num := 0;
frac := 0;

with vmhs do
with bp[ id ]^ do begin

 for i := 1 to N do with vmhs do
 begin

  write( tx, i : 5, '.  ' ) ;

 // num  := inpernum( GetAbsTabValue( len, 1, i ) );  //!! 21.03.02 temporary

  for j := 1 to len  do  begin

 //  frac := ( GetAbsTabValue( len, j, i ) - GETperiodStart( num ) ) / PeriodDuration( num ) ; //!! 21.03.02 temporary
   write( tx, ( frac * 100.0 ) :8:0 ) ;
  end;

  writeln( tx, num :8 );

 end;

  writeln( tx );

end; end;


PROCEDURE PatColsOut( ptab : tppattab ; id, rowlength : integer;  var memo : tmemo);
const maxlength = 250;
var  i, j :  integer; xx : string;
begin
memo.lines.clear;
xx := '';

with vmhs do
with bp[ id ]^ do
for i := 1 to N do begin

  xx := floattostr( i ) + '.  ';

  for j := 1 to Rowlength  do begin
 //  if length( xx + floattostr( GetTabValue( pTab, rowlength, j, i ) )) > maxlength then   //!! 21.03.02 temporary
 begin
     memo.lines.add( xx );
     writeln( xx );
     xx := '';
   end;
//   xx :=  xx + floattostr( GetTabValue( pTab, rowlength, j, i ) );  //!! 21.03.02 temporary
  end;
  if length(xx) > 0 then memo.lines.add( xx );
end;
end;

PROCEDURE PatIntCol( ptab : Tppattab; nodeid , col : integer; var Data : TpRealArray );
var  i, j  :  integer;
begin

j := col;

{write( 'PatIntCol: col = ', col ); readln;}
with vmhs do
with bp[ nodeid ]^ do

 for i := 1 to N do begin

    Data^[ i ] := pTab^[ j ] ;

    inc( j, (len-1) );

 end;
end;


PROCEDURE OutPatTab;
var i , j  : integer;
begin

writeln('OutPatTab');

for  i  :=  1  to   ElOccNum   do

 for  j  :=   1   to   Elepos   do

   write(  patinttab^[ ( ( i - 1 ) * elepos )  + j ]  );

   writeln;

end;

PROCEDURE TransformPatTab( idpat : integer; var mat : tpmat );
var i , j, m  : integer;
    k : integer;
begin

PatUpTabs22( idpat );

 PatTermList( idpat, termbuf, m );

k := 0;
with vmhs do
for  i  :=  0 to nofnode( idpat ) -1 do

 for  j  :=   1  to bp[ idpat ]^.len do   begin

  inc( k );
  mat^[ k , 1 ] := PatAbsTab^[ (i *  bp[idpat]^.len )  + j ] ;
  mat^[ k , 2 ] := termbuf^[ j ];

 end;

  n_mat := k;

end;

function inpatoccmat( idpat, idprim , t : integer ) : boolean;
var i : integer;
begin
inpatoccmat := true;

  TransformPatTab( idpat , mat );

  for i := 1 to n_mat do if ( mat^[i,1] = t ) and ( idprim = mat^[ i, 2 ] ) then exit;

inpatoccmat := false;
end;


PROCEDURE PatEleOccs( id, elnum : integer; var eleoccs : tpattab );
var i : integer;
begin

writeln('PatEleOccs: ', id, '  ',elnum );

PatUpTabs22( id );

with vmhs do
begin

 for  i  :=  1  to  nofnode( id )  do

  EleOccs[ i ] := PatAbsTab^[ ( ( nofnode(id ) * ( elnum-1 ) ) ) + i ]  ;

 for  i  :=  1  to  nofnode( id )  do write( eleoccs[i] ); readln;

 end;
end;

(* 13.11.01
function getNodeParam( id : integer; num : byte ) : double;
begin
getnodeparam := -9999;
with vtsp do
with bp[id]^ do
case num of
  cID    : GetNodeparam := id;
  cN     : GetNodeparam := n;

  cCPF   : GetNodeparam := cpf;
  cCPB   : GetNodeparam := cpb;

  cp     : GetNodeparam := p;
  cCppat : GetNodeparam := cppat;
 else begin
  showmessage('GetNodeparam: invalid param number');
  halt;
 end;
end;
end;


Procedure NonTermParam2Memo( id : integer; var memo : tmemo; numparam : byte );
var list : tprealarray;
    npv, i : integer;
    s : string;
Procedure Addif( x : string );
begin
if length( x ) > 250 then begin
  memo.lines.add( s );
  s := '';
 end;
end;
Procedure GetParamvalues( px : branch );
begin
with vtsp do
if px <> nil then with px^ do begin
   if left <> nil then GetParamValues( left );
   if id > nprim then begin
    inc( npv );
    list^[ npv ] := GetNodeParam( id, numparam );
   end;
   if right <> nil then GetParamValues( right );
 end;
end;
Begin
new( list );

 npv := 0;
 GetParamValues( vtsp.bp[id] );

 s := '';
 for i := 1 to npv do begin
  addif( s + floattostr( list^[i] ));
  s :=   s + floattostr( list^[i] );
 end;
 if length(s) <> 0 then memo.lines.add( s );
 dispose( list );
end;

Procedure TermParam2SG( id : integer; SG : Tstringgrid; numparam : byte; name : string );
var list : tprealarray;
    npv, i : integer;
Procedure GetTermParamvalues( px : branch );
begin
with vtsp do
if px <> nil then with px^ do begin
   if left <> nil then GetTermParamValues( left );
   if id <= nprim then begin
    inc( npv );
    list^[ npv ] := GetNodeParam( id, numparam );
   end;
   if right <> nil then GetTermParamValues( right );
 end;
end;
Begin
new( list );

 npv := 0;
 GetTermParamValues( vtsp.bp[id] );

 SG.colcount := npv+1;
 SG.rowcount := 1;
 SG.cells[ 0, 0 ] := name ;

 with SG do
  for i := 1 to colcount do cells[ i, 0 ] := floattostr( list^[ i ]);

 dispose( list );
end;

Procedure TermParam2Memo( id : integer; var memo : tmemo; numparam : byte );
var list : tprealarray;
    npv, i : integer;
    s : string;
Procedure Addif( x : string );
begin
if length( x ) > 250 then begin
  memo.lines.add( s );
  s := '';
 end;
end;
Procedure GetTermParamvalues( px : branch );
begin
with vtsp do
if px <> nil then with px^ do begin
   if left <> nil then GetTermParamValues( left );
   if id <= nprim then begin
    inc( npv );
    list^[ npv ] := GetNodeParam( id, numparam );
   end;
   if right <> nil then GetTermParamValues( right );
 end;
end;
Begin
new( list );

 npv := 0;
 GetTermParamValues( vtsp.bp[id] );

 s := '';
 for i := 1 to npv do begin
  addif( s + floattostr( list^[i] ));
  s :=   s + floattostr( list^[i] );
 end;
 if length(s) <> 0 then memo.lines.add( s );
 dispose( list );
end;
*)
Procedure FastProb2SG( id : integer; SG : Tstringgrid; name : string );
var list : tprealarray;
    npv, i : integer;
Procedure Getvalues( px : branch );
begin
with vmhs do
if px <> nil then with px^ do begin
   if left <> nil then Getvalues( left );
   if id > nprim then begin
    inc( npv );
    list^[ npv ] := qfastprob;
   end;
   if right <> nil then Getvalues( right );
 end;
end;
Begin
new( list );

 npv := 0;
 Getvalues( bp[id] );

 SG.colcount := npv+1;
 SG.rowcount := 1;
 SG.cells[ 0, 0 ] := name;

 with SG do
 for i := 1 to colcount do begin
  cells[ i, 0 ] := floattostr( list^[ i ]);
 end;

 dispose( list );
 end;


Procedure FastProb2Memo( id : integer; var memo : tmemo );
var list : tprealarray;
    npv, i : integer;
    s : string;
Procedure Addif( x : string );
begin
if length( x ) > 250 then begin
  memo.lines.add( s );
  s := '';
 end;
end;
Procedure Getvalues( px : branch );
begin
with vmhs do
if px <> nil then with px^ do begin
   if left <> nil then Getvalues( left );
   if id > nprim then begin
    inc( npv );
    list^[ npv ] := qfastprob;
   end;
   if right <> nil then Getvalues( right );
 end;
end;
Begin
new( list );

 npv := 0;
 Getvalues( bp[id] );

 s := '';
 for i := 1 to npv do begin
  addif( s + floattostr( list^[i]));
  s :=   s + floattostr( list^[i]);
 end;
 if length(s) <> 0 then memo.lines.add( s );
 dispose( list );
 end;

(*
PROCEDURE PatCOLStats( pTab : TpPattab; nodeid : integer );
var i: integer;
    xmean, xmedian, xstd, xmin, xmax : double;
BEGIN

WITH bp[nodeid]^, vstatistics do
     for i := 1 to len-1 do begin

       PatIntCol( pTab, nodeid, i, RealVector );

       xstd := -1.0 ;
//       Stats( RealVector, n, xmean, xmedian, xstd, xmin, xmax );   //!! 21.03.02 temporary

       {write( 'mean, median, std, min, max = ');
       writeln(  mean, median, std, min, max ); readln;}

       SetStabRowCol( i, 1, xmean );
       SetStabRowCol( i, 2, xmedian );
       SetStabRowCol( i, 3, xstd );

       SetStabRowCol( i, 4, -1. );
       if (xstd > 0 ) and ( xmean > 0.0 ) then SetStabRowCol( i, 4, xstd / xmean );

       SetStabRowCol( i, 5, xminterm );
       SetStabRowCol( i, 6, xmaxterm );
       SetStabRowCol( i, 7, xmaxterm - xminterm );


       SetStabRowCol( i, 8, -1 );
       SetStabRowCol( i, 9, -1 );

       if xstd > 0.0 then begin
        SetStabRowCol( i, 8, MaxDev( RealVector, n, xmean ) / xstd  );
        SetStabRowCol( i, 9, MaxDev( RealVector, n, xmedian ) / xstd );
       end;
       {SetStabRowCol( i, 10] := bp[nodeid]^.p ;}
     end;

END;
*)



(*
  Procedure PatternDurations( var tx : text );
  var z, id, j, begin_time, na, end_time, duration, pernum : integer;
      xx : real;
      players : tptermlist;
  begin
  new( players );

       writeln(  'NB: ONLY  CURRENTLY  SELECTED  PATTERNS  CONSIDERED');
       writeln;
   //    writeln( 'Variable Definitions for the Table in ',ffilnam.dataname + '.PDU' );
       writeln;
       writeln(   '1.   ID' );
       writeln(   '2.   length' );
       writeln(   '3.   level');
       writeln(   '4.   actor id  (id=0 if an interactive pattern)');
       writeln(   '5.   periode number');
       writeln(   '6.   begin time');
       writeln(   '7.   end time');
       writeln(   '8.   occurrence duration');
       writeln(   '9.   Time from start of period');
       writeln(   '10.  % of period over at beginning of pattern occurrence' ) ;
  {     writeln(   '11.  data file ID in file ', ffilnam.getproject + '.ts1' );}
       writeln;
       writeln(  'WAIT....% ' );

    with vmhs do
    for id := nprim+1 to nnodes do
    if isselected(id ) then
    with bp[ id ]^ do
    begin

      write( round( ((id-nprim) / (nnodes-nprim) ) * 100.0 ) );

   //13.11.01   vActors.ActorsInPat( id, players, na );

      if na > 1 then players^[ 1 ] := 0;

      with vmhs do
      for j := 1 to n do with vmhs do begin

       begin_time := gete( mp[ b_ser ] -1 + j ) ;
       end_time   := gete( mp[ e_ser ] -1 + j ) ;

       duration := end_time - begin_time +1 ;

       pernum := inpernum( begin_time );

       z := begin_time - GETperiodStart( pernum ) ;

       xx := ( z / PeriodDuration( pernum )) * 100 ;

       writeln( tx,
                id :6, len :6, level :6, players^[1] :6, pernum :6 ,
                begin_time :6, end_time :6 , duration :6, z :6, round(xx) :6,
                dataid :6 ) ;

      end;
      end;

   write( '( Strike SHIFT-PrtSc if you want to print this list )');
  write; write(' RETURN to continue'); readln;

  dispose( players );
  end;
*)

Procedure SetAbsType( ch : char );
begin

   case ch of

    '1' : absBasic := true;

    '2' : absClock := true;

    '3' : absFraction := true;

  end;

end;

Procedure menu_AbsType;
 var ch : char ;
begin
ch := ' ';

   writeln( 'S E L E C T   T Y P E' ); writeln;

   writeln;
   writeln( '1  In basic time units');
   writeln;

   writeln( '2  As clock time  ( 00:00:00 format )');
   writeln;

   writeln( '3  Location in observation period : as % of period elapsed');
   writeln;

 {  repeat ch := upcase( readkey ) until ch in [ '1'..'3' ]; }

   SetAbsType( ch );

end;


Procedure PatInitOutType;
begin

  NamePat     := true;

  AbsBasic    := false;

  AbsClock    := false;

  AbsFraction := false;

  Intervals   := false;

  IntStats    := false;

  CritParm    := false;

  GraphTree   := false;

end;


Procedure Enter_ID( var id, index : integer );
var ch : char;
begin
ch := ' ';
id := -1;
REPEAT
 writeln;
 write('enter ID : ');
 readln( id );
with vmhs do
 if not inrange( id, nprim+1, nnodes ) then begin
                 write( 'ID not valid !!  Strike any key or ESC=QUIT ');
                 {ch := readkey;}
                 if ch = #27 then ID := -99;
                end;
UNTIL ( id = -99 ) or ( id > 0 );
end;

(* 13.11.01
Procedure WritePatternFile( id : integer );
var
  i  : integer;
  tx : text;
begin

{ OpTextWrite( tx, 'Pat' + itos( id, 0 ) + '.dat' );}

  writeln( tx, PatLabsToString( id ));
 with vtsp do
 begin
  with bp[ id ]^ do

  for i := 1 to n do writeln( tx, ( 25 * (SerT( b_ser, i ) -mintime)) -25, ',',
                                  ( 25 * (SerT( e_ser, i ) -mintime)) +25 );
 end;
 close( tx );

 writeln;
 writeln( 'Pattern Locations Table in Frame Numbers from ');
 writeln( 'start of the behaviour record at :',ClockForm( mintime ));
 writeln( 'with a 1 sek marge before and after each pattern occurence');
 writeln;

 writeln( 'The table was written to ', 'Pat' {+ itos( id, 0 )} + '.dat' );
 writeln;
 strikeany;

end;
 *)

Procedure PatOutInstruction;
begin


end;


initialization

 NamePat     := true;
 AbsBasic    := false;
 AbsClock    := false;
 AbsFraction := false;
 Intervals   := false;
 IntStats    := false;
 GraphTree   := false;
 CritParm    := false;

   new(  termbuf );
   new( OccColBuf );
   new( mat );

 { rewrite( chan );}

    pVarValFreq  := nil;

finalization

 dispose( termbuf );
 dispose( OccColBuf );
 dispose( mat );

end.