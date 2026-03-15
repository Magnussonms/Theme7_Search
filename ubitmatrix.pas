unit ubitmatrix;

interface

uses utypes;

implementation
uses umultiplexing;

(*
function SetBit( w : t; x, y : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  Value2Arr( [ x, y div 8 {+1?} ], q );

  q[ y mod 8 ] := 1;

  Arr2Value( q, w[ x, y div 8 ] );

except
 exit
end;
result := true;
end;
*)

end.
