unit uexport;

interface

uses uvariables, TdbTypes, TdbDataSet, types,
  DB,
  FireDAC.Comp.BatchMove, FireDAC.Comp.BatchMove.DataSet, FireDAC.Comp.BatchMove.Text;

function Tsp2txt : boolean;

function Export_Table( exporttable : ttdbtable; tablekind : TTdbtableFormat; sep : char; colnames : boolean ) : boolean; overload;
function Export_Table( exporttable : TDataSet; tablekind : TTdbtableFormat; sep : char; colnames : boolean ) : boolean; overload;

implementation
uses urawdata, math, udatatrans, idglobal, udynlists, SysUtils, dialogs, udsort, classes, utypes;

function Tsp2txt : boolean;
var i, j :integer; s : string;
list : tstringlist;
A : tmpp;
begin
result := false;
try

 if not TspToChronological( A ) then exit;

 list := tstringlist.create;
 list.add('Time' + tab + 'Event' );

 for i := 0 to high( A ) do
 begin
  
   if A[ i, 1 ] = -maxint then s := '  :';
   if A[ i, 1 ] = maxint  then s := '&';

   if inrange( A[ i, 1 ], 1, nprim )
    then s := ' ' + eventtypelist[ A[ i, 1 ] - 1 ] ;
    
   list.add( inttostr( A[ i, 0 ] ) + tab + s );
   
  end;

  list.savetofile( changefileext( currentdataname, '.txt' ) );

  freeandnil( list );
  finalize( A );

except
 exit
end;
result := true;
end;


function Export_Table( exporttable : ttdbtable; tablekind : TTdbtableFormat; sep : char; colnames : boolean ) : boolean;
var
  baseDir: string;
  fileName: string;
  actualSep: Char;
  sl: TStringList;
  lineData: string;
  i: Integer;
begin
result := false;
try
  if exporttable = nil then
    exit;

  baseDir := exporttable.DatabaseName;
  if baseDir = '' then
    baseDir := GetCurrentDir;
  baseDir := IncludeTrailingPathDelimiter(baseDir);

  case tablekind of
    tffdbase:
      fileName := ChangeFileExt(baseDir + exporttable.TableName, '.dbf');
    tffSDF:
      begin
        if sep = '-' then
          fileName := ChangeFileExt(baseDir + exporttable.TableName, '.sdf')
        else
          fileName := ChangeFileExt(baseDir + exporttable.TableName, '.txt');
      end;
  else
    fileName := ChangeFileExt(baseDir + exporttable.TableName, '.txt');
  end;

  actualSep := #9;
  if sep <> '-' then
    actualSep := sep;

  sl := TStringList.Create;
  try
    // Add column names if requested
    if colnames then
    begin
      lineData := '';
      for i := 0 to exporttable.Fields.Count - 1 do
      begin
        if i > 0 then
          lineData := lineData + actualSep;
        lineData := lineData + exporttable.Fields[i].FieldName;
      end;
      sl.Add(lineData);
    end;

    // Export data rows
    if not exporttable.Active then
      exporttable.Open;

    exporttable.First;
    while not exporttable.EOF do
    begin
      lineData := '';
      for i := 0 to exporttable.Fields.Count - 1 do
      begin
        if i > 0 then
          lineData := lineData + actualSep;
        if not exporttable.Fields[i].IsNull then
          lineData := lineData + exporttable.Fields[i].AsString;
      end;
      sl.Add(lineData);
      exporttable.Next;
    end;

    sl.SaveToFile(fileName);
    Showmessage('Table exported as ' + fileName);
    Result := True;
  finally
    sl.Free;
  end;
except
  showmessage('Table export failed');
  exit
end;
end;

function Export_Table( exporttable : TDataSet; tablekind : TTdbtableFormat; sep : char; colnames : boolean ) : boolean;
var
  baseDir: string;
  fileName: string;
  actualSep: Char;
  tableNameValue: string;
  sl: TStringList;
  lineData: string;
  i: Integer;
begin
result := false;
try
  if exporttable = nil then
    exit;

  baseDir := GetCurrentDir;
  tableNameValue := exporttable.Name;
  if tableNameValue = '' then
    tableNameValue := 'table';

  case tablekind of
    tffdbase:
      fileName := ChangeFileExt(IncludeTrailingPathDelimiter(baseDir) + tableNameValue, '.dbf');
    tffSDF:
      begin
        if sep = '-' then
          fileName := ChangeFileExt(IncludeTrailingPathDelimiter(baseDir) + tableNameValue, '.sdf')
        else
          fileName := ChangeFileExt(IncludeTrailingPathDelimiter(baseDir) + tableNameValue, '.txt');
      end;
  else
    fileName := ChangeFileExt(IncludeTrailingPathDelimiter(baseDir) + tableNameValue, '.txt');
  end;

  actualSep := #9;
  if sep <> '-' then
    actualSep := sep;

  sl := TStringList.Create;
  try
    // Add column names if requested
    if colnames then
    begin
      lineData := '';
      for i := 0 to exporttable.Fields.Count - 1 do
      begin
        if i > 0 then
          lineData := lineData + actualSep;
        lineData := lineData + exporttable.Fields[i].FieldName;
      end;
      sl.Add(lineData);
    end;

    // Export data rows
    exporttable.First;
    while not exporttable.EOF do
    begin
      lineData := '';
      for i := 0 to exporttable.Fields.Count - 1 do
      begin
        if i > 0 then
          lineData := lineData + actualSep;
        if not exporttable.Fields[i].IsNull then
          lineData := lineData + exporttable.Fields[i].AsString;
      end;
      sl.Add(lineData);
      exporttable.Next;
    end;

    sl.SaveToFile(fileName);
    result := true;
  finally
    sl.Free;
  end;
except
 showmessage('Table export failed');
 exit
end;
end;


end.
