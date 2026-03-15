unit utabletools;
//independent

interface

uses classes, utypes, db, TdbDataSet, TdbTypes, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart,
 types, FireDAC.Comp.Client;

function SetallAllBoolean( table : ttdbtable; colname : string; val : boolean ) : boolean;
function SetallYN( table : ttdbtable; colname : string; val : string ) : boolean;

function WorkFloatPrecision( table : ttdbtable; pres : byte ) : boolean;

function ListToTable2014( w : tstringlist; tabledest : ttdbtable; dir, tablenam : string ): boolean;

function CreateIdenticalEmptyTable( A : Ttdbtable; var B : Ttdbtable ): boolean;

function InColumn( table : ttdbtable; fieldnam : string; val : variant ) : boolean;

function GetAtoBColumnCorrespondence( table : Ttdbtable; acol, bcol : string; var alist, blist : tstringlist  ): boolean;
//first used to get dataname vs. independent variable correpondences stored in an independentvars table
function AdjustSampleTimes( cumulative : boolean ) : boolean;
//for named samples make sure that the time variable always increases throughout the multi-sample file.
function SqueezeOrderSampleTimes : boolean;

function CopyNumbredMultisamples2WorkTable( table : ttdbtable ) : boolean;
function OrderMultiSamples( table : ttdbtable ): boolean;
function CopyBackMultiSampleOrderedData( table : ttdbtable ) : boolean;

//for same-name multi-sample data make sure that the time variable always increases throughout the multi-sample file.
function ColumnValueReplace( table : Ttdbtable; acol : string; alist, blist : tstringlist ): boolean;
//first used with GetAtoBColumnCorrespondence to replace each "dataname" value at alist[ k ]
//with its corresponding value at blist[ k ]

function NewGroupByVariable( groupingvariable : string; var indepvarvals : tstringlist ) : boolean;

function PatternsInProject : boolean;

function FindMinMaxIntValue( table : ttdbtable; fieldnam : string; var minv, maxv : integer  ): boolean;

function GetNSelectedPatterns( table : ttdbtable ): integer;

function ReverseSelection( table : Ttdbtable; dname : string ) : boolean; overload;
function ReverseSelection( table : TDataSet; dname : string ) : boolean; overload;

function GetSelectionBookMarks( table : Ttdbtable; dname : string; var bmlist : Tdynbmarray ) : boolean;
function BookMarkSelection( table : ttdbtable; value : boolean; bookmarks : TdynBMarray ): boolean;

function IntArray2Dat( x : tmpp; Table : ttdbtable; xpath, xname : string ): boolean;

function MergeRawDataNames : boolean;
function ConcatenateSelectedRawDataNames( list : tstringlist ) : boolean;
function GroupByVariable( groupingvariable : string; groupnames : tstringlist ) : boolean;
function RestoreBackUpRawData: boolean;
function DeleteRawDataBackup: boolean;
function CreateRawDataBackUp: boolean;

function DevideTimes2011( divvalue : integer ): boolean;

function TableToLowerCase( table : ttdbtable ): boolean;

function StringListToTable2012( list : tstringlist; tabledest : ttdbtable; tablenam : string; dir, FirstColToAdd : string; prefix : char; fieldwidth : integer ): boolean;

function StringListToNewTable( list : tstringlist; tabledest : ttdbtable; tablenam : string; dir, FirstColToAdd : string; prefix : char; fieldwidth : integer ): boolean;

function UpdateCountsTableFields( table : ttdbtable; tablenam : string; inlist : tstringlist ): boolean;

function RawDataSegmentsToStringlist( ID : integer; dname : string; var list : tstringlist ): boolean;

function DeleteXYZtableDatanameRecords : boolean;

function DevideRawDataTimes( dname : string; divvalue : integer ): boolean;
function DivideObsPeriods(   dname : string; divvalue : integer ): boolean;

function LetSamplesStartAtZero : boolean;
function ReduceObservationPeriods( tmin, tmax : integer ) : boolean;

function OpenTable( table : TTdbtable; dir, tabnam : string ) : boolean; overload;
function OpenTable( table : TFDTable; dir, tabnam : string ) : boolean; overload;
function TableExists( table : TTdbtable; dir, tabnam : string ) : boolean; overload;
function TableExists( table : TFDTable; dir, tabnam : string ) : boolean; overload;

//Deletion

function FilterTable( table : ttdbtable; filterstring : string  ): boolean; overload;
function FilterTable( table : TDataSet; filterstring : string  ): boolean; overload;
function CountFilteredRecords( table : ttdbtable; filterstr : string; var nfound : integer  ): boolean;
function DeleteRecord( table : ttdbtable; fieldnam : string; val : variant ): boolean;

function MyDeleteTable( table : ttdbTable; dbname, tablenam : string ): boolean; overload;
function MyDeleteTable( table : TDataSet; dbname, tablenam : string ): boolean; overload;
function MyDeleteDnameFromTable( table : ttdbTable; dbname, tablenam, dname : string ): boolean; overload;
function MyDeleteDnameFromTable( table : TDataSet; dbname, tablenam, dname : string ): boolean; overload;

function My2010DeleteTable( table : ttdbTable ): boolean;

function DeleteFilteredRecords( table : ttdbtable; fieldname, v : string  ): boolean; overload;
function DeleteFilteredRecords( table : TDataSet; fieldname, v : string  ): boolean; overload;

function DeleteWithFilterStr( table : ttdbtable; filterstr : string  ): boolean; overload;
function DeleteWithFilterStr( table : TDataSet; filterstr : string  ): boolean; overload;

// Change case

function ChangeTableStringCase( table : ttdbtable; upper : boolean ): boolean;

// Initialization

function InitColumn( table : ttdbtable; fieldnam : string; val : variant ) : boolean; overload;
function InitColumn( table : TDataSet; fieldnam : string; val : variant ) : boolean; overload;
function SetFieldValueInTable( table : ttdbtable; fieldname : string; value : variant ): boolean;

function DevideIntegerFieldValueInTable( table : ttdbtable; dname, fname : string; divvalue : integer ): boolean;

// Table creation : stringlists, fielddefs, etc.

function EventTypeList2FieldNames( etlist, fnames : tstringlist ): boolean;
function StringList2Fielddefs( table : ttdbtable; list : tstrings ): boolean;
function MergeFieldDefs( a, b : tfielddefs; c : tfielddefs ): boolean ;

// columns to lists

function GetDifFieldValues( table : ttdbtable; var arr : Tlistofstringlists ): boolean;
function StringColum2List( table : ttdbtable; colname : string; var list : tstringlist; repeats : boolean ): boolean; overload;
function StringColum2List( table : TDataSet; colname : string; var list : tstringlist; repeats : boolean ): boolean; overload;
function StringColumnToNewTable( tablesource, tabledest : ttdbtable; tablenam : string; dir, colname, FirstColToAdd : string; prefix : char ): boolean;

//function StringCol2NewTable2011( tablesource, tabledest : ttdbtable; colname, desttablename, FirstColToAdd : string ): boolean;


// Base to file

function Base2DelimFile( delim : string; headings : boolean; newtablename : string ) : boolean;
function BaseSection2DelimFile( fromname, toname, delim : string; headings : boolean; newtablename : string ) : boolean;
function BaseTableSection2DelimFileWindep( fromname, toname, delim : string; headings : boolean; newtablename : string; addindep : boolean ) : boolean;
function BaseSectionAndDataName2DelimFile( fromname, toname, delim : string; headings : boolean; newtablename : string ) : boolean;

// save to file

function SaveDat2Dbf( table : TTdbTable; destpath : string ): boolean;
function Dat2DelimFile( table : ttdbtable; delim : string; headings : boolean; newtablename : string ) : boolean; overload;
// FireDAC-compatible export for TFDTable
function Dat2DelimFileFD( table : TFDTable; delim : string; headings : boolean; newtablename : string ) : boolean;
// Convenience overload using the legacy name for TFDTable
function Dat2DelimFile( table : TFDTable; delim : string; headings : boolean; newtablename : string ) : boolean; overload;
function SearchParameters2DelimFile( fromname, delim : string; headings : boolean; newtablename : string ) : boolean;
function PatternStatisticsTable2DelimFile( fromname, delim : string; headings : boolean; newtablename : string ) : boolean;

// various

function FieldRangeToFile( table : ttdbtable; i1, i2 : integer; filnam : string ): boolean;
function FieldRangeToText( table : ttdbtable; i1, i2 : integer; var tx : text ): boolean;
function FieldRangeToVariant( table : ttdbtable; i1, i2 : integer; var varr : tvarr ): boolean;
function FileToFieldRange( table : ttdbtable; i1, i2 : integer; filnam : string ): boolean;

var updown : boolean;

 xyztable: Ttdbtable;

implementation
uses utablestats, idglobal, ushowprogress, ueventtools,
udstring, forms, Variants, ustringlist, udynlists, uio24,
Grids, ustringgrid, upromeminifile, SysUtils, dialogs, usertools, urawdata, utabletoolsmixed,
udatamodule, udirectorytools, uobspertools, ubpfunctions, uvariables, ucreatetables, math;

var wlist : tstringlist;

function SetallAllBoolean( table : ttdbtable; colname : string; val : boolean ) : boolean;
begin
  result := false;
  try

   with table do
   begin
     if not active then open;
     if not isempty then
     begin
       first;
       while not eof do
       begin
         edit;
         fieldbyname('Selected').Asboolean := val;
         next;
       end;

       if state in [dsEdit, dsInsert]
       then post;
     end;
   end;

  except
    exit;
  end;
  result := true;
end;

function SetallYN( table : ttdbtable; colname : string; val : string ) : boolean;
begin
  result := false;
  try

   with table do
   begin
     if not active then open;
     if not isempty then
     begin
       first;
       while not eof do
       begin
         edit;
         fieldbyname('Selected').Asstring := val;
         next;
       end;

       if state in [dsEdit, dsInsert]
       then post;
     end;
   end;

  except
    exit;
  end;
  result := true;
end;


function WorkFloatPrecision( table : ttdbtable; pres : byte ) : boolean;
var i : integer; f : string;
begin
result := false;
try

  f := '######.';
  for i := 1 to pres do f := f + '#';
  with table do
  begin
   for i := 0 to fieldcount-1 do
    if fields[i].datatype = ftfloat then
     (fields[i] as Tfloatfield).displayformat := f;

   // (fieldbyname('signlevel') as Tfloatfield).displayformat := '#.#########';
   // (fieldbyname('datarate')  as Tfloatfield).displayformat := '#.####';

    end; //10.03.04}

