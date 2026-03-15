unit udynstats;

interface

uses utypes, types;

 function ArrayAddition( var x : tdoubledynarray; c : double ): boolean;

 function ArrayAddition2( var x : tdoubledynarray; c : double ): tdoubledynarray;

 function SumDouble( x : Tdoubledynarray ): extended;

 function SumInteger( x : Tintegerdynarray ): integer;

 function SumExtended( x : Textendeddynarr ): extended;

 function Product( x : tdoubledynarray  ): double;

 function OccurrenceProduct( x : tdoubledynarray; z : tbooleandynarray  ): double;  // for associate detection

 function DynArrayStats( {var} x : tdoubledynarray; var xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended ) : boolean;

 function TwoDimMeanAndStd( Arr : T2dintegerdynarr; var ave, std : extended; skipzeros : boolean; var xn : integer ) : boolean ;

 function XYsmoothing( Arr : T2dintegerdynarr; horizontal : boolean ) : boolean ;

 function GetDynTableStats(  A : tdoublempp; var Stats : tdoublempp ): boolean;


implementation
uses ustats, udynlists, math;


function ArrayAddition( var x : tdoubledynarray; c : double ): boolean;
var i :integer;
begin
result := false;
try

for I := 0 to High( x ) do
  x[ i ] := x[ i ] + c;

except
 exit
end;
result := true;
end;

function ArrayAddition2( var x : tdoubledynarray; c : double ): tdoubledynarray;
var i, j :integer;
begin
finalize( result );
try

for I := 0 to High( x ) do
  adddouble( result, x[ i ] + c );

except
 exit
end;
end;

function SumInteger( x : Tintegerdynarray ): integer;
var i : integer;
begin
 result := 0;
 for i := 0 to high( x ) do
   result := result + x[i];
end;

function SumDouble( x : Tdoubledynarray ): extended;
var i : integer;
begin
 result := 0;
 for i := 0 to high( x ) do
   result := result + x[i];
end;

function SumExtended( x : Textendeddynarr ): extended;
var i : integer;
begin
 result := 0;
 for i := 0 to high( x ) do
   result := result + x[i];
end;

function Product( x : tdoubledynarray  ): double;
var i : integer;
begin
result := 0.0;
try

  for I := 0 to high( x ) do
    result := result * x[ i ];

except
 exit
end;
end;

function OccurrenceProduct( x : tdoubledynarray; z : tbooleandynarray  ): double;
var i : integer;
begin
result := 0.0;
try

  for I := 0 to high( x ) do
   if z[ i ]
    then result := result * x[ i ]
    else result := result * ( 1.0 - x[ i ] );

except
 exit
end;
end;

function VarianceZero( x : tdoubledynarray ) : boolean;
var i : integer;
begin
result := true;

 if length( x ) <= 1  then exit;

 for I := 0 to High( x ) - 1 do
  if x[ i ] <> x[ i + 1 ] then
  begin
    result := false;
    exit;
  end;
end;


function DynArrayStats( {var} x : tdoubledynarray; var xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended ) : boolean;
begin
result := false;

try

   xn      := 0;
   xsum    := 0;
   xave    := 0;
   xmedian := 0;
   xmode   := 0;
   xstd    := 0;
   xminval := 0;
   xmaxval := 0;

   if not assigned( x ) then exit;

   xn      := length(x);
   xsum    := sum(x);
   xave    := mean( x );
   xmedian := mediandyn( x ); // Berlin
 //  xmode   := mode( x );   // Berlin
   if not VarianceZero( x ) then
    xstd    := StdDev( x );
   xminval := minvalue( x );
   xmaxval := maxvalue( x );

except
  exit;
end;

result := true;
end;

function XYsmoothing( Arr : T2dintegerdynarr; horizontal : boolean ) : boolean ;
var i, j : integer;
begin
result := false;

try

  if horizontal then
  begin

    for i := 0 to high( arr )-1 do
     for j := 0 to high( arr[i] ) do
       arr[ i, j ] := ( arr[ i, j ] + arr[ i +1, j ] ) div 2;
  end
  else
  begin

    for i := 0 to high( arr ) do
     for j := 0 to high( arr[i] )-1 do
       arr[ i, j ] := ( arr[ i, j ] + arr[ i, j+1 ] ) div 2;

  end;

except
 exit
end;

result := true;
end;


function TwoDimMeanAndStd( Arr : T2dintegerdynarr; var ave, std : extended; skipzeros : boolean; var xn : integer ) : boolean ;
var i, j : integer; B : tdoubledynarray;
begin
result := false;

finalize( B );

try

  for i := 0 to high( arr ) do
  for j := 0 to high( arr[i] ) do
   if not skipzeros
    then adddouble( B, arr[ i, j ])
    else if arr[ i, j ] > 0 then adddouble( B, arr[ i, j ]);

  mymeanandstddev( B, ave, std );

  xn := 0;
  if assigned( B )
   then  xn := length( B );

except
 finalize( B );
 exit
end;

finalize( b );
result := true;
end;

function GetDynTableStats(  A : tdoublempp; var Stats : tdoublempp ): boolean;
var i, j :integer; xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended;
begin
result := false;
try

  setlength( stats, length( A ));

  for i := 0 to high( a ) do
   if length( A ) > 0 then
   begin

     if not DynArrayStats( A[ i ], xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval ) then exit;

     adddouble( stats[ i ], xn );
     adddouble( stats[ i ], xsum );

     adddouble( stats[ i ], xave );
     adddouble( stats[ i ], xmedian );

     adddouble( stats[ i ], xmode );
     adddouble( stats[ i ], xstd );

     adddouble( stats[ i ], xminval );
     adddouble( stats[ i ], xmaxval );

  end;

except
 exit
end;
result := true;
end;


end.

