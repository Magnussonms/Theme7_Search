unit TdbDataSet;

interface

uses
  System.Classes,
  System.SysUtils,
  Data.DB,
  FireDAC.Comp.Client,
  FireDAC.Comp.DataSet;

const
  dtString = ftString;
  dtInteger = ftInteger;
  dtFloat = ftFloat;
  dtBoolean = ftBoolean;

type
  TTdbtableFormat = (tffTDB, tffDBase, tffSDF);

  TFDConnectionHelper = class helper for TFDCustomConnection
  public
    function TableExists(const ATableName: string): Boolean;
  end;

  TDataSetLegacyHelper = class helper for TDataSet
  public
    procedure DeleteAll;
    procedure EmptyTable;
    procedure DeleteTable;
    procedure RenameTable(const ANewTableName: string);
  end;

  TTdbTable = class(TFDTable)
  private
    FDatabaseName: string;
    function GetFieldDefsTdb: TFieldDefs;
    procedure SetDatabaseName(const Value: string);
  public
    procedure GetIndexNames(List: TStrings);
    procedure DeleteIndex(const AIndexName: string);
    procedure DeleteTable;
    procedure DeleteAll;
    procedure EmptyTable;
    procedure AlterTable;
    procedure RenameTable(const ANewTableName: string);
    procedure SaveToFile(const AFileName: string; AFormat: TTdbtableFormat);
    property DatabaseName: string read FDatabaseName write SetDatabaseName;
    property FieldDefsTdb: TFieldDefs read GetFieldDefsTdb;
  end;

implementation

uses
  FireDAC.Stan.Param;

function SQLiteTableExists(AConnection: TFDCustomConnection; const ATableName: string): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  if (AConnection = nil) or (ATableName = '') then
    Exit;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConnection;
    Q.SQL.Text := 'SELECT 1 FROM sqlite_master WHERE type = ''table'' AND name = :t LIMIT 1';
    Q.ParamByName('t').AsString := ATableName;
    Q.Open;
    Result := not Q.Eof;
  finally
    Q.Free;
  end;
end;

function TFDConnectionHelper.TableExists(const ATableName: string): Boolean;
begin
  Result := SQLiteTableExists(Self, ATableName);
end;

procedure TDataSetLegacyHelper.DeleteAll;
begin
  if not Active then
    Open;

  DisableControls;
  try
    First;
    while not Eof do
      Delete;
  finally
    EnableControls;
  end;
end;

procedure TDataSetLegacyHelper.EmptyTable;
begin
  DeleteAll;
end;

procedure TDataSetLegacyHelper.DeleteTable;
var
  LConnection: TFDCustomConnection;
  LTableName: string;
begin
  if Self is TFDTable then
  begin
    LConnection := TFDTable(Self).Connection;
    LTableName := TFDTable(Self).TableName;
    if (LConnection <> nil) and (LTableName <> '') then
      LConnection.ExecSQL('DROP TABLE IF EXISTS ' + LTableName);
  end;
end;

procedure TDataSetLegacyHelper.RenameTable(const ANewTableName: string);
var
  LConnection: TFDCustomConnection;
  LTableName: string;
begin
  if (ANewTableName = '') or not (Self is TFDTable) then
    Exit;

  LConnection := TFDTable(Self).Connection;
  LTableName := TFDTable(Self).TableName;
  if (LConnection <> nil) and (LTableName <> '') then
  begin
    LConnection.ExecSQL('ALTER TABLE ' + LTableName + ' RENAME TO ' + ANewTableName);
    TFDTable(Self).TableName := ANewTableName;
  end;
end;

function TTdbTable.GetFieldDefsTdb: TFieldDefs;
begin
  Result := FieldDefs;
end;

procedure TTdbTable.SetDatabaseName(const Value: string);
begin
  FDatabaseName := Value;
end;

procedure TTdbTable.GetIndexNames(List: TStrings);
var
  Q: TFDQuery;
begin
  if List = nil then
    Exit;

  List.Clear;
  if (Connection = nil) or (TableName = '') or (not SQLiteTableExists(Connection, TableName)) then
    Exit;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := Connection;
    Q.SQL.Text := 'SELECT name FROM sqlite_master WHERE type = ''index'' AND tbl_name = :t';
    Q.ParamByName('t').AsString := TableName;
    Q.Open;
    while not Q.Eof do
    begin
      List.Add(Q.Fields[0].AsString);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

procedure TTdbTable.DeleteIndex(const AIndexName: string);
begin
  if (Connection = nil) or (AIndexName = '') then
    Exit;
  Connection.ExecSQL('DROP INDEX IF EXISTS ' + AIndexName);
end;

procedure TTdbTable.DeleteTable;
begin
  if (Connection = nil) or (TableName = '') then
    Exit;
  Connection.ExecSQL('DROP TABLE IF EXISTS ' + TableName);
end;

procedure TTdbTable.DeleteAll;
begin
  if not Active then
    Open;

  DisableControls;
  try
    First;
    while not Eof do
      Delete;
  finally
    EnableControls;
  end;
end;

procedure TTdbTable.EmptyTable;
begin
  DeleteAll;
end;

procedure TTdbTable.AlterTable;
begin
  // Legacy BDE/TDB code expects this to apply pending FieldDefs changes.
  // FireDAC schema mutation is more explicit, so keep this as a compatibility no-op.
end;

procedure TTdbTable.RenameTable(const ANewTableName: string);
begin
  if (ANewTableName = '') or (Connection = nil) or (TableName = '') then
    Exit;

  Connection.ExecSQL('ALTER TABLE ' + TableName + ' RENAME TO ' + ANewTableName);
  TableName := ANewTableName;
end;

procedure TTdbTable.SaveToFile(const AFileName: string; AFormat: TTdbtableFormat);
var
  SL: TStringList;
  i: Integer;
  LineData: string;
begin
  if AFileName = '' then
    Exit;

  SL := TStringList.Create;
  try
    if not Active then
      Open;

    First;
    while not Eof do
    begin
      LineData := '';
      for i := 0 to Fields.Count - 1 do
      begin
        if i > 0 then
          LineData := LineData + #9;
        if not Fields[i].IsNull then
          LineData := LineData + Fields[i].AsString;
      end;
      SL.Add(LineData);
      Next;
    end;
    SL.SaveToFile(AFileName);
  finally
    SL.Free;
  end;
end;

end.
