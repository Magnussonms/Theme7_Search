unit udynsertools;
// independent

interface
uses Types, utypes, VCLTee.Chart;

function GenUniqueRandomArrOfInterval( n, a, b : integer; var x : Tintegerdynarray ): boolean;

//function GetAllDiffValuesInPeriod( t1, t2 : integer; var x : tintegerdynarray ): boolean;

function GetMaxsoftmpp( x : tmpp; var y : tintegerdynarray ): boolean;

function IndexInDouble( a : Tdyndouble_Series; v : integer ): integer;

function CountDoubleInInterval( a : Tdyndouble_Series; t1, t2 : integer; var count : integer ): boolean;
function CountDoubleInDouble( a, b : Tdyndouble_Series; var count : integer ): boolean;

function GetSubSerofInterval( x : tintegerdynarray; t1, t2 : integer; var y : tintegerdynarray ): boolean;
function AddBtoA( var x : tintegerdynarray; y : tintegerdynarray ): boolean;

function DoubleSubOfInterval( x : Tdyndouble_Series; t1, t2 : integer; var Sub : Tdyndouble_Series ): boolean;
function GetInverseDserForIntervals( inser : tdyndouble_series; intervals : TdynIntPairs; var outser : tdyndouble_series ): boolean;
function CheckDoubleSeriesInversion : boolean;
function DoubleSerCoverage( x : Tdyndouble_Series; var duration : integer ): boolean;
function DoubleSerCoverageInPeriod( x : Tdyndouble_Series; t1, t2 : integer; var duration : integer ): boolean;

function TreatInsideCases(  posneg : byte; x : Tdyndouble_Series; y : tintegerdynarray; var arr : Tdyndouble_Series ): boolean;

function DoubleSerOverlap( Q : Tdyndouble_Series ): boolean;

function PacketOverlaps( Q : Tdyndouble_Series; pre, post : integer ): integer;

function CreateDoubleRandomSeries( var dser : Tdyndouble_Series; n, maxtime : integer ) : boolean;

function NewCreateRandomSeries( var ser : tintegerdynarray; n, maxtime : integer ) : boolean;

function CreateRandomSeries( var ser : tintegerdynarray; n, maxinterval : integer ) : boolean; //????? is this routine ok??

function GetInOutSubserOfDoubleSer( x : TIntegerDynArray; doubleser : Tdyndouble_Series; var SubSer : TIntegerDynArray; inside : boolean ): boolean;

// next two functions have not been tested
function DoubleSerIntervalsWithPoints( x : Tdyndouble_Series; y : tintegerdynarray; var intervalpoints : Tbooleandynarray ): integer;
function PointsPerDoubleSerInterval( x : Tdyndouble_Series; y : tintegerdynarray; var intervalpoints : Tintegerdynarray ): integer;
// ---

function NCritOccs( posneg : byte; x, z : Tdyndouble_Series; y : tintegerdynarray ): integer; //loosely tested

Function Fre_A_minus_B( A, B : T2Dintegerdynarr; var C : T2Dintegerdynarr ) : boolean;

Function MultiplyMPPvalues( factor : double ) : boolean;

Function RandomizeSer( S : Tintegerdynarray; tstart, tstop : integer; randomkind : integer ) : integer;

Function FreTotal( F : T2Dintegerdynarr ) : integer;
Function AbsFreTotal( F : T2Dintegerdynarr ) : integer;

Function MPPintervals2DynArr( mpp : tmpp; var x : TIntegerDynArray ) : integer;

function MPPintervals2Fre( mpp : tmpp; var F : T2Dintegerdynarr; multfactor : double  ) : boolean;

function IsInS( val : integer; s : Tintegerdynarray ) : boolean;

Function GetN_of_dyndynarr( x : tmpp ) : integer;

Function CheckOrder( arr : TIntegerDynArray; order : byte ) : boolean;

Function CheckOrderDouble( arr : TDoubleDynArray; order : byte ) : boolean;

function Greater( a, b : double ) : boolean;

function Less( a, b : double ) : boolean;

