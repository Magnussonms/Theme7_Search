unit uintervals;
// independent

interface

uses types, utypes;

function GetAtoBintervals2018( aidser, bidser : integer; periodsdynarr : tdynintpairs; var x : tdyndouble_series ): boolean;

function GetABdistances( A, B : Tintegerdynarray; mindt : integer;
                        dser : Tdyndouble_series; var L1, L2 : Tintegerdynarray  ) : boolean;

function GetAAdistances( A : Tintegerdynarray; var intvals : Tdoubledynarray ) : boolean;

function IntervalAinIntervalB( a1, a2, b1, b2 : integer ): boolean;
function IntervalAvsIntervalB( a, b, c, d : integer )    : integer;

function GetOverlapSize( q1, q2, w1, w2 : integer; var overlapsize : integer ): boolean;
function GetIntervalSeriesOverlapsize( a, b : Tdyndouble_Series; var acounts, bcounts : tintegerdynarray; var totoverlap : integer  ) : boolean;

function IntervalAOverlapsIntervalB( a1, b1, a2, b2 : integer ): boolean;

function GetInterSeriesDurationSeries( ser1, ser2 : integer; var intdser : Tdyndouble_Series ): boolean;
function GetSampleInterSeriesDurationSeries( ser1, ser2, sampleno : integer; var intdser : Tdyndouble_Series ): boolean;

function GetTableInterSeriesDurations( a, b : tintegerdynarray; var intdser : Tdyndouble_Series ): boolean;

Function InIntervalNum( a : Longint; intervals : TdynIntPairs ) : Longint;

function GetABintervals( A, B : Tintegerdynarray; mindt, maxdt : integer; var L : Tintegerdynarray;
                        intervals : TdynIntPairs; var zdab : Tdab ) : boolean;

function GetSeriesIntervalDist( A : tintegerdynarray; var qfx : T2Dintegerdynarr ): boolean;

function GetAtoBIntervalLengths( A, B : Tintegerdynarray; mindt : integer; var L : Tintegerdynarray; intervals : TdynIntPairs ) : boolean;

function GetABIntervalsInPeriods( A, B : Tintegerdynarray; mindt, maxdt : integer;
                        periods : TdynIntPairs; var x : tdyndouble_series ) : boolean;

function NewGetAtoBIntervals( dir : byte; A, B : Tintegerdynarray; mindt : integer;
                              var dts : Tintegerdynarray ) : boolean;

function GetABDurIntervals( A, B : Tintegerdynarray; var L: Tintegerdynarray; var dAB :tdoublempp ) : boolean;

implementation
uses math, udynlists, usertools, udyntools, ucitools, dialogs, uvariables,
sysutils, udynsertools, uobspertools;

function GetABDurIntervals( A, B : Tintegerdynarray; var L: Tintegerdynarray; var dAB : tdoublempp ) : boolean;
// internal routine
procedure Addvalue( ta, tb : integer );
begin

  // TEMPORARY!!  if ( InIntervalNum( ta, intervals ) <> InIntervalNum ( tb , intervals )) then exit;

  // Add the duration interval [ A[.], B[.] ] to dAB (array of tdoubledynarray)

  setlength( dAB, 2, length( dAB[0] ) +1 );

  dAB[ 0, high( dAB[0] ) ] := ta;
  dAB[ 1, high( dAB[1] ) ] := tb;

  if ( ta > -1 ) and ( tb > -1 ) then
  begin
   addint( L, tb - ta );
  end;

end;
var i, j, dt, k : integer;
begin
result := false;

try

  i := 0;
  j := 0;
  finalize( L );
  setlength( dAB, 2, 0 );

  while ( i <= high( A ) ) and ( j <= high( B ) ) do
  begin
      k := 0;

     if ( A[ i ] = B[ j ] ) then
     begin
        Addvalue( A[ i ],  B[ j ] );
        k := 0;
     end;

     if ( A[ i ] < B[ j ] ) then
     begin

         if ( i = high( A )) or (( i < high(A)) and ( A[ i+1 ] > B[ j ] )) then
         begin
          Addvalue( A[ i ],  B[ j ] );
          k := 1;
         end;

         if ( i < high(A)) and ( A[ i+1 ] <= B[ j ] ) then
         begin
          Addvalue( A[ i ],  -1 );
          k := 2;
         end;

     end;

     if ( A[ i ] > B[ j ] ) then
     begin
        Addvalue( -1,  B[ j ] );
        k := 3;
     end;

     case k of

        0 : begin
              inc( i );
              inc( j );
            end;

        1 : begin
              inc( i );
              inc( j );
            end;

        2 : begin
              inc( i );
            end;

        3 : begin
              inc( j );
            end;

     end;
  end;

