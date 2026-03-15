unit ucreatetables;
// independent

interface
uses utypes, types, classes, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, DB, utabletools;

//function CreatePreRetroTable:       boolean;

function CreateAttractorStatesTable( list : tstringlist ): boolean;

function CreateMarkerTables:        boolean;

function CreateRawSeriesStatsTable: boolean;

function CreateIdReflectionTable :  boolean;

function CreateBurstTable: boolean;

function CreateIntArrayTable( x : tmpp; table : TFDTable; xpath, xname : string ): boolean;

function CreateEventTypeTable : boolean;
function CreateFileETcountsTable: boolean;

function CreateTSNtable: boolean;

//function CreateMarkerTable : boolean;

function CreateETsInSelectedPatsTable : boolean;

function CreateStateSelectionTable: boolean;

implementation
uses udstring, udatamodule, sysutils, uindextools, urawdata,
uvariables, dialogs,
udirectorytools;

function ConnectionTableExists(const Conn: TFDCustomConnection; const TableName: string): Boolean;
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

function CreateMarkerTables: boolean;
var i, j :integer;
begin
result := false;
try

  with dm.markertable do
  begin
   try
      close;
      disablecontrols;
      Connection := dm.FDConnection1;
      tablename    := 'markerselectiontable';

      if ConnectionTableExists(Connection, tablename) then
        Connection.ExecSQL('DROP TABLE ' + tablename);

      FieldDefs.Clear;
      IndexDefs.Clear;

      FieldDefs.Add( 'Dataname', ftString, maxdatanamelength, true );
      FieldDefs.Add( 'Marker',   ftString, maxeventlength,    true );
      FieldDefs.Add( 'Marker_id',   ftInteger, 0, true );
      FieldDefs.Add( 'ParentPats',  ftInteger, 0, true );
      FieldDefs.Add( 'marker_pos',  ftInteger, 0, true );
      FieldDefs.Add( 'Pattern_id',  ftInteger, 0, true );
      FieldDefs.Add( 'Pattern_Len', ftInteger, 0, true );
      FieldDefs.Add( 'Percent',     ftInteger, 0, true );

      CreateTable;
      open;
    finally
     while controlsdisabled do
      enablecontrols;
    end;
  end;

except
 exit
end;
result := true;
end;


function CreateBurstTable: boolean;
begin
result := false;
try

 with dm.BurstTable do
  begin
     close;
     tablename    := 'bursttable';
     Connection := dm.FDConnection1;
     if ConnectionTableExists(Connection, tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);
     FieldDefs.Clear;
     IndexDefs.Clear;
     FieldDefs.Add( 'dataname', ftString, maxdatanamelength, False );
     FieldDefs.Add( 'id',       ftInteger, 0, true );
     FieldDefs.Add( 'i',        ftInteger, 0, true );
     FieldDefs.Add( 'burstlen', ftInteger, 0, true );
     FieldDefs.Add( 'burstdur', ftInteger, 0, true );
     CreateTable;
     open;
  end;

except
 exit
end;
result := true;
end;


function CreateRawSeriesStatsTable: boolean;
var i, idpro : integer;
begin
result := false;
try

 if projecteventtypes.Count * 2 > 1000 then
 begin
  showmessage('Number of EventTypes > 500 . Table Cannot be Created.'  );
  exit;
 end;

 with dm.RawSeriesStatsTable do
  begin
     close;
     tablename    := 'RawSeriesStatsTable';
     Connection := dm.FDConnection1;
     if ConnectionTableExists(Connection, tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);
     FieldDefs.Clear;
     IndexDefs.Clear;
     FieldDefs.Add( 'dataname', ftString, maxdatanamelength, False );
     for i := 0 to projecteventtypes.Count-1 do
       begin
        FieldDefs.Add( 'id' + inttostr( i+1 ) + '_' + 'mean',    ftFloat, 0, true );
        FieldDefs.Add( 'id' + inttostr( i+1 ) + '_' + 'std',     ftFloat, 0, true );
       end;
     CreateTable;
     open;
  end;

except
 exit
end;
result := true;
end;


