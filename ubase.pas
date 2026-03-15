unit ubase;
// independent

interface

uses Classes, Grids, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, DB, utypes, types, sysutils;

//function IndepvarsToBase : boolean;

function Basecheckdatalimits : boolean;

function OpenBase : boolean;

function CheckBaseTableVersion : boolean;

function  CreateBase : boolean;

procedure ClearBase;

function  BaseDataNames2List( list : Tstrings; fromcurrent : boolean ) : boolean;


function AddBaseColumns( varnames, datatypelist : Tstrings ) : boolean;

function HasIndepVars: boolean;

function IndepVarVals2SG ( SG : tstringgrid ) : boolean;

procedure SetSearchEndTime( startorend : string );

//function CreateIndepVarsFile : boolean;

var
  FormatSettings : TFormatSettings;

implementation
uses udirectorytools, uvariables, uindepvars, Variants, udynlists, Forms,
utabletoolsmixed, idglobal, udsmall, math, upromeminifile, dateutils,
udatamodule, Dialogs, Controls, System.UITypes, udstring, ustringlist, uproject, TdbDataSet;

procedure SetSearchEndTime( startorend : string );
var t1, t2 : tdatetime; s, w : string;
begin
try
  with dm.BaseTable do
  begin

    if not ( state in [ dsedit, dsinsert ] ) then edit;

    FieldByName( startorend ).asstring := datetimetostr( now, formatsettings );

    if lowercase( startorend ) = 'searchends' then
     if FieldByName( 'SearchStart' ).value <> null then
     begin

      s  := FieldByName( 'SearchStart' ).asstring;
      t1 := StrToDateTime( s, formatsettings );

      //    tstamp1 := DateTimeToTimeStamp( t1 );
      //    decodedate( StrToDateTime( s, formatsettings ), year, month, day );
      //    decodetime( StrToDateTime( s, formatsettings ), hh, mm, ss, ms );

      w  := FieldByName( 'SearchEnds' ).asstring;
      t2 := StrToDateTime( w, formatsettings );

      //     tstamp2 := DateTimeToTimeStamp( t2 );

     // FieldByName( 'SearchDuration' ).asinteger :=  MinutesBetween( t2, t1 );

     end;

    if (state in [ dsedit, dsinsert ]) then
    begin
      post;
      edit;
     end;

  end;
except
 exit
end;
end;



function BaseDataNames2List( list : Tstrings; fromcurrent : boolean ) : boolean;
var b : tbookmark;
begin
result := false;
try

  list.clear;
  
  with dm.BaseTable do
  begin
   if not active then
   begin
    Connection := dm.FDConnection1;
    tablename    := 'base';
    if Connection.TableExists(tablename) then
      open
    else
    begin
      showmessage('Error: Base table not found');
      exit;
    end;
    end;

    try

      b := getbookmark;

      disablecontrols;
      if not fromcurrent then first;
      while not eof do
      begin
       list.add( fieldbyname('dataname').AsString );
       next;
      end;

      if not isempty then
       gotobookmark( b );

    finally
     enablecontrols;
    end;

   end;

except
 exit
end;
result := true;
end;

procedure ClearBase;
begin
 with dm.basetable do
 begin
  if active then
  begin
    close;
    emptytable
  end
  else
  begin
   Connection := dm.FDConnection1;
   tablename    := 'base';
    if Connection.TableExists(tablename) then emptytable
  end;
 end;

end;

