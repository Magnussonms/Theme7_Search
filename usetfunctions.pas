unit usetfunctions;
// INdependent

interface

uses utypes, types;

Procedure Union(asec : tintegerdynarray;
                bsec : tintegerdynarray;
                var csec : tintegerdynarray );

Procedure Section( asec : tintegerdynarray;
                bsec : tintegerdynarray;
                var csec : tintegerdynarray );

Function SectionEmpty( asec, bsec : tintegerdynarray ) : boolean;

implementation
uses udmictoo, udinbuf, udyntools, udynlists;

Procedure Union(asec : tintegerdynarray;
                bsec : tintegerdynarray;
                var csec : tintegerdynarray  );
var i : longint;
begin

  CopyIntegerDynArr( bsec, csec );

  finalize( csec );

  for i := 0 to high( asec ) do
  if not inlist( csec, asec[i] ) then
   if not addint( csec, asec[ i ] ) then exit;

end;

Procedure Section( asec : tintegerdynarray;
                bsec : tintegerdynarray;
                var csec : tintegerdynarray );
var i : integer; x : tintegerdynarray;
begin

 CopyIntegerDynArr( asec, x );
 finalize( csec );

 for i := 0 to high( x ) do
  if inlist( bsec, x[ i ] ) then
   addint( csec, asec[ i ] );

 finalize( x );

end;

Function SectionEmpty( asec, bsec : tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;

 for i := 0 to high( bsec ) do
  if inlist( asec, bsec[ i ] ) then exit;

result := true;
end;


end.