function CreateIdReflectionTable : boolean;
var i, j :integer; olddir : string;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not setsysdir then exit;

  with dm.idreflectiontable do
  begin

    close;;
    tablename    := 'idreflectiontable';

    Connection := dm.FDConnection1;
    if ConnectionTableExists(Connection, tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);

    FieldDefs.Clear;
    IndexDefs.Clear;
    FieldDefs.Add( 'dataname', ftString, maxdatanamelength, true );
    FieldDefs.Add( 'A_element', ftInteger, 0, true );
    FieldDefs.Add( 'B_element', ftInteger, 0, true );
    FieldDefs.Add( 'Pat1', ftInteger, 0, true );
    FieldDefs.Add( 'Pat2', ftInteger, 0, true );
    FieldDefs.Add( 'Length', ftInteger, 0, true );
    FieldDefs.Add( 'n1', ftInteger, 0, true );
    FieldDefs.Add( 'n2', ftInteger, 0, true );

    CreateTable;
    open;
  end;
 finally
   setcurrentdir( olddir );
 end;
except
 exit
end;
result := true;
end;

function CreateTSNtable: boolean;
var olddir : string;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not setsysdir then exit;

{  if fileexists( 'tsntable.net' ) then
     deletefile( 'tsntable.net' );
  if fileexists( 'tsntable.mov' ) then
     deletefile( 'tsntable.mov' );}

  With dm.tsntable do
  begin
     close;
     tablename    := 'tsntable';
     Connection := dm.FDConnection1;

     if ConnectionTableExists(Connection, tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

     FieldDefs.Clear;
     IndexDefs.Clear;

     FieldDefs.Add('idident',    ftInteger, 0, true );
     FieldDefs.Add('idl',        ftInteger, 0, true );
     FieldDefs.Add('idr',        ftInteger, 0, true );
     FieldDefs.Add('zz1',        ftInteger, 0, true );
     FieldDefs.Add('zz2',        ftInteger, 0, true );
     FieldDefs.Add('ndseries',   ftInteger, 0, true );
     FieldDefs.Add('xd1',        ftInteger,   0, true );
     FieldDefs.Add('xd2',        ftInteger,   0, true );
     FieldDefs.Add('xp',         ftFloat,     0, true );
     FieldDefs.Add('xfastci',    ftBoolean,   0, true );

     CreateTable;
     open;

  end;
 finally
   setcurrentdir( olddir );
 end;

 except
  showmessage('CreateTNSTable: Exception Error');
  exit;
end;
result := true;
end;

function CreateIntArrayTable( x : tmpp; table : TFDTable; xpath, xname : string ): boolean;
var i, j, k :integer;
begin
result := false;
try

  k := -1;
  for I := 0 to high( x ) do
  begin
    if length( x[ i ] ) > k then
     k := length( x[ i ] );
  end;

  with table do
  begin

    close;
    tablename    := xname;
    Connection := dm.FDConnection1;
    if ConnectionTableExists(Connection, tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);

    FieldDefs.Clear;
    IndexDefs.Clear;
    for I := 0 to k-1 do
     FieldDefs.Add( 'v' + inttostr( i ), ftInteger, 0, false );

    CreateTable;
    open;

 end;
except
 exit
end;
result := true;
end;

function CreateStateSelectionTable: boolean;
begin
result := false;
try

 with dm.selectbystates do
  begin
     close;
     tablename    := 'SelectByStatesTable';
     Connection := dm.FDConnection1;
     if ConnectionTableExists(Connection, tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

     FieldDefs.Clear;
     IndexDefs.Clear;

     FieldDefs.Add( 'selected',  ftBoolean, 0, False );
     FieldDefs.Add( 'eventtype', ftString, maxeventlength, true );
     FieldDefs.Add( 'occno',     ftInteger, 0, true );
     FieldDefs.Add( 'start',     ftInteger, 0, true );
     FieldDefs.Add( 'stop',      ftInteger, 0, true );
     FieldDefs.Add( 'duration',  ftInteger, 0, true );

     CreateTable;
     open;
  end;

except
 exit
end;
result := true;
end;

function CreateAttractorStatesTable( list : tstringlist ): boolean;
var i, j : integer; w : tintegerdynarray; s : string;
begin
result := false;
try

 with dm.AttractorStatesTable do
  begin
     close;
     tablename    := 'attractorstatesTable';
     Connection := dm.FDConnection1;
     if ConnectionTableExists(Connection, tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

     FieldDefs.Clear;
     IndexDefs.Clear;

     FieldDefs.Add( 'ID',          ftInteger, 0, true );
     FieldDefs.Add( 'N',           ftInteger, 0, true );
     FieldDefs.Add( 'Length',      ftInteger, 0, true );
     FieldDefs.Add( 'Attractors',  ftInteger, 0, true );

     for i := 0 to list.count-1 do
     begin
       s := list[i];
       ReplaceChar( s, ',', '_' );
       FieldDefs.Add( s, ftInteger, 0, true );
     end;

     CreateTable;
     open;
  end;

except
 exit
end;
result := true;
end;


function CreateEventTypeTable : boolean;
var list : tstringlist;
begin
result := false;
try
 try

 list := tstringlist.create;

 with dm.EventTypeTable  do
 begin
   close;
   tablename    := 'EventTypeTable';
   Connection := dm.FDConnection1;
   if ConnectionTableExists(Connection, tablename) then
     Connection.ExecSQL('DROP TABLE ' + tablename);

   FieldDefs.Clear;
   IndexDefs.Clear;
   FieldDefs.Add( 'EventType',     ftString, maxeventlength, true );
   FieldDefs.Add( 'Selected',      ftString,   1, true );
   FieldDefs.Add( 'CanLump',       ftString,   1, true );
   FieldDefs.Add( 'CanRandomize',  ftString,   1, true );
   FieldDefs.Add( 'N' ,            ftInteger,  0, true );
   FieldDefs.Add( 'ET_Min',        ftInteger,  0, true );
   FieldDefs.Add( 'ET_Max',        ftInteger,  0, true );
   FieldDefs.Add( 'ET_mean',       ftFloat,   0, true );
   FieldDefs.Add( 'ET_std',        ftFloat,   0, true );
   FieldDefs.Add( 'ET_median',     ftFloat,   0, true );
   FieldDefs.Add( 'ET_mode',       ftFloat,   0, true );
   FieldDefs.Add( 'Samples',   ftInteger,  0, true );
   FieldDefs.Add( 'DataNames', ftInteger,  0, true );
   FieldDefs.Add( 'PercentDN', ftInteger,  0, true );

   IndexDefs.Add('idx_eventtype', 'eventtype', []);

   CreateTable;

   open;

 //  if not WorkFloatPrecision( dm.EventTypeTable, 2 ) then exit;

   while controlsdisabled do
    enablecontrols;

 end;

 finally
  freeandnil( list );
 end;

except
  exit;
end;
result := true;
end;



function CreateETsInSelectedPatsTable : boolean;
var list : tstringlist;
begin
result := false;

try
 try

 list := tstringlist.create;

 with dm.etsinselectedpats do
 begin
   close;
//   tablename    := 'EventTypeTable';
   Connection := dm.FDConnection1;
   tablename := 'ETsInSelectedPats';
   if ConnectionTableExists(Connection, tablename) then
     Connection.ExecSQL('DROP TABLE ' + tablename);

   FieldDefs.Clear;
   IndexDefs.Clear;
   FieldDefs.Add( 'EventType',        ftString, maxeventlength, true );
   FieldDefs.Add( 'Ndiffpats' ,       ftInteger,  0, true );
   FieldDefs.Add( 'NPatocss',         ftInteger,  0, true );
   FieldDefs.Add( 'ET_Min',           ftInteger,  0, false );
   FieldDefs.Add( 'ET_Max',           ftInteger,  0, false );
   FieldDefs.Add( 'ET_Mean',          ftFloat,    0, true );
   FieldDefs.Add( 'ET_Std',           ftFloat,    0, true );
   FieldDefs.Add( 'ET_Median',        ftFloat,    0, true );
   FieldDefs.Add( 'ET_Mode',          ftFloat,    0, true );
   FieldDefs.Add( 'DataNames',        ftInteger,  0, true );
   FieldDefs.Add( 'PercentDN', ftInteger,  0, true );

   IndexDefs.Add('idx_etsinselected', 'eventtype', []);

   CreateTable;

   open;

 end;

 finally
  freeandnil( list );
 end;

except
  exit;
end;
result := true;
end;




function CreateFileETcountsTable: boolean;
begin
result := false;
try
 with dm.ETcountsTable  do
 begin

   close;
   tablename    := 'FileETcounts';
   Connection := dm.FDConnection1;

   if ConnectionTableExists(Connection, tablename) then
     Connection.ExecSQL('DROP TABLE ' + tablename);

   FieldDefs.Clear;
   IndexDefs.Clear;
   FieldDefs.Add( 'DataName',         ftString, maxdatanamelength, false );
   FieldDefs.Add( 'ID',               ftInteger, 0, false );
   FieldDefs.Add( 'EventType',        ftString, maxeventlength, false );
   FieldDefs.Add( 'N',                ftInteger, 0, false );
   FieldDefs.Add( 'Samples',          ftInteger, 0, false );

   IndexDefs.Add('idx_fileetcounts', 'dataname;id', []);

   CreateTable;
   open;

 end;
except
 exit
end;
result := true;
end;

end.