(*
procedure AddThemeBaseFieldDefs( fd : Tfielddefs );
var pre : string; i, j, numpars, numstats : integer;
begin
 with fd do
 begin

  {---------Data file names:}

      Add ('DATANAME',          ftString,  20, true);
      Add ('SearchStart',       ftstring,  20, true);
      Add ('SearchEnds',        ftstring,  20, true);
//      Add ('SearchDuration',    ftstring,  20, true);

//      Add ('DATAPATH',     ftString, 48, false);
//      Add ('OBJECT',       ftString, 24, false);
//      Add ('OBJECTPATH',   ftString, 48, false);

  {-------- Raw data counts:}

      add( 'ObsTime',      ftFloat, 0, false );
      add( 'DataPoints',   ftFloat, 0, false );
      add( 'DataRate',     ftFloat,   0, false );
      add( 'EventTypes',   ftFloat, 0, false );

   //  Search parameters:

      add( 'MinOccs',     ftInteger,  0, false );
      add( 'MinSamples',  ftInteger,  0, false );
      add( 'SignLevel',   ftFloat,    0, false );
      add( 'Maxlevels',   ftInteger,  0, false );
      add( 'LumpFactor',  ftFloat,    0, false );
      add( 'PBestimate',  ftInteger,  0, false );
  //    add( 'DropENDs',    ftboolean,  0, false );
      add( 'FARR',        ftFloat,    0, false );
      add( 'FastFreeLi',  ftInteger,  0, false );
 //     add( 'ExclRedETs',  ftString,   1, false );
      add( 'ExclFreqET',  ftFloat,    0, false );
      add( 'SimFilter',   ftboolean,  0, false );
      add( 'StatMinOccs', ftinteger,  0, false );
      add( 'Pchangeratio',ftfloat,  0, false );
//      add( 'MaxPatterns', ftinteger, 0, false );

      {
      add( searchparamnames[ 10 ], ftString,     1, false );    {ProTermOnly}
      add( searchparamnames[ 11 ], ftFloat,      0, false );    {MinDensity}
      }

   {end Search parameters}

     {Test use:}

 //     add( 'Binomial', ftinteger, 0, false );
 //     add( 'Poisson',  ftinteger, 0, false );
 //     add( 'TotTests', ftinteger, 0, false );  {20. May 01}
 //     add( 'FastTests',ftinteger, 0, false );  {20. May 01}
 //     add( 'FreeTests',ftinteger, 0, false );  {20. May 01}
 //     add( 'CritInt',  ftinteger, 0, false );  {20. May 01}
 //     add( 'RawSeries',ftinteger, 0, false );  {20. May 01}
 //     add( 'GenSeries',ftinteger, 0, false );  {20. May 01}
 //     add( 'TotSeries',ftinteger, 0, false );  {20. May 01}
 //     add( 'GenPoints',ftinteger, 0, false );  {20. May 01}
 //     add( 'TotPoints',ftinteger, 0, false );  {20. May 01}
 //     add( 'Nodes',    ftinteger, 0, false );  {20. May 01}
 //     add( 'DiskNodes',ftinteger, 0, false );  {20. May 01}
 //     add( 'Improved', ftinteger, 0, false );  {20. May 01}
 //     add( 'Redundant',ftinteger, 0, false );  {20. May 01}

     {Results:}

     {General counts: }

//      add( 'HasPatterns', ftinteger, 0, false );
      add( 'NonTerm',     ftfloat, 0, false );

  //    add( 'Patterns',  ftFloat, 0, false ); {dummy}

      add( 'PatDiff',   ftinteger, 0, false );
      add( 'PatOccs',   ftinteger, 0, false );
      add( 'MonoDiff',  ftinteger, 0, false );
      add( 'MonoOccs',  ftinteger, 0, false );
      add( 'InterDiff', ftinteger, 0, false );
      add( 'InterOccs', ftinteger, 0, false );

      {statistics for N, Length, Level, nSwitches and nActors:}
      numpars  := high( paranames );
      numstats := high( statnames );

      for i := 0 to numpars do
       for j := 0 to numstats do
         add( paranames[i] + '_' + statnames[j],  ftFloat, 0, false );

   {---------- Processing status }

 //   add( 'Status', ftString, 10, false );

    {showmessage( inttostr( fd.Count ));}

   {Status is last initial base variable,
    but external variables may be added later.}

 end;
end;
*)

procedure TdbAddThemeBaseFieldDefs( xfielddefs : TFieldDefs );
var i, j, numpars, numstats : integer;
var Def: TFieldDef;
  function AddDef(const AName: string; AType: TFieldType; ASize: Integer; ARequired: Boolean): TFieldDef;
  begin
    xfielddefs.Add(AName, AType, ASize, ARequired);
    Result := xfielddefs.Items[xfielddefs.Count - 1];
  end;
