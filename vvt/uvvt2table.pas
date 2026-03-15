unit uvvt2table;

interface

uses utypes;

implementation
uses uvariables, dialogs, udatamodule, sysutils, classes, udstring, db,
  uvvtopening, uquickedit, controls, ufvvtwarningmessage, forms;

var
  doubleocccheck, vvtvarlist: tstringlist;

function VVTlist2Varlist: boolean;
var
  i: integer;
begin
  result := false;
  try
    vvtvarlist.clear;
    if vvtlist.count > 0 then
      for i := 0 to vvtlist.count - 1 do
        if vvtlist[i][1] <> ' ' then
          vvtvarlist.Add(vvtlist[i]);
  except
    exit
  end;
  result := true;
end;

function GetListMaxWidth(list: tstrings): integer;
var
  i, maxw: integer;
  s: string;
begin
  result := 0;
  maxw := 0;
  if list.count > 0 then
    for i := 0 to list.count - 1 do
    begin
      s := trim(list[i]);
      if length(s) > maxw then
        maxw := length(s);
    end;
  result := maxw;
end;

initialization
  doubleocccheck := tstringlist.Create;
  vvtvarlist := Tstringlist.Create;

finalization
  freeandnil(doubleocccheck);
  freeandnil(vvtvarlist);

end.
