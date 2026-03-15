unit umarkers2012;

interface

uses types, utypes, classes, dialogs;

const

   minpatlength = 2;

// function MarkerRecsValueIndex( varname, val : string ): integer;

function GetDatanameMarkers( percent, position : integer; markerslist : TStrings ) : boolean;

function MarkerPatSelector( markername : string; percent, position : integer ) : boolean;

function MarkertableIDs2Arr( var idsarr : tintegerdynarray ) : boolean;

function SelectBpAndMHSfromMarkertable: boolean;

function RawMakerValues2MarkerTable( dname : string ) : boolean;

function ForCurrentOrAllBaseTableLines( f : Tfilefunction ) : boolean;

var

  diffmarkedlist : tintegerdynarray;

  crit, ndiff : integer;


implementation
uses DB, uvariables, urawdata, udynlists, ubpfunctions, utruth, udatamodule, forms, utabletools,
sysutils, umhstools, uselbuftools, ufsetscope, ucreatetables, uforalltsps,
uselectiontools, ubasestats, utabletoolsmixed, FireDAC.Comp.Client;

// FireDAC-compatible helpers to avoid TTdbTable type dependency
function ApplyFilter(Table: TDataSet; const FilterString: string): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (not Table.Active) or Table.IsEmpty then
      Exit(True);
    Table.DisableControls;
    try
      Table.Filtered := False;
      Table.Filter := FilterString;
      Table.Filtered := True;
    finally
      Table.EnableControls;
    end;
    Result := True;
  except
    Exit(False);
  end;
end;

function StringColumnToStringsFD(Table: TDataSet; const FieldName: string; List: TStrings; AllowRepeats: Boolean): Boolean;
var
  bm: TBookmark;
  val: string;
begin
  Result := False;
  try
    if (Table = nil) or (not Table.Active) or Table.IsEmpty then
    begin
      List.Clear;
      Exit(True);
    end;
    Table.DisableControls;
    bm := Table.Bookmark;
    try
      List.BeginUpdate;
      try
        List.Clear;
        Table.First;
        while not Table.Eof do
        begin
          val := Table.FieldByName(FieldName).AsString;
          if AllowRepeats or (List.IndexOf(val) < 0) then
            List.Add(val);
          Table.Next;
        end;
      finally
        List.EndUpdate;
      end;
    finally
      if Table.BookmarkValid(bm) then
        Table.Bookmark := bm;
      Table.EnableControls;
    end;
    Result := True;
  except
    Exit(False);
  end;
end;

// Simple membership check to avoid var-parameter constraints
function IntInArray(const arr: tintegerdynarray; v: integer): Boolean;
var
  i: Integer;
begin
  Result := False;
  for i := 0 to High(arr) do
    if arr[i] = v then
      Exit(True);
end;

function SelectListedIdsExclusivelyFD(Table: TFDTable; const DataName: string; IdsArr: tintegerdynarray): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (not Table.Active) then Exit;
    Table.DisableControls;
    try
      Table.Filtered := False;
      Table.Filter := 'dataname = ' + QuotedStr(DataName);
      Table.Filtered := True;
      Table.First;
      while not Table.Eof do
      begin
        if Table.FieldByName('selected').AsBoolean then
        begin
          Table.Edit;
          Table.FieldByName('selected').AsBoolean :=
            IntInArray(IdsArr, Table.FieldByName('id').AsInteger);
        end;
        Table.Next;
      end;
    finally
      Table.Filtered := False;
      Table.EnableControls;
    end;
    Result := True;
  except
    Exit(False);
  end;
end;

function OpenFDTable(Table: TFDTable; const TableName: string): Boolean;
begin
  Result := False;
  try
    if Table.Active and (Table.TableName = TableName) then
      Exit(True);
    Table.Close;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    Table.TableName := TableName;
    // If table does not exist, just skip opening; caller can proceed.
    try
      Table.Open;
    except
      // ignore open failures due to non-existent table
    end;
    Result := True;
  except
    Exit(False);
  end;
end;

function ClearFDTableData(Table: TFDTable): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (Table.TableName = '') then
      Exit(True);
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    // Best-effort clear; ignore if table is missing
    try
      Table.Connection.ExecSQL('DELETE FROM ' + '"' + Table.TableName + '"');
    except
      // ignore missing table
    end;
    if Table.Active then
      Table.Refresh;
    Result := True;
  except
    Exit(False);
  end;