except
 exit
end;

result := length( L ) > 0;
end;


function GetInterSeriesDurationSeries( ser1, ser2 : integer; var intdser : Tdyndouble_Series ): boolean;

var a, b, L : tintegerdynarray; dser : Tdyndouble_Series;
dAB :  tdoublempp;
begin
result := false;
try

  // if not inrange( id1, 1, nprim ) then exit;
  // if not inrange( id2, 1, nprim ) then exit;

   if not SerId2DynIntarr( ser1, a ) then exit;

   if not SerId2DynIntarr( ser2, b ) then exit;

   if not GetABDurIntervals( a, b, L, dAB ) then exit;

   if not DoubleSerRealToInteger( dAB, intdser ) then exit;

except
 exit
end;
result := true;
end;

function GetTableInterSeriesDurations( a, b : tintegerdynarray; var intdser : Tdyndouble_Series ): boolean;
var L : tintegerdynarray; dser : Tdyndouble_Series;
dAB :  tdoublempp;
begin
result := false;
try

   if not GetABDurIntervals( a, b, L, dAB ) then exit;

   if not DoubleSerRealToInteger( dAB, intdser ) then exit;

except
 exit
end;
result := true;
end;


function GetSampleInterSeriesDurationSeries( ser1, ser2, sampleno : integer; var intdser : Tdyndouble_Series ): boolean;
var a, b, a2, b2, L : tintegerdynarray; dser : Tdyndouble_Series;
dAB :  tdoublempp;
begin
result := false;
try

 //with vtsp do
 begin

  // if not inrange( id1, 1, nprim ) then exit;
  // if not inrange( id2, 1, nprim ) then exit;

   if not SerId2DynIntarr( ser1, a ) then exit;

   if not SetSampleSubSetOfSer( sampleno, a, a2 ) then exit;

   if not SerId2DynIntarr( ser2, b ) then exit;

   if not SetSampleSubSetOfSer( sampleno, b, b2 ) then exit;

   if not GetABDurIntervals( a2, b2, L, dAB ) then exit;

   if not DoubleSerRealToInteger( dAB, intdser ) then exit;

 end;

except
 exit
end;
result := true;
end;


function IntervalAinIntervalB( a1, a2, b1, b2 : integer ): boolean;
begin
  result :=  inrange( a1, b1, b2 ) and inrange( a2, b1, b2 );
end;

function IntervalAvsIntervalB( a, b, c, d : integer ): integer;
//  no overlap: -1  { [c,d ] is entirely outside [ a, b ] }
//  [ a, b ] is within [ c, d ] : 1
// esle : 0
begin
result := 0;

  if ( b < c ) or ( d < a ) then
  begin
   result := -1;
   exit;
  end;

  if inrange( a, c, d ) and inrange( b, c, d ) then
  begin
   result := 1;
   exit;
  end;

end;

function IntervalAOverlapsIntervalB( a1, b1, a2, b2 : integer ): boolean;
begin
  result := false;
  if ( b1 < a2 ) or ( b2 < a1 ) then exit;
  result :=  inrange( a1, a2, b2 ) or inrange( b1, a2, b2 ) or
             inrange( a2, a1, b1 ) or inrange( b2, a1, b1 );
end;

function GetOverlapSize( q1, q2, w1, w2 : integer; var overlapsize : integer ): boolean;
begin
  overlapsize := 0;
  if ( q2 < w1 ) or ( w2 < q1 ) then exit;

  if inrange( q1, w1, w2 ) then
  begin
   overlapsize := min( q2, w2 ) - q1 + 1;
   exit;
  end;

  if inrange( w1, q1, q2 ) then
  begin
   overlapsize := min( q2, w2 ) - w1 + 1;
  end;

  if inrange( q2, w1, w2 ) then
  begin
   overlapsize := q2 - max( q1, w1 ) + 1;
   exit;
  end;

  if inrange( w2, q1, q2 ) then
  begin
   overlapsize := w2 - max( q1, w1 ) + 1;
   exit;
  end;

