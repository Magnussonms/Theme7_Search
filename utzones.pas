unit utzones;

interface

uses types, utypes, FireDAC.Comp.Client;

function TzonesMHSDetection( aTable : TFDTable; scope : integer; maxp : extended): boolean;

function CreateTzonesTable( table : TFDTable; dbase, tablenam, inddef : string ): boolean;

//function FindTzones( x : tintegerdynarray; scrit : double; table : ttdbtable ): boolean;

function SelectTzoneIds( Table : TFDTable; filterstr : string) : boolean;

implementation
uses DB, udyntools, dialogs, ucitools, udistandtest, {ubintest2011,} uobspertools, udynlists, udatamodule,
     umhstools, sysutils, ushowprogress, forms, uio24;

var dslist : tdyndouble_series_list;

function QuoteIdentSQLite(const Ident: string): string;
begin
  Result := '"' + StringReplace(Ident, '"', '""', [rfReplaceAll]) + '"';
end;

function DeleteFilteredRecordsFD(Table: TFDTable; const FieldName: string; const Value: string): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (Table.TableName = '') then
      Exit;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    if not ConnectionTableExists(dm.FDConnection1, Table.TableName) then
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

function SelectTzoneIds( Table : TFDTable; filterstr : string) : boolean;
var i, j :integer; x : tintegerdynarray;
begin
result := false;
try

 // if not GetFilteredDSeries( dm.tzonestable, filterstr, 't1', 't2',ds ) then exit;

  if not GetFilteredIntegerSeries( dm.tzonestable, filterstr, 'id', x ) then exit;

  if length( x ) > 0 then
    with table {mhstable, mhsrandomtable} do
    begin

       if not active then exit;

       filtered := false;
       filter := filterstr;
       filtered := true;

       first;
       while not eof do
       begin

          if fieldbyname( 'selected' ).asboolean then
            if not inlist( x, fieldbyname( 'id' ).asinteger ) then
              fieldbyname( 'selected' ).asboolean := false;

         next;

       end;
  end;
except
 exit
end;
result := true;
end;

function CreateTzonesTable( table : TFDTable; dbase, tablenam, inddef  : string ): boolean;
begin
result := false;
try
 with table do
 begin
  Close;
  Connection := dm.FDConnection1;
  TableName  := tablenam;

  if ConnectionTableExists(dm.FDConnection1, TableName) then
    dm.FDConnection1.ExecSQL('DROP TABLE ' + TableName);

  FieldDefs.Clear;
  IndexDefs.Clear;
  FieldDefs.Add( 'dataname', ftstring, 128, true );
  FieldDefs.Add( 'id', ftinteger, 0, true );
  FieldDefs.Add( 'be', ftinteger, 0, true );
  FieldDefs.Add( 't1', ftinteger, 0, true );
  FieldDefs.Add( 't2', ftinteger, 0, true );
  FieldDefs.Add( 'n',  ftinteger,  0, true );

  IndexDefs.Add( 'tzoneindex', inddef, [ ixcaseinsensitive, ixprimary ] );

  CreateTable;
  Open;

 end;
except
 exit
end;
result := true;
end;

function  GetTZones( x : tintegerdynarray; crit : extended;
                         var tzones : tdyndouble_series; var nnarr : tintegerdynarray ) : boolean;
var i, Nabtemp, Lentemp, start, t1, t2 , nn: integer; ptemp : double;
begin
result := false;
nn := 0;
ptemp := 0;
try

 finalize( tzones[ 0 ] );
 finalize( tzones[ 1 ] );
 finalize( nnarr );

 if ( length( x ) < 2 ) then exit;

 start := 0;
 while start <= high( x ) do
 begin

    t1 := x[ start ];
    t2 := -1;

    for i := start to high( x ) do
    begin

      nabtemp := i - start + 1;
      lentemp := x[ i ] - x[ start ] + 1;

      ptemp := 678;
      if ( nabtemp > 0 ) and ( lentemp > 0 ) then
        ptemp := GeneralTestESBPCSDaniel( length( x ), nabtemp, lentemp / fgetobstime );

      if ptemp <= crit then
      begin
        t2 := x[ i ];
        nn := nabtemp;
      end
      else break;

      if ( t2 > -1 ) and ( ptemp > crit ) then break;

    end;

    if t2 > -1 then
    begin
      addint( tzones[ 0 ], t1 );
      addint( tzones[ 1 ], t2 );
      addint( nnarr, nn );
      if ptemp > crit
       then start := i
       else start := i + 1;
    end
    else
     inc( start )

 end;
except
 exit
end;
result := true;
end;