except
 exit;
end;
result := true;
end;


function PatternsInProject : boolean;
var xsum, xmean, xstd, xminimum, xmaximum : extended;
begin
result := false;
try

 GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

 if xsum > 0
  then result := true;

except
 exit
end;
end;


function GetSelectionBookMarks( table : Ttdbtable; dname : string; var bmlist : Tdynbmarray ) : boolean;
begin
result := false;
try

 finalize( bmlist );
 with table do
 begin

   try

    disablecontrols;

    if dname <> '' then
    begin
      filtered := false;
      filter   := 'dataname = ' + quotedstr(dname);
      filtered := true;
    end;

    first;
    while not eof do
    begin
     if fieldbyname('selected').asboolean then
     begin
       setlength( bmlist, length( bmlist ) + 1 );
       bmlist[ high( bmlist ) ] := getbookmark;
     end;
     next;
    end;
   finally
    enablecontrols;
   end;
 end;

except
 exit
end;
result := true;
end;

function ReverseSelection( table : Ttdbtable; dname : string ) : boolean;
begin
result := false;
try

 with table do
 begin

   try

    disablecontrols;

    if dname <> '' then
    begin
      filtered := false;
      filter   := 'dataname = ' + quotedstr(dname);
      filtered := true;
    end;

    first;
    while not eof do
    begin
     edit;
     if fieldbyname('selected').asboolean
      then fieldbyname('selected').asboolean := false
      else fieldbyname('selected').asboolean := fieldbyname('independ').asboolean;
     next;
    end;
   finally
    if state in [dsedit] then
    begin
      post;
      edit;
    end;
    enablecontrols;
   end;
 end;

except
 exit
end;
result := true;
end;

function ReverseSelection( table : TDataSet; dname : string ) : boolean;
begin
result := false;
try
 if table = nil then exit;
 with table do
 begin
   try
    disablecontrols;
    if dname <> '' then
    begin
      filtered := false;
      filter   := 'dataname = ' + quotedstr(dname);
      filtered := true;
    end;

    first;
    while not eof do
    begin
     edit;
     if fieldbyname('selected').asboolean
      then fieldbyname('selected').asboolean := false
      else fieldbyname('selected').asboolean := fieldbyname('independ').asboolean;
     next;
    end;
   finally
    if state in [dsedit] then
    begin
      post;
      edit;
    end;
    enablecontrols;
   end;
 end;
except
 exit
end;
result := true;
end;



function GetNSelectedPatterns( table : ttdbtable ): integer;
begin
result := -1;
try

  with table do
  begin

   try

     if not active then exit;
     result := 0;
     first;
     while not eof do
     begin

        disablecontrols;

        if fieldbyname('selected').asboolean then inc( result );

        next;

     end;
 finally
   enablecontrols;
 end;
end;
except
 exit
end;
end;

function BookMarkSelection( table : ttdbtable; value : boolean; bookmarks : TdynBMarray ): boolean;
var i :integer;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        for i := 0 to high( bookmarks ) do
        begin

         gotobookmark( bookmarks[ i ] );

         edit;
         fieldbyname('selected').asboolean := value;

        end;

     finally
       if state in [dsedit] then
       begin
         post;
         edit;
       end;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;


function IntArray2Dat( x : tmpp; Table : ttdbtable; xpath, xname : string ): boolean;
var i, j :integer; y : array of variant;
begin
result := false;
try

  if not CreateIntArrayTable( x, table, xpath, xname ) then exit;

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        for I := 0 to high( x ) do
        begin

          setlength( y, length( x[ i ] ) );

          for j := 0 to high( x[ i ] ) do
            y[ j ] := x[ i, j ];

          appendrecord( [ y ] );

        end;

     finally
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;



function MergeRawDataNames : boolean;
var t, start, stop : integer; s : string;
begin
result := false;
try

   dm.BaseTable.EmptyTable;

   with dm.rawdatatable do
   begin

        close;
        open;

        disablecontrols;

        filtered := false;

        indexname := '';
        indexdefs.clear;

        indexfieldnames := '';

      // for finding highest start value and lowest stop value:
        start := -maxint;
        stop  :=  maxint;

        first;
        while not eof do
        begin
           edit;

           fieldbyname('dataname').asstring := projectname;

           s := trim( fieldbyname( 'eventtype' ).asstring  );
           t := fieldbyname('time').asinteger;

           if ( s = ':' ) then
             if ( t > start )
               then start := t;

           if ( s = '&' ) then
             if ( t < stop )
               then stop := t;

         next;
       end;

       first; // delete all other start and stop values:
       while not eof do
       begin

           edit;

           t := fieldbyname('time').asinteger;

           if not inrange( t, start, stop ) then
           begin
             delete;
             prior;
           end;

          next;

       end;

       if state in [ dsedit, dsinsert ] then
       begin
         post;
         edit;
       end;

       close;
       open;


       first;
       while not eof do
       begin

           edit;

           t := fieldbyname('time').asinteger;

           if t > stop then
           begin
             delete;
             prior;
           end;

         next;
       end;

       if state in [ dsedit, dsinsert ] then
       begin
         post;
         edit;
       end;

       close;
       open;

       InitPeriods;
       n_periodes := 0;
       AddNewPeriod( start, stop );

       indexfieldnames := 'dataname;time;eventtype';

       while controlsdisabled do
        enablecontrols;

   end;

except
 exit
end;
result := true;
end;

function SetOriginToK( var K : integer ): boolean;
var mint, maxd : integer; s : string;
begin
result := false;
try

with dm.rawdatatable do
begin

  first;
  s := fieldbyname('eventtype').asstring;
  if ( trim( s ) <> ':' ) then
  begin
    showmessage('Error in data; missing start of observation marker missing: ' + ':');
    exit;
  end
  else mint := fieldbyname('time').asinteger;

  first;
  maxd := -999;
  while not eof do
  begin
    edit;

    fieldbyname('time').asinteger := fieldbyname('time').asinteger - mint + k;

    if fieldbyname('time').asinteger > maxd
      then maxd := fieldbyname('time').asinteger;

    next;
  end;

  k := maxd + 1;

end;
except
 exit
end;
result := true;
end;

function Dat2DelimFileFD( table : TFDTable; delim : string; headings : boolean; newtablename : string ) : boolean;
var i: integer; s: string; FileList: Tstringlist;
begin
  Result := False;
  if delim = ' ' then
  begin
    ShowMessage('Error in Dat2DelimFileFD: delim = blank/space');
    Exit;
  end;

  FileList := Tstringlist.Create;
  try
    with dm.worktable do
    begin
      if Connection = nil then
        Connection := dm.FDConnection1;
      // If table does not exist, exit
      if not Exists then
        Exit;

      try
        if not Active then Open;
        DisableControls;
        First;
        if headings then
        begin
          s := '';
          for i := 0 to FieldCount - 1 do
          begin
            s := s + Fields[i].FieldName;
            if i < FieldCount - 1 then s := s + delim;
          end;
          FileList.Add(s);
        end;

        while not Eof do
        begin
          s := '';
          for i := 0 to FieldCount - 1 do
          begin
            s := s + Fields[i].AsString;
            if i < FieldCount - 1 then s := s + delim;
          end;
          FileList.Add(s);
          Next;
        end;
      except
        EnableControls;
        ShowMessage('Error exporting table');
        Exit;
      end;
    end;

    FileList.SaveToFile(newtablename);
    Result := True;
  finally
    FileList.Free;
  end;
end;

function Dat2DelimFile( table : TFDTable; delim : string; headings : boolean; newtablename : string ) : boolean;
begin
  Result := Dat2DelimFileFD(table, delim, headings, newtablename);
end;

function DeleteRawDataBackup: boolean;
var olddir : string;
begin
result := false;
try
 try

   olddir := getcurrentdir;

   if not SetSysDir then exit;

   if fileexists( 'rawdatabackup.dat' ) then
    deletefile( 'rawdatabackup.dat' );

 finally
  setcurrentdir( olddir );
 end;
except
 exit
end;
result := true;
end;

function CreateRawDataBackUp: boolean;
var olddir : string;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not SetSysDir then exit;

  if not dm.CreateBackUpRawDataTable then exit;

  if not dm.BatchCopyAtoB( dm.rawdatatable, dm.worktable ) then exit;
    dm.worktable.close;

finally
  setcurrentdir( olddir );
end;
except
 exit
end;
result := true;
end;

function RestoreBackUpRawData: boolean;
var olddir : string;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not SetSysDir then exit;

  if not ResetClassSelection then exit;

  with dm.worktable do
  begin
    close;
    Connection := dm.FDConnection1;
    TableName := 'rawdatabackup';
    if Connection.TableExists(TableName) then
      open
    else
      showmessage('Backup table rawdatabackup does not exists');
  end;

  if dm.worktable.active then
   if not dm.BatchCopyAtoB( dm.worktable, dm.rawdatatable ) then exit;

 finally
  setcurrentdir( olddir );
 end;

except
 exit
end;
result := true;
end;

function FindMinMaxIntValue( table : ttdbtable; fieldnam : string; var minv, maxv : integer  ): boolean;
begin
result := false;
try

   with table do
   begin

        minv := maxint;
        maxv := -maxint;

        first;
        while not eof do
        begin

          try

           if fieldbyname(fieldnam).asinteger < minv
            then minv := fieldbyname(fieldnam).asinteger;

           if fieldbyname(fieldnam).asinteger > maxv
            then maxv := fieldbyname(fieldnam).asinteger;

          except
            exit;
          end;

         next;
        end;

   end;

except
 exit
end;
result := minv <> maxint;
end;


function ConcatenateSelectedRawDataNames( list : tstringlist ) : boolean;
var i, mint, k, maxx :integer; {alphlist : tstringlist;} s, inputfieldnames: string;
begin
result := false;
try

  maxx := -mint;

  L_samplenames.Assign(list);

  L_samplenames.SaveToFile( syspath +  'L_samplenames.txt' );

  with dm.rawdatatable do
  begin

   if not active then exit;

   inputfieldnames := indexfieldnames;
   indexname := '';
   indexfieldnames := '';

   indexdefs.clear;

   try

      disablecontrols;

      k := 0;

      with fshowprogress do
      begin
        label1.caption := 'Concatenating Data Sets';
        label3.hide;
        label4.hide;
        progressbar1.hide;
        progressbar2.max := maxint div 10;
        progressbar2.max := List.Count - 1;
        progressbar2.min := 0;
        progressbar2.show;
      end;

      fshowprogress.show;
      for i  := 0 to List.Count - 1 do
      begin

        fshowprogress.label2.caption := list[ i ];
        fshowprogress.progressbar2.position := i;

        s := list[ i ];
        filtered := false;
        filter := 'dataname = ' + quotedstr( list[ i ] );
        filtered := true;

        if not FindMinMaxIntValue(  TTdbTable(dm.rawdatatable), 'time', mint, maxx  ) then exit;

        if not IncTableNumberField( TTdbTable(dm.rawdatatable), 'time', - mint + k ) then exit;

        if not FindMinMaxIntValue(  TTdbTable(dm.rawdatatable), 'time', mint, maxx  ) then exit;

        k := maxx + 1;

      end;

      filtered := false;
      if not SetFieldValueInTable( TTdbTable(dm.RawDataTable), 'dataname', projectname ) then exit;

     finally

       filtered := false;
