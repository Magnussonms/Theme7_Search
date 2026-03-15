unit uetcounts;
// INdependent

interface

uses utypes, classes, ueventtools;

//function OpenOrCreate_EventTypeFileCountTable( new : boolean ) : boolean;

function GenEventTypeFileCountTable: boolean;
function GenClassFileCountTable: boolean;
function GenItemsFileCountTable: boolean;

function CheckEtcountsarr : boolean;

function MergeETlist2ProjectEtTable( emptythetable : boolean ) : boolean;

function  EventTypeTable2Etcountarr : boolean;
procedure SetSelect( i : integer; val : boolean );
function  IndexInEtcountarr( s : string ): integer;
procedure IncDecCountRec( i, n1, n2, n3 : integer; add : boolean  );
function  AddEtRec( var countarr : tetcountarr; sel, canlump, xrand : boolean; s : string; n1, qmin, qmax : integer;
                         qmean, qstd, qmedian, qmode : extended; n2, n3, n4 : integer) : boolean;

var EventTypeTableCopyArr : Tetcountarr;

implementation
uses ustringlist, udmictoo, udatamodule, DB, FireDAC.Comp.Client, udataiotools, urawdata, uobspertools, ubpfunctions, uvariables,
uthegrid, Dialogs, upromeminifile, SysUtils, uforalltsps, udirectorytools, udynlists,
utabletools, uindextools, uio24, variants;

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

procedure PrepareTable(table: TFDTable; const TableName: string);
begin
  if table.Connection = nil then
    table.Connection := dm.FDConnection1;
  table.TableName := TableName;
end;

function OpenIfExists(table: TFDTable; const TableName: string): Boolean;
begin
  Result := False;
  table.Close;
  PrepareTable(table, TableName);
  if not ConnectionTableExists(table.Connection, table.TableName) then
    Exit;
  table.Open;
  Result := True;
end;

procedure DropTableIfExists(const Conn: TFDCustomConnection; const TableName: string);
begin
  if ConnectionTableExists(Conn, TableName) then
    Conn.ExecSQL('DROP TABLE IF EXISTS ' + QuoteIdentSQLite(TableName));
end;

procedure ClearTableData(table: TFDTable);
var
  conn: TFDCustomConnection;
  wasActive: Boolean;
begin
  conn := table.Connection;
  if conn = nil then
    Exit;
  wasActive := table.Active;
  if wasActive then
    table.Close;
  conn.ExecSQL('DELETE FROM ' + QuoteIdentSQLite(table.TableName));
  if wasActive then
    table.Open;
end;

function StringColumnToListFD(table: TFDTable; const colname: string; list: TStrings; repeats: Boolean): Boolean;
begin
  Result := False;
  try
    list.Clear;
    if not table.Active then
      Exit;

    table.First;
    while not table.Eof do
    begin
      if (Trim(table.FieldByName(colname).AsString) <> ':') and
         (Trim(table.FieldByName(colname).AsString) <> '&') then
      begin
        if repeats then
          list.Add(table.FieldByName(colname).AsString)
        else if list.IndexOf(table.FieldByName(colname).AsString) = -1 then
          list.Add(table.FieldByName(colname).AsString);
      end;
      table.Next;
    end;
  except
    Exit;
  end;
  Result := True;
end;

function StringListToNewTableFD(list: TStrings; tabledest: TFDTable; const tablenam, FirstColToAdd: string;
  prefix: char; fieldwidth: integer): Boolean;
var
  i, ix: Integer;
  temp: TStringList;
begin
  Result := False;
  temp := TStringList.Create;
  try
    temp.Assign(list);
    if GetListMaxStringLength(temp, ix) > 40 then
    begin
      ShowMessage('Length of string in list > database max column name length: ' + temp[ix]);
      Exit;
    end;

    if not ReplaceNonalphaNumericsInList(temp, '0123456789_', '_') then
      Exit;
    if not PrefixLeadingNumericsInList(temp, prefix) then
      Exit;

    tabledest.Close;
    PrepareTable(tabledest, tablenam);
    DropTableIfExists(tabledest.Connection, tabledest.TableName);

    tabledest.FieldDefs.Clear;
    if FirstColToAdd <> '' then
      tabledest.FieldDefs.Add(FirstColToAdd, ftString, fieldwidth, True);

    for i := 0 to temp.Count - 1 do
      tabledest.FieldDefs.Add(temp[i], ftInteger, 0, False);

    tabledest.CreateTable;
    tabledest.Open;
  finally
    temp.Free;
  end;
  Result := True;
