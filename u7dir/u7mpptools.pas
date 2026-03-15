unit u7mpptools;

interface

uses types, utypes, u7fastarrays, {ukeyvars,} u7vars, classes;

function EtsMppClassSelection( xets : Tstringlist; var xsample : tmpp; var xsegs : tmpp; var y : tstringlist): boolean;

function IntegerDivideMpp( var x : Tmpp; const c : integer ) : boolean;

function Getserswithrepeats( var x : tmpp ): tintegerdynarray;

function MinOfOderedMpp( x : tmpp ): integer;
function MaxOfOderedMpp( x : tmpp ): integer;

function MppPlusK( var x : tmpp; k : integer ): boolean;

//function IsorderedMPsample: boolean;

function IsorderedMpp( x : tmpp ): boolean;

//function IndexInMpsample( const x : tintegerdynarray ) : integer;

function GetMaxSerLengthMpp( const x : tmpp; const n : integer ): integer;

function IdentMpp( const x, y : tmpp ): boolean;

function CopyMpp( const x : tmpp; var y : tmpp ): boolean;

function InitMpp( var x : tmpp; n, v : integer ): boolean;

function xIdentIntegerDynArr( a, b : Tintegerdynarray ) : boolean;

function GetNonZeroMPRepeats : tintegerdynarray;

function MPIndexOrMaxint( const x : tintegerdynarray ) : integer;

function IndexInMpsample( const x : tintegerdynarray ) : integer;

implementation
uses uio24, udynsort, unew7tools, urawdata, udynlists, ufastroutines2020;

function RemSortedArrRepeats( var x : tintegerdynarray ): boolean;
var i, k :integer;
begin
result := false;
try

  k := 0;
  if length( x ) > 1 then
    for i := 1 to High( x ) do
      if x[ k ] <> x[ i-1 ] then
      begin
        inc( k );
        x[ k ] := x[ i-1 ];
      end;

   setlength( x, k+1 );

except
 exit
end;
result := isordered( x );
end;

function AddSer2SerSample( ia, ib, sampleno : integer; sample, Segs : Tmpp ): boolean;
var i, j :integer; var x : tintegerdynarray; seglen, diff : integer;
begin
result := false;
try

 finalize( X );

 for I := segs[ ia, sampleno ]  to segs[ ia, sampleno+1 ]-1 do  // ia pointsto x
    addint( x, sample[ ia, i ] );

 for I := segs[ ib, sampleno ]  to segs[ ib, sampleno+1 ]-1 do  // ib pointsto x
    addint( x, sample[ ia, i ] );

 if not RemSortedArrRepeats( x ) then exit;

 //copy x points to sample[ ia, segs[ ia ] to segs[ ia+1 ]-1 :

 seglen := segs[ ia, sampleno+1 ] - segs[ ia, sampleno ];

 diff :=  length( x ) - seglen;

 if diff > 0 then
 begin

   for i := segs[ ia, sampleno + 1 ] to High( segs[ ia ] ) do
     inc( segs[ ia, i ], diff );

   for i := segs[ ia, sampleno ] to segs[ ia, sampleno+1 ] do
    sample[ ia, i ] := x[ i - segs[ ia, sampleno ] ];

 end;

except
 exit
end;
result := true;
end;

function EtsMppClassSelection( xets : Tstringlist; var xsample : tmpp; var xsegs : tmpp; var y : tstringlist ): boolean;
var i, j, k :integer; s: string; q : tstringlist; var w : tmpp;
begin
result := false;
try

 // in y some items will be identical (repeats)
 // each unique item is added to q[ k ] and its ids to wout[ k ]
 // so the n series of the k'th item can be combined in the

  y := tstringlist.Create;
  q := tstringlist.Create;

  for I := 0 to xets.Count-1 do
   y.Add( xVarselTranslate( xets[ i ] ) );

  setlength( w, y.Count, 0 );

  for i := 0 to y.count-1 do
  if y[ i ] <> '' then
   begin

     s := y[ i ];

     q.add( s );
     addint( w[ q.Count-1 ], i );

     for j := 0 to y.Count-1 do // find all occs in y
      if ( j <> i ) and ( s = y[ j ] ) then
      begin
       addint( w[ q.Count-1 ], j );
       y[ j ] := '';
       finalize( w[ j ] );
      end;

   end;

   setlength( w, q.count );