begin
 with xfielddefs do
 begin

      clear;

      Add ('DATANAME',          ftString,   64, true);
      Add ('Source',            ftString,  128, false);

    //  Add ('RunStart',          ftString,   20, false);
     // Add ('RunEnds',           ftString,   20, false);
     // Add ('RunDuration',       ftInteger,   0, false);

      Add ('SearchStart',       ftString,   20, false);
      Add ('SearchEnds',        ftString,   20, false);
   //   Add ('SearchDuration',    ftInteger,  0, false);

  //    Add ('RandomSimStart',    ftString,   20, false);
  //    Add ('RandomSimEnds',     ftString,   20, false);
  //    Add ('RandSimDuration',   ftInteger,   0, false);

     //      Add ('DATAPATH',     ftString, 48, false);
     //      Add ('OBJECT',       ftString, 24, false);
     //      Add ('OBJECTPATH',   ftString, 48, false);

  {-------- Raw data counts:}

      add( 'Classes',      ftInteger, 0, false );
      add( 'Items',        ftInteger, 0, false );

      add( 'EventTypes',   ftInteger, 0, false );

      def :=  AddDef( 'ETmean', ftFloat,   0, false );
      def.Precision := 2;
      def.Required := true;

      def :=  AddDef( 'ETstd', ftFloat,   0, false );
      def.Precision := 2;
      def.Required := true;

      def :=  AddDef( 'ETmedian', ftFloat,   0, false );
      def.Precision := 2;
      def.Required := true;

      def :=  AddDef( 'ETmode', ftFloat,   0, false );
      def.Precision := 2;
      def.Required := true;

      add( 'Samples',        ftInteger, 0, false );
      add( 'ObsTime',        ftInteger, 0, false );

      add( 'DataPoints',   ftInteger, 0, false );

      def           :=  AddDef( 'DataRate', ftFloat,   0, false );
      def.Precision := 2;
      def.Required  := true;

      //Begin:  Search parameters: =====================================================

      add( 'MinOccs',            ftInteger,  0, false );
      add( 'MinSamples',         ftInteger,    0, false );

      def := AddDef( 'SignLevel',   ftFloat,    0, false );
      def.Precision := 6;
      def.Required := true;

      add( 'Maxlevels',          ftInteger,  0, false );

      def := AddDef('LumpFactor',  ftFloat,    0, false );
      def.Precision := 3;
      def.Required := true;

      add( 'PBestimate',  ftInteger,  0, false );
      //  add( 'DropENDs',    ftBoolean,  0, false );
      add( 'FARR',        ftInteger,    0, false );
      add( 'FastFreeLi',  ftInteger,  0, false );
      //   add( 'ExclRedETs',  ftString,   1, false );

      def := AddDef( 'ExclFreqET',  ftFloat,    0, false );
      def.Precision := 3;
      def.Required := true;

      add( 'SimFilter',        ftInteger,  0, false );

      add( 'MinDistance',      ftInteger,  0, false );
      add( 'MaxDistance',      ftInteger,  0, false );

      def := AddDef( 'BurstDetection', ftFloat,    0, false );
      def.Precision := 6;
      def.Required := true;

      def := AddDef( 'packetsigncrit', ftFloat, 0, false );
      def.Precision := 6;
      def.Required := true;

      add( 'RandomRuns',        ftInteger,  0, false );
      add( 'RandomType',        ftInteger,  0, false );

      add( 'StatMinOccs',       ftInteger,  0, false );
      add( 'PercentOfET',       ftInteger,  0, false );

      add( 'packetbasetype',    ftInteger,  0, false );
      add( 'associatetype' ,    ftInteger,  0, false );
      add( 'packetminoccs' ,    ftInteger,  0, false );
      add( 'packetbasemaxoccs', ftInteger,  0, false );

      add( 'Univariate',        ftInteger,  0, false );

      add( 'BurstMinOccs',      ftInteger,  0, false );

      add( 'HasBurstComponent', ftInteger,  0, false );

      add( 'Pacer',             ftString, 128, false );

  //end search parameters =====================================================

      add( 'FullSet',           ftString,  1, false );
      add( 'StatsUpDated',      ftBoolean, 0, false );

      add( 'EtsInPats',     ftInteger, 0, false );
         /// add( 'ClassesinPats'  ftInteger, 0, false );
      add( 'ItemsinPats',   ftInteger, 0, false );
    //      add( 'PointsinPats',  ftInteger, 0, false );

    //      add( 'NonTerm',       ftInteger, 0, false );
      add( 'PatDiff',       ftInteger, 0, false );
      add( 'PatOccs',       ftInteger, 0, false );
      add( 'MonoDiff',      ftInteger, 0, false );
      add( 'MonoOccs',      ftInteger, 0, false );
      add( 'InterDiff',     ftInteger, 0, false );
      add( 'InterOccs',     ftInteger, 0, false );

