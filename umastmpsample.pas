unit umastmpsample;

interface

function checkMastMpsample: boolean;

implementation
uses urawdata, u7const, u7vars, u7fastarrays, uio24;

function checkMastMpsample: boolean;
var i, j, w :integer;
begin
result := false;
try

 for i := 1 to high( mastarr ) do
   begin

    if ( mastarr[ i, cn ] <> length( mpsample[ mastarr[ i, cbser ] ] )) or
    ( mastarr[ i, cn ] <> length( mpsample[ mastarr[ i, ceser ] ] )) then exit;

   end;

except
 exit
end;
result := true;
end;

function checkMastarr: boolean;
var i, j, w :integer;
begin
result := false;
try

 for i := 1 to nprim do
   begin

     if ( mastarr[ i, cbser ] <> i-1 ) or
        ( mastarr[ i, ceser ] <> i-1 )
      then exit;

   end;

except
 exit
end;
result := true;
end;

end.
