unit ureduceredundancy;

interface

uses types, utypes, uvariables;

implementation
uses unodser, udynlists;

function reduceredun2010( ): boolean;
var i, j,k :integer; //positions : tintegerdynarray;
begin
result := false;
try

   for i := 0 to high( freqserdir ) do
    if length( freqserdir[ i ] ) > 0 then
     for j := 0 to high( freqserdir[ i ] )- 1 do
      if length( freqserdir[ i ] ) > 0 then
       for k := j + 1 to high( freqserdir[ i ] ) do
       begin
       // if not ListPositionsInList( snd[ freqserdir[ i, k ] ], snd[ freqserdir[ i, k ], positions ) then exit;
       end;


 //  snd[ 0 ];

except
 exit
end;
result := true;
end;



end.