{Next:
  statistics for N, Length, Level, nSwitches and nActors:}

      numpars  := high( paranames );
      numstats := high( statnames );

      for i := 0 to numpars do
       for j := 0 to numstats do
       begin
         def := AddDef( paranames[i] + '_' + statnames[j],  ftFloat, 0, false );
         def.Required := true;
         if paranames[i] = 'p'
          then def.Precision := 7 else  def.Precision := 3;;
        end;

      add( 'SignTests',   ftInteger, 0, false );
      add( 'Significant', ftInteger, 0, false );
      add( 'GenSeries',   ftInteger, 0, false );
      add( 'DiskNodes',   ftInteger, 0, false );
      add( 'Added',       ftInteger, 0, false );
      add( 'Replaced',    ftInteger, 0, false );
      add( 'Redundant',   ftInteger, 0, false );

// Graph Theory

// Network measures

      add( 'TypeInclusiveness',  ftInteger, 0, false );  // 0/00
      add( 'PointInclusiveness', ftInteger, 0, false );  // 0/00

(*

      pre := 'SR';
      for i := 1 to 2 do
      begin
      add( pre[i] + '_rrmaxdifflength', ftInteger, 0, false );
      def := AddDef( pre[i] + '_rrmaxdiff',  ftFloat, 0, false );
       def.Precision := 2;
      def.Required := true;
      def := AddDef( pre[i] + '_rrdiffsum',  ftFloat, 0, false );
       def.Precision := 2;
      def.Required := true;
      end;

 // Cliques

      add( 'Cliques', ftInteger, 0, false );
      for j := 0 to numstats do
      begin
         def := AddDef( 'Cliquesize' + '_' + statnames[j],  ftFloat, 0, false );
         def.Required := true;
         def.Precision := 3;
        end;

      add( 'Rcliques', ftInteger, 0, false );
      for j := 0 to numstats do
      begin
         def := AddDef( 'Rcliquesize' + '_' + statnames[j],  ftFloat, 0, false );
         def.Required := true;
         def.Precision := 3;
        end;

      add( 'Components', ftInteger, 0, false );
      for j := 0 to numstats do
      begin
         def := AddDef( 'Componentsize' + '_' + statnames[j],  ftFloat, 0, false );
         def.Required := true;
         def.Precision := 3;
      end;

      add( 'Rcomponents', ftInteger, 0, false );
      for j := 0 to numstats do
      begin
         def := AddDef( 'Rcomponentsize' + '_' + statnames[j],  ftFloat, 0, false );
         def.Required := true;
         def.Precision := 3;
      end;

     *)

//fast, pathasbursts,
//Block, cyclical, ghostcycle, hasloop,
//                     associates, isassociated, marked, nodecolor

    // add( 'Fast',             ftInteger, 0, false );
    // add( 'NfastOccs',        ftInteger, 0, false );

      add( 'Hasloop',          ftInteger, 0, false );
      add( 'NhasloopOccs',     ftInteger, 0, false );

      add( 'Blocks',            ftInteger, 0, false );
      add( 'NblockOccs',       ftInteger, 0, false );

//      add( 'Cyclical',         ftInteger, 0, false );
//      add( 'NcyclicalOccs',    ftInteger, 0, false );