//       freeandnil( list );
//       freeandnil( alphlist );

       if state in [ dsedit, dsinsert ] then
       begin
         post;
         edit;
       end;

       indexfieldnames := inputfieldnames;

       enablecontrols;

       fshowprogress.hide;

     end;
  end;

except
 exit
end;
result := true;
end;

function AdjustSampleTimes( cumulative : boolean ) : boolean;
var i, mint, k, maxx :integer; list : tstringlist;
begin
result := false;
try

  maxx := -mint;

  list := tstringlist.Create;

  with dm.rawdatatable do
  begin

    filtered := false;
    indexfieldnames := '';

    first;
    while not eof do
    begin
       if list.IndexOf( fieldbyname( 'dataname' ).asstring ) = -1 then
        list.Add( fieldbyname( 'dataname' ).asstring );
      next;
    end;

  end;

  try

      k := 0;

      with fshowprogress do
      begin
        label1.caption := '';
        label3.hide;
        label4.hide;
        progressbar1.hide;
        progressbar2.max := List.Count - 1;
        progressbar2.min := 0;
      end;

      dm.RawDataTable.DisableControls;

      for i  := 0 to List.Count - 1 do
      begin

        fshowprogress.label2.caption := list[ i ];
        fshowprogress.progressbar2.position := i;

        //s := list[ i ];
        with dm.RawDataTable do
        begin
         filtered := false;
         filter := 'dataname = ' + quotedstr( list[ i ] );
         filtered := true;
        end;

        if not FindMinMaxIntValue( TTdbTable(dm.rawdatatable), 'time', mint, maxx  ) then exit;

        if not IncTableNumberField( TTdbTable(dm.rawdatatable), 'time', - mint + k ) then exit;

        if not FindMinMaxIntValue( TTdbTable(dm.rawdatatable), 'time', mint, maxx  ) then exit;

        if cumulative
         then k := maxx + 1;

        with dm.rawdatatable do
        begin
         if state in [ dsedit, dsinsert ] then
         begin
          post;
          edit;
         end;
        end;
      end;

     finally

       dm.RawDataTable.enableControls;

       dm.RawDataTable.filtered := false;

       fshowprogress.hide;

     end;

except
 exit
end;
result := true;
end;

function CopyNumbredMultisamples2WorkTable( table : ttdbtable ) : boolean;
var sampleno : integer; dn, s, ee : string;
begin
result := false;
try

  with table do
    begin
      close;
      Connection := dm.FDConnection1;
      TableName := 'temp';
      if Connection.TableExists(TableName) then
        Connection.ExecSQL('DROP TABLE ' + TableName);

      FieldDefs.Clear;
      FieldDefs.Add('dataname', ftString, maxdatanamelength, True);
      FieldDefs.Add('sampleno', ftInteger, 0, True);
      FieldDefs.Add('eventtype', ftString, maxeventlength, True);
      FieldDefs.Add('time', ftInteger, 0, True);

      CreateTable;
      open;
    end;

    with dm.rawdatatable do
    begin

        if not active then exit;

        filtered := false;
        indexfieldnames := 'dataname;time;eventtype';

        disablecontrols;

        first;
        if not ( trim( fieldbyname('eventtype').asstring ) = ':' ) then
        begin
           showmessage( 'First event <> :' );
           exit;
        end;

        last;
        if not ( fieldbyname('eventtype').asstring = '&' ) then
        begin
          showmessage( 'Last event <> &' );
          exit;
        end;

        first;
        sampleno := 0;
        dn := 'ljgjhgljk';

        while not eof do
        begin

           s := fieldbyname('dataname').asstring;
           if trim( s ) <> dn then
           begin
             inc( SampleNo );
             dn := s;
           end;

           dm.worktable.Append;
           dm.worktable.FieldByName('dataname').AsString := fieldbyname('dataname').asstring;
           dm.worktable.FieldByName('sampleno').AsInteger := sampleno;
           dm.worktable.FieldByName('eventtype').AsString := fieldbyname('eventtype').asstring;
           dm.worktable.FieldByName('time').AsInteger := fieldbyname('time').asinteger;
           dm.worktable.Post;

           ee := fieldbyname('eventtype').asstring;

         next;
       end;

       if ee <> '&' then
       begin
         showmessage('ee <> &');
       end;
      with dm.worktable do
       begin
         if state in [ dsedit, dsinsert ] then
         begin
           post;
           edit;
         end;
         close;
         open;
       end;
     end;

except
 exit
end;
result := true;
end;

function CopyBackMultiSampleOrderedData( table : ttdbtable ) : boolean;
var s : string;
begin
result := false;
try

    with dm.RawDataTable do
    begin
     if not active then exit;
     EmptyTable;
     indexfieldnames := 'dataname;time;eventtype';
     edit;
    end;


    with table do
    begin
     try

        close;
        open;

        if not active then exit;

        filtered := false;

        first;
        s := fieldbyname('eventtype').AsString;

        indexfieldnames := 'dataname;sampleno;time;eventtype';

        s := fieldbyname('eventtype').AsString;

        disablecontrols;

        first;
        s := fieldbyname('eventtype').asstring;
        if not ( trim( s ) = ':' ) then
        begin
           showmessage( 'First event <> :' );
           exit;
        end;

        last;
        if not ( fieldbyname('eventtype').asstring = '&' ) then
        begin
          showmessage( 'Last event <> &' );
          exit;
        end;

        first;
        while not eof do
        begin

             with fshowprogress do
             begin
              label1.caption := fieldbyname( 'dataname' ).Asstring;
              ProgressBar1.Position := recno;
             end;

             dm.RawDataTable.appendrecord( [ fieldbyname('dataname').asstring, fieldbyname('eventtype').asstring, fieldbyname('time').asinteger ] );

           next;
       end;

         finally
          indexfieldnames := '';
          emptytable;
         end;

     end;
except
 exit
end;
result := true;
end;


function OrderMultiSamples( table : ttdbtable ): boolean;
var i, sn, w1, nmnlast, tqt : integer; list : tstringlist; s : string; q : double;
begin
result := false;
try
 try

   list := tstringlist.Create;

   if not StringColumn2ListMixedTools( table, 'dataname', list, false ) then exit;

   // set cumulative time for each dataname:
   with table do
   begin

      filtered := false;
//      indexfieldnames := 'dataname;sampleno;time;eventtype';
      indexfieldnames := '';

      for i := 0 to list.Count-1 do
      begin

        filtered := false;
        filter   := 'Dataname = ' + quotedstr( list[ i ] );
        filtered := true;

        w1    := 0;
        nmnlast := 0;
        sn := -1;
        tqt := 0;
        first;
        while not eof do
        begin

          if fieldbyname('sampleno').AsInteger <> sn then
          begin
            sn := fieldbyname('sampleno').AsInteger;
            w1 := fieldbyname('time').AsInteger;
            nmnlast := tqt;
            if trim( fieldbyname('eventtype').AsString ) <> ':' then
            begin
              showmessage( 'trim( fieldbyname(eventtype).asstring ) <> :' );
              exit;
            end;
          end;

          try
           q := ( 2 * fieldbyname('time').AsInteger ) + nmnlast;
           if q > maxint then
           begin
             showmessage('Fatal Data Error: Time value too high. Try Reduce Temporal Resolution in Project, Reorganize Data');
             halt;
           end;
          except
           halt;
          end;

          edit;
          fieldbyname('time').AsInteger := fieldbyname('time').AsInteger - w1 + nmnlast + 1;

          tqt := fieldbyname('time').AsInteger;

          next;
        end;
       end;

       filtered := false;
       first;
       s := fieldbyname('eventtype').AsString;
       if trim(s) <> ':' then
       begin
         showmessage('Error trim(s) <> :');
         exit;
       end;
     end;
    //next copy worktable to rawdatatable:....
finally
 freeandnil( list );
end;
except
 exit
end;
result := true;
end;

function TableToLowerCase( table : ttdbtable ): boolean;
var i :integer;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        first;

        while not eof do
        begin

           for i := 0 to fieldCount - 1 do
            begin
              edit;
              fields[ i ].asstring := lowercase( fields[ i ].asstring );
            end;

          next;

        end;

     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function GetAtoBColumnCorrespondence( table : Ttdbtable; acol, bcol : string; var alist, blist : tstringlist  ): boolean;
begin
result := false;
try

  alist.Clear;
  blist.Clear;

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        first;
        while not eof do
        begin

           if alist.IndexOf( fieldbyname( acol ).AsString ) = -1 then
           begin
            alist.Add( fieldbyname( acol ).AsString );
            blist.Add( fieldbyname( bcol ).AsString );
           end;

          next;

        end;

     finally
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function ColumnValueReplace( table : Ttdbtable; acol : string; alist, blist : tstringlist ): boolean;
var i : integer;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        indexfieldnames := '';
        indexname := '';

        first;
        while not eof do
        begin

           i := alist.IndexOf( fieldbyname( acol ).AsString );

           if i > -1 then
           begin

             edit;
             fieldbyname( acol ).AsString := blist[ i ]

           end
           else exit;

           next;

        end;

     finally
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function NewGroupByVariable( groupingvariable : string; var indepvarvals : tstringlist ) : boolean;
var i : integer;
 list : tstringlist;
 alist : tstringlist;
begin
result := false;
try
 try

//  if not RestoreBackUpRawData then exit;

  if not TableToLowerCase( TTdbTable(dm.indepvarstable) ) then exit;

  list := tstringlist.Create;
  alist := tstringlist.Create;
  indepvarvals.Clear;

  if not GetAtoBColumnCorrespondence( TTdbTable(dm.indepvarstable), 'dataname', groupingvariable, alist, indepvarvals ) then exit;

  if not AdjustSampleTimes( false ) then exit; //all samples start at zero

  if not CopyNumbredMultisamples2WorkTable( TTdbTable(dm.worktable) ) then exit;

  if not ColumnValueReplace( TTdbTable(dm.worktable), 'dataname', alist, indepvarvals ) then exit;

  if not OrderMultiSamples( TTdbTable(dm.worktable) ) then exit;
