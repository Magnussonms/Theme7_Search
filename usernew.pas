unit usernew;

interface

uses utypes, types;

function UnselectTimeInternals : integer;

function UnselectSegmentCrossingPats : integer;

function IdentDouble( dseries : Tdyndouble_Series ) : boolean;

//Function IdentSer( idser : integer; a : tintegerdynarray ) : boolean;

Function ProcentIdentDoubleSeries( DoubleSer : Tdyndouble_Series; factor : longint ) : boolean;

function CheckDouble( dseries : Tdyndouble_Series ) : boolean;

function TimeInternal( a, b : integer ) : boolean;

function TimeHooked(   a, b : integer ) : boolean;

function TimeHookedDouble( a : integer; doubleser : TdynIntPairs ): integer;

implementation
uses urawdata, uobspertools, dialogs, ubpfunctions, umpmtfunctions, ucitools,
utruth, uvariables, usegments, udatamodule, uvarioustools, udynlists;

Function ProcentIdentDoubleSeries( DoubleSer : Tdyndouble_Series; factor : longint ) : boolean;
var i, m1, m2 : integer;
begin
result := false;
try
if nprim >= nnodes then exit;

for i := nprim+1 to nnodes do
begin

  m1 := DoubleProidentser( bp[ i ]^.b_ser, DoubleSer, 0 );
  m2 := DoubleProidentser( bp[ i ]^.e_ser, DoubleSer, 1 );

  if m1 = -1 then exit;
  if m2 = -1 then exit;

  if ( m1 > factor ) and ( m2 > factor ) then
  begin
   result := true;
   exit;
  end;

 end;
except
  exit
end;
end;

function CheckDouble( dseries : Tdyndouble_Series ) : boolean;
var i, j : integer;
begin
result := false;
try

 for i := 0 to high( dseries[ 0 ] ) do
  if dseries[ 0, i ] > dseries[ 1, i ] then
  begin
   showmessage('CheckDouble error 1:' + 'dseries^[ 1, i ] > dseries^[ 2,i ]');
   exit;
  end;

 if length( dseries[ 0 ] ) > 1 then
 for i := 0 to high( dseries[ 0 ] ) -1 do
  for j := 0 to 1 do
   if dseries[ j, i ] > dseries[ j, i+1 ] then
   begin
    showmessage('CheckDouble error 2:' + 'dseries^[ j, i ] > dseries^[ j, i+1 ]');
    exit;
   end;

 if not CheckDoubleWithinPeriods( dseries ) then exit;

except
  showmessage('CheckDouble: exception');
  exit;
end;
 result := true;

end;

(*
  Function IdentSer( idser : integer; a : tintegerdynarray ) : boolean;
  var i : longint;
  begin
  result := false;
  try

   if length( a ) <> mp[ idser+1 ] - mp[ idser ] then
    exit;

   for i := 0 to high( a ) do
    if a[ i ] <> xtimes[ mp[ idser ] + i ] then
     exit;

  except
   showmessage('IdentSer: exception');
   exit
  end;
  result := true;
  end;

*)

Function IdentDouble( dseries : Tdyndouble_Series ) : boolean;
var i : longint;
begin
result := false;
try

 for i := 0 to high( dseries[ 0 ] ) do
  if Dseries[ 0, i ] <> Dseries[ 1, i ] then exit;

except
 showmessage('IdentDouble: exception');
 exit
end;
result := true;
end;

function TimeInternal( a, b : integer ): boolean;
var i, j, k : integer; inside : boolean;
begin
result := false;
if a = b then exit;
k := 1;
//with vtsp do
 with bp[ a ]^ do
 for i := 1 to n do
 begin
  inside := false;
  for j := k to nofnode( b ) do
  begin
   if ( sert( b_ser, i ) >= sert( bp[ b ]^.b_ser, j ) ) and
      ( sert( e_ser, i ) <= sert( bp[ b ]^.e_ser, j ) ) then
      begin
       inside := true;
       k := j;
      end;
  end;
  if not inside then
  begin
   result := false;
   exit;
  end;
 end;
 result := true;
end;

function TimeHooked( a, b : integer ): boolean;
var i, j, k : integer; inside : boolean;
begin
result := false;
if a = b then exit;
k := 1;
//with vtsp do
 with bp[ a ]^ do
 for i := 1 to n do
 begin
  inside := false;
  for j := k to nofnode( b ) do
  begin
   if ( sert( b_ser, i ) >= sert( bp[ b ]^.b_ser, j ) ) and
      ( sert( b_ser, i ) <= sert( bp[ b ]^.e_ser, j ) ) and   
      ( sert( e_ser, i )  > sert( bp[ b ]^.e_ser, j ) ) then
      begin
       inside := true;
       k := j;
      end;
  end;
  if not inside then
  begin
   result := false;
   exit;
  end;
 end;
 result := true;
end;

function TimeHookedDouble( a : integer; doubleser : TdynIntPairs ): integer;
var i, j, k, nn : integer; hooked : boolean;
begin
result := 0;
if not assigned( doubleser ) then exit;
if length( doubleser ) < 1 then exit;
nn := 0;
k := 0;
//with vtsp do
 with bp[ a ]^ do
 for i := 1 to n do
 begin
  hooked := false;
  if k <= high( doubleser ) then
   for j := k to high( doubleser ) do
   begin
    if ( sert( b_ser, i ) >= doubleser[ j, 1 ] ) and
       ( sert( b_ser, i ) <= doubleser[ j, 2 ] ) and
       ( sert( e_ser, i )  > doubleser[ j, 2 ] ) then
       begin
        hooked := true;
        k := j;
       end;
   end;
  if hooked then inc( nn );   
 end;
 result := nn;
end;


function UnselectTimeInternals : integer;
var i, j, n : integer;
begin
result := 0;
n := 0;
//with vtsp do
 for i := nprim+1 to nnodes do
  if IsSelected( i ) then
   for j := nprim+1 to nnodes do
    if IsSelected( j ) then
     if TimeInternal( i, j ) then
     begin
      unselect( i );
      inc( n );
     end;
result := n;     
end;

function UnselectSegmentCrossingPats : integer;
var i, j, n : integer;
begin
result := 0;
n := 0;
if ( not dm.basetable.active ) or ( dm.basetable.isempty ) then exit;
if not SegmentsFileToDescriptarr( dm.basetable.fieldbyname('DATANAME').asstring ) then exit;
if not Segments2Doubleser then exit;
//with vtsp do
 for i := nprim+1 to nnodes do
  if IsSelected( i ) then
     if TimeHookedDouble( i, doubleser ) > 0 then
     begin
      unselect( i );
      inc( n );
     end;
result := n;     
end;

end.