end;

function GetDatanameMarkers( percent, position : integer; markerslist : TStrings ) : boolean;
var i : integer; idsarr : tintegerdynarray; s : string; bm : tbookmark;
begin
result := false;
try

 s := '( dataname = ' + quotedstr( dm.BaseTable.FieldByName('dataname' ).AsString ) + ' ) ' ;

 s := s + ' and ';

 s := s + '( Percent >= ' + quotedstr( inttostr( percent )) + ' ) ';

 if position > 0
      then s := s  + ' and ( ' + ' marker_pos = ' + quotedstr( inttostr( position - 1 )) + ' )';

 if not ApplyFilter( dm.markertable, s ) then exit;

 if not StringColumnToStringsFD( dm.markertable, 'marker', markerslist, false ) then exit;

 currentonly   := true;

except
 exit;
end;
result := true;
end;

function MarkerPatSelector( markername : string; percent, position : integer ) : boolean;
var i : integer; idsarr : tintegerdynarray; s : string; bm : tbookmark;
begin
result := false;
try

 s := '( dataname = ' + quotedstr( dm.BaseTable.FieldByName('dataname' ).AsString ) + ' ) ';

 s := s + ' and ';

 s := s + ' ( marker = ' + quotedstr( markername ) + ' ) ';

 s := s + ' and ';

 s := s + '( Percent >= ' + quotedstr( inttostr( percent )) + ' ) ';

 if position > 0
      then s := s  + ' and ( ' + ' marker_pos = ' + quotedstr( inttostr( position - 1 )) + ' )';

 if not ApplyFilter( dm.markertable, s ) then exit;

 if dm.markertable.RecordCount = 0 then
 begin
  showmessage('There are no patterns for the selected criteria');
  result := true;
  exit;
 end;

 if not MarkerTableIDs2Arr( idsarr ) then exit;

 if not SelectListedIdsExclusivelyFD( dm.MHStable, dm.BaseTable.FieldByName('dataname').asstring, idsarr ) then exit;

 if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

 UpdateBpSelection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, true );

 BPselection2SortedArr( nprim+1, nnodes );

 currentonly   := true;

except
 exit;
end;
result := true;
end;


(*
function MarkerRecsValueIndex( varname, val : string ): integer;
var i :integer;
begin
result := -1;
try

 for I := 0 to High( markerrecs ) do
  with markerrecs[ i ] do
  begin
    result := i;

    if ( varname = 'dname' ) and ( dname = val ) then exit;
    if ( varname = 'markername' ) and ( markername = val ) then exit;

    if ( varname = 'mprecent' ) and ( mpercent = strtoint( val ) ) then exit;
    if ( varname = 'markerpos' ) and ( markerpos = strtoint( val ) ) then exit;

  end;

except
 exit
end;
result := -1;
end;
*)


function GetValuePos( x : tintegerdynarray; v : integer ): integer;
var i, j :integer;
begin
result := -1;
try

  if length( x ) < 1 then exit;

  if not inlist( x, v ) then exit;

  if v = x[ 0 ] then
  begin
   result := 0;
   exit;
  end;

  if v = x[ high( x ) ] then
  begin
   result := 2;
   exit;
  end;

  result := 1;

except
 exit
end;
end;

function RawMakerValues2MarkerTable( dname : string ): boolean;
var i, j, markerpercent :integer; s, currdn : string; arr : Tintegerdynarray;
begin
// See UpIdsInPatsDir for the creation of AllIdsInPatsDir
result := false;
try

 dm.markertable.filtered := false;

 dm.markertable.edit;

 // Note that here patterns can be patterns also; i = 1..nnodes:

 for i := 1 to nnodes {nprim} do
   for j := 0 to high( IdsInPatsDir[ i ] ) do
   begin

     markerpercent := round( ( nofnode( IdsInPatsDir[ i, j ] ) / nofnode( i )) * 100. );

     if bp[ IdsInPatsDir[ i, j ] ]^.selected then
     begin

       GetTerminalIdsList( IdsInPatsDir[ i, j ], arr );

       if i <= nprim
        then s := eventtypelist[ i-1 ]
        else s := inttostr( i );

       dm.markertable.AppendRecord( [ dname, s, i, length( IdsInPatsDir[ i ] ), GetValuePos( arr, i ),
                                      IdsInPatsDir[ i, j ], bp[ IdsInPatsDir[ i, j ] ]^.len,
                                      markerpercent ] );

     end;
   end;
