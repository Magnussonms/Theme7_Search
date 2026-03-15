unit uproject;
// DEPENDENT

interface

uses udatamodule, Classes, forms, windows;

const

  ProjectEtsListFileName = 'ProjectETsList.zqz';

function CreateNewProject: boolean;
function OpenExistingProject: boolean;

function CloseCurrentProject: boolean;

function DeleteDnameFromSomeTables( dname : string ) : boolean;

function RemoveDataNameFromProject( dname : string ): boolean;

function DeleteDataNameFromCountTables( dname : string ) : boolean;

function CreateProjectTables : boolean;
function OpenProjectTables : boolean;
function CloseProjectTables : boolean;
function DeleteOldProjectFiles : boolean;

function SetClassSelectionTable: boolean;

implementation
uses udiagramtools, uvvtimportexport,types, uetcounts, dialogs, sysutils, controls, db, uchecklist, uindextools, urawdata,
uvarioustools, utabletools, uvariables, uindepvars, uvisitcounts, udfilter, uthegrid, utzones,
ucreatetables, udirectorytools, tdbdataset, utypes, upromeminifile, ufileetcounts, uvvttools, uteffector,
uobspertools, udstring, idglobal, ubase, urdt, uvvtopening, ueventtools, utabletoolsmixed,
utturningpoint, ustringlist, uzzz2D, umystatsandstrings, ufiletools, uio24;

function DeleteDataNameFromCountTables( dname : string ) : boolean;
var olddir : string;
begin
result := false;
try
with dm do
  try

  olddir := getcurrentdir;

//  if not opentable( dm.etrawcountstable, syspath, 'etrawcountstable' ) then exit;
//  if not DeleteFilteredRecords( dm.etrawcountstable, 'dataname', dname ) then exit;

  if not opentable( dm.itemrawdifftable, syspath, 'itemrawdifftable' ) then exit;
  if not DeleteFilteredRecords( dm.itemrawdifftable, 'dataname', dname ) then exit;

  if not opentable( dm.itemrawoccstable, syspath, 'itemrawoccstable' ) then exit;
  if not DeleteFilteredRecords( dm.itemrawoccstable, 'dataname', dname ) then exit;

//  if not opentable( dm.etdiffpatstable, syspath, 'etdiffpatstable' ) then exit;
//  if not DeleteFilteredRecords( dm.etdiffpatstable, 'dataname', dname ) then exit;

//  if not opentable( dm.etpatoccstable, syspath, 'etpatoccstable' ) then exit;
//  if not DeleteFilteredRecords( dm.etpatoccstable, 'dataname', dname ) then exit;

//  if not opentable( dm.itemdiffpatstable, syspath, 'itemdiffpatstable' ) then exit;
//  if not DeleteFilteredRecords( dm.itemdiffpatstable, 'dataname', dname ) then exit;

//  if not opentable( dm.itempatoccstable, syspath, 'itempatoccstable' ) then exit;
//  if not DeleteFilteredRecords( dm.itempatoccstable, 'dataname', dname ) then exit;

 finally
  setcurrentdir( olddir );
 end;
except
 exit
end;
result := true;
end;

function RemoveDataNameFromProject( dname : string ): boolean;
begin
result := false;
try

  if not DeleteDerivedPatData( dname ) then exit;

  if not deletefilteredrecords( dm.ETcountsTable, 'dataname', dname ) then exit;
  if not deletefilteredrecords( dm.rawdatatable,      'dataname', dname ) then exit;

  if not DeleteDataNameFromCountTables( dname ) then exit;

  if not MyDeleteDnameFromTable( dm.bursttable,          syspath, 'bursttable', dname )then exit;

  if not MyDeleteDnameFromTable( dm.markertable,         syspath, 'markerselectiontable', dname )then exit;

//  if not DeleteFilteredRecords( dm.mhsrandomtable,  'dataname', dname ) then exit;

  if not opentable( dm.basetable, syspath, 'base' ) then exit;
  if not DeleteFilteredRecords( dm.basetable, 'dataname', dname ) then exit;

except
 exit
end;
result := true;
end;

function CreateNewProject: boolean;
begin
result := false;
try

  nprim  := 0;

  nnodes := 0;

  if not MyIsStrAlphaNumeric( projectname ) then
  begin
    showmessage('Project name may contain only letters, numbers, and the underscore character and should begin with a letter.');
    exit;
  end;