end;

function StringColumnToNewTableFD(tablesource, tabledest: TFDTable; const tablenam, dir, colname,
  FirstColToAdd: string; prefix: char): Boolean;
var
  temp: TStringList;
begin
  Result := False;
  temp := TStringList.Create;
  try
    if not StringColumnToListFD(tablesource, colname, temp, False) then
      Exit;
    if not StringListToNewTableFD(temp, tabledest, tablenam, FirstColToAdd, prefix, maxeventlength) then
      Exit;
  finally
    temp.Free;
  end;
  Result := True;
end;

function GenEventTypeFileCountTable: boolean;
var i, j :integer; dnamelist : tstringlist; s, v : string;
begin
result := false;
try

 dnamelist := tstringlist.Create;
 if not OpenIfExists(dm.ETcountsTable, 'FileETcounts') then exit;

 if not StringColumnToListFD( dm.ETcountsTable, 'dataname', dnamelist, false) then exit;

 if not StringColumnToNewTableFD( dm.EventTypeTable, dm.TempCountTable, 'temp', syspath, 'eventtype', 'dataname', 'v' )
       then showmessage('Table creation failed' );

 with dm.TempCountTable do
 for i := 0 to dnamelist.Count -1 do
 begin
   appendrecord( [ dnamelist[i] ] );
   edit;
   for j := 1 to fieldCount - 1 do
    fields[ j ].asinteger:= 0;
 end;

 dm.TempCountTable.edit;

 with dm.ETcountsTable do
 begin
  if not OpenIfExists(dm.ETcountsTable, 'FileETcounts') then exit;
  if isempty then exit;

  try

    first;
    while not eof do
    begin
     s := fieldbyname( 'dataname' ).AsString;
     if s <> dm.TempCountTable.fieldbyname( 'dataname' ).AsString then
      if not dm.TempCountTable.locate('dataname', s, [locaseinsensitive] ) then exit;

     v := fieldbyname('eventtype').AsString;
     ReplaceCharAbyB( v, ',', '_' );
     dm.TempCountTable.edit;
     dm.TempCountTable.fieldbyname( v ).AsInteger := fieldbyname('N').AsInteger;

     next;
    end;

   finally
    freeandnil( dnamelist );
   end;

   with dm.TempCountTable do
   begin
    if state in [dsedit]
     then post;
    close;
   end;
 end;

except
 exit
end;
result := true;
end;

function GenClassFileCountTable: boolean;
var i, j, k :integer; dnamelist, temp : tstringlist; s, v, c : string;
begin
result := false;
try

 dnamelist := tstringlist.Create;
 if not StringColumnToListFD( dm.ETcountsTable, 'dataname', dnamelist, false) then exit;

 with dm.TempCountTable do
 begin
   close;
   PrepareTable(dm.TempCountTable, 'classfilecounts');
   DropTableIfExists(dm.TempCountTable.Connection, dm.TempCountTable.TableName);
   FieldDefs.Clear;
   FieldDefs.Add('dataname', ftString, 255, True);
   for I := 0 to vvtclassnames.Count - 1 do
     FieldDefs.Add(vvtclassnames[i], ftString, 64, False);
   CreateTable;
   Open;
 end;

 with dm.TempCountTable do
  for i := 0 to dnamelist.Count -1 do
  begin
   appendrecord( [ dnamelist[i] ] );
   edit;
   for j := 1 to fieldCount - 1 do
     fields[ j ].asinteger := 0;
  end;

 temp := tstringlist.Create;

 with dm.ETcountsTable do
 begin
  if not OpenIfExists(dm.ETcountsTable, 'FileETcounts') then exit;
  if isempty then exit;

  try

    first;
    while not eof do
    begin
     s := fieldbyname( 'dataname' ).AsString;
     if s <> dm.TempCountTable.fieldbyname( 'dataname' ).AsString then
      if not dm.TempCountTable.locate('dataname', s, [locaseinsensitive] ) then exit;

     v := fieldbyname('eventtype').AsString;
     //ExtractTokensS( v, ',', '"', false, temp );

     string2list( v, ',', temp, false ); // Berlin

     for i := 0 to temp.Count -1 do
     if temp[i] <> '' then     
     begin
       if not GetClassNameofItem( temp[ i ], vvtclassnames, c ) then exit;
       dm.TempCountTable.edit;
       k := 0;
       if dm.TempCountTable.fieldbyname( c ).value <> null then
         k := dm.TempCountTable.fieldbyname( c ).AsInteger;
       dm.TempCountTable.fieldbyname( c ).AsInteger := k + fieldbyname('N').AsInteger;
     end;

     next;
    end;

   finally
    freeandnil( dnamelist );
    freeandnil( temp );
   end;

   with dm.TempCountTable do
   begin
    if state in [dsedit]
     then post;
   end;
 end;

