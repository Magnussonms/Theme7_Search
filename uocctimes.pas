unit uocctimes;

interface

uses types, utypes, uvariables, udynlists;

function GetAllOccTimes : boolean;

var

 occtimes : tintegerdynarray;
 nodeocctimestable : tmpp;

implementation
uses urawdata, ubpfunctions, umpmtfunctions, udyncounters;

function GetAllOccTimes : boolean;
begin
(*
  try

    finalize( occtimes );
    for i := 0 to high( xtimes ) do
    begin
     if not addintifnew( occtimes, xtimes[ i ] ) then exit;
    end;

  except
   exit
  end;
*)
result := true;
end;

function UpOcctNodeTable : boolean;
// Creates a 3D structure: ( occtime, length, freq )
// Allows easy visualization using 3D charts in TeeChart
var i, j :integer;
begin
result := false;
try

  if not GetAllOccTimes then exit;

  finalize( nodeocctimestable );

  setlength( nodeocctimestable, length( occtimes ));

  for i := 1 to High( bp ) do
   with bp[ i ]^ do
    for j := 1 to n do
     if not IncIntegerDynMatrix( nodeocctimestable, IndexInList( occtimes, SerT( b_ser, j )), len, 1 ) then exit;

except
 exit
end;
result := true;
end;

end.