// for each item[ k ]   wout[ k, . ] holds the ids of its possible >1 series

// Update xsample and xsegs for this xsample, (an mpp):

  xets.Assign( q );  //??

  if length( xsegs ) < 3 then // not a multisample mpp
    for I := 0 to q.Count-1 do
      begin

       finalize( xsample[ i ] );

       for j := 0 to High( w[ i ] ) do
        AddArrX2arrY( xsample[ w[ i, j ] ], xsample[ i ] );

      // now removerepeats, that is,:
      //1. sort  and then
      //2. copy onto itself skipping repeats

       SorTIntegerDynArray( xsample[ i ], 0 );

     //  RemoveSortedRepeates( xsample[ i ] );

       if not RemSortedArrRepeats( xsample[ i ] ) then exit; // RemSortedArrRepeats not tested yet

      end;

  if length( xsegs ) >= 3 then  // is a multi sample mpp :
  begin

      for I := 0 to q.Count-1 do  //  for each series i :

       for k := 0 to high( xsegs ) - 1 do  // for each sample k in xsegs :

        for j := 0 to High( w[ i ] ) do   // add all points from each series w[ i, j ] to series i :

         if not AddSer2SerSample( w[ i, j ], i, k, xsample, xsegs ) then exit;

  end;
except
 exit
end;
result := true;
end;


function IndexInMpsample( const x : tintegerdynarray ) : integer;
var i, j, nh, dsa : integer;
begin
result := -1;
try

 nh := length( x );

 if length( serfreqdir[ nh ] ) > 0 then
  for i := 0 to High( serfreqdir[ nh ] ) do
  begin

    j := serfreqdir[ nh, i ];

     if xIdentIntegerDynArr( mpsample[ j ], x )  then
     begin

        if length( mpsample[ j ] ) <> nh then
          dsa := 1;

        result := j;
        exit;

     end;

  end;


except
 exit
end;
end;


function Getserswithrepeats( var x : tmpp ): tintegerdynarray;
var i, j : integer;
begin
try

 finalize( result );
 for i := 0 to High( x ) do
  if length( x[ i ] ) > 1 then
   for j := 0 to High( x[ i ] ) - 1 do
    if x[ i, j ] = x[ i, j+1 ] then
    begin
     setlength( result, length( result ) + 1 );
     result[ high( result ) ] := i;
    end;

except
 exit
end;
end;



function IntegerDivideMpp( var x : Tmpp; const c : integer ) : boolean;
var i, j : integer; y : tintegerdynarray;
begin
result := false;

try

 if length( x ) > 0 then
  for i := 0 to High( x ) do
  begin

    if length( x[ i ] ) > 0 then
     for j := 0 to High( x[ i ] ) do
      x[ i, j ] := x[ i, j ] div c;

    if not RemoveSortedRepeates( x[ i ] ) then exit;

  end;


except
 exit
end;
result := true;
end;


