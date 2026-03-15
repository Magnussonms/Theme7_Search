unit usertools;
// independent

interface

uses utypes, types;

function GetSeries( i : integer ) : Tintegerdynarray;

function GetDoubleSerofEtname( etname : string; var dser : Tdyndouble_series ): boolean;

function GetIDdoubleSer( id : integer; var dser : Tdyndouble_series ): boolean;

function SumDoubleSeries( x : tdyndouble_series ) : integer;

function SairPair2Durser( a, b : tintegerdynarray; var ds : tdyndouble_series  ): boolean;

function doubledyntable2double_ser( x : tdoublempp; var y : tdyndouble_series ): boolean;

function DurserFixEnds( x : tdyndouble_series ): boolean;

function CopyInt2DoubleArr( a : tintegerdynarray; var b : tdoubledynarray  ): boolean;
function CopyDouble2IntArr( a : tdoubledynarray;  var b : tintegerdynarray ): boolean;

Function SetSampleSubSetOfSer( sampleno : integer; Ser : TIntegerDynArray; var subser : tintegerdynarray ) : boolean;

Function SerId2DynIntarr( idser : integer; var Ser : TIntegerDynArray ) : boolean;
Function SerId2DynDoubleArr( idser : integer; var Ser : TDoubleDynArray ) : boolean;

function GetPointsInInterval( idser : integer; t1, t2 : integer; var SubSer : TIntegerDynArray ): boolean;

function NpointsInInterval( idser, t1, t2 : integer ): integer;
function NpointsOutsideInterval( idser, t1, t2 : integer ): integer;

function Npointsinintervalseries( serid : integer; x : tdyndouble_series ): integer;

function NintervalsInintervals( y, x : tdyndouble_series ): integer;

function SelectSignInIntervalSeries( x : Tdyndouble_Series; crit : extended ): boolean;

function SerOnlyInInterval( idser, t1, t2 : integer ): boolean;
function SerNeverInInterval( idser, t1, t2 : integer ): boolean;

function PatSersOnlyInInterval( idpat, t1, t2 : integer ) : boolean;
function PatSersNeverInInterval( idpat, t1, t2 : integer ) : boolean;
function PatSersBothInsideandOutsideInterval( idpat, t1, t2 : integer ) : boolean;

function DoubleSeriesOfId( id : integer ) : Tdyndouble_Series;
function DoubleSeries2Dyn( id : integer; var dser : Tdyndouble_Series ) : boolean;
function SampleDoubleSeries2Dyn( id, sampleno : integer; var dser : Tdyndouble_Series ) : boolean;

function DoubleSeriesOfId22( id : integer; var x: Tdyndouble_Series ) : boolean;

implementation
uses uintervals, ubintest2011, sysutils, umpmtfunctions, ubpfunctions, uobspertools, uvarioustools,
urawdata, uddura, uvariables, umathlog, math, udynlists, dialogs, ueventtools;

function doubledyntable2double_ser( x : tdoublempp; var y : tdyndouble_series ): boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to 1 do
     if not CopyDouble2IntArr( x[ i ], y [i ] ) then exit;

except
 exit
end;
result := true;
end;

function checkdoubleser( x : tdyndouble_series ): boolean;
var i :integer;
begin
result := false;
try

   for i := 0 to High( x[ 0 ] ) -1 do
   begin
     if x[ 0, i ] > x[ 0, i + 1 ] then exit;
     if x[ 1, i ] > x[ 1, i + 1 ] then exit;

     if x[ 1, i ] > x[ 0, i + 1 ] then exit;

     if x[ 0, i ] < 0 then exit;
     if x[ 1, i ] < 0 then exit;

   end;

except
 exit
end;
result := true;
end;

function DurserFixEnds( x : tdyndouble_series ): boolean;
begin
result := false;
try

   if x[ 0, 0 ] = -1 then
    x[ 0, 0 ] := getperiodstart( inpernum( x [ 1, 0 ] ));
   if x[ 1, high( x[ 1 ] ) ] = -1 then
    x[ 1, high( x[ 1 ] ) ] := getperiodend( inpernum( x [ 1, 0 ] ));
except
 exit
end;
result := true;
end;

function SairPair2Durser( a, b : tintegerdynarray; var ds : tdyndouble_series  ): boolean;
var L : tintegerdynarray; dab : tdoublempp;
begin
result := false;
try

     if not GetABDurIntervals( A, B, L, dAB ) then exit;
     if not doubledyntable2double_ser( dab, ds ) then exit;
     if not checkdoubleser( ds ) then
       if not DurserFixEnds( ds ) then exit;
     if not checkdoubleser( ds ) then
     begin
      showmessage('Error in state duration intervals double series.');
      exit;
     end;
except
 exit
end;
result := true;
end;



function GetDoubleSerofEtname( etname : string; var dser : Tdyndouble_series ): boolean;
var id1, id2 :integer; a, b : tintegerdynarray;
begin
result := false;
try

   finalize( dser );

   if not EventTypeStateName2ids( etname, id1, id2 ) then exit;

   if not SerId2DynIntarr( bp[ id1 ]^.b_ser, a ) then exit;

   if not SerId2DynIntarr( bp[ id2 ]^.b_ser, b ) then exit;


   if not SairPair2Durser( a, b, dser ) then exit;