//  if not CreateAllSubDirectories then exit;

  if not WriteNewProIniFile then exit;

  if not DeleteOldProjectFiles then exit;

  projecteventtypes.Clear;
  eventtypelist.Clear;

//  if not ImportCategories then exit;

  if assigned(fchecklist) then
    fchecklist.SelAll(true);

  //sblastcaption := '';

  stopprocessing := false;

  //fdongle.checkkeystatus;

  //IsOpen := false;

  if assigned( ffilter ) then ffilter.Templateedit.Clear;

 {$I-}
 { Change to directory specified in Edit1 }
  chdir( projectpath );
  if IOResult <> 0 then
  begin
    MessageDlg('Cannot find directory: ' + projectpath, mtWarning, [mbOk], 0);
  end;
 {$I+}

  projecteventtypes.Clear;

  if not CreateProjectTables then exit;

  if not openvvt then exit;  

  if not SetClassSelectionTable then exit;

  if not OpenProjectTables then exit;

except
 exit
end;
result := true;
end;

function OpenExistingProject: boolean;
begin
result := false;
try

 if not CloseCurrentProject then exit;

 if not OpenProjectTables then exit;

except
 exit
end;
result := true;
end;

function CloseCurrentProject: boolean;
begin
result := false;
try

 CloseProjectTables;

 finalize( classselectionarr );

except
 exit
end;
result := true;
end;

function SetClassSelectionTable: boolean;
var i : integer;
begin
result := false;
try

 if vvtclassnames.count > 0 then
  with dm.classselectiontable do
  begin
   if not exists then exit;   
   if not active then open;
   disablecontrols;

   for i := 0 to vvtclassnames.Count - 1 do
    appendrecord( [ 'Y', vvtclassnames[ i ] ] );

   enablecontrols;
  end;

except
 exit
end;
result := true;
end;

function CreateProjectTables : boolean;
begin
result := false;
try

 if not dm.CreateRawDataTable then exit;

 if not dm.CreateProcessingTable( dm.processingtable, syspath, 'processingtable' ) then exit;

 if not CreateBase then exit;

 if not dm.CreateClassSelectionTable then exit;

 if not CreateEventTypeTable then exit;

 if not CreateETsInSelectedPatsTable then exit;

 if not CreateFileETcountsTable then exit;

 if not CreateTSNtable then exit;

 if not CreateProjectObsPerTable then exit;

 if not CreateMarkerTables then exit;

 if not CreateStateSelectionTable then exit;

 with dm do
 begin

  if not CreateMhsTable( MHStable, projectpath + SysDirName, 'mhstable', 'dataname;id' ) then exit;

  if not CreateMhsTable( MHSRandomTable, projectpath + SysDirName, 'mhsrandomtable', 'dataname;kind;loop;id' ) then exit;

  if not CreateDoubleSeriesTable( dm.doubleseriestable )  then exit;

  if not CreateDoubleSeriesTable( dm.randomdoubleseriestable )  then exit;

  if not CreatePacketTable then exit;

  if not CreateTeffectorTable( teffectortable, projectpath + SysDirName, 'teffectortable', 'dataname;effectortime;idaffected' ) then exit;

  if not CreateTturningpointTable( tturningpointtable, projectpath + SysDirName, 'tturningpointtable', 'dataname;idaffected;beforeafter' ) then exit;

 end;

 if fileexists( addbackslashs( projectpath ) + 'hummitocrs.txt' ) then
  if not HumMitoCrs2Tdata( addbackslashs( projectpath ) + 'hummitocrs.txt' ) then
   showmessage('CRS to Tdata failed');

except
 exit
end;
result := true;
end;

