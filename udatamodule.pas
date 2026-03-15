unit udatamodule;

interface

uses
  System.SysUtils, System.Classes, vcl.Dialogs,
  Data.DB,
  uvariables,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Comp.BatchMove, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.BatchMove.DataSet,
  FireDAC.UI.Intf, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait;

  type

  Tdm = class(TDataModule)
    ParamEstTable: TFDTable;
    ParamEstSource: TDataSource;
    ExportTable1: TFDTable;
    worktable: TFDTable;
    WorkSource: TDataSource;
    LinkFreqDistSource: TDataSource;
    ETvisitsDataSource: TDataSource;
    LinkFreqDist: TFDTable;
    VVTwork: TFDTable;
    IndepVarsTable: TFDTable;
    IndepVarsSource: TDataSource;
    VideoSourceTable: TFDTable;
    sourcetable: TFDTable;
    rdtworktable: TFDTable;
    MHStable: TFDTable;
    MHSRandomtable : TFDTable;
    ETvisitsTable: TFDTable;
    TempCountTable: TFDTable;
    ETcountsTable: TFDTable;
    FileETcountsSource: TDataSource;
    EventTypeTableSource: TDataSource;
    tsntable: TFDTable;
    obspertable: TFDTable;
    obspertablesource: TDataSource;
    Eventtypefilecountsource: TDataSource;
    RawDataSource: TDataSource;
    doubleSeriesSource: TDataSource;
    DoubleSeriesTable: TFDTable;
    MhsRandomSource: TDataSource;
    PacketTable: TFDTable;
    PacketSource: TDataSource;
    Processingtable: TFDTable;
    BaseTable: TFDTable;
    PathTable: TFDTable;
    PathSource: TDataSource;
    BaseTableSource: TDataSource;
    randomdoubleseriestable: TFDTable;
    randomdoubleseriessource: TDataSource;
    tzonestable: TFDTable;
    Tzonesdatasource: TDataSource;
    teffectortable: TFDTable;
    teffectortablesource: TDataSource;
    tturningpointtable: TFDTable;
    tturningpointtablesource: TDataSource;
    itemrawdifftable: TFDTable;
    itemrawdifftablesource: TDataSource;
    itemrawoccstable: TFDTable;
    itemrawoccstablesource: TDataSource;
    ETsInSelectedPatsSource: TDataSource;
    ETsInSelectedPats: TFDTable;
    ClassSelectionSource: TDataSource;
    idreflectiontable: TFDTable;
    markertable: TFDTable;
    markertablesource: TDataSource;
    RandomRealStatsTable: TFDTable;
    EventTypeTable: TFDTable;
    BurstTable: TFDTable;
    RawSeriesStatsTable: TFDTable;
    RawDataTable: TFDTable;
    ktable: TFDTable;
    kdatasource: TDataSource;
    selectbystates: TFDTable;
    selectbystatesssource: TDataSource;
    Attractorstatessource: TDataSource;
    AttractorstatesTable: TFDTable;
    TstringTable: TFDTable;
    tstringtablesource: TDataSource;
    ClassSelectionTable: TFDTable;
    FDConnection1: TFDConnection;

FDTable1: TFDTable;
FDBatchMove1: TFDBatchMove;

//    procedure SetBasePrecision22;

    function CreatePacketTable: boolean;

    function BatchCopyAtoB(sourcetable, destinationtable: TFDTable): boolean;

    procedure EventTypeTablePostError(DataSet: TDataSet; E: EDatabaseError;
     var Action: TDataAction);

    function DnameRandomRunInfoExists(const dname: string): boolean;

    function DeleteCountTables: boolean;

    procedure ClassselectiontableBeforeClose(DataSet: TDataSet);
    procedure ClassselectiontableAfterOpen(DataSet: TDataSet);

    function CreateclassSelectionTable: boolean;
    procedure EventTypeTableAfterOpen(DataSet: TDataSet);

    procedure BaseTableAfterClose(DataSet: TDataSet);
    procedure BaseTableAfterOpen(DataSet: TDataSet);

    procedure BaseTableBeforeOpen(DataSet: TDataSet);

    function CreateRandomRealStatsTable: boolean;

    procedure SetBaseFloatPrecision;
    procedure EventTypeTableFloatPrecision;
    procedure InitializeConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
    function  CreateProcessingTable( table : TFDTable; dir, tabnam : string ) : boolean;
    procedure UpdateAndCloseAllTables;
    procedure BaseTableSignLevelValidate(Sender: TField);
    procedure BaseTableMinOccsValidate(Sender: TField);
    procedure BaseTableAfterScroll(DataSet: TDataSet);