end;

function GetIntervalSeriesOverlapsize( a, b : Tdyndouble_Series; var acounts, bcounts : tintegerdynarray; var totoverlap : integer  ) : boolean;
var i, j, k, z, tot : integer;   // Only for positive numbers
begin
result := false;

finalize(  acounts );
setlength( acounts, length( a[ 0 ] ) );

finalize(  bcounts );
setlength( bcounts, length( b[ 0 ] ) );

totoverlap := 0;
try

   k := 0;
   for i := 0 to high( a[ 0 ] ) do
      for j := k to high( b[ 0 ] ) do
       if ( b[ 0, j ] >= 0 ) and ( b[ 1, j ] >= 0 ) then
       begin

         if a[ 1, i ] < b[ 0, j ] then break;

         GetOverlapSize( a[ 0, i ], a[ 1, i ], b[ 0, j ], b[ 1, j ], z );

         inc( totoverlap, z );
         Inc( bcounts[ j ], z );
         inc( acounts[ i ], z );

       end;
except
 exit
end;
result := totoverlap = sumint( acounts );
end;

Function InIntervalNum( a : Longint; intervals : TdynIntPairs ) : Longint;
var i : Longint;
begin
result := -1;
for i := 0 to high( intervals ) do
 if ( a >= intervals[ i, 1 ] ) and ( a <= intervals[ i, 2 ] ) then
 begin
   result := i;
   exit
 end;
end;

function AdddAB( var x : TdAB; v1, v2, v3 : integer ) : boolean;
var i : integer;
begin
result := false;
try

  setlength( x, length( x ) +1 );

  x[ high( x ), 1 ] := v1;
  x[ high( x ), 2 ] := v2;
  x[ high( x ), 3 ] := v3;

except
  exit
end;
result := true;
end;

function CheckTdab( odab : tdab ): boolean;
var i : integer;
begin
result := false;
try

  if length( odab ) > 1 then
   for i := 0 to high( odab )-1 do
   begin

       if odab[ i+1, 1 ] <= odab[ i, 1 ] then exit;

       if odab[ i+1, 2 ] <= odab[ i, 2 ] then exit;

   end;

except
 showmessage('Checkodab: exception');
 exit;
end;
result := true;
end;

function GetAtoBintervals2018( aidser, bidser : integer; periodsdynarr : tdynintpairs; var x : tdyndouble_series ): boolean;
var i, j :integer; A, B : Tintegerdynarray; lx : tintegerdynarray; dabx : Tdab;
begin
result := false;
try

  finalize( Lx );
  finalize( dabx );

  if not SerId2DynIntarr( aidser, A ) then exit;
  if not SerId2DynIntarr( bidser, B ) then exit;

  if not GetABIntervalsInPeriods( A, B, 0, maxint, periodsdynarr, x ) then exit;

except
 exit
end;
result := true;
end;


function GetABintervals( A, B : Tintegerdynarray; mindt, maxdt : integer; var L : Tintegerdynarray;
                        intervals : TdynIntPairs; var zdab : Tdab ) : boolean;
var i, j, dt : integer;
begin
result := false;
try

  finalize( L );
  finalize( zdab );

  i := 0;
  j := 0;

  while ( i <= high( A ) ) and ( j <= high( B ) ) do
  begin

     dt := ( B[ j ] - A[ i ] );

     if ( dt < mindt ) then
     begin
       inc( j )
     end;

     if ( dt > maxdt ) then
     begin
       inc( i )
     end;

     if inrange( dt, mindt, maxdt ) then
       if (( i < high( A ) ) and ( B[ j ] - A[ i + 1 ] >= mindt  )) then
       begin
        inc( i )
       end
       else
       begin
         if ( InIntervalNum( B[ j ], intervals ) = InIntervalNum ( A[ i ] , intervals )) then
         begin
            if not AdddAB( zdab, i+1, j+1, dt ) then exit;
            if not CheckTdab(zdab ) then exit;
            if not addint( L, dt ) then exit;
         end;

         inc( i );
         inc( j )

       end;

  end;

  if length( L ) <= 0 then exit;

  if length( zdab ) > min( length(a), length(b)) then exit;

  if length( L ) <> length( zdab ) then exit;

