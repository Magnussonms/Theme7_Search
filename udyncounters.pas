unit udyncounters;
// independent

interface

uses types, utypes;

function CountPatParamPerSample( x : tmpp; f : TfuncOneInt ): boolean;

//function CountAintervalsInBintervals( a, b : Tdyndouble_Series; FullyWithin : boolean; var acounts, bcounts : tintegerdynarray; var totoccs : integer ) : boolean;
function CountAintervalsInBintervals( a, b : Tdyndouble_Series; var acounts, bcounts : tintegerdynarray; var totoccs : integer  ) : boolean;
function BoolCrossCount( var A : tmpp; q : tbooleandynarray ): boolean;

function IncIntegerDynList( var x : tintegerdynarray; i, increment : integer ): boolean ;
function IncIntegerDynMatrix( var x : tmpp; i, j, increment : integer ): boolean ;
//function IncSmallIntDynMatrix( var x : tsmallintdyndynarr; i, j, increment : integer ): boolean ;

function Inc2DIntegerDynArr( var x : t2dintegerdynarr; i, j, increment : integer ): boolean ;
function Inc2DbyteDynArr( var x : t2dbytedynarr; i, j, increment : integer ): boolean ;

function Get2Dstats( var x : t2dintegerdynarr; var minvalue, maxvalue : integer;
                      var negmean, negstd, posmean, posstd : extended ): boolean ;

function IncDoubleDynList( var x : tdoubledynarray; i, increment : integer ): boolean ;
function IncDoubleDynMatrix( var x : tdoubledyndynarr; i, j, increment : integer ): boolean ;

implementation
uses ustats, math, uintervals, udynlists, urawdata, uobspertools, uvariables;

function CountPatParamPerSample( x : tmpp; f : TfuncOneInt ): boolean;
var id :integer;
begin
result := false;
try

  finalize( x );

  for id := nprim+1 to nnodes do
   if bp[ id ].selected then
    if not IncIntegerDynMatrix( x, InPerNum( id ), f( id ), 1 ) then exit;

except
 exit
end;
result := true;
end;


function CountAintervalsInInterval( a : Tdyndouble_Series; t1, t2 : integer; FullyWithin : boolean ) : integer;
var i, j : integer;
begin
result := 0;
try

   for i := 0 to high( a[ 0 ] ) do
   begin

         if a[ 1, i ] < t1 then break;

         if FullyWithin then
            if IntervalAinIntervalB( a[ 0, i ], a[ 1, i ], t1, t2 ) then
            begin
              inc( result );
              break
            end;

         if not FullyWithin then
            if IntervalAOverlapsIntervalB( a[ 0, i ], a[ 1, i ], t1, t2 ) then
            begin
              inc( result );
              break
            end

   end;
        
except
 exit
end;
end;

function CountAintervalsInBintervals( a, b : Tdyndouble_Series; var acounts, bcounts : tintegerdynarray; var totoccs : integer  ) : boolean;
var i, j, k, m : integer;
begin
result := false;

finalize( acounts );
setlength( acounts, length( a[ 0 ] ));

finalize( bcounts );
setlength( bcounts, length( b[ 0 ] ));

totoccs := 0;
try

   k := 0;
   for i := 0 to high( a[ 0 ] ) do
      for j := k to high( b[ 0 ] ) do
       if ( b[ 0, j ] >= 0 ) and ( b[ 1, j ] >= 0 ) then
       begin

         if a[ 1, i ] < b[ 0, j ] then break;

         m := IntervalAvsIntervalB( a[ 0, i ], a[ 1, i ], b[ 0, j ], b[ 1, j ] );

         inc( totoccs, m );

         Inc( bcounts[ j ], m );
         inc( acounts[ i ], m );

         k := j;
         break;

       end;
except
 exit
end;
result := totoccs = sumint( acounts );
end;