except
 exit
end;
result := true;
end;

function GetIDdoubleSer( id : integer; var dser : Tdyndouble_series ): boolean;
begin
result := false;
try

 finalize( dser );

 if id <= nprim then
 begin
  if not GetDoubleSerofEtname( eventtypelist[ id-1 ], dser ) then exit
 end
 else
 begin
   dser := DoubleSeriesOfId( id )
 end;

except
 exit
end;
result := true;
end;


function SumDoubleSeries( x : tdyndouble_series ) : integer;
var i : integer;
begin
  result := 0;
  for I := 0 to High( x[ 0 ] ) do
    inc( result, x[ 1, i ] - x[ 0, i ] +1 );
end;


function nintervalsinintervals( y, x : tdyndouble_series ): integer;
var i, j :integer;
begin
result := 0;
try

 if ( length( y[0] ) > 0 ) and ( length( x[0] ) > 0 ) then
  for I := 0 to high( y [0] ) do
    for j := 0 to high( x[0] ) do
     if IntervalAinIntervalB( y[ 0, i ], y[ 1, i ], x[ 0, j ], x[ 1, j ])
      then inc( result );

except
 exit
end;
end;

function npointsinintervalseries( serid : integer; x : tdyndouble_series ): integer;
var i, j :integer;
begin
result := 0;
try

  for I := 0 to high( x [0] ) do
    for j := 1 to nofser( serid ) do
     if inrange( sert( serid, j ), x[ 0, i ], x[ 1, i ] )
      then inc( result );

except
 exit
end;
end;


function SelectSignInIntervalSeries( x : Tdyndouble_Series; crit : extended ): boolean;
var i, k :integer; pofocc : extended;
begin
result := false;
try

  For i := nprim+1 to nnodes do
  begin

    x := DoubleSeriesOfId( i );

    K :=  NpointsInintervalSeries( bp[i]^.b_ser, x );

    pofocc := PatPercentDuration( i ) / 100.;

  //  bp[i]^.selected�:= GeneralTestESBPCSDaniel( bp[i]^.n, k, pofocc ) <= crit;

  End;

except
 exit
end;
result := true;
end;



function CopyInt2DoubleArr( a : tintegerdynarray; var b : tdoubledynarray  ): boolean;
var i :integer;
begin
result := false;
try

   finalize( b );
   if length( a ) > 0 then
    for I := 0 to High( a ) do
     if not adddouble( b, a[ i ] ) then exit;

except
 exit
end;
result := true;
end;