(*function FindTzones( x : tintegerdynarray; scrit : double; table : ttdbtable ): boolean;
var i : integer; tzones : tdyndouble_series;
begin
result := false;
try

  if not GetTZones( x, scrit, tzones ) then exit;

  with table do
  begin
   for i := 0 to high( tzones[ 0 ] ) do
    appendrecord( [ dm.basetable.fieldbyname('dataname').asstring, tzones[ 0, i ], tzones[ 1, i ] ] );
  end;

except
 exit
end;
result := true;
end;
*)

function SearchTzones( table : TFDTable; filterstr : string; maxp : extended ): boolean;
var i, j, id, nofnode, firstpatid : integer; tzonesarr : tdyndouble_series; hastzone : boolean;
freqarr : tintegerdynarray;
begin
result := false;
try

 if not DeleteFilteredRecordsFD( dm.tzonestable, 'dataname', dm.basetable.fieldbyname('dataname').asstring ) then exit;

 with table do  //mhstable {or mhsrandomtable}
  if not isempty then
  begin

    filtered := false;
    filter   := filterstr;
    filtered := true;

    first;
    firstpatid := fieldbyname('id').asinteger;

    while not eof do
    begin
      if fieldbyname('selected').asboolean then
      begin

         id      := fieldbyname('id').asinteger;
         nofnode := fieldbyname('n').asinteger;

         if nofnode <> length( dslist[ id - firstpatid, 0 ] ) then exit;

         hastzone := false;
         for i := 0 to 1 do
         begin

             if not Gettzones( dslist[ id - firstpatid, i ], maxp, tzonesarr, freqarr ) then exit;

             if length( tzonesarr[ 0 ] ) > 0 then
             begin
              hastzone := true;
              for j := 0 to high( tzonesarr[ 0 ] ) do
                dm.tzonestable.appendrecord( [ dm.basetable.fieldbyname('dataname').asstring, id, i, tzonesarr[ 0, j ], tzonesarr[ 1, j ], freqarr[ j ]] );
             end;

         end;
         edit;
         fieldbyname('selected').asboolean := hastzone;
       end;
      next; // next mhs(random)table
   end;

   filtered := false;
end;

except
 exit
end;
result := true;
end;

function TzonesMHSDetection( aTable : TFDTable; scope : integer; maxp : extended): boolean;
var i, j, firstpatid, id, nofnode, kinds, loops, start : integer;
 dname : string; sub : string;
begin
result := false;
try
 try

 if not CreateTzonesTable( dm.tzonestable, projectpath + SysDirName, 'tzonestable', 'dataname;id;be;t1' ) then exit;

 if not dm.basetable.active then exit;
 if not aTable.active then exit;

 fshowprogress.show;

 with dm.basetable do
 begin
   if scope > 0 then first;
   while not eof do
   begin

      dname := dm.basetable.fieldbyname('dataname').asstring;
      sub := 'dataname = ' + quotedstr( dname );

      with fshowprogress do
      begin
       label1.caption := dname;
       progressbar2.max := recordcount;
       progressbar2.position := 0;
       progressbar2.show;

       label1.show;
       label2.hide;
       label3.hide;
      end;

      kinds := 0;
      loops := 0;
      start := 0;
      if aTable = dm.mhsrandomtable then
      with aTable do
      begin
        last;
        kinds := fieldbyname('kind').asinteger;
        loops := fieldbyname('loop').asinteger;
        start := 1;
      end;

      fshowprogress.progressbar1.min := 0;
      fshowprogress.progressbar1.max := kinds * loops;
      if start =  1 then
      with fshowprogress.label2 do
      begin
       caption := 'analyzing random data results';
       show;
      end;
      application.processmessages;

      for i := start to kinds do
       for j := start to loops do
       begin

          if start = 1 then
           fshowprogress.progressbar1.position := i * j;
          application.processmessages;

          sub := 'dataname = ' + quotedstr( dname );

          if start = 1 then
          begin
           sub := sub + ' and kind = ' + quotedstr( inttostr( i ) );
           sub := sub + ' and loop = ' + quotedstr( inttostr( j ) );
          end;

          if start = 0 then
            if not UpTableDoubleSeriesList( dm.doubleseriestable,       sub, dslist ) then exit;
          if start = 1 then
            if not UpTableDoubleSeriesList( dm.randomdoubleseriestable, sub, dslist ) then exit;

          if not SearchTzones( aTable, sub, maxp ) then exit;

        end;
      if scope = 0 then
      begin
        result := true;
        exit;
      end;
    fshowprogress.progressbar2.position := recno;
    application.processmessages;
    next;
   end;
 end;
 if aTable.state in [ dsedit ] then
 begin
  aTable.post;
  aTable.edit;
 end;
finally
  aTable.filtered := false;
  fshowprogress.hide;
  dm.tzonestable.close;
end;
except
 exit;
end;
result := true;
end;
end.