//------------------------------------------------------------

    function CreateMhsTable( table : TFDTable; dir, tabnam, inddef : string ) : boolean;
    function CreateRawDataTable : boolean;
    function CreateBackUpRawDataTable : boolean;
    function CreateDoubleSeriesTable( table : TFDTable ) : boolean;
    function CreatePathTable( k : byte ) : boolean;
    function ReadPathTable: boolean;

    function SetFullSetOn: boolean;
    function SetFullSetOff: boolean;
    function IsFullSet: boolean;

    function GetCurrentDataName : string;

    procedure LogError(const Msg: string);

    public

    BaseTableFieldNames: TStringList;

  end;

function ConnectionTableExists(const Conn: TFDConnection; const TableName: string): Boolean;

  var dm : tdm;


implementation

uses
  System.IOUtils, udirectorytools, ustringlist, idglobal, uio24, utypes;

function ConnectionTableExists(const Conn: TFDConnection; const TableName: string): Boolean;
var
  names: TStringList;
begin
  names := TStringList.Create;
  try
    Conn.GetTableNames('', '', TableName, names);
    Result := names.Count > 0;
  finally
    names.Free;
  end;
end;

  var varvaldir: array of Integer;
  vvtclassnames: array of string;

  pathlist : tstringlist;

{$R *.dfm}

procedure tdm.LogError(const Msg: string);
begin
  // Simple file-based logging; can be replaced with more advanced logging
  TFile.AppendAllText('error.log', FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + ' ' + Msg + sLineBreak);
end;

procedure Tdm.InitializeConnection;
begin
  if not FDConnection1.Connected then
  begin
    FDConnection1.LoginPrompt := False;
    FDConnection1.Params.DriverID := 'SQLite';
    FDConnection1.Params.Database := GetCurrentDir + '\theme7.sqlite';
    FDConnection1.Connected := True;
  end;
end;

procedure Tdm.DataModuleCreate(Sender: TObject);
begin
  InitializeConnection;
end;

function Tdm.CreateRandomRealStatsTable: boolean;
begin
  Result := False;
  try
    InitializeConnection;
    RandomRealStatsTable.Close;
    RandomRealStatsTable.Connection := FDConnection1;
    RandomRealStatsTable.TableName  := 'RandRealStatsTable';

    if ConnectionTableExists(FDConnection1, RandomRealStatsTable.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + RandomRealStatsTable.TableName);

    RandomRealStatsTable.FieldDefs.Clear;
    RandomRealStatsTable.IndexDefs.Clear;
    RandomRealStatsTable.FieldDefs.Add('DataName', ftString, maxdatanamelength, False);
    RandomRealStatsTable.FieldDefs.Add('RandKind', ftInteger, 0, False);
    RandomRealStatsTable.FieldDefs.Add('PatParam', ftInteger, 0, False);
    RandomRealStatsTable.FieldDefs.Add('StatKind', ftInteger, 0, False);
    RandomRealStatsTable.FieldDefs.Add('N', ftInteger, 0, False);
    RandomRealStatsTable.FieldDefs.Add('sum', ftFloat, 0, False);
    RandomRealStatsTable.FieldDefs.Add('mean', ftFloat, 0, False);
    RandomRealStatsTable.FieldDefs.Add('median', ftFloat, 0, False);
    RandomRealStatsTable.FieldDefs.Add('mode', ftFloat, 0, False);
    RandomRealStatsTable.FieldDefs.Add('std', ftFloat, 0, False);
    RandomRealStatsTable.FieldDefs.Add('min', ftFloat, 0, False);
    RandomRealStatsTable.FieldDefs.Add('max', ftFloat, 0, False);
    RandomRealStatsTable.CreateTable;
    RandomRealStatsTable.Open;

    Result := True;
  except
    Result := False;
  end;