except
 exit
end;
result := true;
end;

function GenItemsFileCountTable: boolean;
var i, j, k :integer; dnamelist, temp : tstringlist; s, v : string;
begin
result := false;
try

 dnamelist := tstringlist.Create;
 if not OpenIfExists(dm.ETcountsTable, 'fileetcounts') then exit;
 if not StringColumnToListFD( dm.ETcountsTable, 'dataname', dnamelist, false ) then exit;

 with dm.TempCountTable do
 begin
   close;
   PrepareTable(dm.TempCountTable, 'Itemfilecounts');
   DropTableIfExists(dm.TempCountTable.Connection, dm.TempCountTable.TableName);
   FieldDefs.Clear;
   FieldDefs.Add('dataname', ftString, 255, True);
   for I := 0 to vvtitemslist.Count - 1 do
     FieldDefs.Add(vvtitemslist[i], ftString, 64, False);
   CreateTable;
   Open;
 end;

 with dm.TempCountTable do
   for i := 0 to dnamelist.Count -1 do
   begin
      appendrecord( [ dnamelist[i] ] );
      edit;
      for j := 1 to fieldcount - 1 do
       fields[j].asinteger := 0;
   end;

 temp := tstringlist.Create;

 with dm.ETcountsTable do
 begin
  if not OpenIfExists(dm.ETcountsTable, 'FileETcounts') then exit;
  if isempty then exit;

  try

    first;
    while not eof do
    begin

       s := lowercase( fieldbyname( 'dataname' ).AsString );

       if s <> dm.TempCountTable.fieldbyname( 'dataname' ).AsString then
        if not dm.TempCountTable.locate('dataname', s, [locaseinsensitive] ) then exit;

       v := fieldbyname('EventType').AsString;
      //ExtractTokensS( v, ',', '"', false, temp );

       string2list(  v, ',', temp, false ); // Berlin

       for i := 0 to temp.Count -1 do
         if temp[ i ] <> '' then
           begin

             dm.TempCountTable.edit;
             k := 0;

             if dm.TempCountTable.fieldbyname( temp[ i ] ).value <> null then
               k := dm.TempCountTable.fieldbyname( temp[i] ).AsInteger;

             dm.TempCountTable.fieldbyname( temp[ i ] ).AsInteger := k + fieldbyname('N').AsInteger;

           end;

       next;
    end;

   finally
    freeandnil( dnamelist );
    freeandnil( temp );
   end;

   with dm.TempCountTable do
   begin
    if state in [dsedit]
     then post;
   end;
 end;

except
 exit
end;
result := true;
end;

function CheckEtcountsarr : boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to eventtypelist.count-1 do
    if IndexInEtcountarr( eventtypelist[i] ) = -1 then exit;

except
 exit
end;
result := true;
end;

