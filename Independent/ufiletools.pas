unit ufiletools;
// independent

interface

uses classes, windows;

//function ClearProjectNew : boolean;

function DeleteIndependentVarsFile: boolean;

//function DeleteRdtFile: boolean;

function DeleteTspFile( fname : string ): boolean;

function DeleteFromMHStable( fname : string ): boolean;

function DeletePacketFile( fname : string ): boolean;

//function DeleteRandomFile( fname : string ): boolean;

function DeleteFiles( x : tstrings ): boolean;

function Delete_MHSof( fname : string ): boolean ;

function DeleteDerivedPatData( fname : string ) : boolean;

function EmptyDerivedPatTables : boolean;

function DeletePatDataBool : boolean;

implementation
uses uforalltsps, uvariables, ufileetcounts, utypes, sysutils, dialogs, ubasestats,
udatamodule, udirectorytools, controls, utabletools, FireDAC.Comp.Client;

function QuoteIdentSQLite(const Ident: string): string;
begin
  Result := '"' + StringReplace(Ident, '"', '""', [rfReplaceAll]) + '"';
end;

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

function ClearTableData(Table: TFDTable): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (Table.TableName = '') then
      Exit;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    if not ConnectionTableExists(Table.Connection, Table.TableName) then
      Exit(True);
    Table.Connection.ExecSQL('DELETE FROM ' + QuoteIdentSQLite(Table.TableName));
    if Table.Active then
      Table.Refresh;
    Result := True;
  except
    Exit(False);
  end;
end;

function DeleteFilteredRecordsFD(Table: TFDTable; const FieldName: string; const Value: string): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (Table.TableName = '') then
      Exit;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    if not ConnectionTableExists(Table.Connection, Table.TableName) then
      Exit(True);
    Table.Connection.ExecSQL(
      'DELETE FROM ' + QuoteIdentSQLite(Table.TableName) +
      ' WHERE ' + QuoteIdentSQLite(FieldName) + ' = :val',
      [Value]
    );
    if Table.Active then
      Table.Refresh;
    Result := True;
  except
    Exit(False);
  end;
end;

function OpenTableFD(Table: TFDTable; const TableName: string): Boolean;
begin
  Result := False;
  try
    if Table.Active and (Table.TableName = TableName) then
      Exit(True);
    Table.Close;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    Table.TableName := TableName;
    if not ConnectionTableExists(Table.Connection, TableName) then
      Exit(True);
    Table.Open;
    Result := True;
  except
    Exit(False);
  end;
end;

function DeletePatDataBool : boolean;
var i, j :integer;
begin
result := false;
try

   with dm.BaseTable do
   if ( active ) and ( not isempty ) and ( trim( fieldbyname('dataname').asstring ) <> '' ) then
      if not DeleteDerivedPatData( fieldbyname('dataname').asstring ) then exit;

except
 exit
end;
result := true;
end;

function Delete_MHSof( fname : string ): boolean ;
begin
result := false;
try
 if fileexists( getcurrentdir + SysDirName + fname + '_mhs.dat' ) then
  deletefile( getcurrentdir + SysDirName + fname + '_mhs.dat' );
except
 exit
end;
result := true;
end;

function DeleteDerivedPatData( fname : string ) : boolean;
var olddir : string; s : string;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not DeleteFilteredRecordsFD( dm.doubleseriestable, 'dataname', fname ) then exit;

  if not DeleteFilteredRecordsFD( dm.mhstable,          'dataname', fname ) then exit;

  if not DeleteFilteredRecordsFD( dm.packettable,       'dataname', fname ) then exit;

  if not DeleteFilteredRecordsFD( dm.mhsrandomtable,    'dataname', fname ) then exit;

 // if not deletefilteredrecords( dm.obspertable,       'dataname', fname ) then exit;

  if setprojectdir then
   if fileexists( fname + '_tsn.dat' ) then deletefile( fname + '_tsn.dat' );

finally
   setcurrentdir( olddir );
end;
except
 exit
end;
result := true;
end;