function CloseProjectTables : boolean;
begin
result := false;
try


   with dm do
   begin

     with basetable do
      if active
       then close;

     with classselectiontable do
     if active then
      close;

     doubleseriestable.close;
     randomdoubleseriestable.close;

  {   with rdt do
      if active
       then close;}

     with rawdatatable do
      if active
       then close;

     with EventTypeTable do
      if active
       then close;

     with ETsInSelectedPats do
      if active
       then close;

     with ETcountsTable do
      if active
       then close;

     with obspertable do
      if active
       then close;

     with markertable do
      if active
       then close;

     with worktable do
      if active
       then close;

     with tsntable do
     if active then close;

     with processingtable do
     if active then close;

     with teffectortable do
     if active then close;

     with tturningpointtable do
     if active then close;

     // raw:
  //   with etrawcountstable do
  //   if active then close;

     with itemrawdifftable do
     if active then close;

     with itemrawoccstable do
     if active then close;

     // pats:
  //   with etdiffpatstable do
  //   if active then close;

  //   with etpatoccstable do
  //   if active then close;

  //   with itemdiffpatstable do
   //  if active then close;

  //   with itempatoccstable do
  //   if active then close;

     with bursttable do
     if active then close;


   {with preretrotable do
   if active then
   begin
    Dat2DelimFile( preretrotable, tab, true, 'preretrotable.txt' );
    close;
   end;}

 end;

except
 exit
end;
result := true;
end;

function DeleteOldProjectFiles : boolean;
begin
result := false;
try

 if fileexists( syspath +  'L_samplenames.txt' ) then deletefile( syspath +  'L_samplenames.txt' );

 if not dm.DeleteCountTables then exit;

 if not MyDeleteTable( dm.classselectiontable, syspath, 'classselectiontable' )then exit;

 if not MyDeleteTable( dm.eventtypetable,      syspath, 'eventtypetable' )then exit;

 if not MyDeleteTable( dm.ETcountsTable,   syspath, 'fileetcounts' )then exit;

// if not MyDeleteTable( dm.rdt,                 syspath, 'rdt' )then exit;

 if not MyDeleteTable( dm.rawdatatable,       syspath, 'rawdatatable' )then exit;

 if not MyDeleteTable( dm.bursttable,         syspath, 'bursttable' )then exit;

 if not MyDeleteTable( dm.markertable,       syspath, 'markerselectiontable' )then exit;

 if fileexists( SelectedVarsFileName )
    then deletefile( SelectedVarsFileName );

 PatternFilter  := false;

except
 exit
end;
result := true;
end;

function DeleteDnameFromSomeTables( dname : string ) : boolean;
begin
result := false;
try


// if not MyDeleteDnameFromTable( dm.eventtypetable,      syspath, 'eventtypetable', dname )then exit;


 PatternFilter  := false;

except
 exit
end;
result := true;
end;

{
function ContinueEvenIfRandomized : boolean;
var list : tstringlist;
begin
result := false;
mainform.EnableNormalSearch;
if  fpromeminifile.GetYesNoRandomized = 'yes' then
begin
   //  if MessageDlg('Warning: Data is randomized. Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;

     mainform.SetMainCaption( 'Theme - ' + projectname + '.tpf' + '  --  Randomized Data' );
     showmessage('WARNING: Randomized data.');
  end;
result := true;
end;
}


{function OpenTable( table : TTdbtable; dir, tabnam : string ) : boolean;
begin
result := false;
try

 with table do
 begin

  close;

  databasename := dir;
  tablename    := tabnam;

  if not exists then exit;

  if not active then open;

 end;

except
 exit
end;
result := true;
end; }

function OpenProjectTables : boolean;
var s : string;
begin
result := false;
try

// if not initzzz2D then exit;

 if fileexists( 'prolookup' ) then
 begin
   assignfile( prolookup, 'prolookup' );
   reset( prolookup );
   if not eof( prolookup ) then
   begin
    read( prolookup );
   end;
 end;

 if not OpenBase then exit;

 if not OpenTable( dm.classselectiontable,      syspath, 'classselectiontable'  ) then exit;

 if not OpenVVT then exit;

 if not OpenTable( dm.processingtable,   syspath, 'processingtable'  ) then exit;

 if not OpenTable( dm.rawdatatable,      syspath, 'RawDataTable'  ) then exit;

 if not OpenTable( dm.ETcountsTable, syspath, 'fileetcounts'  ) then exit;

 if not OpenTable( dm.markertable,      syspath, 'markerselectiontable'  ) then exit;

 // showmessage( inttostr( dm.EventTypeTable.RecordCount ) );
 if not OpenTable( dm.EventTypeTable,    syspath, 'eventtypetable'  ) then exit;
 if not StringColum2List( dm.eventtypetable, 'eventtype', projecteventtypes, false ) then exit; // ??

 if not StringColum2List( dm.eventtypetable, 'eventtype', projecteventtypes, false ) then exit;
 if not List2TokenList( projecteventtypes, projectitems, false ) then exit;
 projectitems.sorted := true;

 if not OpenTable( dm.doubleseriestable, syspath, 'DoubleSeriesTable'  ) then exit;

 if not OpenTable( dm.randomdoubleseriestable, syspath, 'RandomDoubleSeriesTable'  ) then exit;

 if not OpenTable( dm.mhstable,       syspath, 'MhsTable'  ) then exit;

 if not OpenTable( dm.tsntable,       syspath, 'tsntable'  ) then exit;

 if not OpenTable( dm.mhsrandomtable, syspath, 'MhsRandomTable'  ) then exit;

 if not OpenTable( dm.packettable,    syspath, 'PacketTable'  ) then exit;

 if not OpenTable( dm.obspertable,    syspath, 'projectobspertable'  ) then exit;

 if not OpenTable( dm.teffectortable, syspath, 'teffectortable'  ) then exit;

 if not OpenTable( dm.tturningpointtable, syspath, 'tturningpointtable'  ) then exit;

 if tableexists( dm.bursttable, syspath, 'bursttable' ) then
   if not OpenTable( dm.bursttable, syspath, 'bursttable'  ) then exit;