except
  showmessage('GetABintervals: exception');
  exit
end;
result := true;
end;

function GetABIntervalsInPeriods( A, B : Tintegerdynarray; mindt, maxdt : integer;
                        periods : TdynIntPairs; var x : tdyndouble_series ) : boolean;
var i, j, dt : integer;
begin
result := false;
try

  finalize( x );

  i := 0;
  j := 0;

  while ( i <= high( A ) ) and ( j <= high( B ) ) do
  begin

     dt := ( B[ j ] - A[ i ] );

     if ( dt < mindt ) then
     begin
       inc( j )
     end;

     if ( dt > maxdt ) then
     begin
       inc( i )
     end;

     if {( dt >= mindt )} inrange( dt, mindt, maxdt ) then
       if (( i < high( A ) ) and ( B[ j ] - A[ i + 1 ] >= mindt  )) then
       begin
        inc( i )
       end
       else
       begin
         if ( InIntervalNum( B[ j ], periods ) = InIntervalNum ( A[ i ] , periods )) then
         begin
           addint( x[ 0 ], A[ i+1 ] );
           addint( x[ 1 ], B[ j+1 ] );
         end;

         inc( i );
         inc( j )

       end;

  end;

except
  showmessage('GetABdistancesInPeriods: exception');
  exit
end;
result := true;
end;



function GetABdistances( A, B : Tintegerdynarray; mindt : integer;
                        dser : Tdyndouble_series; var L1, L2 : Tintegerdynarray  ) : boolean;
var i, j, j1, j2, dt : integer;
begin
result := false;
try

  finalize( L1 );
  finalize( L2 );

  i := 0;
  j := 0;

  while ( i <= high( A ) ) and ( j <= high( B ) ) do
  begin

     dt := ( B[ j ] - A[ i ] );

     if ( dt < mindt ) then
     begin
       inc( j )
     end;

     if ( dt >= mindt ) then
       if (( i < high( A ) ) and ( B[ j ] - A[ i + 1 ] >= mindt  )) then
       begin
        inc( i )
       end
       else
       begin

         j1 := IndexInDouble( dser, A[ i ] );
         j2 := IndexInDouble( dser, B[ j ] );

         if ( j1 = j2) then
            if not addint( L1, dt ) then exit;

         if ( j1 <> j2 ) then
            if not addint( L2, dt ) then exit;

         inc( i );
         inc( j )

       end;

  end;

except
  showmessage('GetABdistances: exception');
  exit
end;
result := true;
end;


function GetAAdistances( A : Tintegerdynarray; var intvals : Tdoubledynarray ) : boolean;
var i, dt : integer;
begin
result := false;
try

  finalize( intvals );
  if length( a ) > 1 then
   for i:= 0 to high( A )-1 do
   if InPerNum( a[ i+1 ] ) = InPerNum( a[ i ] ) then
   begin

      if not adddouble( intvals, a[ i+1 ] - a[ i ] ) then exit;

   end;

except
  showmessage('GetABintervals: exception');
  exit
end;
result := true;
end;


function GetAtoBIntervalLengths( A, B : Tintegerdynarray; mindt : integer; var L : Tintegerdynarray; intervals : TdynIntPairs ) : boolean;
var i, j, dt : integer;
begin

result := false;

finalize( L );

i := 0;
j := 0;

while ( i <= high( A ) ) and ( j <= high( B ) ) do
begin

 dt := ( B[ j ] - A[ i ] );

 if ( dt < mindt ) then
 begin
   inc( j )
 end
 else
 begin
   if ( InIntervalNum( B[ j ], intervals ) = InIntervalNum ( A[ i ] , intervals )) then
   begin
     if dt >= mindt then
     begin
      addint( L, dt );
     end;
   end;

   inc( i );
   if ( i <= high( A ) ) and ( j <= high( B ) ) and ( A[ i ] > B[ j ] ) then inc( j );
  end
 end;

 result := length( L ) > 0;

