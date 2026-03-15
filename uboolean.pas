unit uboolean;

interface

uses types;

function IndentBool(a, b : tbooleandynarray ): boolean;

implementation

function IndentBool(a, b : tbooleandynarray ): boolean;
var i : integer;
begin
result := false;
try

  if length( a ) < 1 then exit;   

  if length( a ) <> length( b ) then exit;

  for i := 0 to high( a ) do
    if a[ i ] <> b[ i ] then exit;
    
except
 exit
end;
result := true;
end;


end.