//Hingad OK
  if not CopyBackMultiSampleOrderedData( TTdbTable(dm.worktable) ) then exit;

  list.Assign(indepvarvals);
  indepvarvals.Clear;
  for I := 0 to list.count-1 do
   if indepvarvals.IndexOf( list[i]) = -1 then
    indepvarvals.Add( list[ i ] );

finally
  freeandnil( list );
  freeandnil( alist );
end;

except
 exit
end;
result := true;
end;


function GroupByVariable( groupingvariable : string; groupnames : tstringlist  ) : boolean;
var i, j, k, mint, maxx : integer;  lastvalue, s, groupname, inputindex : string;
 list : tstringlist;
begin
result := false;
try

  if not RestoreBackUpRawData then exit;

  if not TableToLowerCase( TTdbTable(dm.indepvarstable) ) then exit;

  with dm.rawdatatable do
  begin

    if not active then exit;

    inputindex := indexfieldnames;

    indexname := '';

  //  deleteindex( 'rawdataindex' );
  //  deleteindex( 'rawshowindex' );
    indexdefs.clear;

  end;

  list := tstringlist.create;

  try

    with fshowprogress do
    begin
     //label1.hide;
     label1.caption := 'Concatenating Data Sets By Independent Variable = ' + groupingvariable;
     label3.hide;
     label4.hide;
     progressbar1.show;
     progressbar2.max := groupnames.Count - 1;
     progressbar2.min := 0;
     show;
    end;

    for i  := 0 to groupnames.Count - 1 do
    begin

     fshowprogress.label2.caption := groupnames[ i ];
     fshowprogress.progressbar2.position := i;

     with dm.indepvarstable do
     begin
      filtered := false;

      filter := groupingvariable + ' = ' + quotedstr( lowercase(  groupnames[ i ] ) );
      filtered := true;
     end;

     if not StringColumn2ListMixedTools( dm.indepvarstable, 'dataname', list, false ) then exit;

     with dm.rawdatatable do
      begin

         disablecontrols;

         k := 0;

         //Put the samples in each group in temporal order:

         with fshowprogress do
         begin
          progressbar1.max := list.Count-1;
          progressbar1.min := 0;
         end;

         for j := 0 to List.Count - 1 do  // as in simple concatenate
         begin


            fshowprogress.progressbar1.position := j;

            filtered := false;
            filter := 'dataname = ' + quotedstr( list[ j ] );
            filtered := true;

            first;
            mint := maxint;
            while not eof do
            begin

             if fieldbyname('time').asinteger < mint
              then mint := fieldbyname('time').asinteger;

             next;
            end;

            first;
            maxx := -999;
            while not eof do
            begin
              edit;

              fieldbyname('time').asinteger := fieldbyname('time').asinteger - mint + k;

              if fieldbyname('time').asinteger > maxx then
               maxx := fieldbyname('time').asinteger;

              next;
            end;

            k := maxx + 1;

         end;

      end;
   end;

   with dm.rawdatatable do
   begin

     filtered := false;

     if state in [ dsedit, dsinsert ] then
     begin
      post;
      edit;
     end;
   end;

     // Replace the datanames in each group by the group name:

    with fshowprogress do
    begin
     progressbar1.max := dm.rawdatatable.recordcount;
     progressbar1.min := 0;
    end;

    lastvalue := '!@#$%^';
    dm.indepvarstable.filtered := false;
    with dm, rawdatatable do
    while not eof do
    begin

      fshowprogress.progressbar1.position := recno;

      s := trim( fieldbyname('dataname').asstring );
      if s <> lastvalue then
      begin
        if indepvarstable.locate( 'dataname', s, [ locaseinsensitive ] ) then
        begin
          groupname := indepvarstable.fieldbyname( groupingvariable ).asstring;
          lastvalue := s
        end
        else
        begin
          showmessage('Error: Dataname ' + s + ' not in indepvarstable' );
          exit
        end;
      end;

      edit;
      fieldbyname('dataname').asstring := groupname;

     next;

    end;

  finally
    with dm.rawdatatable do
    begin

      filtered := false;

//      addindex('rawdataindex', 'dataname;eventtype;time', [ ixcaseinsensitive ] );
//      addindex('rawshowindex', 'dataname;time;eventtype', [ ixcaseinsensitive ] );

      if state in [ dsedit, dsinsert ] then
      begin
        post;
        edit;
      end;

      indexfieldnames := inputindex;
      freeandnil( list );
      enablecontrols;

    end;
   end;

except
 exit
end;
result := true;
end;

function Table( table : ttdbtable ): boolean;
var i : integer;
begin
result := false;
try

  with table do
   if active and ( not isempty ) then
    try

      disablecontrols;

      first;
      while not eof do
      begin
        edit;
        for I := 0 to fieldCount - 1 do
            if fields[ i ].value = null then fields[ i ].value := 0;

        next;
      end;

      if state in [ dsedit, dsinsert ] then
      begin
       post;
       edit;
      end;
      
    finally
     enablecontrols;
    end;
except
 exit
end;
result := true;
end;

function CreateIdenticalEmptyTable( A : Ttdbtable; var B : Ttdbtable ): boolean;
var
  i: Integer;
begin
result := false;
try

  with B do
  begin

    close;

    Connection := dm.FDConnection1;
    tablename := 'temptable';

    if Connection.TableExists(tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);

    FieldDefs.Clear;
    for i := 0 to A.FieldDefs.Count - 1 do
      FieldDefs.Add(A.FieldDefs[i].Name, A.FieldDefs[i].DataType, A.FieldDefs[i].Size, A.FieldDefs[i].Required);

    IndexDefs.Clear;
    for i := 0 to A.IndexDefs.Count - 1 do
      IndexDefs.Add(A.IndexDefs[i].Name, A.IndexDefs[i].Fields, A.IndexDefs[i].Options);

    CreateTable;
    open;
  end;

except
 exit
end;
result := true;
end;


function UpdateCountsTableFields( table : ttdbtable; tablenam : string; inlist : tstringlist ): boolean;
begin
// Function: Adding variable(s) to table 
result := false;
try

  if table.Connection = nil then
    table.Connection := dm.FDConnection1;
  if table.TableName = '' then
    table.TableName := tablenam;

  if ( not table.Connection.TableExists(table.TableName) ) or ( not table.active ) or ( inlist.count > table.fieldcount  -1  ) then
  begin

     table.DisableControls;
     
     dm.WorkTable.close;

    if table.Connection.TableExists(table.TableName) and ( not table.isempty ) then
     begin

      if not CreateIdenticalEmptyTable( table, TTdbTable(dm.WorkTable) ) then exit;

      if not CopytableAtoB( table, TTdbTable(dm.worktable) ) then exit;

     end;

     if not StringListToTable2012( inlist, table, tablenam, syspath, 'dataname', 'v', maxdatanamelength ) then exit;

     if dm.worktable.active and ( not dm.worktable.isempty ) then
     begin

        if not CopytableAtoB( TTdbTable(dm.worktable), table ) then exit;
        dm.worktable.close;
        if dm.worktable.Connection = nil then
          dm.worktable.Connection := dm.FDConnection1;
        if dm.worktable.Connection.TableExists(dm.worktable.TableName) then
          dm.worktable.Connection.ExecSQL('DROP TABLE ' + dm.worktable.TableName);

     end;

     table.enablecontrols;

  end;

except
 exit
end;
result := true;
end;

function OpenTable( table : TTdbtable; dir, tabnam : string ) : boolean; overload;
begin
result := false;
try

 with table do
 begin

  if active then
  if ( getcurrentdir = dir ) and ( tabnam = tablename ) then
  begin
   result := true;
   exit;
  end;

  close;

  Connection := dm.FDConnection1;
  tablename := tabnam;
  disablecontrols;

  if not Connection.TableExists(tablename) then
  begin
   result := true;
   exit;
  end;

  open;

 end;

except
 exit
end;
result := true;
end;

function OpenTable( table : TFDTable; dir, tabnam : string ) : boolean; overload;
begin
result := false;
try

 with table do
 begin

  if active then
  if ( getcurrentdir = dir ) and ( tabnam = tablename ) then
  begin
   result := true;
   exit;
  end;

  close;

  Connection := dm.FDConnection1;
  tablename := tabnam;
  disablecontrols;

  if not Connection.TableExists(tablename) then
  begin
   result := true;
   exit;
  end;

  open;

 end;

except
 exit
end;
result := true;
end;

function TableExists( table : TTdbtable; dir, tabnam : string ) : boolean; overload;
var wasactive : boolean;
begin
result := false;
try

 with table do
 begin
 try

    disablecontrols;

    wasactive := active;

    if active then
    begin
     close;
    end;

    Connection := dm.FDConnection1;
    tablename := tabnam;

    if not Connection.TableExists(tablename) then exit;

    if wasactive then open;

 finally
   enablecontrols;
 end;

 end;

except
 exit
end;
result := true;
end;

  function TableExists( table : TFDTable; dir, tabnam : string ) : boolean; overload;
  var wasactive : boolean;
  begin
  result := false;
  try

   with table do
   begin
   try

      disablecontrols;

      wasactive := active;

      if active then
      begin
       close;
      end;

      Connection := dm.FDConnection1;
      tablename := tabnam;

      if not Connection.TableExists(tablename) then exit;

      if wasactive then open;

   finally
     enablecontrols;
   end;

   end;

  except
   exit
  end;
  result := true;
  end;


function InitColumn( table : ttdbtable; fieldnam : string; val : variant ) : boolean;
var b : tbookmark;
begin
result := false;
try

 with table do
 begin

  if not Active then exit;
  if isempty then exit;

  try
    disablecontrols;
    b := getbookmark;

    first;
    while not eof do
    begin
     edit;
     fieldbyname(fieldnam).Value := val;
     next;
    end;

  finally
    enablecontrols;
    gotobookmark( b );
  end;
 end;

except
 exit
end;
result := true;
end;

function InitColumn( table : TDataSet; fieldnam : string; val : variant ) : boolean;
var b : tbookmark;
begin
result := false;
if table = nil then exit;
try

 with table do
 begin

  if not Active then exit;
  if isempty then
  begin
    result := true;
    exit;
  end;

  b := nil;
  try
    disablecontrols;
    if not IsEmpty then
      b := GetBookmark;

    first;
    while not eof do
    begin
     edit;
     fieldbyname(fieldnam).Value := val;
     post;
     next;
    end;

  finally
    if (b <> nil) and BookmarkValid(b) then
      gotobookmark(b);
    if b <> nil then
      FreeBookmark(b);
    enablecontrols;
  end;
 end;