end;

procedure TDM.EventTypeTableAfterOpen(DataSet: TDataSet);
begin
  EventTypeTableFloatPrecision;
end;

procedure TDM.EventTypeTablePostError(DataSet: TDataSet; E: EDatabaseError;
  var Action: TDataAction);
begin
  ShowMessage('On post error');
end;

function Tdm.DeleteCountTables: boolean;
begin
  Result := False;
  try
    FDConnection1.ExecSQL('DROP TABLE IF EXISTS itemrawdifftable');
    FDConnection1.ExecSQL('DROP TABLE IF EXISTS itemrawoccstable');
    Result := True;
  except
    Result := False;
  end;
end;



function Tdm.DnameRandomRunInfoExists(const dname: string): boolean;
begin
  try
    if MHSRandomTable.Active and (not MHSRandomTable.IsEmpty) then
      Exit(MHSRandomTable.Locate('dataname', dname, [loCaseInsensitive]));
  except
    // swallow and fall through
  end;

  Result := False;
end;

function Tdm.ReadPathTable: boolean;
var i : integer; olddir : string;
begin
result := false;
try
 try

 finalize( pathposcountarr );

 olddir := getcurrentdir;
 if not setprojectdir then exit;

 if not fileexists( 'gridfile.nxy' ) then
 begin
   result := true;
   exit;
 end;

 pathlist.LoadFromFile( 'gridfile.nxy' );
 if pathlist.Count < 1 then
 begin
  showmessage('Gridfile.nxy is empty. Please correct or remove file.' );
  result := true;
  Exit;
 end;

 i := -1;
 repeat
  inc( i );
  //extracttokenss( pathlist[ 0 ], TAB, '''', false, wlist );
  string2list(pathlist[ 0 ], TAB, wlist, false); // Berlin
 until pathlist[ i ] <> '';

 if not (( wlist.Count = 3 ) or ( wlist.Count = 5 )) then
 begin
  showmessage('Gridfile.nxy should have either 3 or 5 columns. Please correct or remove file.' );
  exit;
 end;

 if not createpathtable( wlist.Count ) then exit;

 for I := 0 to pathlist.Count - 1 do
  if pathlist[ i ] <> '' then
  begin
    //extracttokenss( pathlist[ i ], TAB, '''', false, wlist );
    string2list( pathlist[ i ], TAB, wlist, false ); // Berlin
    if wlist.Count = 3
     then PathTable.appendrecord( [ lowercase( wlist[0] ), wlist[1], wlist[2] ] )
     else PathTable.appendrecord( [ lowercase( wlist[0] ), wlist[1], wlist[2], wlist[3], wlist[4] ] );
  end;

  with PathTable do
   if not isempty then setlength( pathposcountarr, RecordCount, 5 );

 finally
  setcurrentdir( olddir );
 end;
except
 exit
end;
result := true;
end;

function TDM.CreatePathTable(k: byte): boolean;
var
  addXY2: Boolean;
begin
  Result := False;
  addXY2 := k > 3;
  try
    PathTable.Close;
    PathTable.Connection := FDConnection1;
    PathTable.TableName := 'pathtable';

    if ConnectionTableExists(FDConnection1, PathTable.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + PathTable.TableName);

    PathTable.FieldDefs.Clear;
    PathTable.IndexDefs.Clear;
    PathTable.FieldDefs.Add('eventtype', ftString, maxeventlength, False);
    PathTable.FieldDefs.Add('x1', ftInteger, 0, False);
    PathTable.FieldDefs.Add('y1', ftInteger, 0, False);
    if addXY2 then
    begin
      PathTable.FieldDefs.Add('x2', ftInteger, 0, False);
      PathTable.FieldDefs.Add('y2', ftInteger, 0, False);
    end;

    PathTable.CreateTable;
    PathTable.Open;
    Result := True;
  except
    Result := False;
  end;
end;

