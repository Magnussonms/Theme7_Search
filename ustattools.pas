unit ustattools;

interface
uses utypes, types;

type

Tarr = array of array of double;

Function ArrayBinStats( var arr : Tarr; equalprob : boolean ) : boolean;

function PercentOf( procent, value : double ): integer;

function Intarr2doublearr( x : tintegerdynarray ): tdoubledynarray;

var

 arr : Tarr;

implementation
uses math, udistandtest {ubintest2011};

function Intarr2doublearr( x : tintegerdynarray ): tdoubledynarray;
var i : integer;
begin
try

 setlength( result, length( x ));

 for i := 0 to high( x ) do
   result[ i ] := double( x[ i ] );

except
 exit
end;
end;

function PercentOf( procent, value : double ): integer;
begin
result := -1;
try
  result := round( ( procent / 100. ) * value );
except
 exit
end;
end;

Function ArrayBinStats( var arr : Tarr; equalprob : boolean ) : boolean;
{
 arr[0] cells hold the number of occurrences observed for each outcome  // the input
 calculated (output):
 arr[1] holds the a priori probabilty for each outcome
 arr[2] holds the expected number assuming equal probabilty for each case
 arr[3] holds the binomial test p for the observed value or a higher one

 NB: if equalprob = true then all cases are assumed to have equal probablity and
     no not therefore need to be stored in the array before running the routine.
}
var i, k : integer; tot : double;
begin
 result := false;
 if not assigned( arr ) then exit;
 if length( arr ) < 2 then exit;
 tot := sum( arr[0] );
 k := length( arr[0] );
 for i := 0 to high( arr ) do
 begin
  if equalprob then arr[ 1, i ] := tot / k;
  arr[ 2, i ] := tot * arr[ 1, i ];
  arr[ 3, i ] := GeneralTestESBPCSDaniel( round(tot), round(arr[ 0, i ]), arr[ 1, i ]);
 end;
 result := true;
end;

end.