except
 exit
end;
result := true;
end;

function InColumn( table : ttdbtable; fieldnam : string; val : variant ) : boolean;
//var b : tbookmark;
begin
result := false;
try

 with table do
 begin

  if not Active then exit;
  if isempty then exit;

  try
    disablecontrols;
 //   b := getbookmark;

    first;
    while not eof do
    begin
     if fieldbyname(fieldnam).Value = val then
     begin
      result := true;
      exit;
     end;
     next;
    end;

  finally
    enablecontrols;
  //  gotobookmark( b );
  end;
 end;

except
 exit
end;
end;



function ChangeTableStringCase( table : ttdbtable; upper : boolean ): boolean;
var i :integer;
begin
result := false;
try
 with table do
 try
   if Connection = nil then
     Connection := dm.FDConnection1;
   if not Connection.TableExists(TableName) then exit;
   if not active then exit;
   
   disablecontrols;
   first;
   while not eof do
   begin

     edit;

     for i := 0 to fieldcount-1 do
      if fields[i].DataType = ftString then
       if upper
        then fields[ i ].AsString := uppercase( fields[ i ].AsString )
        else fields[ i ].AsString := lowercase( fields[ i ].AsString );

     next;

   end;
   first;

  finally
    enablecontrols;
  end;

except
 exit
end;
result := true;
end;

function FilterTable( table : ttdbtable; filterstring : string  ): boolean;
begin
result := false;
try

  with table do
  begin
   if (not active ) or isempty then
   begin
     result := true;
     exit;
   end;

   try

     disablecontrols;
     edit;
     filtered := false;
     filter   := filterstring;
     filtered := true;

   finally
    enablecontrols;
   end;
  end;
except
 exit
end;
result := true;
end;

function FilterTable( table : TDataSet; filterstring : string  ): boolean;
begin
result := false;
if table = nil then exit;
try

  with table do
  begin
   if not active then
   begin
     result := true;
     exit;
   end;

   disablecontrols;
   try
     filtered := false;
     filter   := filterstring;
     filtered := true;
   finally
    enablecontrols;
   end;
  end;
except
 exit
end;
result := true;
end;

function CountFilteredRecords( table : ttdbtable; filterstr : string; var nfound : integer  ): boolean;
begin
result := false;
try
  nfound := 0;
  with table do
  begin
   if (not active ) or isempty then
   begin
     result := true;
     exit;
   end;
   try
     disablecontrols;
     edit;
     filtered := false;
     filter   := filterstr;
     filtered := true;
     nfound := recordcount;
     filtered := false;
     Refresh;
   finally
    enablecontrols;
   end;
  end;
except
 exit
end;
result := true;
end;

function DeleteFilteredRecords( table : ttdbtable; fieldname, v : string  ): boolean;
begin
result := false;
try
  with table do
  begin
   if (not active ) or isempty then
   begin
     result := true;
     exit;
   end;
   try
     disablecontrols;
     edit;
     filtered := false;
     filter   :=  fieldname  + ' = ' + quotedstr( v );
     filtered := true;
     try
      DeleteAll;
     except
      showmessage('DeleteFilteredRecords: DeleteAll');
     end;
   finally
    filtered := false;
{    if state in [ dsedit, dsinsert ] then
    begin
      post;
      edit;
    end;}
    enablecontrols;
   end;
  end;
except
 exit
end;
result := true;
end;

function DeleteFilteredRecords( table : TDataSet; fieldname, v : string  ): boolean;
begin
result := false;
if table = nil then exit;
try
  with table do
  begin
   if (not active ) or isempty then
   begin
     result := true;
     exit;
   end;
   disablecontrols;
   try
     filtered := false;
     filter   :=  fieldname  + ' = ' + quotedstr( v );
     filtered := true;
     first;
     while not eof do
       delete;
   finally
    filtered := false;
    enablecontrols;
   end;
  end;
except
 exit
end;
result := true;
end;



function DeleteXYZtableDatanameRecords : boolean;
begin
result := false;
try
 with xyztable do
 begin
  filtered := false;
  filter := 'dataname = ' + quotedstr( dm.BaseTable.FieldByName('dataname').AsString );
  filtered := true;
  deleteall;
  filtered := false;
 end;
except
 exit
end;
result := true;
end;

function DeleteWithFilterStr( table : ttdbtable; filterstr : string  ): boolean; overload;
begin
result := false;
try
  with table do
  begin
   if (not active ) or isempty then
   begin
     result := true;
     exit;
   end;
   try
     disablecontrols;
     edit;
     filtered := false;
     filter   := filterstr;
     filtered := true;
     DeleteAll;
     refresh;
   finally
    filtered := false;
    if state in [dsedit, dsinsert ] then
    begin
      post;
      edit;
    end;
    enablecontrols;
   end;
  end;
except
 exit
end;
result := true;
end;

function DeleteWithFilterStr( table : TDataSet; filterstr : string  ): boolean; overload;
begin
result := false;
try
  if table = nil then exit;
  with table do
  begin
   if (not Active) or IsEmpty then
   begin
     result := true;
     exit;
   end;
   try
     DisableControls;
     Filtered := false;
     Filter   := filterstr;
     Filtered := true;
     First;
     while not Eof do
       Delete;
   finally
    Filtered := false;
    EnableControls;
   end;
  end;
except
 exit
end;
result := true;
end;

