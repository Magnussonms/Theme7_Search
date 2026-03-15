unit unodeser2010;

interface

uses utypes, types;

 function FinalizeSND( x : T2sideDir ): boolean;

 function InitSerNodeDir( var x : T2sideDir; nn : integer ): boolean;

 function ToSerNodeDir2010( var w : T2sideDir; xx : tintpair; idnode : integer ): boolean;

 function HaveIdentBEsers( ida, idb : integer ): boolean;

 function AddTo2SideDir( var x : T2sideDir; side, a, b : integer ): boolean;

// function GetSNDpair( var nn : integer ): boolean;

implementation
uses math, udynlists, udcommon, uvariables, ubpfunctions, udyntools;

function HaveIdentBEsers( ida, idb : integer ): boolean;
var i, j :integer;
begin
try

 with bp[ ida ]^ do
   result := ( bp[ idb ]^.b_ser = b_ser ) and
             ( bp[ idb ]^.e_ser = e_ser );

except
 exit
end;
end;

function AddOrReplaceIfLonger( ida : integer; z : tintegerdynarray ): boolean;
var i :integer; replaced : boolean;
begin
result := false;
try

 replaced := false;
 if not inlist( z, ida ) then
 begin
   for i := 0 to high( z ) do
    with bp[ ida ]^ do
     if ( bp[ z[ i ] ]^.b_ser = b_ser ) and ( bp[ z[i] ]^.e_ser = e_ser ) then
     if len > bp[ z[i] ]^.len then
     begin
      z[ i ] := ida;
      replaced := true;
      break;
     end;
   if not replaced then addint( z, ida );
 end;

except
 exit
end;
result := true;
end;

function AddTo2SideDir( var x : T2sideDir; side, a, b : integer ): boolean;
begin
result := false;
try

 if not inrange( side, 0, 1 )
  then exit;

 if a > high( x[ side ] ) then
  setlength( x[ side ], a+1 );

 if not addintifnew( x[ side, a ], b )
  then exit;

except
 exit
end;
result := true;
end;

function InitSerNodeDir( var x : T2sideDir; nn : integer ): boolean;
var i :integer;
begin
result := false;
try

 if not FinalizeSND( x ) then exit;

 for i := 1 to nn do
   begin

      if not AddTo2SideDir( x, 0, bp[ i ]^.b_ser, i ) then exit;

      if not AddTo2SideDir( x, 1, bp[ i ]^.e_ser, i ) then exit;

   end;

except
 exit
end;
result := true;
end;

function GetSNDpair( var nn : integer ): boolean;
var i, k :integer; c : tintegerdynarray;
begin
result := false;
try

 inc( nGetSNDpair );

 k := min( high( snd[ 0 ] ), high( snd[ 1 ] ));
 if k > 0 then  
 for i := 0 to k do
   begin
     if not GetABsection( snd[ 0, i ], snd[ 1, i ], c ) then exit;
     if length( c ) > 1 then
     begin
       if length( c ) > 1 then
       begin
        nn := length( c );
        result := true;
        exit;
       end;
     end;
   end;
except
 exit
end;
result := true;
end;


function FinalizeSND( x : T2sideDir ): boolean;
var i, j :integer;
begin
result := false;
try

 for i := 0 to 1 do
 begin
  for j  := 0 to High( x[ i ] ) do
   finalize( x[ i, j ] );

  finalize( i );
 end;

except
 exit
end;
result := true;
end;

function ToSerNodeDir2010( var w : T2sideDir; xx : tintpair; idnode : integer ): boolean;
var i, j, nwn :integer;
begin
result := false;
try

 for i := 0 to 1 do
   if not AddTo2SideDir( w, i, xx[ i+1 ], idnode ) then exit;

//if not GetNodesWithSameSeariesPair( nwn ) then exit;

except
 exit
end;
result := true;
end;

end.