//      add( 'GhostCycles',       ftInteger, 0, false );
//      add( 'NghostcycleOccs',  ftInteger, 0, false );

      add( 'HasBursts',        ftInteger, 0, false );
      add( 'NhasburstOccs',   ftInteger, 0, false );

      add( 'BurstsDiff',       ftInteger, 0, false );
      add( 'NburstOccs',       ftInteger, 0, false );

      add( 'PacketsDiff',      ftInteger, 0, false );
      add( 'NpacketOccs',      ftInteger, 0, false );

      add( 'FileposAssociates',       ftInteger, 0, false );
      add( 'FilenegAssociates',       ftInteger, 0, false );

      add( 'Marked',           ftInteger, 0, false );
      add( 'Colored',          ftInteger, 0, false );

      //Associates and Packets:
//      add( 'DiffPositiveAssoc',     ftInteger, 0, false );
//      add( 'ItemsinPosAssoc',   ftInteger, 0, false );
//      add( 'DiffNegativeAssoc',     ftInteger, 0, false );
//      add( 'ItemsinNegAssoc',   ftInteger, 0, false );

//      add( 'DiffMonoPackets',     ftInteger, 0, false );
//      add( 'MonoPacketOccs',      ftInteger, 0, false );
//      add( 'DiffInterPackets',    ftInteger, 0, false );
//      add( 'InterPacketOccs',     ftInteger, 0, false );

//      add( 'DiffPrePackets',         ftInteger, 0, false );
//      add( 'PrePacketOccs',          ftInteger, 0, false );

//      add( 'DiffPostPackets',         ftInteger, 0, false );
//      add( 'PostPacketOccs',          ftInteger, 0, false );

  end; // end adding fields

   {---------- Processing status }

 with dm.basetable.FieldDefs do
 for i := 0 to count-1 do
 with items[i] do
 begin
   if ( DataType = ftInteger ) or ( DataType = ftFloat )
    then
    begin
    def.Required := true;
    Required     := true;
    end;
 end;
end;

function BaseUpdateCopy( source, dest : TFDTable ): boolean;
var i : integer; a, b : tstringlist;
begin
result := false;
try
 try

    a := tstringlist.Create;
    b := tstringlist.Create;

    if not source.active then exit;
    source.disablecontrols;
    dest.DisableControls;
    dest.EmptyTable;

    source.GetFieldNames( a );
    dest.GetFieldNames( b );
    if not IsListAInListB( a, b ) then exit;

    with source do
    begin

      if not active then exit;

      first;
      while not eof do
      begin

        dest.Append;

        //initialize dest record:
        for I := 0 to dest.fieldcount-1 do
         with dest.Fields[ i ] do
         begin
          if ( datatype = ftinteger ) or ( datatype = ftbyte )
           then Value := 0;
          if ( datatype = ftstring )
           then Value := 0;
         end;

         //copy from source:
        for i := 0 to fieldcount-1 do
          dest.fieldbyname( fields[i].FieldName ).Value := fields[ i ].Value;

         dest.Post;
        next;
      end;

    end;

 finally
   freeandnil( a );
   freeandnil( b );
   source.close;
   dest.Close;
   source.enablecontrols;
 end;
except
 exit
end;
result := true;
end;

function UpDateBase : boolean;
begin
result := false;
try
 try

 // close and rename the basetable of the current open project:

   with dm.basetable do
   begin
     close;
     renametable( tablename + '_xxx' );
   end;

 //open the renamed basetable using dm.worktable:

   with dm.WorkTable do
   begin
     Connection := dm.FDConnection1;
     TableName    := dm.BaseTable.TableName + '_xxx';
     open;
    end;

 // create a new base with the up-to-date format:

   if not Createbase then exit;
   dm.BaseTable.disablecontrols;

 //copy the old base to the new base version:

   if not BaseUpdateCopy( dm.worktable, dm.BaseTable ) then exit;

finally
  dm.worktable.Close;
  dm.BaseTable.Close;
end;
except
 exit;
end;
result := true;
end;

