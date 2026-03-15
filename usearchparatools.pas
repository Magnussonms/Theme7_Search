unit usearchparatools;
//independent

interface

uses utypes;

function SearchParametersToFile( filnam : string ) : boolean;
function SearchParametersToTEXT( var tx : text ) : boolean;

function SearchParamToVariantArr( filnam : string; var varr : tvarr ) : boolean;

implementation
uses udatamodule, dialogs, uvarianttools, uvariables, Data.DB;

function DataSetFieldRangeToText(table: TDataSet; i1, i2: integer; var tx: text): boolean;
var
  i: integer;
begin
  Result := false;
  try
    if (table = nil) or (not table.Active) then
      Exit;
    if (i1 < 0) or (i2 < i1) or (i2 >= table.FieldCount) then
      Exit;

    for i := i1 to i2 do
    begin
      if i > i1 then
        write(tx, #9);
      write(tx, table.Fields[i].AsString);
    end;
    writeln(tx);
  except
    Exit;
  end;
  Result := true;
end;

function DataSetFieldRangeToFile(table: TDataSet; i1, i2: integer; filnam: string): boolean;
var
  tx: text;
begin
  Result := false;
  try
    AssignFile(tx, filnam);
    Rewrite(tx);
    try
      if not DataSetFieldRangeToText(table, i1, i2, tx) then
        Exit;
    finally
      CloseFile(tx);
    end;
  except
    Exit;
  end;
  Result := true;
end;

function SearchParametersToFile( filnam : string ) : boolean;
var i1, i2 : integer;
begin
result := false;
try

 i1 := basetablefieldnames.indexof('MinOccs');
 i2 := basetablefieldnames.indexof('randomtype');

 if not DataSetFieldRangeToFile( dm.BaseTable, i1, i2, filnam )
  then showmessage('FieldRangeToFile failed');

except
 showmessage('SearchParaMetersToFile: exception error');
 exit;
end;
result := true;
end;

function SearchParametersToTEXT( var tx : text ) : boolean;
var i1, i2 : integer;
begin
result := false;
try

 i1 := basetablefieldnames.indexof('MinOccs');
 i2 := basetablefieldnames.indexof('randomtype');

 if not DataSetFieldRangeToText( dm.BaseTable, i1, i2, tx )
  then showmessage('FieldRangeToFile failed');

except
 showmessage('SearchParaMetersToFile: exception error');
 exit;
end;
result := true;
end;

function SearchParamToVariantArr( filnam : string; var varr : tvarr ) : boolean;
var i1, i2 : integer;
begin
result := false;

  try

   if not FileToVariantArray( filnam, varr )
    then showmessage('FieldRangeToFile failed');

  except
   showmessage('SearchParaMetersToFile: exception error');
   exit;
  end;
  
result := true;
end;


end.