function TDM.CreatePacketTable: boolean;
begin
  Result := False;
  try
    PacketTable.Close;
    PacketTable.Connection := FDConnection1;
    PacketTable.TableName := 'packettable';

    if ConnectionTableExists(FDConnection1, PacketTable.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + PacketTable.TableName);

    PacketTable.FieldDefs.Clear;
    PacketTable.IndexDefs.Clear;
    PacketTable.FieldDefs.Add('Dataname', ftString, maxdatanamelength, True);
    PacketTable.FieldDefs.Add('selectedid', ftBoolean, 0, False);
    PacketTable.FieldDefs.Add('PacketId', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('N_Packet', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('N_WithAssociate', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('AssociateId', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('N_Associate', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('Kind', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('Associate_p', ftFloat, 0, False);
    PacketTable.FieldDefs.Add('Associate_pre', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('Associate_post', ftInteger, 0, False);
    PacketTable.FieldDefs.Add('AssociateString', ftString, 255, False);

    PacketTable.CreateTable;
    PacketTable.Open;
    Result := True;
  except
    Result := False;
  end;
end;

function TDM.GetCurrentDataName : string;
begin
result := '';
try

 with basetable do
 begin
  if not active then exit;
  result := fieldbyname('dataname').asstring;
 end;

except
 exit
end;
end;

function TDM.IsFullSet: boolean;
begin
result := false;
try

 with basetable do
 begin

   if not active then exit;

   result := fieldbyname('fullset').asstring = 'Y';

 end;

except
 exit
end;
end;

function TDM.SetFullSetOff: boolean;
begin
result := false;
try

 with basetable do
 begin
   if not active then exit;

   if not ( state in [ dsedit ] )
    then edit;

   fieldbyname('fullset').asstring := 'N';

   if state in [ dsedit ] then
   begin
    post;
    edit;
   end;

 end;

except
 exit
end;
result := true;
end;

function TDM.SetFullSetOn: boolean;
begin
result := false;
try

 with basetable do
 begin
   if not active then exit;

   if not ( state in [ dsedit ] )
    then edit;

   fieldbyname('fullset').asstring := 'Y';

   if state in [ dsedit ] then
   begin
    post;
    edit;
   end;

 end;

except
 exit
end;
result := true;
end;

function Tdm.CreateclassSelectionTable: boolean;
begin
  Result := False;
  try
    ClassSelectionTable.Close;
    ClassSelectionTable.Connection := FDConnection1;
    ClassSelectionTable.TableName := 'classselectiontable';

    if ConnectionTableExists(FDConnection1, ClassSelectionTable.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + ClassSelectionTable.TableName);

    ClassSelectionTable.FieldDefs.Clear;
    ClassSelectionTable.IndexDefs.Clear;
    ClassSelectionTable.FieldDefs.Add('Selected', ftString, 1, True);
    ClassSelectionTable.FieldDefs.Add('ClassName', ftString, 64, True);
    ClassSelectionTable.CreateTable;
    ClassSelectionTable.Open;

    // initialize:
    SetLength(varvaldir, 5);
    SetLength(vvtclassnames, 5);

    vvtclassnames[0] := 'ClassA';
    vvtclassnames[1] := 'ClassB';

    for var I := 0 to High(varvaldir) do
      ClassSelectionTable.AppendRecord(['Y', vvtclassnames[I]]);
    ClassSelectionTable.Close;
    ClassSelectionTable.Open;
    Result := True;
  except
    Result := False;
  end;
end;


function TDM.CreateRawDataTable: boolean;
begin
  Result := False;
  try
    if not SetSysDir then
      Exit;

    RawDataTable.Close;
    RawDataTable.Connection := FDConnection1;
    RawDataTable.TableName  := 'rawdatatable';

    if ConnectionTableExists(FDConnection1, RawDataTable.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + RawDataTable.TableName);

    RawDataTable.FieldDefs.Clear;
    RawDataTable.IndexDefs.Clear;
    RawDataTable.FieldDefs.Add('dataname', ftString, maxdatanamelength, True);
    RawDataTable.FieldDefs.Add('eventtype', ftString, maxeventlength, True);
    RawDataTable.FieldDefs.Add('time', ftInteger, 0, True);
    RawDataTable.IndexDefs.Add('idx_rawdata', 'dataname;time;eventtype', []);
    RawDataTable.CreateTable;
    RawDataTable.Open;

    Result := True;
  except
    ShowMessage('CreateRawDataTable: Exception Error');
    Result := False;
  end;
end;

function Tdm.BatchCopyAtoB(sourcetable, destinationtable: TFDTable): boolean;
var
  SourceBookmark: TBookmark;
begin
  Result := False;
  
  try
    if not sourcetable.Active then
      sourcetable.Open;
    
    if not destinationtable.Active then
      destinationtable.Open;
    
    // Clear destination table
    destinationtable.EmptyDataSet;
    
    // Copy data record by record
    SourceBookmark := sourcetable.Bookmark;
    try
      sourcetable.First;
      while not sourcetable.EOF do
      begin
        destinationtable.Append;
        // Copy field values
        for var i := 0 to sourcetable.Fields.Count - 1 do
        begin
          if not sourcetable.Fields[i].IsNull then
            destinationtable.Fields[i].Value := sourcetable.Fields[i].Value;
        end;
        destinationtable.Post;
        sourcetable.Next;
      end;
      Result := True;
    finally
      sourcetable.Bookmark := SourceBookmark;
    end;
  except
    Result := False;
  end;
end;

(*procedure TDM.ClassSelectionTableSelectedChange(Sender: TField);
begin
if length( classselectionarr ) = dm.vvt.fieldcount then
with dm.classselectiontable do
if fieldbyname( 'selected' ).asboolean then
begin
 if not classselectionarr[ recno - 1 ] then
 begin
   showmessage('Already Unselected Classes Cannot Be Selected Unless the Original Data are Restored');

   if MessageDlg('Do You Want to Continue?',
     mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

   fieldbyname( 'selected' ).asboolean := false;
 end;
end;

end;*)

procedure Tdm.ClassselectiontableAfterOpen(DataSet: TDataSet);
var i : integer;
begin
  if length( varvaldir ) < 1 then exit;

 setlength( classselectionarr, length( varvaldir ) );
 with DataSet do
 begin
  if active and (not isempty) then
  with dataset do
  begin
   first;
   i := 0;
   while not eof do
   begin
     ClassSelectionArr[ i ] := fields[ 0 ].asstring = 'Y';
     inc( i );
     next;
   end;
  end;
 end;
end;

procedure Tdm.ClassselectiontableBeforeClose(DataSet: TDataSet);
var i : integer;
begin
  if length( varvaldir ) < 1 then exit;

 setlength( classselectionarr, length( varvaldir ) );
 with DataSet do
 begin
  if active and (not isempty) then
  with dataset do
  begin
   first;
   i := 0;
   while not eof do
   begin
     ClassSelectionArr[ i ] := fields[ 0 ].asstring = 'Y';
     inc( i );
     next;
   end;
  end;
 end;
end;

function TDM.CreateBackUpRawDataTable: boolean;
begin
  Result := False;
  try
    if not SetSysDir then
      Exit;

    WorkTable.Close;
    WorkTable.Connection := FDConnection1;
    WorkTable.TableName  := 'RawDataBackup';

    if ConnectionTableExists(FDConnection1, WorkTable.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + WorkTable.TableName);

    WorkTable.FieldDefs.Clear;
    WorkTable.IndexDefs.Clear;
    WorkTable.FieldDefs.Add('dataname', ftString, maxdatanamelength, True);
    WorkTable.FieldDefs.Add('eventtype', ftString, maxeventlength, True);
    WorkTable.FieldDefs.Add('time', ftInteger, 0, True);
    WorkTable.IndexDefs.Add('idx_rawbackup', 'dataname;time;eventtype', []);
    WorkTable.CreateTable;
    WorkTable.Open;

    Result := True;
  except
    ShowMessage('CreateBackUpRawDataTable: Exception Error');
    Result := False;
  end;
end;



function Tdm.CreateDoubleSeriesTable(table: TFDTable): boolean;
begin
  Result := False;
  try
    if table = nil then
      exit;

    table.Close;
    table.Connection := FDConnection1;
    if table = randomdoubleseriestable then
      table.TableName := 'randomdoubleseriestable'
    else
      table.TableName := 'doubleseriestable';

    if ConnectionTableExists(FDConnection1, table.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + table.TableName);

    table.FieldDefs.Clear;
    table.IndexDefs.Clear;
    table.FieldDefs.Add('dataname', ftString, maxdatanamelength, False);
    if table = randomdoubleseriestable then
    begin
      table.FieldDefs.Add('kind', ftInteger, 0, False);
      table.FieldDefs.Add('loop', ftInteger, 0, False);
      table.FieldDefs.Add('id', ftInteger, 0, False);
      table.FieldDefs.Add('t1', ftInteger, 0, False);
      table.FieldDefs.Add('t2', ftInteger, 0, False);
    end
    else
    begin
      table.FieldDefs.Add('id', ftInteger, 0, False);
      table.FieldDefs.Add('t1', ftInteger, 0, False);
      table.FieldDefs.Add('t2', ftInteger, 0, False);
    end;

    table.CreateTable;
    table.Open;
    Result := True;
  except
    Result := False;
  end;
end;

function TDM.CreateMhsTable(table: TFDTable; dir, tabnam, inddef: string): boolean;
begin
  Result := False;
  try
    if table = nil then
      exit;

    table.Close;
    table.Connection := FDConnection1;
    table.TableName := tabnam;

    if ConnectionTableExists(FDConnection1, table.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + table.TableName);

    table.FieldDefs.Clear;
    table.IndexDefs.Clear;
    table.FieldDefs.Add('dataname', ftString, maxdatanamelength, False);
    table.FieldDefs.Add('id', ftInteger, 0, False);
    table.FieldDefs.Add('idleft', ftInteger, 0, False);
    table.FieldDefs.Add('idright', ftInteger, 0, False);
    table.FieldDefs.Add('b_ser', ftInteger, 0, False);
    table.FieldDefs.Add('e_ser', ftInteger, 0, False);
    table.FieldDefs.Add('selected', ftBoolean, 0, False);
    table.FieldDefs.Add('lumped', ftBoolean, 0, False);
    table.FieldDefs.Add('cpf', ftFloat, 0, False);
    table.FieldDefs.Add('cpb', ftFloat, 0, False);
    table.FieldDefs.Add('independ', ftBoolean, 0, False);
    table.FieldDefs.Add('redundant', ftBoolean, 0, False);
    table.FieldDefs.Add('permexclud', ftBoolean, 0, False);
    table.FieldDefs.Add('n', ftInteger, 0, False);
    table.FieldDefs.Add('length', ftInteger, 0, False);
    table.FieldDefs.Add('level', ftInteger, 0, False);
    table.FieldDefs.Add('nswitches', ftInteger, 0, False);
    table.FieldDefs.Add('nactors', ftInteger, 0, False);
    table.FieldDefs.Add('d1', ftInteger, 0, False);
    table.FieldDefs.Add('d2', ftInteger, 0, False);
    table.FieldDefs.Add('p', ftFloat, 0, False);
    table.FieldDefs.Add('NinSelectedSamples', ftInteger, 0, False);
    table.FieldDefs.Add('fast', ftBoolean, 0, False);
    table.FieldDefs.Add('burst', ftBoolean, 0, False);
    table.FieldDefs.Add('pathasbursts', ftBoolean, 0, False);
    table.FieldDefs.Add('block', ftBoolean, 0, False);
    table.FieldDefs.Add('cyclical', ftBoolean, 0, False);
    table.FieldDefs.Add('ghostcycle', ftBoolean, 0, False);
    table.FieldDefs.Add('hasloop', ftBoolean, 0, False);
    table.FieldDefs.Add('packet', ftBoolean, 0, False);
    table.FieldDefs.Add('prepacket', ftInteger, 0, False);
    table.FieldDefs.Add('postpacket', ftInteger, 0, False);
    table.FieldDefs.Add('posassociates', ftInteger, 0, False);
    table.FieldDefs.Add('negassociates', ftInteger, 0, False);
    table.FieldDefs.Add('isposassociate', ftBoolean, 0, False);
    table.FieldDefs.Add('isnegassociate', ftBoolean, 0, False);
    table.FieldDefs.Add('marked', ftBoolean, 0, False);
    table.FieldDefs.Add('nodecolor', ftInteger, 0, False);
    table.FieldDefs.Add('kind', ftInteger, 0, False);
    table.FieldDefs.Add('loop', ftInteger, 0, False);
    table.FieldDefs.Add('terminalstring', ftString, 255, False);
    table.CreateTable;
    table.Open;
    Result := True;
  except
    Result := False;
  end;
end;

function TDM.CreateProcessingTable(table: TFDTable; dir, tabnam: string): boolean;
begin
  Result := False;
  try
    table.Close;
    table.Connection := FDConnection1;
    table.TableName  := tabnam;

    if ConnectionTableExists(FDConnection1, table.TableName) then
      FDConnection1.ExecSQL('DROP TABLE ' + table.TableName);

    table.FieldDefs.Clear;
    table.IndexDefs.Clear;
    table.FieldDefs.Add('dataname', ftString, maxdatanamelength, True);
    table.FieldDefs.Add('nnodes', ftInteger, 0, True);
    table.FieldDefs.Add('nfastTests', ftInteger, 0, True);
    table.FieldDefs.Add('nfreeTests', ftInteger, 0, True);
    table.FieldDefs.Add('N_BinProbGE', ftInteger, 0, True);
    table.FieldDefs.Add('N_Poisac', ftInteger, 0, True);
    table.FieldDefs.Add('N_Pnorma', ftInteger, 0, True);
    table.FieldDefs.Add('ntests', ftInteger, 0, True);
    table.FieldDefs.Add('nsign', ftInteger, 0, True);
    table.FieldDefs.Add('nsucces', ftInteger, 0, True);
    table.FieldDefs.Add('ntreatnewci', ftInteger, 0, True);
    table.FieldDefs.Add('nafterci', ftInteger, 0, True);
    table.FieldDefs.Add('nGetSNDpair', ftInteger, 0, True);
    table.FieldDefs.Add('nPairExists', ftInteger, 0, True);
    table.FieldDefs.Add('ndistandtest', ftInteger, 0, True);
    table.FieldDefs.Add('nrightpairs', ftInteger, 0, True);
    table.FieldDefs.Add('ntreatall', ftInteger, 0, True);
    table.FieldDefs.Add('nGetSetSerIDpair', ftInteger, 0, True);
    table.FieldDefs.Add('nsignrepeats', ftInteger, 0, True);
    table.FieldDefs.Add('nstored', ftInteger, 0, True);
    table.FieldDefs.Add('nruntestfalse', ftInteger, 0, True);
    table.FieldDefs.Add('nexcluded', ftInteger, 0, True);
    table.FieldDefs.Add('nlumped', ftInteger, 0, True);

    table.CreateTable;
    table.Open;

    Result := True;
  except
    ShowMessage('CreateProcessingTable: Exception Error');
    Result := False;
  end;
end;


procedure TDM.UpdateAndCloseAllTables;
begin

with basetable do
if active then
begin
 disablecontrols;
 if ( state in [ dsedit, dsinsert ] )
  then Post;
 Close;
 enablecontrols;
end;

with eventtypetable do
if active then
begin
 disablecontrols;
 if ( state in [ dsedit, dsinsert ] )
  then Post;
 Close;
 enablecontrols;
end;

with worktable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;

{with absinttable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;}

with LinkFreqDist do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;

{with ClassCountTable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;}

with ParamEstTable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;

{with ClassCountTable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;}

{with ItemCountTable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;}


{with indepvarstable do   // turbodb to Firedac migration error
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;  }

with sourcetable do
if active then
begin
 if ( state in [ dsedit, dsinsert ] ) then Post;
 Close;
end;

end;

procedure TDM.DataModuleDestroy(Sender: TObject);
begin
UpdateAndCloseAllTables;
end;

procedure TDM.BaseTableSignLevelValidate(Sender: TField);
begin
with sender as Tfield do
with sender do
begin
 if (value <= 0 ) then
 begin
  showmessage('Value must be > 0; will be set to default = 0.005');
  value := 0.005;
 end;
end;
end;

procedure TDM.BaseTableMinOccsValidate(Sender: TField);
begin
with sender as tfield do
with sender do
if value < 2 then
begin
  showmessage('Value must be > 1; will be set to default = 3');
  value := 3;
end;
end;


(*
procedure tdm.SetBasePrecision22;
var i : integer; f : string;
begin

f := '######.';

for i := 1 to basepres do
  f := f + '0';

with dm.basetable do
begin
 edit;
 for i := 0 to fieldcount-1 do
 begin
  if fields[i].DataType = ftfloat then
  begin

    (fields[i] as Tfloatfield).displayformat := '0.00000';

  {  if pos( 'p_', fields[i].fieldname ) > 0 then
      ( fields[i] as Tfloatfield ).displayformat := '0.#########';}

  end;
 end;
 post;
 edit;
end;
end;
*)

procedure Tdm.SetBaseFloatPrecision;
const basepres = 6;
var
  i: Integer;
  f: string;
begin
  // Build precision mask
  f := '######.';
  for i := 1 to basepres do
    f := f + '0';

  if not BaseTable.Active then
    Exit;

  if not (BaseTable.State in [dsEdit, dsInsert]) then
    BaseTable.Edit;

  for i := 0 to BaseTable.FieldCount - 1 do
    if BaseTable.Fields[i].DataType = ftFloat then
    begin
      (BaseTable.Fields[i] as TFloatField).DisplayFormat := f;

      if Pos('p_', BaseTable.Fields[i].FieldName) > 0 then
        (BaseTable.Fields[i] as TFloatField).DisplayFormat := '0.#########';
    end;

  BaseTableFieldNames.Clear;
  BaseTable.GetFieldNames(BaseTableFieldNames);

  if BaseTableFieldNames.IndexOf('signlevel') >= 0 then
    (BaseTable.FieldByName('signlevel') as TFloatField).DisplayFormat := '0.########';

  if BaseTableFieldNames.IndexOf('BurstDetection') >= 0 then
    (BaseTable.FieldByName('BurstDetection') as TFloatField).DisplayFormat := '0.########';

  if BaseTableFieldNames.IndexOf('packetsigncrit') >= 0 then
    (BaseTable.FieldByName('packetsigncrit') as TFloatField).DisplayFormat := '0.########';
end;


procedure Tdm.BaseTableAfterClose(DataSet: TDataSet);
begin
 //showmessage( 'after base close');
end;

procedure TDM.BaseTableAfterOpen(DataSet: TDataSet);
begin
SetBaseFloatPrecision;
end;

procedure TDM.BaseTableAfterScroll(DataSet: TDataSet);
begin
SetBaseFloatPrecision;
{20.01.2009
with mainform do
 with pagecontrol do
  if visible and ( activepage =  Searchsheet ) and ( not dm.basetable.ControlsDisabled ) then CheckSearchParamValues; }
end;

procedure Tdm.BaseTableBeforeOpen(DataSet: TDataSet);
begin
//if not basetable.isempty then
//showmessage( Inttostr( BaseTable.recordcount ));
end;

procedure Tdm.EventTypeTableFloatPrecision;
const basepres = 6;
var
  i: Integer;
  f: string;
begin
  f := '######.';
  for i := 1 to basepres do
    f := f + '0';

  with EventTypeTable do
  begin
    Edit;
    for i := 0 to FieldCount - 1 do
      if Fields[i].DataType = ftFloat then
        (Fields[i] as TFloatField).DisplayFormat := f;
  end;
end;

initialization

  mhsfieldnames := tstringlist.Create;

  pathlist := tstringlist.Create;
  wlist := tstringlist.Create;

finalization

 mhsfieldnames.Free;
 mhsfieldnames := nil;

 freeandnil( pathlist );
 freeandnil( wlist );

end.