function xIdentIntegerDynArr( a, b : Tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;

if length( a ) <> length( b ) then exit;

try

  for i := 0 to high( a ) do
   if b[ i ] <> a[ i ] then exit;

except
 exit
end;
result := true;
end;

function SerIdInMPsample( x : tintegerdynarray ): integer;
var i, k, n : integer;
begin
result := -1;
try

 n := length( x );
 if n < 1 then exit;

 if length( serfreqdir[ n ] ) > 0 then
   for k := 0 to High( serfreqdir[ length( x ) ] ) do
    for i := 0 to high( serfreqdir[ n ] ) do
      if xIdentIntegerDynArr( mpsample[ serfreqdir[ n, i ] ], x )  then
      begin
        result := serfreqdir[ n, i ];
        exit;
      end;

except
 exit
end;
end;


function MPIndexOrMaxint( const x : tintegerdynarray ) : integer;
var i, j, nh, dsa : integer;
begin
result := -maxint;
try

 nh := length( x );

 if length( serfreqdir[ nh ] ) > 0 then
  for i := 0 to High( serfreqdir[ nh ] ) do
  begin

    j := serfreqdir[ nh, i ];

     if xIdentIntegerDynArr( mpsample[ j ], x )  then
     begin

        if length( mpsample[ j ] ) <> nh then
          dsa := 1;

        result := j;
        exit;

     end;

  end;


except
 exit
end;
end;


(*
  function IndexInMpsample( const x : tintegerdynarray ) : integer;
  var i, j, nh, dsa : integer;
  begin
  result := -1;
  try

   nh := length( x );

   if length( serfreqdir[ nh ] ) > 0 then
    for i := 0 to High( serfreqdir[ nh ] ) do
    begin

      j := serfreqdir[ nh, i ];

       if xIdentIntegerDynArr( mpsample[ j ], x )  then
       begin

          if length( mpsample[ j ] ) <> nh then
            dsa := 1;

          result := j;
          exit;

       end;

    end;


  except
   exit
  end;
  end;

*)
function GetNonZeroMPRepeats : tintegerdynarray;
var i, k : integer;
begin
finalize( result );
try

 for I := 0 to nseries-1 do
 if length( mpsample[ i ] ) > 0 then
 begin
   k := indexinMpsample( mpsample[ i ] );
   if k <> i then
   begin
     setlength( result, length( result ) + 1 );
     result[ high( result ) ] := i;
   end;
 end;

except
 exit
end;
end;

function GetMaxSerLengthMpp( const x : tmpp; const n : integer ): integer;
var i, j :integer;
begin
result := -maxint;
try

  for i := 0 to n-1 do
      if length( x[ i ] ) > result
        then result := length( x[ i ] );

except
 exit
end;;
end;


function InitMpp( var x : tmpp; n, v : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to n-1 do
    for j := 0 to high( x[ i ] ) do
      x[ i, j ] := 0;

except
 exit
end;
result := true;
end;

function IsorderedMpp( x : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( x ) do
   if length( x[ i ] ) > 1 then
    for j := 0 to High( x[ i ] )-1 do
      if x[ i, j ] >= x[ i, j+1 ] then exit

except
 exit
end;
result := true;
end;

function MinOfOderedMpp( x : tmpp ): integer;
var i, j :integer;
begin
result := maxint;
try

  for i := 0 to high( x ) do
   if length( x[i ] ) > 0 then
    if x[ i, 0 ] < result then
      result := x[ i, 0 ];

except
 exit
end;
end;

function MppPlusK( var x : tmpp; k : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( x ) do
   if length( x[i ] ) > 0 then
    for j := 0 to High( x[ i ] ) do
      x[ i, j ] := x[ i, j ] + k;

except
 exit
end;
result := true;
end;

function MaxOfOderedMpp( x : tmpp ): integer;
var i, j :integer;
begin
result := -maxint;
try

  for i := 0 to high( x ) do
   if length( x[i ] ) > 0 then
    if x[ i, 0 ] > result then
      result := x[ i, 0 ];

except
 exit
end;
end;

function IsorderedMPsample : boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( mpsample )-1 do
   if length( mpsample[ i ] ) > 0 then
    if not xisorderedorEqual( mpsample[ i ] ) then
    begin
      j := j * 1;
      exit;
    end;

except
 exit
end;
result := true;
end;

function CopyMpp( const x : tmpp; var y : tmpp ): boolean;
var i, j : integer;
begin
result := false;
try

 setlength( y, length( x ) );
 for I := 0 to High( x ) do
 begin
   setlength( y[ i ], length( x[ i ] ));
   for j := 0 to High( x[ i ] ) do
     y[ i, j ] := x[ i, j ];
 end;

for I := 0 to High( x ) do
 begin

   for j := 0 to High( x[ i ] ) do
     if x[ i, j ] <> y[ i, j ]then exit;

 end;

except
 exit
end;
result := true;
end;


function IdentMpp( const x, y : tmpp ): boolean;
var i, j : integer;
begin
result := false;
try

if length( x ) <> length( y ) then exit;

for I := 0 to High( x ) do
 begin

   if length( x [i] ) <> length( y[ i ] ) then exit;

   for j := 0 to High( x[ i ] ) do
     if x[ i, j ] <> y[ i, j ]then exit;

 end;

except
 exit
end;
result := true;
end;


end.