implementation
uses uddura, urawdata, uvariables, uobspertools, SysUtils, dialogs, usernew, unodser,
udynsort, math, usortprocs, usertools, udynlists, uintervals, umpmtfunctions;

function GenUniqueRandomArrOfInterval( n, a, b : integer; var x : Tintegerdynarray ): boolean;
var i, m :integer;
begin  // create array x of n unique (no repeated values) random values x: a <= x <= b:
result := false;
try

   m := b - a +1;

   finalize( x );

   for i := 0 to n do
    while length( x ) < n do
     addintifnew( x, random( m ) + a );

except
 exit
end;
result := true;
end;

(*
  function GetAllDiffValuesInPeriod( t1, t2 : integer; var x : tintegerdynarray ): boolean;
  var i :integer;
  begin
  result := false;
  try

    finalize( x );

    // within [ t1, t2 ], get all different xtimes values:

     for i := 0 to high( xtimes ) do
       if inrange( xtimes[ i ], t1, t2 ) then
         if not addintifnew( x, xtimes[ i ] ) then exit;

  except
   exit
  end;
  result := true;
  end;

*)

function GetMaxsoftmpp( x : tmpp; var y : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  finalize( y );

  for i := 0 to High( x ) do
    begin
      if length( x[ i ] ) > 0 then
        if not addint( y, maxintvalue( x[ i ] )) then exit;
    end;

except
 exit
end;
result := true;
end;

function CountDoubleInInterval( a : Tdyndouble_Series; t1, t2 : integer; var count : integer ): boolean;
var i :integer;
begin
result := false;
try
 count := 0;
 if length( a[ 0 ] ) > 0 then
 for i := 0 to high( a[ 0 ] ) do
   if inrange( a[ 0, i ], t1, t2 ) and
      inrange( a[ 1, i ], t1, t2 ) then
          inc( count );
except
 exit
end;
result := true;
end;

function CountDoubleInDouble( a, b : Tdyndouble_Series; var count : integer ): boolean;
var i, j :integer;
begin
result := false;
try

 count := 0;
 for i := 0 to high( b[ 0 ] ) do
 begin
    for j := 0 to high( a[ 0 ] ) do
    begin
      if inrange( b[ 0, i ], a[ 0, j ], a[ 1, j ] ) and
         inrange( b[ 1, i ], a[ 0, j ], a[ 1, j ] ) then
         begin
          inc( count );
          break;
        end;
    end;
 end;

except
 exit
end;
result := true;
end;

function IndexInDouble( a : Tdyndouble_Series; v : integer ): integer;
var i :integer;
begin
result := - 1;
try

 for i := 0 to high( a[ 0 ] ) do
   if inrange( v, a[ 0, i ], a[ 1, i ] ) then
   begin
    result := i;
    exit;
   end;

except
 exit
end;
end;


function AddBtoA( var x : tintegerdynarray; y : tintegerdynarray): boolean;
var i :integer;
begin
result := false;
try

  if length( y ) > 0 then
   for i := 0 to high( y ) do
    if not addint( x, y[ i ] ) then exit;

except
 exit
end;
result := true;
end;

function GetSubSerofInterval( x : tintegerdynarray; t1, t2 : integer; var y : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  finalize( y );
  if ( t2 >= t1 ) and ( length( x ) > 0 ) then
    for i := 0 to high( x ) do
     if ( x[ i ] >= t1 ) and ( x[ i ] <= t2 ) then
      if not addint( y, x[ i ] ) then exit;

except
 exit
end;
result := true;
end;

function DoubleSerOverlap( Q : Tdyndouble_Series ): boolean;
var i :integer;
begin
result := false;

try

  for i := 0 to high( Q[ 0 ] )-1 do
  begin
     if IntervalAOverlapsIntervalB( q[ 0, i ], q[ 1, i ], q[ 0, i+1 ], q[ 1, i+1 ] ) then
     begin
      result := true;
      exit;
     end;
  end;

except
 exit
end;
end;

function PacketOverlaps( Q : Tdyndouble_Series; pre, post : integer ): integer;
var i, a, b :integer;
begin
result := 0;

try

  {if ( Q[ 1, high( Q[ 0 ] ) ] + post >= maxtime ) then
     inc( result ); }

  for i := 0 to high( Q[ 0 ] )-1 do
  begin

    a := Q[ 1, i ] + post;
    b := Q[ 0, i+1 ] - pre;

    if ( a >= b ) then inc( result );

  end;

except
 exit
end;
end;

function NewCreateRandomSeries( var ser : tintegerdynarray; n, maxtime : integer ) : boolean;
begin
result := false;
try
 finalize( ser );
 while length( ser ) < n do
 begin
  if not addintifnew( ser, random( maxtime ) ) then exit;
 end;
 if not SorTIntegerDynArray( ser, 0 ) then exit;
except
 exit
end;
result := true;
end;


function CreateDoubleRandomSeries( var dser : Tdyndouble_Series; n, maxtime : integer ) : boolean;
var i, j : integer; x : tintegerdynarray;
begin
result := false;
try
 finalize( dser );
 finalize( x );
 if not NewCreateRandomSeries( x, n * 2, maxtime ) then exit;
 j := 0;
 for i := 1 to n do
 begin
  if not AddIntPair( dser,  x[ j ], x[ j+1 ] ) then exit;
  inc( j, 2 );
 end;
except
 exit
end;
result := true;
end;

function CreateRandomSeries( var ser : tintegerdynarray; n, maxinterval : integer ) : boolean;
var i : integer;
begin
result := false;
try
 finalize( ser );
 setlength( ser, 1 );
 randomize;
 ser[0] := random( maxinterval );
 for i := 1 to n-1 do
 begin
  setlength( ser, length( ser ) +1 );
  ser[ i ] := ser[ i-1 ] + random( maxinterval );
 end;
except
 exit
end;
result := true;
end;

function GetInOutSubserOfDoubleSer( x : TIntegerDynArray; doubleser : Tdyndouble_Series; var SubSer : TIntegerDynArray; inside : boolean ): boolean;
var i, j, start :integer; w : tintegerdynarray;
begin
result := false;
try

   finalize( SubSer );

   if ( length( x ) < 1 ) then exit;
   if ( length( doubleser[0] ) < 1 ) then exit;
   if ( length( doubleser[0] ) <> length( doubleser[1] ) ) then exit;

   start := 0;
   for i := 0 to high( doubleser[ 0 ] ) do
   begin

      for j := start to high( x ) do
       if inrange( x[ j ], doubleser[ 0, i ], doubleser[ 1, i ] ) then
       begin
        addint( SubSer, x[ j ] );
        start := j + 1;
        break;
       end;

   end;

   if not inside  then
   begin

     finalize( w );

     for i := 0 to high( subser ) do
      if not addint( w, subser[ i ] ) then exit;

     finalize( subser );

     for j := 0 to high( x ) do
       if not inlist( w, x[ j ] ) then
        if not addint( subser, x[ j ] ) then exit;

   end;


except
 exit
end;
result := true;
end;

function DoubleSubOfInterval( x : Tdyndouble_Series; t1, t2 : integer; var Sub : Tdyndouble_Series ): boolean;
var i :integer;
begin
result := false;
try

   finalize( Sub );

   if ( length( x[0] ) < 1 ) then exit;
   if ( length( x[0] ) <> length( x[1] ) ) then exit;

   if ( t1 > t2 ) then exit;

   for i := 0 to high( x[0] ) do
   begin
       if inrange( x[ 0, i ], t1, t2 )
       and inrange( x[ 1, i ], t1, t2 )then
       begin
        addintpair( Sub, x[ 0, i ], x[ 1, i ] );
       end;
   end;

except
 exit
end;
result := true;
end;

function NCritOccs( posneg : byte; x, z : Tdyndouble_Series; y : tintegerdynarray ): integer; //loosely tested
var i, j, r :integer;
begin
result := 0;
try

 r := 0;
 for i := 0 to high( x[0] ) do
   for j := r to high( y ) do
      if inrange( y[ j ], x[ 0, i ] + z[ 0, i ], x[ 1, i ] + z[ 1, i ] ) then
      begin
       inc( result );
       r := j+1;
       break;
      end;

 if posneg = 1 then result := length( x[ 0 ] ) - result;

except
 exit
end;
end;

function PointsPerDoubleSerInterval( x : Tdyndouble_Series; y : tintegerdynarray; var intervalpoints : Tintegerdynarray ): integer;
var i, j, r :integer;
begin
result := 0;
try

 finalize( intervalpoints );
 setlength( intervalpoints, length( x[ 0 ] ));

 r := 0;
 for i := 0 to high( x[0] ) do
   for j := r to high( y ) do
   begin
    if inrange( y[ j ], x[ 0, i ], x[ 1, i ] ) then
    begin
     inc( intervalpoints[ i ] );
     r := j + 1 ;
    end;
   end;

except
 exit
end;
end;

function DoubleSerIntervalsWithPoints( x : Tdyndouble_Series; y : tintegerdynarray; var intervalpoints : Tbooleandynarray ): integer;
var i, j, r :integer;
begin
result := 0;
try

 finalize( intervalpoints );
 setlength( intervalpoints, length( x[ 0 ] ));

 r := 0;
 for i := 0 to high( x[0] ) do
   for j := r to high( y ) do
   begin
    if inrange( y[ j ], x[ 0, i ], x[ 1, i ] ) then
    begin
     intervalpoints[ i ] := true;
     r := j + 1 ;
     break;
    end;
   end;

except
 exit
end;
end;

function TreatInsideCases( posneg : byte;  x : Tdyndouble_Series; y : tintegerdynarray; var arr : Tdyndouble_Series ): boolean;
var i, j, r :integer;
// All x intervals that contain a y element have zero zones as only "one or more occurrences of y are considered"
begin
result := false;
try

  r := 0;
  if posneg = 0 then    
  for i := 0 to high( x[ 0 ] ) do
   for j := r to high( y ) do
    if inrange( y[ j ], x[ 0, i ], x[ 1, i ] ) then
    begin
     arr[ 0, i ] := 0;
     arr[ 1, i ] := 0;
     r := j + 1 ;
    end;

except
 exit
end;
result := true;
end;

function GetInverseDserForIntervals( inser : tdyndouble_series; intervals : TdynIntPairs; var outser : tdyndouble_series ): boolean;
var i, j, t1, t2, dur, inversedur, sertotdur, intervallen, diff :integer;  w : tdyndouble_series;
// NB: outser (the inverese series) is only defined in the periods where the input series occurs
begin
result := false;
try

  finalize( outser );

  for i := 0 to high( intervals ) do
  begin

     doublesubofinterval( inser, intervals[ i, 1 ], intervals[ i, 2 ], w );

     if length( w[ 0 ] ) > 0 then
     begin

         t1 := intervals[ i, 1 ];
         t2 := w[ 0, 0 ]-1 ;
         if t2 >= t1 then
          if not addintpair( outser, t1, t2 ) then exit;

         if length( w ) > 1 then
          for j := 0 to high( w[ 0 ] ) - 1 do
           if w[ 0, j+1 ] - 1 >= w[ 1, j ] + 1 then
            if not addintpair( outser, w[ 1, j ] + 1, w[ 0, j+1 ] - 1 ) then exit;

         t1 := w[ 1, high( w[ 1 ] )] +1;
         t2 := intervals[ i, 2 ];
         if t2 >= t1 then
          if not addintpair( outser, t1, t2 ) then exit;

         if not DoubleSerCoverageInPeriod( inser,  intervals[ i, 1 ], intervals[ i, 2 ], dur )        then
         begin
          exit;
         end;
         if not DoubleSerCoverageInPeriod( outser, intervals[ i, 1 ], intervals[ i, 2 ], inversedur ) then
         begin
          exit;
         end;

         intervallen := intervals[ i, 2 ] - intervals[ i, 1 ] +1;

         sertotdur := dur + inversedur;

         diff := sertotdur - intervallen;

         if diff <> 0 then
         begin
           showmessage(inttostr( diff ) + '    '+ inttostr( sertotdur ) + '    ' +
                inttostr( intervallen ) + '    ' +inttostr( dur) + '    ' + inttostr( inversedur) );
           exit;
         end;

     end;

  end;

except
 exit
end;
result := true;
end;

function DoubleSerCoverage( x : Tdyndouble_Series; var duration : integer ): boolean;
var i, overlap :integer;
begin
result := false;
try

  if not assigned( x[0] ) then exit;
  if not assigned( x[1] ) then exit;

  duration := 0;
  for i := 0 to high( x[0] ) do
  begin
    duration := duration + ( x[ 1, i ] - x[ 0, i ] +1 );
  end;

  overlap := 0;
  for i := 0 to high( x[0] )-1 do
  begin
    if inrange( x[ 1, i ], x[ 0, i+1 ], x[ 1, i+1 ] ) then
     inc( overlap, x[ 0, i+1 ] - x[ 1, i ] + 1 );
  end;

  duration := duration - overlap;

except
 exit
end;
result := true;
end;

function DoubleSerCoverageInPeriod( x : Tdyndouble_Series; t1, t2 : integer; var duration : integer ): boolean;
var i, overlap :integer;
begin
result := false;
try

  for i := 0 to 1 do
  if not assigned( x[ i ] ) then
  begin
   result := true;
   exit;
  end;

  duration := 0;
  for i := 0 to high( x[0] ) do
  if inrange( x[0, i ], t1, t2 ) and inrange( x[ 1, i ], t1, t2 ) then
  begin
    duration := duration + ( x[ 1, i ] - x[ 0, i ] +1 );
  end;

  overlap := 0;
  for i := 0 to high( x[0] )-1 do
  if inrange( x[0, i ], t1, t2 ) and inrange( x[ 1, i ], t1, t2 ) then
  begin
    if inrange( x[ 1, i ], x[ 0, i+1 ], x[ 1, i+1 ] ) then
     inc( overlap, x[ 0, i+1 ] - x[ 1, i ] + 1 );
  end;

  duration := duration - overlap;

except
 exit
end;
result := true;
end;

function CheckDoubleSeriesInversion : boolean;
var i, dur : integer; dser, outser : Tdyndouble_Series;
begin
result := false;
try
 try

    if not Periods2DynIntervals( periodsdynarr ) then
    begin
     exit;
    end;

    for i := 1 to nnodes do
    begin

       if not DoubleSeries2Dyn( i, dser  ) then exit;
       if not DoubleSerCoverage( dser, dur ) then
       begin
        exit;
       end;

       if not GetInverseDserForIntervals( dser, periodsdynarr, outser ) then
       begin
        exit;
       end;

    end;

finally
  finalize( dser );
  finalize( outser );
 end;
except
 exit
end;
result := true;
end;

Function MultiplyMPPvalues( factor : double ) : boolean;
var i, j  : integer;
begin
 result := false;
 if not assigned( xxmpp ) then exit;
 for i := 0 to high( xxmpp ) do
 if assigned( xxmpp[i] ) then
 for j := 0 to high( xxmpp[i] ) do
 begin
  xxmpp[ i, j ] := round( xxmpp[ i, j ] * factor );
 end;
 result := true;
end;

Function MPPintervals2DynArr( mpp : tmpp; var x : TIntegerDynArray ) : integer;
var i, j, k, m : integer;
begin
 result := 0;
 k := 0;
 m := GetN_of_dyndynarr( xxmpp );
 if m < 2 then exit;
 setlength( x, m );
 for i := 0 to high( mpp ) do
 if assigned( mpp[i] ) then
 begin
  for j := 0 to high( mpp[i] )-1 do
  begin
   x[ k ] := mpp[ i, j+1 ] - mpp[ i, j ];
   if x[k] < 1 then
   begin
    showmessage('MPPintervals2DynArr: x[k] < 1 =' + inttostr( x[ k ] ));
    exit;
   end;
   inc( k );
  end;

 end;
 setlength( x, k );
 result := k;
end;

function MPPintervals2Fre( mpp : tmpp; var F : T2Dintegerdynarr; multfactor : double ) : boolean;
var i, v, xv, nf : integer;  L : TIntegerDynArray;
begin
result := false;
if not assigned( mpp ) then exit;
if high( mpp ) < 1 then exit;

if MPPintervals2DynArr( mpp, L ) < 2 then exit;

for i := 0 to high( L ) do L[ i ] := round( L[ i ] * multfactor );

if not SorTIntegerDynArray(  L, 0 ) then
begin
 showmessage('not SorTIntegerDynArray(  L )');
 exit;
end;

setlength( F, 10000 );
v  := -maxint;
nf := -1;
for i := 0 to high( L ) do
begin

 xv := round( L[ i ] );

 if xv <> v then
 begin
     if nf > high( F ) then setlength( F, length(F) + 1000 );

     v := xv;
     inc( nf );
     F[ nf, 1 ] := v;
     F[ nf, 2 ] := 1;
 end
 else
 begin
  F[ nf, 2 ] := F[ nf, 2 ] + 1;
 end;
end;

setlength( F, nf+1 );
result := nf > 0;
end;

function FreIndexOf( val : integer; F : T2Dintegerdynarr ) : integer;
var i : integer;
begin
result := -1;
for i := 0 to high( F ) do
begin
 if val = F[ i, 1 ] then
 begin
  result := i;
  exit;
 end;
end;
end;

Function FreTotal( F : T2Dintegerdynarr ) : integer;
var i, k : integer;
begin
 result := 0;
 k := 0;
 if not assigned( f ) then exit;
 for i := 0 to high( F ) do
 begin
  inc( k, f[ i, 2 ] );
 end;
 result := k;
end;

Function AbsFreTotal( F : T2Dintegerdynarr ) : integer;
var i, k, x : integer;
begin
 result := 0;
 k := 0;
 if not assigned( f ) then exit;
 for i := 0 to high( F ) do
 begin
  x := f[ i, 2 ];
  if x < 0 then x := -x;
  inc( k, x );
 end;
 result := k;
end;

Function Fre_A_minus_B( A, B : T2Dintegerdynarr; var C : T2Dintegerdynarr ) : boolean;
var i, n, ia, ib : integer; x : TIntegerDynArray;
begin
 result := false;
 setlength( x, length(A) + length(B));

// store all different values in A and B in C, but first in x
 n := 0;
 for i := 0 to high( A ) do
   if not isins( a[ i, 1 ], x ) then
   begin
    x[ n ] := a[ i, 1 ];
    inc( n );
   end;

 for i := 0 to high( B ) do
   if not isins( b[ i, 1 ], x ) then
   begin
    x[ n ] := b[ i, 1 ];
    inc( n );
   end;

 setlength( x, n );
 if not SorTIntegerDynArray(  x, 0 ) then
 begin
 // showmessage('not SorTIntegerDynArray(  L )');
  exit;
 end;

 setlength( c, length( x ) );
 for i := 0 to high( c ) do
 begin
  c[ i, 1 ] := x[i];
  c[ i, 2 ] := 0;
 end;

 for i := 0 to high( C ) do
 begin
   ia := FreIndexOf( C[ i, 1 ], A );
   ib := FreIndexOf( C[ i, 1 ], B );
   if ia > -1 then
   begin
    C[ i, 2 ] := A[ ia, 2 ];
   end;

   if ib > -1 then
   begin
    C[ i, 2 ] := C[ i, 2 ] - B[ ib, 2 ];
   end;
   
 end;
 finalize( x );
end;

Function GetN_of_dyndynarr( x : tmpp ) : integer;
var i, k : integer;
begin
 k := 0;
 result := 0;
 for i := 0 to high( x ) do
 begin
  inc( k, length( x[i] ));
 end;
 result := k;
end;     

function orderOK( s : Tintegerdynarray ) : boolean;
var j : longint;
begin
result := true;
for j := 0 to high(s)-1 do
 if s[j] >= s[j+1] then
 begin
   showmessage('Series order error: B[i] >= B[i+1]');
   result := false;
   exit;
 end
end;

function IsInS( val : integer; s : Tintegerdynarray ) : boolean;
var i : longint;
begin
  result := true;

  for i := 0 to high(s) do
   if s[i] = val then exit;

  result := false;
end;

function Greater( a, b : double ) : boolean;
begin
 result := a > b;
end;

function Less( a, b : double ) : boolean;
begin
 result := a < b;
end;

Function CheckOrder( arr : TIntegerDynArray; order : byte ) : boolean;
var i : integer;
begin
 result := false;

   if length( arr ) <= 1 then
   begin
    result := true;
    exit;
   end;

 if not order in [0..1] then exit;
 if order = 0 then fx := greater;
 if order = 1 then fx := less;

 for i := 0 to high( arr )-1 do
 begin
  if fx( arr[i], arr[i+1] ) then
  begin
   showmessage( 'CheckOrder: arr[i] >= arr[i+1] =' + inttostr( arr[i] ) + ' >= ' + inttostr( arr[ i + 1 ]));
   exit;
  end
 end;

 result := true;
end;

Function CheckOrderDouble( arr : TDoubleDynArray; order : byte ) : boolean;
var i : integer;
begin
 result := false;

   if length( arr ) <= 1 then
   begin
    result := true;
    exit;
   end;

 if not order in [0..1] then exit;
 if order = 0 then fx := greater;
 if order = 1 then fx := less;

 for i := 0 to high( arr )-1 do
 begin
  if fx( arr[i], arr[i+1] ) then
  begin
   //showmessage( 'CheckOrder: arr[i] >= arr[i+1] =' + doubletostr( arr[i] ) + ' >= ' + inttostr( arr[ i + 1 ]));
   exit;
  end
 end;

 result := true;
end;



Function RandomizeSer( S : Tintegerdynarray; tstart, tstop : integer; randomkind : integer ) : integer;
var i, k, dur, incre, w : integer; r : extended;
begin
 result := 0;
 if ( randomkind <> 1 ) and ( randomkind <> 2 ) then exit;
 
 dur := tstop - tstart;
 if dur < 2 then exit;

 r := random;
 incre := round( dur * r );
 if (incre < 0) then
 begin
  showmessage( 'RotateSer Error: Incre < 0' );
  exit;
 end;
 if incre = 0 then exit;

 if not assigned( S ) then
 begin
  //showmessage( 'RotateSer Error: not assigned( S )' );
  exit;
 end;

 k := 0;
 for i := 0 to high(S) do
 if ( S[ i ] >= tstart ) and ( S[ i ] <= tstop ) then
 begin
  if randomkind = 1 then
  begin
   s[ i ] := -1;
   w := random( dur );
   while isins( w + tstart, s ) do w := random( dur );
   s[ i ] := w + tstart;
  end;

  if randomkind = 2  then
  begin
   S[ i ] := S[ i ] - tstart;
   s[i] := ( S[ i ] + incre ) mod dur;
   s[ i ] := S[ i ] + tstart;
  end;

  if s[i] < 0 then
  begin
   showmessage( 'RandomizeSer: s[i] < 0 =' + inttostr( s[i] ));
   exit;
  end;
  inc( k );
 end;

 if not SorTIntegerDynArray(  s, 0 ) then
 begin
  showmessage('not SorTIntegerDynArray(  L )');
  exit;
 end;

 if not CheckOrder( s, 0 ) then
 begin
  showmessage( 'RotateSer: checkorder failed');
  exit;
 end;

 result := k;
end;


Function ShuffleIntervals( S : Tintegerdynarray ) : integer;
begin
 result := 0;
 if not assigned( S ) then exit;
 if length( s ) < 2 then exit;
{ for i := 0 to  do
 begin

 end;}
end;

initialization

 finalize( xxmpp );

finalization

 finalize( xxmpp );


end.