function CheckBaseTableVersion : boolean;
var k : integer;
begin
result := false;
try

   dm.BaseTable.GetFieldNames( basetablefieldnames );

   lowercaselist( basetablefieldnames );
   k := basetablefieldnames.Count;

   if basetablefieldnames.IndexOf('univariate') > -1 then
   begin
     result := true;
     exit;
   end;

   if k <> N_basevariables then
    if MessageDlg('Warning: Project must be updated or regenerated for new Theme version. Do you want to attempt automatic update?',
     mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

   dm.BaseTable.close;
   dm.BaseTable.RenameTable('tempbase');

   with dm.WorkTable do
   begin
    close;
    Connection := dm.FDConnection1;
    tablename := 'tempbase';
    open;
   end;

   CreateBase;
   dm.BaseTable.open;

   if not BaseUpdateCopy( dm.WorkTable, dm.BaseTable ) then exit;

   with dm.WorkTable do
   begin
    close;
    Connection := dm.FDConnection1;
    tablename := 'tempbase';
    if Connection.TableExists(tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);
   end;

except
  exit
end;

result := true;
end;

function Basecheckdatalimits : boolean;
var nx : integer;
begin
with dm.BaseTable do
if active then
 begin
   nx := 0;

   first;
   while not eof do
   begin
     inc( nx, fieldbyname('datapoints').asinteger );
     next;
   end;

   if nx > datalimit then
   begin
    showmessage('Project data points = ' + inttostr( nx ) + '-- Educational version limit is ' + inttostr( datalimit ) );
    halt;
   end;
 end;
result := true;
end;

function OpenBase : boolean;
var q : tstringlist;
begin
result := false;
try

  q := tstringlist.Create;

  with dm.BaseTable do
  try

   close;
   disablecontrols;
   Connection := dm.FDConnection1;
   tablename    := 'base';

   if not Connection.TableExists(tablename) then
     if not createbase then exit;;

   open;

   getfieldnames( q );
   lowercaselist( q );
   if q.indexof( 'univariate' ) = - 1 then exit;

 //  if not Basecheckdatalimits then exit;

   edit;

   dm.SetBaseFloatPrecision;

   edit;

   first;

  finally
    while controlsdisabled do enablecontrols;
  end;

except
  exit
end;
result := true;
end;

function CreateBase : boolean;
begin
result := false;
try

  with dm.BaseTable do
  begin

    disablecontrols;
    close;
    Connection := dm.FDConnection1;
    tablename    := 'base';

    if Connection.TableExists(tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);

    FieldDefs.Clear;
    IndexDefs.Clear;

    TdbAddThemeBaseFieldDefs( FieldDefs );

    IndexDefs.Add('idx_base_dataname', 'dataname', []);

    CreateTable;
    open;

    //if not CheckBaseTableVersion( projectpath ) then exit;

    getfieldnames( basetablefieldnames );

 //   SetBaseFloatPrecision;

   // enablecontrols;

  end;

except
 exit
end;
result := true;
end;


function AddBaseColumns( varnames, datatypelist : Tstrings ) : boolean;
var i, j, k, colw : integer; s, errorstring : string;
var basefieldslist : tstringlist;
begin
 result := false;

 if not dm.basetable.active then exit;

   // check column name list:
   for i := 0 to varnames.count-1 do
   begin
    s := trim(varnames[i]);
    for k := 1 to length(s) do
     if not MyIsAlphanumeric( s[k], myalphabet, '0123456789_')
      then s[k] := '_';
   end;

   if not IsListalphanumeric( varnames, '0123456789_', errorstring ) then
   begin
    showmessage('Error in Independent Variable Names:' + errorstring );
    showmessage('No special characters, spaces or punctuation can be included in variable names (except underscore)');
    exit;
   end;
    // end check column name list

  basefieldslist := tstringlist.create;
  dm.BaseTable.getfieldnames( basefieldslist );
  LowercaseList( basefieldslist );
  LowercaseList( varnames );
  if AllListAItemsInListb( varnames, basefieldslist )then
  begin
   result := true;
   exit;
  end;

   //showmessage( 'Now ' + inttostr( dm.basetable.fieldcount ) + ' in Overview Table (Base.dat)' );
   with dm.WorkTable do
   begin
     close;
     Connection := dm.FDConnection1;
     tablename    := 'temp';
     fielddefs.Clear;
     fielddefs.Assign( dm.basetable.FieldDefs );
     for j := 0 to varnames.count-1 do
     begin
      if basefieldslist.IndexOf( varnames[j] ) = -1 then
      with fielddefs do
      begin
        colw := length( varnames[j] );
        if colw < 16 then colw := 16;
        if datatypelist.count = 0
         then add( trim( varnames[ j ]), ftstring, colw , false )
         else
         begin
             if datatypelist[j] = 'dtstring'  then
              add( varnames[j], ftstring, 128, false );
            if datatypelist[j] = ''          then
              add( varnames[j], ftstring, 128, false );

            if datatypelist[j] = 'dtinteger' then
              add( varnames[j], ftinteger,  0, false ) ;

            if datatypelist[j] = 'dtfloat'   then
              add( varnames[j], ftfloat,    0, false ) ;
         end;
       end; 
     end;
     createtable;
     open;
     //edit;
   end;

   with dm.basetable do
   begin
      first;
      while not eof do
      begin
        dm.WorkTable.append;

        for i := 0 to fieldcount-1 do
         dm.WorkTable.Fields[i].value := fields[i].Value;

        next;
      end;
      if dm.WorkTable.state in [ dsedit, dsinsert ] then dm.WorkTable.post;
      Close;
      dm.FDConnection1.ExecSQL('DROP TABLE ' + tablename);
    end;

  with dm.WorkTable do
  begin
    close;
    RenameTable( 'base' );
    close;
  end;

 if not OpenBase then
 begin
  showmessage( 'Error opening Base.dat');
  exit
 end;

//  showmessage( inttostr( varnames.count-1 ) + ' independent variables added to Overview Table (Base.dat).');

  freeandnil( basefieldslist );

  result := true;

end;



function HasIndepVars: boolean;
begin
result := false;

//if not fileexists('indepvarstable.dat') then exit;
try
 with dm.BaseTable do
 if not Active
  then open;
except
 exit
end;

result := dm.BaseTable.fieldcount > n_basevariables + 1;

end;




function IndepVarVals2SG ( SG : tstringgrid ) : boolean;
var i : integer;
begin
result := false;
sg.RowCount := 0;
sg.colcount := 2;

 if fileexists( indepvartablename + '.txt' ) then
  if not NewDelimFile2Dat( indepvartablename + '.txt', tab, projectpath, indepvartablename ) then exit;

  if not fileexists( indepvartablename + '.dat' ) then exit;

  with dm.indepvarstable do
  begin
   try
    open;
   except
    exit;
   end;
   if isempty then
   begin
    showmessage('Warning: No Data in ' + tablename );
   end;
   ClearStringGrid( sg );
   if fieldcount > 1 then
   for i := 1 to fieldcount-1 do
   begin
    first;
    while not eof do
    with sg do
    begin
     cells[ 0, rowcount-1 ] := fields[i].FieldName;
     cells[ 1, rowcount-1 ] := fields[i].Value;
     rowcount := rowcount +1;     
     next;
    end; 
   end;

  end;

result := true;
end;

(*
function CreateIndepVarsFile : boolean;
var saveplace : Tbookmark; list : tstringlist;
begin
  result := false;
  randomize;
  if ( not dm.BaseTable.active ) or  dm.BaseTable.IsEmpty  then exit;
  with dm.BaseTable do
  begin

   disablecontrols;
   saveplace := getbookmark;
   list := tstringlist.Create;

   first;
   while not eof do
   begin
    list.add( fieldbyname('DATANAME').asstring + tab + 'val' + inttostr( random(100))
                                               + tab + inttostr( random(10))
                                               + tab + inttostr( random(1000)));
    next;
  end;

 list.Insert( 0, 'Dataname' + tab + 'var1' + tab + 'var2' + tab + 'var3'  );
 list.SaveToFile( 'Indepvarstable.txt' );
 if not isempty then
  gotobookmark( saveplace );
 list.free;
 enablecontrols;
 showmessage('File Indepvarstable.txt has been created');
result := true; 
end;
end;
*)

end.