except
 exit
end;
result := true;
end;

function SelectBpAndMHSfromMarkertable: boolean;
var i, j :integer;
begin
result := false;
try

  for i := 1 to nnodes do
    unselect( i );

  with dm.markertable do
  begin
  try
    disablecontrols;
    if not isempty then
    begin
      first;
      while not eof do
      begin

         bp[ fieldbyname('pattern_id').AsInteger ].selected := true;

         bp[ fieldbyname('marker_id').AsInteger ].selected := true;

        next;
      end;
    end;
  finally
    first;
    enablecontrols;
  end;
  end;

  updatemhsselection( dm.MHStable, dm.basetable.fieldbyname('dataname').asstring, true );

except
 exit
end;
result := true;
end;

function MarkertableIDs2Arr( var idsarr : tintegerdynarray ) : boolean;
begin
result := false;
try

  finalize( idsarr );

  with dm.markertable, fieldbyname( 'pattern_id' ) do
  begin
  try
    disablecontrols;
    if not isempty then
    begin
      first;
      while not eof do
      begin

        if not addint( idsarr, asinteger ) then exit;

        next;
      end;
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



{function BpSelectMarkedId( markerstr : string; crit : integer; var nsel : integer ): boolean;
var s, currentdn : string; x : tintegerdynarray;
begin
result := false;
try

  finalize( x );
  nsel := 0;

  with dm.worktable do
  begin
    close;
    // FireDAC: use shared connection instead of directory path
    Connection := dm.FDConnection1;
    tablename    := 'markerselectiontable';

    if exists then open;

    try

      if not isempty then
      begin

        SelUnselBpIds( nprim+1, nnodes, true );

        if recordcount > 0 then
        begin

            first;

            while not eof do
            begin
//               if bp[ fieldbyname('markedid').AsInteger ]^.indep then
               begin
                 bp[ fieldbyname('markedid').AsInteger ]^.selected := true;
                 if not addintifnew( x, fieldbyname('markedid').AsInteger ) then exit;
               end;
             next;
            end;

        end;

      end;

      finally
        refresh;
        first;
        nsel := length( x );
        finalize( x );
        enablecontrols;
      end;

end;
except
 exit
end;
result := true;
end;
}
{function SelectMarkedPatterns( c : integer ) : boolean;
var i, j : integer;
begin
result := false;
try

  if not SelectMarkedPats( -1, c ) then exit;

  if not updatemhsselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').asstring ) then exit;

except
 exit;
end;
result := true;
end;}


function DataNameMarkerValues2Table( dname : string ) : boolean;
var i, j, nselpats, totoccs : integer; s : string;
begin
result := false;
try

 if nnodes > nprim then
  if countselectedids( nprim+1, nnodes ) > 0 then
 begin

   nselpats := countselectedids( nprim+1, nnodes );
   totoccs  :=  GetTotOccsOfSelectedIds( nprim+1, nnodes );

   if not RawMakerValues2MarkerTable( dname ) then exit;

 end;
except
 exit
end;
result := true;
end;

function ForCurrentOrAllBaseTableLines( f : Tfilefunction ) : boolean;
var i, j :integer; z : double; xfunc : Tfilefunctionarray;
begin
result := false;
try

 if not OpenFDTable( dm.markertable, 'markerselectiontable' ) then exit;
 if not ClearFDTableData( dm.markertable ) then exit;

 finalize( xfunc );
 if not addfilefunction( xfunc, f ) then exit;

 case fsetscope.ScopeGr.ItemIndex of

   0 : if not ForEachLine( xfunc, true, true, {true,} false, false, false ) then exit;

   1 : if not ForEachLine( xfunc, false, true, {true,}false, false, false ) then exit;

  else exit;
 end;

except
 exit
end;
result := true;
end;

end.


