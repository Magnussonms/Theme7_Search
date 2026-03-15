unit udoubleseries;
// independent

interface

uses utypes, types;

function InitDoubleSeriesList( var x : Tdyndouble_Series_List ): boolean;

function IslegalDS( a : tmpp ): boolean;

function SumDS( a, b : tmpp; var c : tmpp ):  boolean;

function AlwaysOverlap( a, b : tmpp ): boolean; //Na=Nb and all segments overlap

function DS_intervalsum( ds : tmpp ): integer;

function Double_series_intervalsum( x : Tdyndouble_series ): integer;

function WeightedDouble_series_sum( x : Tdyndouble_series; counts : tintegerdynarray;
                                    var durin, durout : integer ): boolean;

implementation
uses udynlists, udyntools, udynsertools, umathlog, umictoolsnew, math;

function InitDoubleSeriesList( var x : Tdyndouble_Series_List ): boolean;
var i, j :integer;
begin
result := false;
try

 for i := 0 to high( x ) do
   for j := 0 to 1 do
     finalize( x[ i, j ] );
 finalize( x );

except
 exit
end;
result := true;
end;


function DS_intervalsum( ds : tmpp ): integer;
// calculates the total duration of the segments
var i, sum : integer;
begin
sum := 0;

for i := 0 to high( ds ) do
 inc( sum, (ds[ i, 1 ] - ds[ i, 0 ]) + 1);

result := sum;
end;

function Double_series_intervalsum( x : Tdyndouble_series ): integer;
// calculates the total duration of the segments
var i, sum : integer;
begin
sum := 0;

for i := 0 to high( x[ 0 ] ) do
 inc( sum, ( x[ 1, i ] - x[ 0, i ]) + 1);

result := sum;
end;

function WeightedDouble_series_sum( x : Tdyndouble_series; counts : tintegerdynarray; var durin, durout : integer ): boolean;
// calculates the total duration of the segments
var i : integer;
begin
result := false;

 durin  := 0;
 durout := 0;

 for i := 0 to high( x[ 0 ] ) do
  if counts[ i ] >= 0
   then inc( durin,  ( ( x[ 1, i ] - x[ 0, i ] ) + 1 ) *  counts[ i ] )
   else inc( durout, ( ( x[ 1, i ] - x[ 0, i ] ) + 1 ) * -counts[ i ] );

result := true;
end;

function AlwaysOverlap( a, b : tmpp ): boolean;
var i : integer;
begin

result := false;

if length( a ) = 0 then exit;
if length( b ) = 0 then exit;

if not ( length( a ) = length( b ) ) then exit;

 for i := 0 to high( a ) do
  if not overlap( a[ i, 0 ], a[ i, 1 ], b[ i, 0 ], b[ i, 1 ] ) then exit;

result := true;

end;

function IslegalDS( a : tmpp ): boolean;
var i : integer;
begin
result := false;

if length( a ) < 1 then exit;

 for i := 0 to high( a ) do
  if a[ i, 0 ] > a[ i, 1 ]  then exit;

 if length( a ) > 1 then
  for i := 0 to high( a )-1 do
   if a[ i, 1 ] >= a[ i+1, 0 ]  then exit;

result := true;
end;


function SumDS( a, b : tmpp; var c : tmpp ):  boolean;
var i : integer;
begin

 result := false;

  if length( a ) = 0 then exit;
  if length( b ) = 0 then exit;

  if not ( length( a ) = length( b ) )
   then exit;

  if not islegalDS( a ) then exit;
  if not islegalDS( b ) then exit;

  setlength( c, length( a ), 2 );

  for i := 0 to high( a ) do
  begin
   c[ i, 0 ] := min( a[ i, 0 ] , b[ i, 0 ] );
   c[ i, 1 ] := max( a[ i, 1 ] , b[ i, 1 ] );
  end;

 result := IslegalDS(  c );

end;




end.
