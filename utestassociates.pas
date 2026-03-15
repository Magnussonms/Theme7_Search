unit utestassociates;
// independent

interface

uses utypes, types, udyntools, uobspertools;

const

// For table A:

  ipre     = 0;
  ib       = 1;
  ie       = 2;
  ipost    = 3;
  inpre    = 4;
  ininner = 5;
  inpost   = 6;
  izonedur = 7;
  intot    = 8;
  ixn      = 9;

var

 A : tatable;

implementation
uses uvariables,  uintervals, udynlists,
math, dialogs, utest2011, sysutils, udynsort, udynstats, udynsertools;

function RemoveDoubles( var x : tintegerdynarray ): boolean;
var i, k :integer;
begin
result := false;
try
  k := 1;
  for i := 1 to high( x ) do
  if x[ i ] <> x[ i -1 ] then
  begin
    x[ k ] := x[ i ];
    inc( k );
  end;
  setlength( x, k );
except
 exit
end;
result := true;
end;

function CountdifferentValues( var x : tintegerdynarray ): integer;
var i, count :integer; y : tintegerdynarray;
begin
result := 0;
try

  if length( x ) <= 0 then exit;
  count := 1;
  for i := 0 to high( x ) do
   if InIntegerDynList( y, x[ i ] ) = -1 then
    addint( y, x[ i ] );

except
 exit
end;
finalize( y );
result := length( y );
end;


end.


