unit ugenalgo1;
{

Cmn is a randomly chosen subset of m values out of 1..n

Only some C are legal (here non-overlapping)

For each C there is an evaluation function f(C), which is zero if C is illegal.

Each C thus corresponds to a boolean array bool[1..n]

Function Sum( C1, C2 ): is thus the sum of two such boolean arrays = R3
that is for i := 0 to n-1 do C3[i] := C1[i] or C2[i];

TC = array[ 0..m-1 ] of boolean;
TR = array[ 0..xx ] of TC ; // xx is chosen sufficiently large
R : TR;

A is an array of the top 10 subsets ( a = array of R; R = array of boolean ).

MinWithIndex( L : integer ) : returns the lowest valued row in A and its index in A

Algorithm:

1. Generate x random subsets, R[1..xx], of the values 1..n

2. Create and mainTWin in A a list of the 10 top combinations
for i := 1 to x do
 for j := i+1 to x do
 begin
   Sum( R[i], R[j], x );
   if k < 9 then
   begin
    inc( k );
    A[ k ] := x;
   end
   else if f(x) > MinWithIndex( L ) then A[ L ] := x;
 end;

3. If MaxValueInA has improved by > z then STOP
   else Goto 1

}
interface

const

 nids = 400 ; // the number of ID's (combinations) involved

 j_loop = 1000;

 TopN = 20;

Type

TC = array{[ 0..nids-1 ]} of boolean; //holds a combination of values between 1 and n
TW = array of TC ; // is an array of the x best combinations

Tgenalgo1 = class

  constructor Create;
  destructor Destroy; override;
  function   Process : integer;
  function   iMin( var val : integer ) : integer;
  function   imax( var maxval : integer ) : integer;
  Procedure  ReRandomize( topn : integer );

public

  xw : TW;
  xwvals : array of double;

  nreplace : integer;

end;

function GetCombValue( x : TC ): integer;

implementation
uses math, dialogs, SysUtils, Forms;

function GetCombValue( x : TC ): integer; // provides both legality sTWtus and value
// combination is per definition illegal if function returns zero
var i, m : integer;
begin
 m := 0;
 for i := 0 to high( x )-4 do
  if x[i] and x[i+1] and ( not x[i+2] ) and ( not x[i+3] ) then
  begin
   inc( m );
  end;
  result := m;
end;

Procedure ClearTC( var a : TC );
var i : integer;
begin
 for i := 0 to high( a ) do a[ i ] := false;
end;


procedure MakeRandomCombination( var x : TC );
var i, j : integer;
begin
 cleartc( x );
 for i := 0 to random( nids ) do
 begin
   j := random( nids );
   x[ j ] := true;
 end;
end;

constructor Tgenalgo1.Create;
var i : integer;
begin
// InitW;
 setlength( xw, topn );
 setlength( xwvals, topn );
 for i := 0 to topn-1 do
 begin
  setlength( xw[i], nids );
  MakeRandomCombination( xw[i] );
  xwvals[ i ] := getcombvalue( xw[ i ] );
 end;
 nreplace := 0; 
end;

destructor Tgenalgo1.Destroy;
begin
 inherited destroy;  
end;

procedure CopyAtoB( a : TC; var b : TC );
var i : integer;
begin
 for i := 0 to high( a ) do b[i] := a[i];
end;


procedure csum( C1, C2 : TC; var C3 : TC );
var i : integer;
begin
 for i := 0 to high( C1 ) do
   C3[i] := C1[i] <> C2[i];
end;

function Tgenalgo1.iMin( var val : integer  ) : integer;
var i, imin, mx : integer;
begin
 imin := -1;
 val := maxint;
 for i := 0 to high( xw ) do
 begin
  mx := round( xwvals[ i ] );
  if mx < val then
  begin
   val := mx;
   imin := i;
  end;
 end;
 result := imin;
end;

function Tgenalgo1.imax( var maxval : integer ) : integer;
var i, xmax, imax, mx : integer;
begin
 imax := -1;
 xmax := -maxint;
 for i := 0 to high( xw ) do
 begin
  mx := round( xwvals[ i ] );
  if mx > xmax then
  begin
   xmax := mx;
   imax := i;
  end;
 end;
 maxval := xmax;
 result := imax;
end;



Procedure Tgenalgo1.ReRandomize( topn : integer );
var i, j, xx : integer;
begin
for i := 0 to topn do
begin
 j := random( topn );
 if j <> imax( xx ) then
 begin
  MakeRandomCombination( xw[ j ] );
  xwvals[ j ] := getcombvalue( xw[ j ] );
  end;
 end;
end;

function Tgenalgo1.Process : integer;
var i, j, mc, maxval, ixw, xwmin : integer;
a, b, c : TC;
begin
setlength( a, nids );
setlength( b, nids );
setlength( c, nids );

imax( maxval );
application.ProcessMessages;

randomize;
for i := 0 to high( xW ) do
begin

  if random < 0.2 then ReRandomize( topn div 4 );

  for j := 0 to high( xw ) do
  if i <> j then
  begin

    csum( xW[i], xW[j], c );

    mc := GetCombValue( c );
    if mc > 0 then
    begin

     ixw := imin( xwmin );
     if mc > xwmin then
     begin

        copyAtoB( c, xW[ ixw ] );
        xwvals[ ixw ] := getcombvalue( xw[ ixw ] );

        inc( nreplace );

        ReRandomize( topn div 4 );
        application.ProcessMessages;
       end;
      end;
   end;
 end;
//SaveTopNCombs;
imax( maxval );
result := maxval;
end;





end.