function CopyDouble2IntArr( a : tdoubledynarray;  var b : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

   if length( a ) <= 0 then exit;

   setlength( b, length( a ));

   for I := 0 to High( a ) do
     b[i] := round( a[i] );

except
 exit
end;
result := true;
end;


function DoubleSeries2Dyn( id : integer; var dser : Tdyndouble_Series ) : boolean;
var i : integer;
begin
result := false;
try
if length( bp ) = 0 then exit;

 if nofnode( id ) < 1 then exit;

 finalize( dser[ 0 ] );
 finalize( dser[ 1 ] );

 setlength( dser[0], bp[ id ]^.n );
 setlength( dser[1], bp[ id ]^.n );

 for i := 0 to nofnode( id )-1 do
  with bp[ id ]^ do
  begin
    dser[ 0, i ] := sert( b_ser, i+1 );
    dser[ 1, i ] := sert( e_ser, i+1 );
  end;

except
 exit
end;
result := true;
end;

function DoubleSeriesOfId( id : integer ) : Tdyndouble_Series;
var i : integer;
begin
finalize( result[0] );
finalize( result[1] );
try
if length( bp ) = 0 then exit;

 if nofnode( id ) < 1 then exit;

 for i := 0 to nofnode( id )-1 do
  with bp[ id ]^ do
  begin
   addint( result[ 0 ], sert( b_ser, i+1 ));
   addint( result[ 1 ], sert( e_ser, i+1 ));
  end;

except
 exit
end;
end;

function DoubleSeriesOfId22( id : integer; var x: Tdyndouble_Series ) : boolean;
var i : integer;
begin
result := false;

x[ 0, 0 ] := 0;
x[ 1, 0 ] := 0;

try
if length( bp ) = 0 then exit;

 if nofnode( id ) < 1 then exit;

 for i := 1 to nofnode( id ) do
  with bp[ id ]^ do
  begin
   x[ 0, i ] := sert( b_ser, i );
   x[ 1, i ] := sert( e_ser, i );
  end;

x[ 0, 0 ] := nofnode( id );
x[ 1, 0 ] := nofnode( id );

except
 exit
end;
result := true;
end;

function SampleDoubleSeries2Dyn( id, sampleno : integer; var dser : Tdyndouble_Series ) : boolean;
var i : integer;
begin
result := false;
try
if length( bp ) = 0 then exit;

 if nofnode( id ) < 1 then exit;

 finalize( dser );

 for i := 1 to nofnode( id ) do
  with bp[ id ]^ do
  begin
    if inpernum( sert( b_ser, i )) = sampleno then
    begin
     addint( dser[ 0 ], sert( b_ser, i ));
     addint( dser[ 1 ], sert( e_ser, i ));
    end;
  end;

except
 exit
end;
result := true;
end;

function GetPointsInInterval( idser : integer; t1, t2 : integer; var SubSer : TIntegerDynArray ): boolean;
var i :integer;
begin
result := false;
try

 finalize( SubSer );

   if ( idser < 0 ) or ( idser > getnseries ) then exit;

   if n_of_ser( idser ) < 1 then exit;

   for i := 0 to n_of_ser( idser )-1 do
    if inrange( serT( idser, i+1 ), t1, t2 )
     then addint( SubSer, serT( idser, i+1 ));


except
 exit
end;
result := true;
end;

function PatSersOnlyInInterval( idpat, t1, t2 : integer ) : boolean;
begin

  result := SerOnlyInInterval( bp[idpat]^.b_ser, t1, t2 ) and
            SerOnlyInInterval( bp[idpat]^.e_ser, t1, t2 );
end;

function PatSersNeverInInterval( idpat, t1, t2 : integer ) : boolean;
begin
  result := SerNeverInInterval( bp[idpat]^.b_ser, t1, t2 ) and
            SerNeverInInterval( bp[idpat]^.e_ser, t1, t2 );
end;

function PatSersBothInsideandOutsideInterval( idpat, t1, t2 : integer ) : boolean;
begin
  result := ( NpointsInInterval( bp[idpat]^.b_ser, t1, t2 ) > 0)
        and ( NpointsoutsideInterval( bp[idpat]^.e_ser, t1, t2 ) > 0);
end;

function NpointsInInterval( idser, t1, t2 : integer ): integer;
var i, n : integer;
begin
result := 0;

n := 0;
 for i := 1 to nofser( idser ) do
  if inrange( sert( idser, i ), t1, t2 ) then inc( n );

result := n;
end;

function NpointsOutsideInterval( idser, t1, t2 : integer ): integer;
var i, n : integer;
begin
result := 0;

n := 0;

 for i := 1 to nofser( idser ) do
  if not inrange( sert( idser, i ), t1, t2 ) then inc( n );

result := n;
end;

function SerOnlyInInterval( idser, t1, t2 : integer ): boolean;
begin
 result := nofser( idser ) = NpointsInInterval( idser, t1, t2 );
end;

function SerNeverInInterval( idser, t1, t2 : integer ): boolean;
begin
 result := NpointsInInterval( idser, t1, t2 ) = 0;
end;

function GetSeries( i : integer ) : Tintegerdynarray;
begin

  SerId2DynIntarr( i, result );

end;

Function SerId2DynIntarr( idser : integer; var Ser : TIntegerDynArray ) : boolean;
var i : integer;
begin
result := false;
try

   finalize( ser );

   if ( idser < 0 ) or ( idser > getnseries ) then
   begin

    showmessage('SerId2DynIntarr: ( idser < 0 ) or ( idser > getnseries ). Idser='
      + inttostr( idser ) + '   nseries=' + inttostr( getnseries ) );
    exit;

   end;

   if n_of_ser( idser ) < 1 then
   begin
    result := true;
    exit;
   end;

   if n_of_ser( idser ) > 0 then
    for i := 1 to n_of_ser( idser ) do
     if not addint( ser, serT( idser, i ) ) then exit;

  {setlength( Ser, n_of_ser( idser ));

   for i := 0 to n_of_ser( idser )-1 do
   begin
     Ser[ i ] := serT( idser, i+1 );
   end;}

except
  exit
end;
result := true;
end;

Function SerId2DynDoubleArr( idser : integer; var Ser : TDoubleDynArray ) : boolean;
var i : integer;
begin
result := false;
try

   finalize( ser );

   if ( idser < 0 ) or ( idser > getnseries ) then
   begin
    showmessage('SerId2DynIntarr: ( idser < 0 ) or ( idser > getnseries ). Idser='
      + inttostr( idser ) + '   nseries=' + inttostr( getnseries ) );
    exit;
   end;

   if n_of_ser( idser ) < 1 then
   begin
    result := true;
    exit;
   end;

   if n_of_ser( idser ) > 0 then
    for i := 1 to n_of_ser( idser ) do
     if not adddouble( ser, serT( idser, i ) ) then exit;

except
  exit
end;
result := true;
end;


Function SetSampleSubSetOfSer( sampleno : integer; Ser : TIntegerDynArray; var subser : tintegerdynarray ) : boolean;
var i : integer;
begin
 result := false;

 finalize( subser );

 if length( ser ) < 1 then exit;

   for i := 0 to high( Ser ) do
     if inpernum( ser[ i ] ) = sampleno then
      addint( subser, ser[ i ] );

 result := true;
end;


end.