function EventTypeTable2Etcountarr : boolean;
begin
result := false;
try

 finalize( EventTypeTableCopyArr );

 with dm.EventTypeTable do
 begin
   if not OpenIfExists(dm.EventTypeTable, 'eventtypetable') then exit;
   if isempty then exit;

   try
     disablecontrols;
     first;

     while not eof do
     begin
      AddEtRec( EventTypeTableCopyArr, fields[1].asstring = 'Y', fields[2].asstring = 'Y',
                fields[3].asstring = 'Y',
                fields[0].AsString,
                fields[4].asinteger, fields[5].asinteger, fields[6].asinteger, fields[7].asfloat,
                fields[8].asfloat, fields[9].Asfloat, fields[10].Asfloat, fields[11].asinteger,
                fields[12].asinteger, fields[13].Asinteger );
      next;
     end;

    finally
     first;
     enablecontrols;
    end;

  end;

except
 exit
end;
result := true;
end;

{function UpdateETcounts( dn : string ): boolean;
var i, j : integer;
begin
result := false;
try

 if not ReadRawTsp( dn ) then exit;

 for i := 0 to nprim-1 do
 begin
   j := IndexInEtcountarr( eventtypelist[ i ] );
   if j = -1
    then AddEtrec( true, true, eventtypelist[ i ], nofnode( i+1), nodeinperiods( i+1 ), 1 )
    else IncDecCountRec( j, nofnode( i+1 ), nodeinperiods( i+1 ), 1, true )
 end;

except
 exit;
end;
result := true;
end;
}


procedure SetSelect( i : integer; val : boolean );
begin
 EventTypeTableCopyArr[ i ].selected := val;
end;

function IndexInEtcountarr( s : string ): integer;
var i : integer;
begin
result := -1;
try
if length( EventTypeTableCopyArr ) < 1 then exit;
for i := 0 to high( EventTypeTableCopyArr ) do
 with EventTypeTableCopyArr[ i ] do
  if lowercase( s  ) = lowercase( eventtypename ) then
  begin
   result := i;
   exit;
  end;
 // showmessage('eventtypename: ' + s + ' not found' );
except
 exit;
end;
end;

function  AddEtRec( var countarr : tetcountarr; sel, canlump, xrand : boolean; s : string; n1, qmin, qmax : integer;
                         qmean, qstd, qmedian, qmode : extended; n2, n3, n4 : integer) : boolean;

var v : Tetcountrec;
begin
result := false;
try
with v do
 begin

  selected := sel;

  canbelumped := canlump;

  xrandomize := xrand;

//  randomizerotate  := rand2;

  eventtypename := s;

  Ninproject       := n1;
  Nsamples         := n2;
  Ndatanames       := n3;
  Percentdatanames := n4;

  wmin    := qmin;
  wmax    := qmax;
  wmean   := qmean;
  wstd    := qstd;
  wmedian := qmedian;
  wmode   := qmode;

end;
except
 exit
end;
result := AddETcountrec( countarr, v );
end;

procedure IncDecCountRec( i, n1, n2, n3 : integer; add : boolean );
begin
 with EventTypeTableCopyArr[i] do
 if add then
 begin
  inc( ninproject, n1 );
  inc( nsamples, n2 );
  inc( ndatanames, n3 );
 end
 else
 begin
  dec( ninproject, n1 );
  dec( nsamples, n2 );
  dec( ndatanames, n3 );
 end;
end;

function MergeETlist2ProjectEtTable( emptythetable : boolean ) : boolean;
var i : integer; //somelist : tstringlist;
begin
result := false;
try

 //somelist := tstringlist.create;

 //EventTypeTable2List( somelist );

 with dm.EventTypeTable do
 begin

   close;
   open;

   try
     disablecontrols;

    if emptythetable then ClearTableData(dm.EventTypeTable);

     if length(EventTypeTableCopyArr) > 0 then
       for i := 0 to high(EventTypeTableCopyArr) do
        with EventTypeTableCopyArr[ i ] do
         if projecteventtypes.IndexOf( lowercase( eventtypename )) = -1
          then appendrecord( [ true, eventtypename, ninproject, nsamples, ndatanames, canbelumped ] );

    finally
     //freeandnil( somelist );
    end;

   if not EventTypeTable2Etcountarr then exit;
 end;

except
  exit;
end;
result := true;
end;



end.
