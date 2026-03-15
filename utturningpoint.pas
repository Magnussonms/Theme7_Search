unit utturningpoint;

interface

uses types, DB, Tdbdataset, utypes, FireDAC.Comp.Client;

function CreateTturningpointTable( table : ttdbtable; dbase, tablenam, inddef  : string ): boolean; overload;
function CreateTturningpointTable( table : TFDTable; dbase, tablenam, inddef  : string ): boolean; overload;

function TturningpointMHSDetection( tbl : FireDAC.Comp.Client.TFDTable; scope : integer; maxp : extended): boolean;

implementation
uses udatamodule, ushowprogress, sysutils, forms, umhstools, uobspertools, uio24,
uvarioustools, udistandtest, {ubintest2011,} utabletools, udoubleseries, udynlists;

var dslist : tdyndouble_series_list;

function UpDoubleSeriesListLocal(tbl: FireDAC.Comp.Client.TFDTable; filterstr: string; var x: Tdyndouble_Series_List): boolean;
var idx: integer;
begin
  Result := false;
  try
    if not InitDoubleSeriesList(x) then Exit;
    idx := -1;
    with tbl do
    begin
      if not Active then Exit;
      DisableControls;
      try
        Filtered := False;
        Filter := filterstr;
        Filtered := True;
        First;
        while not EOF do
        begin
          if FieldByName('id').AsInteger <> idx then
          begin
            SetLength(x, Length(x) + 1);
            idx := FieldByName('id').AsInteger;
          end;
          if not AddInt(x[High(x), 0], FieldByName('t1').AsInteger) then Exit;
          if not AddInt(x[High(x), 1], FieldByName('t2').AsInteger) then Exit;
          Next;
        end;
      finally
        Filtered := False;
        EnableControls;
      end;
    end;
    Result := true;
  except
    Exit;
  end;
end;

function CreateTturningpointTable( table : ttdbtable; dbase, tablenam, inddef  : string ): boolean;
begin
result := false;
try

 with table do
 begin
  close;
  databasename := dbase;
  tablename    := tablenam;

  if exists
   then deletetable;

  with fielddefs do
  begin
    clear;
    add( 'dataname',    ftstring, 128, true );
    add( 'IdAffected',  ftinteger, 0, true );
    add( 'beforeafter', ftinteger, 0, true );
    add( 'turnpercent', ftinteger, 0, true );
    add( 't',           ftinteger, 0, true );
  end;

  with indexdefs do
  begin
   clear;
   add( tablename + 'index', inddef, [ ixcaseinsensitive, ixprimary ] );
  end;

  createtable;
  open;

 end;
except
 exit
end;
result := true;
end;

function CreateTturningpointTable( table : TFDTable; dbase, tablenam, inddef  : string ): boolean;
begin
  Result := False;
  try
    if table = nil then Exit;
    with table do
    begin
      Close;
      Connection := dm.FDConnection1;
      TableName := tablenam;
      if ConnectionTableExists(dm.FDConnection1, TableName) then
        dm.FDConnection1.ExecSQL('DROP TABLE ' + TableName);

      FieldDefs.Clear;
      IndexDefs.Clear;
      FieldDefs.Add('dataname',    ftString, 128, False);
      FieldDefs.Add('IdAffected',  ftInteger, 0, False);
      FieldDefs.Add('beforeafter', ftInteger, 0, False);
      FieldDefs.Add('turnpercent', ftInteger, 0, False);
      FieldDefs.Add('t',           ftInteger, 0, False);

      CreateTable;
      Open;
    end;
  except
    Exit;
  end;
  Result := True;
end;

function  GetTturningpoint( x : tintegerdynarray; crit : extended; res : integer; var q, percent, t : integer ) : boolean;
var i, j, Nab, k, split, obstime: integer; ptemp : double;
begin
result := false;
try

 t       := -1;
 percent := -1;

 obstime := fgetobstime;

 if ( length( x ) < 2 ) then exit;

 for j := 1 to res-1 do
 begin

     split := round( ( obstime / res ) * j ) {+ getperiodstart( 1 )};

     k := 0;
     for i := 0 to high( x ) do
     if x[ i ] <= split
      then inc( k )
      else break;

     nab := length( x ) - k ;

     ptemp := 678;
     if fgetobstime <= 0 then exit;

     if ( nab > 0 ) and ( split > 0 ) then
     begin
      ptemp := GeneralTestESBPCSDaniel( length( x ), nab, ( obstime - split ) / obstime ) ;
      if ptemp > crit then
      begin
        q := 1;
      end;

      if ptemp > crit then
      begin
       ptemp := GeneralTestESBPCSDaniel( length( x ), length( x ) - nab, split / obstime ) ;
       if ptemp > crit then
       begin
         q := 0;
       end;
      end;
     end;

     if ptemp <= crit then
     begin
       t       := split + + getperiodstart( 1 );
       percent := j;
       break;
     end;

 end;
except
 exit
end;
result := true;
end;


function SearchTturningpoints( tbl : FireDAC.Comp.Client.TFDTable; filterstr : string; maxp : extended ): boolean;
var id, nofnode, firstpatid, effectortime, q, percent, t : integer; hastzone : boolean; w : string;
begin
result := false;
try

 w := dm.basetable.fieldbyname('dataname').asstring;

 if not deletefilteredrecords( dm.teffectortable, 'dataname', w ) then exit;

 with tbl do  //mhstable {or mhsrandomtable}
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

        // if id = 312 then
        //  showmessage('id = 312');

         if nofnode <> length( dslist[ id - firstpatid, 0 ] ) then
         begin
          exit;
         end;

         t := -1;
         if not GetTturningpoint( dslist[ id - firstpatid, 0 ], maxp, 100, q, percent, t ) then
         begin
          exit;
         end;

         if percent = -1 then
         begin
          edit;
          fieldbyname('selected').asboolean := false;
         end
         else dm.tturningpointtable.appendrecord( [ w, id, q, percent, t ] );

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

function TturningpointMHSDetection( tbl : FireDAC.Comp.Client.TFDTable; scope : integer; maxp : extended): boolean;
var i, j, firstpatid, id, nofnode, kinds, loops, start, effectortime : integer; intervals : TdynIntPairs;
 dname : string; sub : string;
begin
result := false;
try
 try

 if not dm.basetable.active then exit;
 if not tbl.active then exit;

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
      if tbl = dm.mhsrandomtable then
      with tbl do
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
            if not UpDoubleSeriesListLocal( dm.DoubleSeriesTable,       sub, dslist ) then exit;
          if start = 1 then
            if not UpDoubleSeriesListLocal( dm.randomdoubleseriestable, sub, dslist ) then exit;

          if not utturningpoint.SearchTturningpoints( tbl, sub, maxp ) then exit;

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
 if tbl.state in [ dsedit ] then
 begin
  tbl.post;
  tbl.edit;
 end;
finally
  tbl.filtered := false;
  fshowprogress.hide;
end;
except
 exit;
end;
result := true;
end;


end.