end;

function NewGetAtoBIntervals( dir : byte; A, B : Tintegerdynarray; mindt : integer;
                              var dts : Tintegerdynarray ) : boolean;
var i, j, dt : integer;
begin
result := false;
if length( A ) < 1 then exit;
if length( B ) < 1 then exit;

i := 0;
j := 0;

while ( i <= high( A ) ) and ( j <= high( B ) ) do
begin

 while ( i+1 <= high( A ) ) and ( A[ i+1 ] < B[ j ] ) do inc( i );

 dt := ( B[ j ] - A[ i ] );

 if dt < mindt then inc( j );
 if dt >= mindt then
 begin
   if ( InIntervalNum( B[ j ], periodsdynarr ) = InIntervalNum ( A[ i ] , periodsdynarr )) then
   begin
     if dt >= mindt then
     begin
       if dir = 1
        then dts[ i ] := dt
        else dts[ j ] := -dt;
     end;
   end;
   inc( i );
   if ( i <= high( A ) ) and ( j <= high( B ) ) and ( A[ i ] > B[ j ] ) then inc( j );
  end
 end;

result := true;
end;

function GetSeriesIntervalDist( A : tintegerdynarray; var qfx : T2Dintegerdynarr ): boolean;
var i, j :integer; Lx : tintegerdynarray; zdab : Tdab;
begin
result := false;
try

  if not GetABIntervals( A, A, 1, maxint, Lx, periodsdynarr, zdab  ) then exit;

  if not DynInt2Fre( Lx, qFx ) then exit;

  finalize( Lx );

except
 exit
end;
result := true;
end;

{
function GetABDurIntervals( A, B : Tintegerdynarray; mindt : integer; var L : Tintegerdynarray; var dAB :  T2Dintegerdynarr; intervals : TdyndoubleSer ) : boolean;
procedure Addvalue( ta, tb, xdt : integer );
begin
  if ( InIntervalNum( ta, intervals ) <> InIntervalNum ( tb , intervals )) then exit;

  setlength( dAB, 4, length( dAB[0] ) +1 );
  dAB[ 1, high( dAB[0] ) ] := ta;
  dAB[ 2, high( dAB[0] ) ] := tb;
  dAB[ 3, high( dAB[0] ) ] := xdt;

  setlength( L, length( L )+1 );
  L[ high( L ) ]      := xdt ;
end;
var i, j, dt, xNA, xNB, k : integer;
begin

result := false;

i := 0;
j := 0;

while ( i <= high( A ) )  do
begin

 while ( j <= high( B ) ) do
 begin

   if ( A[ i ] = B[ j ] ) then
   begin
    Addvalue( A[ i ],  B[ j ], 0 );
    k := 0;
   end;

   if ( A[ i ] < B[ j ] ) then
   begin

     if ( i = high( A )) or (( i < high(A)) and ( A[ i+1 ] > B[ i ] )) then
     begin
      Addvalue( A[ i ],  B[ j ], B[ j ] - A[ i ] );
      k := 1;
     end;

     if ( i < high(A)) and ( A[ i+1 ] <= B[ i ] ) then
     begin
      Addvalue( A[ i ],  -1, -1 );
      k := 2;
     end;

   end;

   if ( A[ i ] > B[ j ] ) then
   begin

     if ( j = high( B )) or (( j < high( B )) and ( B[ j+1 ] < A[ i ] )) then
     begin
      Addvalue( -1,  B[ j ], -1 );
      k := 3;
     end;

     if ( j < high( B ) ) and ( B[ j+1 ] < A[ i ] ) then
     begin
      Addvalue( -1,  B[ j ], -1 );
      k := 4;
     end;

   end;

   case k of
    0 : begin
          inc( i );
          inc( j );
        end;

    1 : begin
          inc( i );
          inc( j );
        end;

    2 : begin
          inc( i );
        end;

    3 : begin
          inc( j );
        end;

    4 : begin
          inc( j );
        end;
   end;

  end;

 end;

 result := length( L ) > 0;
end;
 }

end.