function MyDeleteTable( table : ttdbTable; dbname, tablenam : string ): boolean;
begin
result := false;
try

  with table do
  begin

     close;

     Connection := dm.FDConnection1;
     tablename := tablenam;

     if Connection.TableExists(tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

  end;

except
 exit
end;
result := true;
end;

function MyDeleteTable( table : TDataSet; dbname, tablenam : string ): boolean;
var fdTable: TFDTable;
begin
result := false;
try

  if not (table is TFDTable) then exit;
  fdTable := TFDTable(table);

  with fdTable do
  begin
     close;

     Connection := dm.FDConnection1;
     tablename := tablenam;

     if Connection.TableExists(tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

  end;

except
 exit
end;
result := true;
end;

function MyDeleteDnameFromTable( table : ttdbTable; dbname, tablenam, dname : string ): boolean;
begin
result := false;
try

  with table do
  begin

     close;

    Connection := dm.FDConnection1;
    tablename := tablenam;

    if Connection.TableExists(tablename) then
      if not DeleteWithFilterStr( TDataSet(table), 'dataname = ' + quotedstr( dname )) then exit;

  end;

except
 exit
end;
result := true;
end;

function MyDeleteDnameFromTable( table : TDataSet; dbname, tablenam, dname : string ): boolean;
var fdTable: TFDTable;
begin
result := false;
try

  if not (table is TFDTable) then exit;
  fdTable := TFDTable(table);

  with fdTable do
  begin

     close;

    Connection := dm.FDConnection1;
    tablename := tablenam;

    if Connection.TableExists(tablename) then
      if not DeleteWithFilterStr( TDataSet(table), 'dataname = ' + quotedstr( dname )) then exit;

  end;

except
 exit
end;
result := true;
end;

function My2010DeleteTable( table : ttdbTable ): boolean;
begin
result := false;
try

  with table do
  begin

     close;

     if Connection.TableExists(tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

  end;

except
 exit
end;
result := true;
end;

function EventTypeList2FieldNames( etlist, fnames : tstringlist ): boolean;
var i :integer;
begin
result := false;
try

  fnames.assign( etlist );
  for i := 0 to fnames.count-1 do
  begin
     fnames[ i ] := EventTypeNameToFieldName( fnames[ i ], '_' );
  end;

except
 exit
end;
result := true;
end;

function DeleteRecord( table : ttdbtable; fieldnam : string; val : variant ): boolean;
//A record the value of fieldnam = val is deleted
var bm : tbookmark;
begin
result := false;
try

   with table do
   begin
    if not active then open;
    if isempty then exit;
    bm := getbookmark;
    disablecontrols;
    if Locate( fieldnam, val, [loCaseInSensitive] ) then
    begin
     edit;
     delete;
    end;
    enablecontrols;
    if not isempty then gotobookmark( bm );
   end;

 except
  exit
 end;

result := true;
end;

function SetFieldValueInTable( table : ttdbtable; fieldname : string; value : variant ): boolean;
var oldindexfieldnames : string;
begin
result := false;
try

   with table do
   begin
    disablecontrols;
    oldindexfieldnames := indexfieldnames;
    indexfieldnames := '';
    first;
    edit;
    while not eof do
    begin
     edit;
     fieldbyname( fieldname ).Value := value;
     next;
    end;

    indexfieldnames := oldindexfieldnames;
    first;
    enablecontrols;

   end;

 except
  exit
 end;

result := true;
end;

function IdentVariantArrays( a, b : Tvariantdynarray ): boolean;
var i :integer;
begin
result := false;
try

 if length( a ) <> length( b ) then exit;

 for i := 0 to high( a ) do
  if a[ i ] <> b[ i ] then exit;

except
 exit
end;
result := true;
end;

function DevideIntegerFieldValueInTable( table : ttdbtable; dname, fname : string; divvalue : integer ): boolean;
var a : array of string; i, newval, lastval : integer; ident : boolean;
begin
result := false;
try

   finalize( a );

   with table do
   begin

    setlength( a, fieldcount );

    disablecontrols;
    filtered := false;
    indexname := '';
    first;

    if dname <> '' then
    begin
     filter   :=  'Dataname'  + ' = ' + quotedstr( dname );
     filtered := true;
    end;

    a[ 0 ] := '';
    lastval := -maxint;

    edit;
    while not eof do
    begin

       edit;

       newval := fieldbyname( fname ).AsInteger div divvalue;

       ident := false;
       if newval = lastval then
       begin
         ident := true;
         for i := 0 to fieldcount - 1 do
          if a[ i ] <> fields[ i ].Value then
          begin
           ident := false;
           break;
          end;
       end;

       if ident
        then delete
        else fieldbyname( fname ).AsInteger := newval;

       for i := 0 to fieldcount - 1 do
        a[ i ] := fields[ i ].Value;

       lastval := fieldbyname( fname ).asinteger;

      next;

    end;

    if filtered then filtered := false;
    first;
    enablecontrols;
   end;

 except
  exit
 end;

result := true;
end;

function DivideObsPeriods( dname : string; divvalue : integer ): boolean;
begin
result := false;
try

   with  dm.obspertable do
   begin

    disablecontrols;
    filtered := false;
    first;

    if dname <> '' then
    begin
     filter   :=  'Dataname'  + ' = ' + quotedstr( dname );
     filtered := true;
    end;

    while not eof do
    begin

       edit;

       fieldbyname( 'starts' ).AsInteger := fieldbyname( 'starts' ).AsInteger div divvalue;
       fieldbyname( 'stops' ).AsInteger := fieldbyname( 'stops' ).AsInteger div divvalue;

      next;

    end;

    if filtered then filtered := false;
    first;
    enablecontrols;
   end;

 except
  exit
 end;

result := true;
end;

function DevideTimes2011( divvalue : integer ): boolean;
var inputindex : string;
begin
result := false;
try

   with dm.RawDataTable do
   begin

      disablecontrols;

      if not active then exit;

      filtered := false;

      inputindex := indexfieldnames;

      indexname := '';
      indexfieldnames := '';
//      deleteindex( 'rawdataindex' );
//      deleteindex( 'rawshowindex' );
      indexdefs.clear;

      fshowprogress.ProgressBar1.Max := recordcount;
      fshowprogress.ProgressBar1.Min := 0;

      first;
      while not eof do
      begin

         with fshowprogress do
         begin
          label1.caption := fieldbyname( 'dataname' ).Asstring;
          ProgressBar1.Position := recno;
         end;

         edit;
         fieldbyname('time').asinteger := fieldbyname('time').asinteger div divvalue;

       next;
    end;

//    addindex('rawdataindex', 'dataname;eventtype;time', [ ixcaseinsensitive ] );
//    addindex('rawshowindex', 'dataname;time;eventtype', [ ixcaseinsensitive ] );

    indexfieldnames := inputindex;

    first;
    enablecontrols;

   end;

 except
  exit
 end;

result := true;
end;

function LetSamplesStartAtZero : boolean;
var s : string; w : integer;
begin
result := false;
try

   with dm.RawDataTable do
   begin
   try

      disablecontrols;

      if not active then exit;

      fshowprogress.ProgressBar1.Max := recordcount;
      fshowprogress.ProgressBar1.Min := 0;

      filtered := false;
      indexfieldnames := 'dataname;time;eventtype';

      first;
      s := fieldbyname('eventtype').asstring;
      if not ( trim( s ) = ':' ) then
      begin
        showmessage( 'First event <> :' );
        exit;
      end;

      last;
      s := fieldbyname('eventtype').asstring;
      if not ( s = '&' ) then
      begin
        showmessage( 'Last event <> &' );
        exit;
      end;

      first;
      w := 0;
      while not eof do
      begin

         with fshowprogress do
         begin
          label1.caption := fieldbyname( 'dataname' ).Asstring;
          ProgressBar1.Position := recno;
         end;

         s := fieldbyname('EventType').asstring;

         edit;
         if trim( s ) = ':' then
          w := fieldbyname('time').asinteger;

         fieldbyname('time').asinteger := fieldbyname('time').asinteger - w;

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

function SqueezeOrderSampleTimes : boolean;
var s : string; w1, w2 : integer;
begin
result := false;
try

   with dm.RawDataTable do
   begin
   try

      disablecontrols;

      if not active then exit;

      filtered := false;

      fshowprogress.ProgressBar1.Max := recordcount;
      fshowprogress.ProgressBar1.Min := 0;

      indexfieldnames := 'dataname;time;eventtype';

      w1 := 0;
      w2 := 0;

      first;
      while not eof do
      begin

         with fshowprogress do
         begin
          label1.caption := fieldbyname( 'dataname' ).Asstring;
          ProgressBar1.Position := recno;
         end;

         s := fieldbyname('EventType').asstring;

         edit;
         if trim( s ) = ':' then
          w1 := fieldbyname('time').asinteger;

         fieldbyname('time').asinteger := fieldbyname('time').asinteger - w1 + w2+ 1;

         if trim( s ) = '&' then
          w2 := fieldbyname('time').asinteger;

       next;
    end;

   finally
    if state in [ dsedit, dsinsert ] then
    begin
     post;
     edit;
    end;
    first;
    enablecontrols;
   end;

 end;

except
  exit
end;
result := true;
end;

function ReduceObservationPeriods( tmin, tmax : integer ) : boolean;
var inputindex, s : string; t, w, del : integer;
begin
result := false;
try

   with dm.RawDataTable do
   begin
   try

      disablecontrols;

      if not active then exit;

      filtered := false;

      inputindex := indexname;

      indexname := '';
      deleteindex( 'rawdataindex' );
      deleteindex( 'rawshowindex' );
      indexdefs.clear;

      fshowprogress.ProgressBar1.Max := recordcount;
      fshowprogress.ProgressBar1.Min := 0;

      indexfieldnames := 'dataname';

      first;
      while not eof do
      begin

         with fshowprogress do
         begin
          label1.caption := fieldbyname( 'dataname' ).Asstring;
          ProgressBar1.Position := recno;
         end;

         s := fieldbyname('EventType').asstring;

         edit;

         if trim( s ) = ':' then
         begin
          w := fieldbyname('time').asinteger;
          fieldbyname('time').asinteger := tmin;
         end;

         if trim( s ) = '&' then
         begin
          fieldbyname('time').asinteger := tmax;
         end;

         t := fieldbyname('time').asinteger;
         if not inrange( t, tmin, tmax ) then
           fieldbyname('eventtype').asstring := '?';

       next;
    end;

    filtered := false;
    filter := '';
    filter   := 'eventtype = ' + quotedstr( '?' );
    filtered := true;
    deleteall;
    filtered := false;

    indexname := '';
    indexdefs.clear;
    indexfieldnames := 'dataname;eventtype;time';

    indexname := inputindex;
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


function DevideRawDataTimes( dname : string; divvalue : integer ): boolean;
var v, lasttime : integer; lastet  : string;
begin
result := false;
try

   with dm.RawDataTable do
   begin

      close;
      open;

      disablecontrols;

      indexname := '';
      indexfieldnames := 'dataname';

     try

      filtered := false;
      filter   :=  'Dataname'  + ' = ' + quotedstr( dname );
      filtered := true;

      first;
      fshowprogress.ProgressBar1.Max := recordcount;

      lastet  := '';
      lasttime := -1;

      while not eof do
      begin

         if recno mod 100 = 0 then
         with fshowprogress do
         begin
          label1.caption := fieldbyname( 'dataname' ).Asstring;
          ProgressBar1.Position := recno;
         end;

         edit;
         v := fieldbyname('time').asinteger div divvalue;

         if not (( fieldbyname('eventtype').AsString = lastet ) and ( v = lasttime )) then
         begin
          fieldbyname('time').asinteger := v;
          lasttime := v;
          lastet   := fieldbyname('eventtype').AsString
         end
         else
         begin
          delete;
          edit;
          post;
          edit;
         end;

       next;
    end;

    finally
      filtered := false;
    end;

    first;
    enablecontrols;

   end;

 except
  exit
 end;

result := true;
end;


function StringColum2List( table : ttdbtable; colname : string; var list : tstringlist; repeats : boolean ): boolean;
begin
result := false;
try

  list.Clear;

  with table do
  begin

    if not active then exit;
 //   if isempty    then exit;

    first;
    while not eof do
    with fieldbyname(colname) do
    begin
      if ( trim(asstring) <> ':' ) and ( trim(asstring) <> '&' ) then
      begin;
       if repeats
        then List.add( asstring )
        else if list.IndexOf( asstring ) = -1
              then List.add( asstring );
      end;
     next;
    end;
  end;

except
 exit
end;
result := true;
end;

function StringColum2List( table : TDataSet; colname : string; var list : tstringlist; repeats : boolean ): boolean;
begin
result := false;
try

  list.Clear;

  with table do
  begin

    if not active then exit;

    first;
    while not eof do
    with fieldbyname(colname) do
    begin
      if ( trim(asstring) <> ':' ) and ( trim(asstring) <> '&' ) then
      begin;
       if repeats
        then List.add( asstring )
        else if list.IndexOf( asstring ) = -1
              then List.add( asstring );
      end;
     next;
    end;
  end;

except
 exit
end;
result := true;
end;

function StringColum2Strings( table : ttdbtable; colname : string; var list : tstrings; repeats : boolean ): boolean;
begin
result := false;
try

  list.Clear;

  with table do
  begin

    if not active then exit;
 //   if isempty    then exit;

    first;
    while not eof do
    with fieldbyname(colname) do
    begin
      if ( trim(asstring) <> ':' ) and ( trim(asstring) <> '&' ) then
      begin;
       if repeats
        then List.add( asstring )
        else if list.IndexOf( asstring ) = -1
              then List.add( asstring );
      end;
     next;
    end;
  end;

except
 exit
end;
result := true;
end;


function StringList2Fielddefs( table : ttdbtable; list : tstrings ): boolean;
var i :integer; flist : tstringlist;
begin
result := false;
try
 try

  flist := tstringlist.Create;
  table.GetFieldNames( flist );

  for i := 0 to list.count-1 do
   if flist.IndexOf( list[i] ) = -1 then
     table.FieldDefs.Add( list[ i ], ftInteger, 0, False );

 finally
  freeandnil( flist );
 end;

except
 exit
end;
result := true;
end;

function StringListToNewTable( list : tstringlist; tabledest : ttdbtable; tablenam : string; dir, FirstColToAdd : string; prefix : char; fieldwidth : integer ): boolean;
var i, j, nn :integer; temp : tstringlist; olddir : string;
begin
result := false;
try
 try

    temp := tstringlist.create;

    temp.assign( list );
    temp.Sorted := false;

    if temp.count < 1 then exit;

    for i := 0 to temp.Count - 1 do
    begin
      nn := 0;
      for j := 0 to temp.Count - 1 do
        if temp[ i ] = temp[ j ] then inc( nn );
      if nn > 1 then
      begin
        showmessage( temp[ i ] );
      end;
    end;

    if not ReplaceCharInList( temp, ',', '_', true ) then exit;

    for i := 0 to temp.Count - 1 do
    begin
      nn := 0;
      for j := 0 to temp.Count - 1 do
        if temp[ i ] = temp[ j ] then inc( nn );
      if nn > 1 then
      begin
        showmessage( temp[ i ] );
      end;
    end;

    if not ReplaceNonalphaNumericsInList( temp, '0123456789_', '_' ) then exit ;

    for i := 0 to temp.Count - 1 do
    begin
      nn := 0;
      for j := 0 to temp.Count - 1 do
        if temp[ i ] = temp[ j ] then inc( nn );
      if nn > 1 then
      begin
        showmessage( temp[ i ] );
      end;
    end;

    if not PrefixLeadingNumericsInList( temp, prefix ) then exit;

    try

      with tabledest do
      begin

       close;

      Connection := dm.FDConnection1;
      tablename := tablenam;

      { if fileexists( addbackslashs( dir )+ tablenam + '.net' ) then
        deletefile( addbackslashs( dir )+ tablenam + '.net' );

       if fileexists( addbackslashs( dir )+ tablenam + '.mov' ) then
        deletefile( addbackslashs( dir )+ tablenam + '.mov' ); }

       if Connection.TableExists(tablename) then
         Connection.ExecSQL('DROP TABLE ' + tablenam);

      try
      FieldDefs.Clear;
      except
       exit
      end;

      if  FirstColToAdd <> '' then
       FieldDefs.Add( FirstColToAdd, ftString, fieldwidth, True );

       with temp do
       for i := 0 to count-1 do
        FieldDefs.Add( temp[ i ], ftInteger, 0, False );

     //  if not StringList2Fielddefs( tabledest, temp ) then exit;

      CreateTable;
       open;

      end;

    finally
      setcurrentdir( olddir );
    end;

  finally
   freeandnil( temp );
  end;

except
   exit
end;
result := true;
end;

function StringListToTable2012( list : tstringlist; tabledest : ttdbtable; tablenam : string; dir, FirstColToAdd : string; prefix : char; fieldwidth : integer ): boolean;
var i :integer; {temp : tstringlist;} olddir : string;
begin
result := false;
try
 try

    try

      if GetListMaxStringLength( list, i ) > 40 then
      begin
        showmessage('Length of string in list > database max column name length:' + list[ i ] );
        exit;
      end;


      with tabledest do
      begin

       close;

      Connection := dm.FDConnection1;
      tablename := tablenam;

       if Connection.TableExists(tablename) then
         Connection.ExecSQL('DROP TABLE ' + tablenam);

      try
      FieldDefs.Clear;
      except
       exit
      end;

      IndexDefs.Clear;

      if  FirstColToAdd <> '' then
       FieldDefs.Add( FirstColToAdd, ftString, fieldwidth, True );

       with list do
        for i := 0 to count-1 do
         FieldDefs.Add( EventTypeNameToFieldName( list[ i ], '_' ), ftInteger, 0, False );

     //  if not StringList2Fielddefs( tabledest, temp ) then exit;

      CreateTable;
       open;

      end;

    finally
      setcurrentdir( olddir );
    end;

  finally
//   freeandnil( temp );
  end;

except
   exit
end;
result := true;
end;


function ListToTable2014( w : tstringlist; tabledest : ttdbtable; dir, tablenam : string ): boolean;
var i :integer; s : string; olddir : string; qq : tstringlist;
begin
result := false;
try
 try

   s := w[ 0 ];

   if not MyExtractTokens( s, tab, qq ) then exit;

   with tabledest do
   begin

     close;

    Connection := dm.FDConnection1;
    tablename := tablenam;

    if Connection.TableExists(tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablenam);

    FieldDefs.Clear;

    IndexDefs.Clear;

    FieldDefs.Add( 'name', ftString, maxdatanamelength, False );
     with qq do
        for i := 1 to count-1 do
      FieldDefs.Add( qq[ i ], ftInteger, 0, False );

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


function StringColumnToNewTable( tablesource, tabledest : ttdbtable; tablenam : string; dir, colname, FirstColToAdd : string; prefix : char ): boolean;
var temp : tstringlist;
begin
result := false;
try
 try

    temp := tstringlist.create;

    if not StringColum2List( tablesource, colname, temp, false ) then exit;

    if not StringListToNewTable( temp, tabledest, 'temp', dir, FirstColToAdd, prefix, maxeventlength ) then exit;

  finally
   freeandnil( temp );
  end;

except
   exit
end;

result := true;
end;

{
function StringCol2NewTable2011( tablesource, tabledest : ttdbtable; colname, desttablename, FirstColToAdd : string ): boolean;
var i, j :integer; s : string; list : tstringlist;
begin
result := false;
try
 try

    list := tstringlist.create;

    if not StringColum2List( tablesource, colname, list, false ) then exit;

    if not StringListToNewTable( list, tabledest, syspath, FirstColToAdd, 'v', maxeventlength ) then exit;

  finally
   freeandnil( list );
  end;

except
   exit
end;

result := true;
end;
}

function MergeFieldDefs( a, b : tfielddefs; c : tfielddefs ): boolean ;
var i : integer; a_names, b_names : tstringlist;
begin
result := false;

try

  a_names := tstringlist.create;
  b_names := tstringlist.create;

  a.GetItemNames( a_names );
  b.GetItemNames( b_names );
  lowercaselist( a_names );
  lowercaselist( b_names );

  c.Clear;

  c.Assign(a);
  for i := 0 to b.Count-1 do
   if a_names.IndexOf( lowercase( b[i].Name ) ) = -1 then
   begin
    c.AddFieldDef;
    c[ c.Count-1 ] := b[ i ];
   end;
   
 except
  exit;
 end;

result := true;   
end;


function GetDifFieldValues( table : ttdbtable; var arr : Tlistofstringlists ): boolean;
var i : integer ; w : string;
begin
result := false;  
setlength( arr, table.fieldcount );
try
 with table do
 if active then
  for i := 0 to fieldcount-1 do
  begin
   if assigned( arr[ i ] )
    then arr[i].Clear
    else arr[ i ] := tstringlist.create;
   first;
   while not eof do
   with arr[i] do
   begin
    w := trim(fields[i].AsString);
    if ( w <> '' ) and (indexof( w ) = -1) then add( fields[i].AsString );
    next;
   end;
  end;
 except
  showmessage('Error in GetDifFieldValues');
  exit;
 end;
result := true;
end;


procedure MyExtractTokens( str, delim, quote : string; list : Tstrings );
var s : string;
begin  
 list.clear;
 s := str +delim;
 list.Clear;
 while pos(';', s ) > 0 do
 begin
  list.add( copy(s, 1, pos(';',s)-1 ) );
  delete( s, 1, pos(';', s));
 end; 
end;



function Dat2DelimFile( table : ttdbtable; delim : string; headings : boolean; newtablename : string ) : boolean;
var i: integer; s : string;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Dat2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;

  with table do
  begin
    if Connection = nil then
      Connection := dm.FDConnection1;
    if not Connection.TableExists(TableName) then
      exit;

     try
      if not active then open;
      disablecontrols;
      first;
      if headings then
      begin
        s := '';
       for i := 0 to fieldcount-1 do
       begin
         s := s + fields[i].FieldName;
         if i < fieldcount-1 then s := s + delim;  // ??
       end;
       filelist.add( s );
      end;

      while not eof do
      begin
       s := '';
       for i := 0 to fieldcount-1 do
       begin
         s := s + fields[ i ].asstring;
         if i < fieldcount-1 then s := s + delim;  // ??
       end;
       filelist.add( s );
       next;
      end;

      except
       enablecontrols;
       showmessage('Error exporting table');
       exit;
      end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;


function Dat2DelimFileBatch( table : ttdbtable; delim : string; headings : boolean; newtablename : string ) : boolean;
var i: integer; s : string;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Dat2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;

  with table do
  begin
   if Connection = nil then
     Connection := dm.FDConnection1;
   if not Connection.TableExists(TableName) then
     exit;

   try
    if not active then open;
    disablecontrols;
    first;
    if headings then
    begin
      s := '';
     for i := 0 to fieldcount-1 do
     begin
       s := s + fields[i].FieldName;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
    end;

    while not eof do
    begin
     s := '';
     for i := 0 to fieldcount-1 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting table');
     exit;

    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;


function SaveDat2Dbf( table : TTdbTable; destpath : string ): boolean;
var i : integer; TempTable : TTdbTable;
begin
//replacing TdbTable.SaveToFile(DestPath, tffDBase) due to legacy DB bug;
try

 table.SaveToFile('tempdat.dat', tffTDB);
 TempTable := TTdbTable.Create(nil);

 with TempTable do
 begin

  Connection := dm.FDConnection1;
  TableName := 'tempdat';
  Open;

  for i := 0 to fieldcount-1 do
    if FieldDefs[ i ].DataType = ftInteger then
      FieldDefs[ i ].DataType := ftFloat;

  AlterTable;
  SaveToFile(DestPath, tffDBase);
  Close;
  if Connection.TableExists(TableName) then
    Connection.ExecSQL('DROP TABLE ' + TableName);
  Free;

 end;

 except
   showmessage('Export failed for table: ' + destpath );
   Exit(false);
 end;
 result := true;
end;



function Base2DelimFile( delim : string; headings : boolean; newtablename : string ) : boolean;
var i: integer; s : string;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Base2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;

  with dm.basetable do
  begin
     if Connection = nil then
       Connection := dm.FDConnection1;
     if not Connection.TableExists(TableName) then exit;

   try
    if not active then open;
    disablecontrols;
    first;
    if headings then
    begin
      s := '';
     for i := 0 to fieldcount-1 do
     begin
       s := s + fields[i].FieldName;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
    end;

    while not eof do
    begin
     s := '';
     for i := 0 to fieldcount-1 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting Overview table');
     exit;

    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;

function BaseSection2DelimFile( fromname, toname, delim : string; headings : boolean; newtablename : string ) : boolean;
var i, i1, i2: integer; s : string;  fnlist : tstringlist;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Base2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;
  fnlist := tstringlist.create;

  with dm.basetable do
  begin
     if Connection = nil then
       Connection := dm.FDConnection1;
     if not Connection.TableExists(TableName) then exit;

   getfieldnames( fnlist );
   i1 := fnlist.indexof( fromname );
   if i1 = -1 then showmessage('FromName not found');
   i2 := fnlist.indexof( toname);
   if i2 = -1 then showmessage('ToName not found');

   try
    if not active then open;
    disablecontrols;
    first;
    if headings then
    begin
      s := '';
     for i := i1 to i2 do
     begin
       s := s + fields[i].FieldName;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
    end;

    while not eof do
    begin
     s := '';
     for i := i1 to i2 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting Overview table');
     exit;

    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;

function BaseSectionAndDataName2DelimFile( fromname, toname, delim : string; headings : boolean; newtablename : string ) : boolean;
var i, i1, i2: integer; s : string;  fnlist : tstringlist;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Base2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;
  fnlist := tstringlist.create;

  with dm.basetable do
  begin
     if Connection = nil then
       Connection := dm.FDConnection1;
     if not Connection.TableExists(TableName) then exit;

   getfieldnames( fnlist );
   i1 := fnlist.indexof( fromname );
   if i1 = -1 then showmessage('FromName not found');
   i2 := fnlist.indexof( toname);
   if i2 = -1 then showmessage('ToName not found');

   try
    if not active then open;
    disablecontrols;
    first;
    if headings then
    begin
      s := 'dataname' + delim;
     for i := i1 to i2 do
     begin
       s := s + fields[i].FieldName;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
    end;

    while not eof do
    begin
     s := '';
     if i1 > 0 then s := fields[0].AsString + delim;
     for i := i1 to i2 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting table');
     exit;

    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;


function PatternStatisticsTable2DelimFile( fromname, delim : string; headings : boolean; newtablename : string ) : boolean;
var i, i1, i2: integer; s : string;  fnlist : tstringlist;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Base2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;
  fnlist := tstringlist.create;

  with dm.basetable do
  begin
     if Connection = nil then
       Connection := dm.FDConnection1;
     if not Connection.TableExists(TableName) then exit;

   getfieldnames( fnlist );
   i1 := fnlist.indexof( fromname );
   if i1 = -1 then showmessage('FromName not found');
   i2 := fnlist.count-1;
   if i2 = -1 then showmessage('ToName not found');

   try
    if not active then open;
    disablecontrols;
    first;
    if headings then
    begin
      s := 'dataname' + delim;
     for i := i1 to i2 do
     begin
       s := s + fields[i].FieldName;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
    end;

    while not eof do
    begin
     s := '';
     if i1 > 0 then s := fields[0].AsString + delim;
     for i := i1 to i2 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting table');
     exit;

    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;


function SearchParameters2DelimFile( fromname, delim : string; headings : boolean; newtablename : string ) : boolean;
var i, i1, i2, i3, i4: integer; s : string;  fnlist : tstringlist;
FileList : Tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Base2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;
  fnlist := tstringlist.create;

  with dm.basetable do
  begin
     if Connection = nil then
       Connection := dm.FDConnection1;
     if not Connection.TableExists(TableName) then exit;

   getfieldnames( fnlist );
   i1 := fnlist.indexof( fromname );
   if i1 = -1 then showmessage('FromName not found');
   i2 := fnlist.indexof( 'StatMinOccs' );
   if i2 = -1 then showmessage('ToName not found');

   i4 := -1;
   i3 := fnlist.indexof( 'p_max' );
   if i3 = -1 then showmessage('FromName not found');
   if fnlist.count > i3 +1 then
   begin
    inc( i3 );
    i4 := fnlist.Count-1;
   end;

   try
    if not active then open;
    disablecontrols;
    first;
    if headings then
    begin
      s := 'dataname' + delim;
     for i := i1 to i2 do
     begin
       s := s + fields[i].FieldName;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;
     filelist.add( s );
    end;

    while not eof do
    begin
     s := '';
     if i1 > 0 then s := fields[0].AsString + delim;
     for i := i1 to i2 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;

     if i4 > -1 then
     for i := i3 to i4 do
     begin
       s := s + fields[i].asstring;
       if i < fieldcount-1 then s := s + delim;  // ??
     end;

     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting table');
     exit;

    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );

 result := true;
end;

procedure TranslateVariableName( var s : string );
begin
  if lowercase( s ) = 'EventTypes' then s := 'EventTypes';
  if lowercase( s ) = 'obstime'    then s := 'Duration';
  if lowercase( s ) = 'datapoints' then s := 'Events';
end;

function List2DelimitedLine( wlist : tstrings; delim : string ): string;
var i : integer; s : string;
begin
result := '';
s := '';
if wlist.count > 0 then
 for i := 0 to wlist.count-1 do
 begin
  s := s + wlist[i];
  if i < wlist.count-1 then s := s + delim;
 end;
result := s;
end;


function BaseTableSection2DelimFileWindep( fromname, toname, delim : string; headings : boolean; newtablename : string; addindep : boolean ) : boolean;
var i, i1, i2, i3, i4: integer; s : string;  fnlist : tstringlist;
FileList : Tstringlist;
wlist : tstringlist;
begin
  result := false;

  if delim = ' ' then
  begin
   showmessage('Error in Base2DelimFile: delim = blank/space');
   exit;
  end;

  FileList := Tstringlist.create;
  fnlist := tstringlist.create;
  wlist  := tstringlist.Create;

  with dm.basetable do
  begin
     if Connection = nil then
       Connection := dm.FDConnection1;
     if not Connection.TableExists(TableName) then exit;

   getfieldnames( fnlist );
   i1 := fnlist.indexof( fromname );
   if i1 = -1 then showmessage('FromName not found');
   i2 := fnlist.indexof( toname );
   if i2 = -1 then showmessage('ToName not found');

   i3 := -1;
   i4 := -1;
   if addindep then
   begin
   
     i3 := fnlist.indexof( 'p_max' );
     if i3 = -1 then
     begin
      showmessage('Error in BaseTableSection2DelimFileWindep: variable name "p_max" not found');
      exit;
     end;

     if fieldcount > i3 +1 then
     begin
      inc( i3 );
      i4 := fieldcount-1;
     end;

   end;

   try
    if not active then open;
    disablecontrols;
    first;
    wlist.Clear;
    if headings then
    begin
     if i1 > 0 then wlist.Add( 'dataname' );
     for i := i1 to i2 do wlist.add( fields[i].FieldName );

     if i4 > -1 then
     for i := i3 to i4 do wlist.add( fields[i].FieldName );

     s := List2DelimitedLine( wlist, delim );
     filelist.add( s );
    end;

    while not eof do
    begin
     wlist.Clear;
     if i1 > 0 then wlist.Add( fields[0].AsString ); //adding the dataname
     for i := i1 to i2 do wlist.add( fields[i].value );

     if i4 > -1 then
      for i := i3 to i4 do
       if fields[i].value = Null
        then wlist.add( '' )
        else wlist.add( fields[i].value );

     s := List2DelimitedLine( wlist, delim );
     filelist.add( s );
     next;
    end;

    except
     enablecontrols;
     showmessage('Error exporting table');
     exit;
    end;
  end;

 filelist.SaveToFile( newtablename );
 filelist.clear;
 freeandnil( FileList );
 freeandnil( fnlist );
 freeandnil( wlist );

 result := true;
end;

//---------------- 2006 March

function FieldRangeToVariant( table : ttdbtable; i1, i2 : integer; var varr : tvarr ): boolean;
var i : integer;
begin
setlength( varr, i2-i1+1 );

with table do
 if active then
   for i := i1 to i2 do
     with fields[i] do
     begin
      varr[ i-i1 ] := value;
     end;

result := true;
end;


function FieldRangeToFile( table : ttdbtable; i1, i2 : integer; filnam : string ): boolean;
var i : integer;
list : Tstringlist;
begin
try

 list := tstringlist.Create;

  with table do
   if active then
    for i := i1 to i2 do
     with fields[i] do
     begin
        if DataType = ftstring then list.Add( asstring );
        if datatype = ftinteger then list.Add( inttostr( asinteger ) );
        if datatype = ftfloat then list.Add( floattostr( asfloat ) );
        if datatype = ftboolean then
          if ( asboolean = true ) then list.Add( 'true' ) else list.add( 'false' );
     end;

   list.SaveToFile( filnam );

finally

  freeandnil( list );

end;

result := true;
end;

function FieldRangeToText( table : ttdbtable; i1, i2 : integer; var tx : text ): boolean;
var i : integer;
list : Tstringlist;
begin

try

  with table do
   if active then
    for i := i1 to i2 do
     with fields[i] do
     begin
        if DataType = ftstring then writeln( tx, asstring );
        if datatype = ftinteger then writeln( tx, asinteger );
        if datatype = ftfloat then writeln( tx, asfloat );
        if datatype = ftboolean then
          if ( asboolean = true ) then writeln( tx, 'true' ) else writeln( tx, 'false' );
     end;

finally

  freeandnil( list );

end;

result := true;
end;




function FileToFieldRange( table : ttdbtable; i1, i2 : integer; filnam : string ): boolean;
var i, j : integer;
list : Tstringlist;
begin
try

  list := tstringlist.Create;
  list.loadfromFile( filnam );

  j := 0;
  with table do
  begin
   if active then
    for i := i1 to i2 do
     with fields[i] do
     begin

        edit;

        if DataType = ftstring then asstring   := list[ j ];
        if datatype = ftinteger then asinteger :=  strtoint( list[ j ] );
        if datatype = ftfloat then asfloat     := strtofloat( list[ j ] );
        if datatype = ftboolean then
          if ( asboolean = true ) then
           if list[ j ] = 'true' then asboolean := true
                                 else asboolean := false;


       inc( j );
     end;
      if state in dsEditModes then post;
      edit;
    end;

finally

freeandnil( list );

end;

result := true;
end;

function RawDataSegmentsToStringlist( ID : integer; dname : string; var list : tstringlist ): boolean;
var t, occno, idx, lastocc : integer;  s, oldind : string;  x : Tdyndouble_Series; w : tintegerdynarray;
begin

try

  list.clear;
  DoubleSeries2Dyn( id, x );
  GetDiffPrimIdsInPatDyn( id, w );

  lastocc := 0;
  with dm.rawdatatable do
   if active then
   begin

    oldind := indexname;
    //indexname := 'rawshowindex'; // Budapest 2016 Oct 21
    indexfieldnames := 'dataname;time;eventtype'; //Budapest 2016 Oct 21

    filtered := false;
    filter   := 'dataname = ' + quotedstr( dname );
    filtered := true;

    first;
    while not eof do
    begin
       t := fieldbyname('time').asinteger;
       occno := InDyndoubleseriesInterval( x, t );
       if occno > -1 then
       begin
        if occno <> lastocc then list.add( '' );
        lastocc := occno;
        s := ( lowercase( trim( fieldbyname('eventtype').asstring ) ));
        if ( s <> ':' ) and ( s <> '&' ) then
        begin
         idx := eventtypelist.indexof( s ) + 1;
         if inlist( w, idx ) then s := uppercase( s );
         list.add( inttostr( t ) + tab + s );
        end;
       end;
     next;
    end;
    indexname := oldind;
    filtered  := false;
   end;

finally
 finalize( x );
end;

result := true;
end;

initialization

  wlist := tstringlist.create;

finalization

  freeandnil( wlist );

end.

