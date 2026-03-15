unit usetoperations;
// independent

interface

uses types, utypes;

function AddDiffToB( a : tintegerdynarray; var b : tintegerdynarray ): integer;

function InAnotInB( a, b : tintegerdynarray; var c : tintegerdynarray ): integer;

implementation
uses udynlists;

function Isinset( v : integer; s : tintegerdynarray ): boolean;
var i : integer;
begin
result := true;

 for i := 0 to High( s ) do
  if v = s[ i ] then exit;

result := false;
end;

function AddDiffToB( a : tintegerdynarray; var b : tintegerdynarray): integer;
var i : integer;
begin

result := 0;

 for i := 0 to high( a ) do
   if ( not isinset( a[i], b ) )
    then addint( b, a[i] );

result := length( b );

end;

function InAnotInB( a, b : tintegerdynarray; var c : tintegerdynarray ): integer;
var i : integer;
begin

 finalize( c );
 
 for i := 0 to high( a ) do
  if not isinset( a[ i ], b ) then
   addint( c, a[i] );

   result := length( c );

end;




end.
