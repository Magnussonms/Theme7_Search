unit uvvtimportexport;

interface

function ImportCategories : boolean;

//function  ExportCategories( filename : string ) : boolean;

implementation
uses idglobal, utabletools, ufasta, classes, ucnf, uvvttools,  ubase,
utabletoolsmixed, sysutils, dialogs, udatamodule,
utypes,
uvvtopening, uvvt2table;

function ImportCategories : boolean;
var ext, s, s2: string;
begin
result := false;
try

(* if not ReadVVTvvt2dat then
 begin
  showmessage('Error reading file');
  exit;
 end;
 *)

{  if not IsCompatibleRdtAndVvt then
  begin
   if not MyDeleteTable( dm.RDT, projectpath, 'rdt' ) then exit;
   ClearBase;
  end;

  if dm.VVT.Active then
    if not tableexists( dm.RDT, projectpath, 'rdt' )
      then CreateRDT;}

except
 exit;
end;
result := true;
end;

end.