// if not OpenRdt then exit;

 // count tables:
   // raw
//   if tableexists( dm.etrawcountstable, syspath, 'etrawcountstable' ) then
//    if not OpenTable( dm.etrawcountstable, syspath, 'etrawcountstable'  ) then exit;

   if tableexists( dm.itemrawdifftable, syspath, 'itemrawdifftable' ) then
     if not OpenTable( dm.itemrawdifftable, syspath, 'itemrawdifftable'  ) then exit;

   if tableexists( dm.itemrawoccstable, syspath, 'itemrawoccstable' ) then
      if not OpenTable( dm.itemrawoccstable, syspath, 'itemrawoccstable'  ) then exit;

   // pats:

//   if tableexists( dm.etdiffpatstable, syspath, 'etdiffpatstable'  ) then
//    if not OpenTable( dm.etdiffpatstable, syspath, 'etdiffpatstable'  ) then exit;

//   if tableexists( dm.etpatoccstable, syspath, 'etpatoccstable'  ) then
//    if not OpenTable( dm.etpatoccstable, syspath, 'etpatoccstable'  ) then exit;

//   if tableexists( dm.itemdiffpatstable, syspath, 'itemdiffpatstable'  ) then
 //   if not OpenTable( dm.itemdiffpatstable, syspath, 'itemdiffpatstable'  ) then exit;

 //  if tableexists( dm.itempatoccstable, syspath, 'itempatoccstable'  ) then
 //   if not OpenTable( dm.itempatoccstable, syspath, 'itempatoccstable'  ) then exit;


 //Open external reference tables:

   s := projectpath; //extractfilepath( paramstr( 0 ) );
   if fileexists( s + 'hummitocrs.txt' ) then
   begin
    if not HumMitoCrs2Refdiaarr( s + 'hummitocrs.txt' ) then
       showmessage('Reading Reference Diagramfile failed');

    if not HumMitoCrs2Tdata(s + 'hummitocrs.txt' ) then
       showmessage('CRS to Tdata failed');
   end;
// end open external reference tables


 // end count tables

 if fileexists( 'indepvarstable.txt') then
 begin
  dm.IndepVarsTable.Close;
  if not DelimFile2Dat( 'indepvarstable.txt', tab, true, 'indepvarstable' ) then exit;
  if not OpenTable( dm.indepvarstable, projectpath, 'indepvarstable'  ) then exit;
 end;

{if fileexists( 'gridfile.nxy' ) then
  if not ImportTheGrid then exit;   //??  }

 if fileexists( 'gridfile.nxy' ) then
   if not dm.ReadPathTable then exit; //??

// if not IndepvarsToBase then exit; //23.12.07

if dm.BaseTable.RecordCount = 1 then
 if fileexists( syspath +  'L_samplenames.txt' )
  then L_samplenames.LoadFromFile( syspath +  'L_samplenames.txt' );

   if tableexists( dm.selectbystates, syspath, 'selectbystatestable'  )then
   begin
     if not OpenTable( dm.selectbystates, syspath, 'selectbystatestable'  ) then exit;
   end
   else
    if not CreateStateSelectionTable then
    begin
     showmessage( 'Error creating StateSelection table');
    end;;

except
 exit
end;
result := true;
end;

end.
