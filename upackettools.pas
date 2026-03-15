unit upackettools;

interface

uses types;

function SubSerInPacket( Qid, idser, dpre, dpost : integer; var subser : tintegerdynarray ): boolean;

implementation
uses urawdata, ubpfunctions, umpmtfunctions, utruth, uvariables, math, udynlists;



function SubSerInPacket( Qid, idser, dpre, dpost : integer; var subser : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( subser );
//  with vtsp do
  for i := 1 to NofSer( idser ) do
    for j := 1 to nofnode(Qid ) do
      if inrange( sert( idser, i ), sert( bp[ qid ]^.b_ser, j ) - dpre, sert( bp[ qid ]^.e_ser, j ) + dpost )then
      begin
       addint( subser, sert( idser, i ));
       break;
      end;

except
 exit
end;
result := true;
end;

end.
