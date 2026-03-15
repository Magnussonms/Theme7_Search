unit utsringtools;

interface

uses classes;

function IsSingleLetterVVT( x : tstringlist ): boolean;

implementation
uses sysutils;

function IsSingleLetterVVT( x : tstringlist ): boolean;
var i : integer; s : string;
begin
result := false;
try

  if x.Count > 0 then
   for I := 0 to x.Count-1 do
   begin
     s := trimleft( x[i] );
     if length( s ) < length( x[i] ) then
      if length( s ) > 1 then exit;
   end;

except
 exit
end;
result := true;
end;


end.