function BoolCrossCount( var A : tmpp; q : tbooleandynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( q ) do
  begin
   for j := 0 to high( q ) do
   begin
     if ( i <> j ) and q[ i ] and q[ j ] then
      if not IncIntegerDynMatrix( A, i, j, 1 ) then exit ;
   end;
  end;

except
 exit
end;
result := true;
end;

function IncDoubleDynMatrix( var x : tdoubledyndynarr; i, j, increment : integer ): boolean ;
begin
 result := false;
 try
  if i > high( x )    then setlength( x, length(x)+ (i - high(x)));
  if j > high( x[i] ) then
  begin
   setlength( x[i], length(x[i])+ (j - high(x[i])));
   x[ i, j ] := 0;
  end;

  x[ i, j ] := x[ i, j ] + increment;
 except
  exit
 end;
 result := true;
end;

function IncIntegerDynMatrix( var x : tmpp; i, j, increment : integer ): boolean ;
begin
 result := false;
 try
  if i > high( x ) then setlength( x, i+1 );
  if j > high( x[i] ) then
  begin
   setlength( x[i], j+1 );
   x[ i, j ] := 0;
  end;
  x[ i, j ] := x[ i, j ] + increment;
 except
  exit
 end;
 result := true;
end;

{
function IncSmallIntDynMatrix( var x : tsmallintdyndynarr; i, j, increment : integer ): boolean ;
begin
 result := false;
 try
  if i > high( x ) then setlength( x, i+1 );
  if j > high( x[i] ) then setlength( x[i], j+1 );
  x[ i, j ] := x[ i, j ] + increment;
 except
  exit
 end;
 result := true;
end;
}

function Inc2DIntegerDynArr( var x : t2dintegerdynarr; i, j, increment : integer ): boolean ;
begin
 result := false;
 try
  if i > high( x ) then setlength( x, length(x)+ (i - high(x)));
  if j > high( x[i] ) then
  begin
   setlength( x[i], length(x[i])+ (j - high(x[i])));
   x[ i, j ] := 0;
  end;
  x[ i, j ] := x[ i, j ] + increment;
 except
  exit
 end;
 result := true;
end;

function Inc2DbyteDynArr( var x : t2dbytedynarr; i, j, increment : integer ): boolean ;
begin
 result := false;
 try
  if i > high( x ) then setlength( x, length(x)+ (i - high(x)));
  if j > high( x[i] ) then
  begin
   setlength( x[i], length(x[i])+ (j - high(x[i])));
   x[ i, j ] := 0;
  end;
  x[ i, j ] := x[ i, j ] + increment;
 except
  exit
 end;
 result := true;
end;

function Get2Dstats( var x : t2dintegerdynarr; var minvalue, maxvalue : integer;
                      var negmean, negstd, posmean, posstd : extended ): boolean ;
var i, j : integer;   negv, posv : tdoubledynarray;
begin
 result := false;
 try

  minvalue :=  maxint;
  maxvalue := -maxint;

  for i := 0 to high( x ) do
    for j := 0 to high( x[ i ] ) do
    begin
       if x[ i, j ] < minvalue then minvalue := x[ i, j ];
       if x[ i, j ] > maxvalue then maxvalue := x[ i, j ];
       if x[ i, j ] > 0
        then adddouble( posv, x[ i, j ] );
       if x[ i, j ] < 0
        then adddouble( negv, x[ i, j ] );
    end;

    MyMeanAndStdDev( negv, negmean, negstd );

    MyMeanAndStdDev( posv, posmean, posstd );

 except
  exit
 end;
 result := true;
end;

function IncIntegerDynList( var x : tintegerdynarray; i, increment : integer ): boolean ;
var j, i1 : integer;
begin
 result := false;
 try
  if i > high( x ) then
  begin
   i1 := high( x );
   setlength( x, i + 1 );      // {length(x) + (i - high(x))}
   for j := i1 + 1 to High( x ) do
    x[ j ] := 0;
  end;
//  x[ i ] := x[ i ] + increment;
  inc( x[ i ], increment );
 except
  exit
 end;
 result := true;
end;

function IncDoubleDynList( var x : tdoubledynarray; i, increment : integer ): boolean ;
var j, i1 : integer;
begin
 result := false;
 try
  if i > high( x ) then
  begin
   i1 := high( x );
   setlength( x, i + 1 );      // {length(x) + (i - high(x))}
   for j := i1 + 1 to High( x ) do
    x[ j ] := 0;
  end;
  x[ i ] := x[ i ] + increment;
 except
  exit
 end;
 result := true;
end;

end.