function EmptyDerivedPatTables : boolean;
var olddir : string; s : string;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not ClearTableData(dm.doubleseriestable) then exit;

  if not ClearTableData(dm.mhstable) then exit;

  if not ClearTableData(dm.packettable) then exit;

  if not ClearTableData(dm.mhsrandomtable) then exit;

  if not ClearTableData(dm.obspertable) then exit;

finally
   setcurrentdir( olddir );
end;
except
 exit
end;
result := true;
end;



function DeleteIndependentVarsFile: boolean;
var old : string;
begin
result := false;
try

 old := getcurrentdir;

try

 if not SetProjectDir then exit;

 with dm.IndepVarsTable do
 begin

  close;
  Connection := dm.FDConnection1;
  tablename    :=  'indepvartablename';

  if ConnectionTableExists(Connection, tablename) then
    Connection.ExecSQL('DROP TABLE ' + QuoteIdentSQLite(tablename));

 end;

 if fileexists( 'indepvartablename.dat' ) then
  showmessage('Deleting Independent Variables Table (indepvartablename.dat) failed');

 if fileexists( indepvartablename + '.txt' )
  then deletefile( indepvartablename + '.txt' );

 if fileexists( indepvartablename + '.txt' )
  then showmessage( 'Deleting ' + indepvartablename + '.txt failed' );

except
 exit
end;
finally
 setcurrentdir ( old );
end;
result := true;
end;
(*
function DeleteRdtFile: boolean;
var old : string;
begin
result := false;
try

 old := getcurrentdir;

try

 if not SetProjectDir then exit;

 with dm.RDT do
 begin

  close;

  databasename :=  getcurrentdir;
  tablename    :=  'rdt.dat';

  if exists then deletetable;

 end;

 if fileexists( 'rdt.dat' ) then
  showmessage('Deleting Raw Data Table (rdt.dat) failed');

except
 exit
end;
finally
 setcurrentdir ( old );
end;
result := true;
end;
*)

function Deletefiles( x : tstrings ): boolean;
var  i : integer;
begin
result := false;
try

 for i := 0 to x.Count - 1 do
  if fileexists( x[i] ) then
   deletefile( x[i] );

except
 exit
end;
result := true;
end;

function DeleteFromMHStable( fname : string ): boolean;
var old : string;
begin
result := false;
try

 old := getcurrentdir;

try

 if not SetSysDir then exit;

 if not OpenTableFD( dm.MHStable, projectname + '_mhs' ) then exit;

 if not DeleteFilteredRecordsFD( dm.MHStable, 'dataname', fname  ) then exit;

except
 exit
end;
finally
 setcurrentdir ( old );
end;
result := true;
end;

{
function DeletePatFile( fname : string ): boolean;
var old : string;
begin
result := false;
try

 old := getcurrentdir;

try

 if not setpatdir then exit;

 with dm.MHStable do
 begin

   close;

   databasename :=  getcurrentdir;
   tablename    :=  fname + '_mhs.dat';

   if exists then
   begin
    deletetable;
   end;

 end;

 if fileexists( fname + '_mhs.dat' ) then
  showmessage('Deleting pattern file failed');

except
 exit
end;
finally
 setcurrentdir ( old );
end;
result := true;
end;
}

function DeleteTspFile( fname : string ): boolean;
var old : string;
begin
result := false;
try

 old := getcurrentdir;

try

 if not SetSysDir then exit;

 if fileexists( fname + '.tsp' ) then
  sysutils.DeleteFile( fname + '.tsp' );

except
 exit
end;
finally
 setcurrentdir ( old );
end;
result := true;
end;

function DeletePacketFile( fname : string ): boolean;
var old : string;
begin
result := false;
try

 old := getcurrentdir;

try

 if not SetSysDir then exit;

 if fileexists( changefileext( fname + '_packets', '.pck') ) then
  sysutils.DeleteFile(  changefileext( fname + '_packets', '.pck' ) );

except
 exit
end;
finally
 setcurrentdir ( old );
end;
result := true;
end;


end.
