unit ufileetcounts;

interface

uses classes, types, forms, utypes;

//function Tsp2FileETcountsTable( dn : string ): boolean;

Function EtListFromRDT( dname : string; var exlist : tstringlist ) : boolean ;
Function SampleStartStoptimesfromRawDataTable( dname : string; var tstart, tstop : Integer ) : boolean ;

function FileETcountsTable2ProjecArrays : boolean;

function NewUpDateEventTypeTable: boolean;

function ApplyVarSel( var dnlist : tstringlist ) : boolean;

function UpEtCountsTable(  dname : string ): boolean;
function GetDnameElistAndEcounts( dname : string ): boolean;

function UpdateEtAndItemLists( dname : string ): boolean;

function CheckDoubleOccs( dname : string ): boolean;

function GetIntStats(  x : tintegerdynarray; var xmean, xstd, xmedian,xmode: extended ): boolean;

function BaseRawUpDateCounts( dname : string ) : boolean;

function FileETcountsTable2Etcountarr : boolean;

function OLDUpdateEventTypeTable: boolean;

function GetCountTableEventTypes( etlist : tstringlist ): boolean;

function GetCountTableDataNames( var dns : tstringlist ): boolean;
function GetCountTableDataNamesOfEventType( et : string; var dns : tstringlist ): boolean;

var errorlist : tstringlist;

wqw, etdnames : tstringlistdynarray;

implementation
uses uvarioustools, ubpfunctions, ustringlist, ustats, udmictoo, ueventtools, uobspertools, udataiotools, variants, urawdata, DB, udatamodule, ushowprogress,
udirectorytools, tdbdataset, uindextools, sysutils, uforalltsps, utabletools, uetcounts, idglobal, FireDAC.Comp.Client,
ucreatetables, udyncounters, utabletoolsmixed, dialogs, uvvttools, udynlists, math, uvariables,
udynstats, userfreq, uio24, umpmtfunctions;

var ecounts, lasts, scounts : tintegerdynarray;

   TempMpp : tmpp;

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

function RemoveOutdatedProjectEventTypes: boolean;
begin
result := false;
try
  with dm.EventTypeTable do
  if not isempty then
  begin
    first;
    while not eof do
    begin
       if projecteventtypes.indexof( fieldbyname('eventtype').asstring ) = -1
        then delete
        else next;
    end;
  end;
except
 exit
end;
result := true;
end;

function NewUpDateEventTypeTable: boolean;
var i :integer;
    xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended;
begin
result := false;
try

  if not RemoveOutdatedProjectEventTypes then exit;

  with dm.EventTypeTable do
  begin

    if not active then exit;

    indexfieldnames := 'eventtype';

    for i := 0 to projecteventtypes.Count - 1 do
      begin

        if not DynArrayStats( projectETsampleN[ i ], xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval ) then exit;

        if not locate( 'eventtype', ( projecteventtypes[ i ] ), [ locaseinsensitive ]) then
          appendrecord( [ projecteventtypes[ i ], 'Y', 'Y', 'Y' ] );

        edit;

        fieldbyname( 'n'      ).asinteger   := round( xsum );

        fieldbyname( 'ET_Min' ).asinteger   := round( xminval );
        fieldbyname( 'ET_Max' ).asinteger   := round( xmaxval );

        fieldbyname( 'ET_mean'   ).asfloat  := xave;
        fieldbyname( 'ET_std'    ).asfloat  := xstd;
        fieldbyname( 'ET_median' ).asfloat  := xmedian;
        fieldbyname( 'ET_mode'   ).asfloat  := xmode;

        fieldbyname( 'samples').asinteger   := projectETinsamples[ i ];
        fieldbyname( 'DataNames').asinteger := projectETDnames[  i ].count;
        fieldbyname( 'PercentDN').asinteger := round(( projectETDnames[  i ].count / projectdatanames.Count ) * 100 );

      end;

  //-------------------------------------------------------
   {
       add( 'EventType', dtString, maxeventlength, true );
       add( 'Selected',  dtstring,   1, true );
       add( 'CanLump',   dtstring,   1, true );
       add( 'NoRandom',  dtstring,   1, true );
       add( 'N' ,        dtinteger,  0, true );
       add( 'ET_Min',    dtinteger,  0, true );
       add( 'ET_Max',    dtinteger,  0, true );

       add( 'ET_mean',   dtfloat,   0, true );
       add( 'ET_std',    dtfloat,   0, true );
       add( 'ET_median', dtfloat,   0, true );
       add( 'ET_mode',   dtfloat,   0, true );

       add( 'Samples',   dtinteger,  0, true );
       add( 'DataNames', dtinteger,  0, true );
       add( 'PercentDN', dtinteger,  0, true );
   }
  //---------------------------

  end;
except
 exit
end;
result := true;
end;

function FileETcountsTable2ProjecArrays : boolean;
var s, dname, lastdname : string; i : integer;
begin
result := false;
try

  projectdatanames.clear;
  projectdatanames.Sorted := true;

  projecteventtypes.Clear;

  finalize( projectETsampleN );
  finalize( projectETdnames );

  with dm.ETcountsTable do
  begin

    if (not active) then exit;

    if isempty then
    begin
     result:= true;
     exit;
    end;

    first;
    lastdname := '';
    while not eof do
    begin

      dname := fieldbyname('dataname').AsString;

      if lastdname <> dname then
      begin
         if projectdatanames.IndexOf( fieldbyname('dataname' ).asstring ) = - 1 then
           projectdatanames.Add( fieldbyname('dataname' ).asstring );
      end;

      s := trim( fieldbyname('eventtype').AsString );

      i := projecteventtypes.IndexOf( s );
      if i = -1 then
      begin
       projecteventtypes.add( s );
       i := projecteventtypes.Count-1;

       setlength( projectETdnames, projecteventtypes.count );
       projectETdnames[ i ] := Tstringlist.create;
      end;

      projectETdnames[ i ].add( dname ); //datanames in which project ET i occurs

      if not AddToDoubleDynTable( projectETsampleN, i, fieldbyname('n').AsInteger, false ) then exit;  //n of ET in each sample

      if not IncIntegerDynList(   projectETinsamples,   i, fieldbyname('samples').AsInteger ) then exit;  //counts n samples ET i occurs in

     lastdname := dname;
     next;
    end;

  end;

  projectitems.Clear;
  projectitems.Sorted := true;
  if not List2TokenList( projecteventtypes, projectitems, false ) then exit;

except
 exit;
end;
result := true;
end;

function SyntaxCheckRawData : boolean;
var s : string; t : integer; e : tintegerdynarray; dname, oldindex : string;
 xlist : tstringlist;
begin
result := false;
try

  xlist := tstringlist.create;

  with dm.rawdatatable do
  begin
    if not active then exit;

    try

      disablecontrols;

      oldindex := indexname;

      indexname := '';

      first;
      while not eof do
      begin

         dname := fieldbyname('dataname').asstring;
         t     := fieldbyname('time').asinteger;

         s := fieldbyname('eventtype' ).asstring;

         if ( trim( s ) = ':' ) or ( trim( s ) = '&' ) then
         begin
          next
         end
         else
         begin

           { if not CheckCodedSyntax( s, e, errstr ) then
             xlist.add( s + '  error string:' + errstr );}

          end;

         next;
      end;


    finally
      finalize( e );
      freeandnil( xlist );
      indexname := oldindex;

      enablecontrols;
    end;
  end;
except
 exit
end;
result := true;
end;

function ApplyVarSel( var dnlist : tstringlist ) : boolean;
var s, oldindexfieldnames, lastdn : string;
begin
result := false;
try

  if not GetClassSelection then
  begin
   showmessage('Error: Class Selection Array Not read');
   exit;
  end;

  dnlist.Clear;
  lastdn := '';
  with dm.rawdatatable do
  begin
    if not active then exit;

    try

      disablecontrols;

      indexname := '';
      indexdefs.Clear;

      oldindexfieldnames := indexfieldnames;
      indexfieldnames := '';

      first;
      while not eof do
      begin

         if lastdn <> fieldbyname('dataname').AsString then
          if dnlist.IndexOf( fieldbyname('dataname').AsString ) = -1 then
          begin
           dnlist.Add( fieldbyname('dataname').AsString );
           lastdn := fieldbyname('dataname').AsString;
          end;

         s := trim( fieldbyname('eventtype' ).asstring );

         if ( pos( ':', s ) = 0 ) and ( pos('&', s ) = 0 )
          then s := ' ' + trim( VarselTranslate( s ) )
          else
           if s = ':'
            then s := '  :';

         edit;
         fieldbyname('eventtype').asstring := s;

       next;
      end;

    finally
      if state = dsedit then
      begin
        post;
      end;

      indexfieldnames := 'dataname;time;eventtype';

      while controlsdisabled do enablecontrols;
    end;
  end;
except
 exit
end;
result := true;
end;


function CheckDoubleOccs( dname : string ): boolean;
var s : string; i, t : integer; ok : boolean; xxlist : tstringlist;
begin
result := false;
try

  if not GetClassSelection then
   showmessage('Error: Class Selection Array Not read');

  xxlist := tstringlist.Create;

  if xxlist.count > 0 then
   setlength( TempMpp, xxlist.count );

  with dm.rawdatatable do
  begin
    if not active then exit;

    try

      disablecontrols;

      IndexFieldNames := 'dataname;time;eventtype';

      filtered := false;
      filter := 'dataname =' + quotedstr( dname );
      filtered := true;

      first;
      while not eof do
      begin

         s := trim( fieldbyname('eventtype' ).asstring );

         if ( s <> ':' ) and ( s <> '&' ) then
         begin

           i := xxlist.indexof( s );
           if i = -1 then
              begin
                xxlist.add( s );
                i := xxlist.count-1;
                setlength( TempMpp, xxlist.count );
              end;

            t := fieldbyname('time' ).asinteger;

            ok := true;

            if ( length( TempMpp[ i ] ) = 0 ) or (not inlist( TempMpp[ i ], t )) then
            begin
             addint( tempmpp[ i ], t );
            end
            else
            begin
              errorlist.add( dname + tab + fieldbyname('eventtype').asstring + tab + inttostr( t ));

              delete;
              prior;
            end;

         end;

         next;

       end;

    finally
      finalize( tempmpp );
      freeandnil( xxlist );
      filtered := false;
      enablecontrols;
    end;
  end;
except
 exit
end;
result := true;
end;

function UpdateEtAndItemLists( dname : string ): boolean;
var outlist : tstringlist;
begin
result := false;
try
 try

    outlist := tstringlist.create;

    if not AppendBtoA( projecteventtypes, etlisttemp, true ) then exit;

    if not GetRecurrenceList( projecteventtypes, outlist )  then exit;
        if outlist.count > 0 then
        begin
          showmessage('Recurrence in projecteventtypes');
        end;

    itemtemplist.Clear;
    if not List2TokenList( etlisttemp, itemtemplist, false ) then exit;
    if not AppendBtoA( projectitems, itemtemplist, true ) then exit;
    projectitems.sorted := true;

    if not GetRecurrenceList( projectitems, outlist )  then exit;
        if outlist.count > 0 then
        begin
          showmessage('Recurrence in projectitems');
        end;

 finally
   freeandnil( outlist );
 end;
except
 exit
end;
result := true;
end;


Function SampleStartStoptimesfromRawDataTable( dname : string; var tstart, tstop : Integer ) : boolean ;
var s : string;
begin
result := false;

try

  with dm.rawdatatable do
  begin
    try
      if not active then exit;

      disablecontrols;

      filtered := false;
      filter   := 'dataname =' + quotedstr( dname );
      filtered := true;

      first;

      while not eof do
      begin

         s := trim( fieldbyname('eventtype' ).asstring );

         if s = ':'
          then tstart := fieldbyname('time').asinteger;

         if s = '&' then
           tstop := fieldbyname('time').asinteger;

        next;

      end; // while

   finally
      filtered := false;
      enablecontrols;
   end;

  end;

except
  exit;
end;

result := true;
end;

Function EtListFromRDT( dname : string; var exlist : tstringlist ) : boolean ;
var s : string; ktplist : tstringlist;
begin
result := false;

try

  exlist.clear;

  with dm.rawdatatable do
  begin
   try

      if not active then exit;

      disablecontrols;

      indexfieldnames := 'dataname;eventtype;time';

      filtered := false;
      filter   := 'dataname =' + quotedstr( dname );
      filtered := true;

      first;

      while not eof do
      begin

         s := trim( fieldbyname('eventtype' ).asstring );

         if ( s <> '&' ) and ( s <> ':' ) then
         begin

           s := lowercase( s );

           addstringifnew( exlist, s );

           {if exlist.indexof( s ) = -1 then
           begin
            exlist.add( s );
            i := exlist.count - 1;
           end;}

         end;

        next;
      end; // while

      ktplist := tstringlist.Create;
      ktplist.Sort;
      ktplist.Assign( exlist );
      if not IdenticalLists( ktplist, exlist ) then exit;

   finally
      filtered := false;
      enablecontrols;
   end;
  end;

except
  exit;
end;
result := true;
end;

function GetDnameElistAndEcounts( dname : string ): boolean;
var i, j, t1, t2 :integer;   s, oldind : string;
begin
result := false;
try

//  etlisttemp.clear;
  itemtemplist.clear;

  if ecounts <> nil then
   for i := 0 to High( ecounts ) do
    ecounts[ i ] := 0;
  finalize( ecounts );

  finalize( lasts );
  finalize( scounts );

  if not PeriodsFromRDT then exit;

  if not EtListFromRDT( dname, etlisttemp ) then exit;
  if not SampleStartStoptimesfromRawDataTable( dname, t1, t2 ) then exit;

  with dm.rawdatatable do
  begin
    if not active then exit;

    try

      disablecontrols;

     // indexname := 'rawdataindex';

      oldind := indexfieldnames;
      indexfieldnames := 'dataname;eventtype;time';//'dataname;time;eventtype';

      filtered := false;
      filter := 'dataname =' + quotedstr( dname );
      filtered := true;

      first;

      while not eof do
      begin

         s := trim( fieldbyname('eventtype' ).asstring );

         if ( s <> '&' ) and ( s <> ':' ) then
         begin

           s := lowercase( s );

           i := etlisttemp.indexof( s );

           if not IncIntegerDynList( ecounts, i, 1 ) then exit ;

           j := InPerNum( fieldbyname('time').asinteger );

           if ( i > high( lasts )) or ( j <> lasts[ i ] ) then
           begin
             if not IncIntegerDynList( scounts, i, 1 ) then exit;
             if not setintegerlist( lasts, i, j ) then exit;
           end;

         end;

         next;

      end;

      if not AppendBtoA( projecteventtypes, etlisttemp, true ) then exit;

      if not List2TokenList( etlisttemp, itemtemplist, false ) then exit;
      if not AppendBtoA( projectitems, itemtemplist, true ) then exit;
      projectitems.sorted := true;

    finally
      indexfieldnames := oldind;
      enablecontrols;
      filtered := false;
    end;
  end;

except
 exit
end;

result := true;
end;

function UpEtCountsTable(  dname : string ): boolean;
var i :integer;
begin
result := false;
try

  if not EtListFromRDT( dname, etlisttemp ) then exit;

  if not ETCountsFromRDT( dname ) then exit; // produces ettempcounts[ i ], ettempsamples[ i ]

  with dm.ETcountsTable do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;
        if Connection = nil then
          Connection := dm.FDConnection1;
        if TableName = '' then
          TableName := 'FileETcounts';
        if ConnectionTableExists(Connection, TableName) then
          Connection.ExecSQL(
            'DELETE FROM ' + QuoteIdentSQLite(TableName) + ' WHERE dataname = :dname',
            [dname]
          );
        if Active then
          Refresh;

        for i := 0 to etlisttemp.Count - 1 do
          appendrecord( [ dname, i+1, etlisttemp[ i ], ettempcounts[ i ], ettempsamples[ i ] ] );

     finally
  //     indexfieldnames := 'dataname; id';
       enablecontrols;
     end;
   end;

except
 exit
end;
result := true;
end;

function GetIntStats( x : tintegerdynarray; var xmean, xstd, xmedian,xmode: extended ): boolean;
var i :integer; z : tdoubledynarray;
begin
result := false;
try

  xmean   := -1;
  xstd    := -1;
  xmedian := -1;
  xmode   := -1;

 if length( x ) > 0 then
 begin

  finalize( z );
  for i := 0 to high( x ) do
    adddouble( z, x[ i ] );

  mymeanandstddev( z, xmean, xstd );
 // xmode := mode( z ); // Berlin
 // xmedian := median( z );

  finalize( z );
 end;

except
 exit
end;
result := true;
end;

function BaseRawUpDateCounts( dname : string ) : boolean;
var nclasses, nitems, nevents : longint;
xmean, xstd, xmedian,xmode : extended;
s : string; {w : tintegerdynarray;}
begin
result := false;
try

 // showmessage('getnmarked=' + inttostr( GetBpNmarked ));


  if not  NClassesAndItemsOfEventTypesList( dname, nclasses, nitems, nevents  ) then exit;

//  finalize( w );

  with dm.BaseTable do
  begin
   if not active then exit;
   try

     disablecontrols;

     if not Locate('DATANAME',(dname), [loCaseInsensitive] ) then exit;

     edit;

     fieldbyname('samples').AsInteger    := GetNPeriods;

     fieldbyname( 'OBSTIME' ).asfloat    := fgetobstime;

     fieldbyname( 'DATAPOINTS' ).asfloat := nevents;
     if fgetobstime > 0 then
      fieldbyname( 'DATARATE' ).asfloat   := nevents / fgetobstime ;

     fieldbyname('Classes').AsInteger := nclasses;
     if nclasses <= 0 then
     begin
       showmessage('Classes= ' + inttostr( nclasses ));
     end;

     fieldbyname('Items').AsInteger   := nitems;
     if nitems <= 0 then
     begin
       showmessage('Items= ' + inttostr( nitems ));
     end;

     fieldbyname( 'EventTypes' ).asfloat := length( etmpcounts );

     if not GetIntStats( etmpcounts, xmean, xstd, xmedian,xmode ) then exit;

     fieldbyname('ETmean').asfloat     := xmean;
     fieldbyname('ETstd').asfloat      := xstd;
     fieldbyname('ETmedian' ).asfloat := xmedian;
     fieldbyname('ETmode' ).asfloat   := xmode;

     if state in [dsedit, dsinsert] then
     begin
      post;
      edit;
     end;

   finally
     enablecontrols;
   end;
 end;
except
 exit;
end;

// showmessage('getnmarked=' + inttostr( GetBpNmarked ));

result := true;
end;

function GetCountTableEventTypes( etlist : tstringlist ): boolean;
begin
result := false;
try
 with dm.ETcountsTable do
 begin
  try

   disablecontrols;
   if not active then
     OpenTableFD(dm.ETcountsTable, 'FileETcounts');

   if isempty then
   begin
    result := true;
    exit;
   end;

    // generate eventtype list from FileETcountsTable:

   first;
   while not eof do
   begin
     if etlist.IndexOf( fieldbyname('eventtype').asstring ) = -1
        then etlist.Add( fieldbyname('eventtype').asstring );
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

function GetCountTableDataNames( var dns : tstringlist ): boolean;
begin
result := false;
try

  dns.Clear;

  with dm.ETcountsTable do
  begin
   try
    disablecontrols;

    if not active then exit;
    if isempty then exit;

    first;
    while not eof do
    begin
     if dns.IndexOf( fieldbyname('dataname').asstring ) = -1
      then dns.Add( fieldbyname('dataname').asstring );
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

function GetCountTableDataNamesOfEventType( et : string; var dns : tstringlist ): boolean;
begin
result := false;
try

  dns.Clear;

  with dm.ETcountsTable do
  begin
   try
    disablecontrols;

    if not active then exit;
    if isempty then exit;

    first;
    while not eof do
    begin

     if lowercase( fieldbyname('eventtype').AsString ) = lowercase( et ) then
      if dns.IndexOf( fieldbyname('dataname').asstring ) = -1
       then dns.Add( fieldbyname('dataname').asstring );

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



function wrwrwrwrw : boolean;
// uses the FileETcountsTable to establish the project counts for each event-type
// in the resulting
var ets, dns, sampleslist : tstringlist;  i, nofetinproj, nsampleswithetinproject, ndatanames, nsamp, xmin, xmax : integer;
dname, s : string;  x : tdoubledynarray; xmean, xstd, xmode, xmedian : extended;
begin
result := false;
try

  sampleslist := Tstringlist.Create;

  ets := tstringlist.Create;
  if not GetCountTableEventTypes( ets ) then exit; // get event-type list
  if ets.Count < 1 then exit;

  dns := tstringlist.create;
  if not GetCountTableDataNames( dns ) then exit; // get all datanames in the count table
  ndatanames := dns.Count;
  dns.Clear;
  if ndatanames = 0 then exit;

  finalize( EventTypeTableCopyArr );

  try
   fshowprogress.label2.caption := 'FileETcountsTable2Etcountarr';
   fshowprogress.progressbar1.max := ets.Count;
   fshowprogress.progressbar1.min := 0;
   fshowprogress.show;
   application.processmessages;
   fshowprogress.progressbar1.show;

   for i := 0 to ets.Count - 1 do  // for each event-type
   begin

     fshowprogress.progressbar1.position := i;
     application.processmessages;

     nofETinproj := 0;              // project total occurrences for this eventtype
     nsampleswithetinproject := 0; // total samples in which this eventtype occurs within the whole project

     finalize( x );                //for each ET its noccs over all datanames

     //list samples with ets[ i ]:
     sampleslist.Clear;
     with dm.rawdatatable do
     begin
      try

       disablecontrols;

       filtered := false;
       first;
       nsamp := 0;
       while not eof do
       begin

         s := trim( fieldbyname('eventtype').asstring );

         if s = ':' then
          inc( nsamp );

         if s = ets[ i ] then
          if sampleslist.indexof( inttostr( nsamp ) ) = -1 then
            sampleslist.Add( inttostr( nsamp ) );

        next;
       end;
      finally
       enablecontrols;
      end;
     end;

     dns.Clear;

     inc( nsampleswithETinproject, sampleslist.Count );

     with dm.ETcountsTable do
     begin
         try
          disablecontrols;

          filtered := false;
          filter   := 'eventtype = ' + quotedstr( ets[ i ] );
          filtered := true;

          first;
          while not eof do
          begin
             dname := fieldbyname('dataname').asstring;
             if dns.IndexOf( dname ) = -1
              then dns.Add( dname );
             inc( nofetinproj, fieldbyname('N').AsInteger );
//             inc( nsampleswithETinproject, sampleslist.Count );
             if not adddouble( x, fieldbyname('N').AsInteger ) then exit;
            next;
          end;
         finally
           enablecontrols;
         end;

        end;

        if nofetinproj <> round( sum( x ) ) then exit;

        xmode := 0;
        xmedian := 0;
        xmin := round( minvalue( x ));
        xmax := round( maxvalue( x ));
        mymeanandstddev( x, xmean, xstd );
     //   xmode := mode( x );     // Berlin
     //   xmedian := median( x );

        AddEtRec( EventTypeTableCopyArr, true, true, false, ets[i], nofetinproj, xmin, xmax, xmean, xstd, xmedian, xmode,
                  nsampleswithETinproject, dns.Count, round(( dns.Count / ndatanames ) * 100. ));

     end;

 finally
     dm.ETcountsTable.filtered := false;
     freeandnil( dns );
     freeandnil( ets );
     freeandnil( sampleslist );
 end;

except
 exit
end;
result := true;
end;

function FileETcountsTable2Etcountarr : boolean;
// uses the FileETcountsTable to establish the project counts for each event-type
// in the resulting
var ets, dns : tstringlist;  i, ndatanames, nsamp, xmin, xmax : integer;
  x : tdoublempp; xmean, xstd, xmode, xmedian : extended;
begin
result := false;
try

fshowprogress.hide;

  ets := tstringlist.Create;
  if not GetCountTableEventTypes( ets ) then exit; // get event-type list
  if ets.Count < 1 then exit;

  dns := tstringlist.create;
  if not GetCountTableDataNames( dns ) then exit; // get all datanames in the count table
  if dns.Count = 0 then exit;

  finalize( EventTypeTableCopyArr );

  try

   fshowprogress.label2.caption := 'FileETcountsTable2Etcountarr';
   fshowprogress.progressbar1.max := maxint div 10;
   fshowprogress.progressbar1.min := 0;
   fshowprogress.progressbar1.max := ets.Count;
 //  fshowprogress.show;
   application.processmessages;
   fshowprogress.progressbar1.show;

   setlength( wqw, ets.Count );
   for I := 0 to high( wqw ) do
     wqw[ i ] := tstringlist.Create;

   setlength( etdnames, ets.Count );
   for I := 0 to high( etdnames ) do
     etdnames[ i ] := tstringlist.Create;

   setlength( x, ets.Count );
   for I := 0 to High( x ) do
     finalize( x[ i ] );

   with dm.rawdatatable do
   try

       disablecontrols;
       filtered := false;

       nsamp := 0;
       first;
       while not eof do
       begin

           if trim( fieldbyname('eventtype').asstring ) = ':' then
            inc( nsamp );

           i := ets.indexof( trim( fieldbyname('eventtype').asstring ) );
           if i > -1 then
           begin

             if wqw[ i ].IndexOf( inttostr( nsamp ) ) = -1 then
               wqw[ i ].Add( inttostr( nsamp ) );

           end;

        next;
       end;

   finally
   //  enablecontrols;
   end;

   with dm.ETcountsTable do
   try

     disablecontrols;
     filtered := false;

     first;
     while not eof do
     begin

        i := ets.indexof( trim( fieldbyname('eventtype').asstring ) );
        if i > -1 then
        begin

           if etdnames[ i ].IndexOf( fieldbyname('dataname').asstring ) = -1 then
                   etdnames[ i ].Add( fieldbyname('dataname').asstring );

           if not adddouble( x[ i ], fieldbyname('N').AsInteger ) then exit;

        end;

       next;

     end;

    finally
      enablecontrols;
    end;

   //store in etcountarr:

   for I := 0 to ets.Count-1 do
   begin

      xmode := 0;
      xmedian := 0;
      xmin := round( minvalue( x[ i ] ));
      xmax := round( maxvalue( x[ i ] ));
      mymeanandstddev( x[ i ], xmean, xstd );
    //  xmode := mode( x[ i ] );
   //   xmedian := median( x[ i ] ); // Berlin

      AddEtRec( EventTypeTableCopyArr, true, true, false, ets[i], round( sum( x[ i ] )), xmin, xmax, xmean, xstd, xmedian, xmode,
                wqw[i ].Count, etdnames[i].Count, round(( etdnames[i].Count / dns.count ) * 100. ));

   end;

 finally

     freeandnil( dns );
     freeandnil( ets );

     for I := 0 to high( wqw ) do
      freeandnil( wqw[ i ] );

     finalize( wqw );

     for I := 0 to high( etdnames ) do
      freeandnil( etdnames[ i ] );

     finalize( etdnames );

     for I := 0 to High( x ) do
       finalize( x[ i ] );

     finalize( x );

 end;

except
 exit
end;
result := true;
end;


function OLDUpdateEventTypeTable: boolean;
var i :integer; s : string; old : boolean; arrq, stats : tdoublempp; xdnames : tstringlistdynarray;
begin
result := false;
try

 if not FileETcountsTable2Etcountarr then exit;

// if not tableexists( dm.EventTypeTable, syspath, 'eventtypetable' ) then exit;

// if not GetFileEtCountsETList( projecteventtypes ) then exit;

 if not EventTypeListFromFileETcountsTable( projecteventtypes, '' ) then exit;

 if not GetDnamesPerEventTypes( xdnames ) then exit;

 if not FileETcounts2DynTable( arrq ) then exit;

 if not GetDynTableStats( arrq, stats ) then exit;

 old := fshowprogress.visible;
 fshowprogress.hide;

 if not (length( EventTypeTableCopyArr ) > 0 ) then exit;

 fshowprogress.label1.Caption   := 'Updating Event-Type Table';
 fshowprogress.progressbar1.max := maxint div 100;
 fshowprogress.progressbar1.min := 0;
 fshowprogress.progressbar1.max := length( EventTypeTableCopyArr );
// fshowprogress.show;

 with dm.EventTypeTable do
 begin

   close;
   tablename    := 'eventtypetable';
   Connection := dm.FDConnection1;
  if not ConnectionTableExists(Connection, tablename) then exit;
   open;

   try

      disablecontrols;

      indexdefs.Clear;
      // update eventtype parameters (leaving selected and canlump unchanged):
      for i := 0 to projecteventtypes.Count-1 do
      begin
          //fshowprogress.progressbar1.position := i;
            if not locate('eventtype', (projecteventtypes[ i ]), [ locaseinsensitive ] ) then
            begin
              append;
              fieldbyname('eventtype').AsString    := projecteventtypes[ i ];
              fieldbyname('canlump').AsString      := 'Y';
              fieldbyname('selected').AsString     := 'Y';
              fieldbyname('canrandomize').AsString     := 'Y';
            end
            else edit;

            fieldbyname('N').AsInteger         := round( stats[ i, 1 ] );
            fieldbyname('ET_min').AsInteger    := round( stats[ i, 6 ] );
            fieldbyname('ET_max').AsInteger    := round( stats[ i, 7 ] );
            fieldbyname('ET_mean').AsFloat     := stats[ i, 2 ];
            fieldbyname('ET_std').AsFloat      := stats[ i, 5 ];
            fieldbyname('ET_median').AsFloat   := stats[ i, 3 ];
            fieldbyname('ET_mode').AsFloat     := stats[ i, 4 ];
            fieldbyname('Samples').AsInteger   := -1; //Nsamples;
            fieldbyname('DataNames').AsInteger := xdnames[i].Count;
      end;

     finally
      if state in [dsedit, dsinsert] then
      begin
        post;
        edit;
      end;

      while controlsdisabled do
        enablecontrols;

   end;
 end;
except
 exit
end;
fshowprogress.visible := old;
result := true;
end;

{
function Tsp2FileETcountsTable( dn : string ): boolean;
var i :integer;  olddir : string;
begin
result := false;
try

  try

   olddir := getcurrentdir;

   if not SetTspDir then  exit;

   if not TableExists( dm.FileETcountsTable, projectpath, 'FileETcounts' ) then exit;

   if not DeleteFilteredRecords( dm.FileETcountsTable, 'dataname', lowercase( dn ) ) then exit;

   with dm.FileETcountsTable  do
   begin
    try
     disablecontrols;

     edit;
     for i := 0 to eventtypelist.count-1 do
       appendrecord( [ dn, eventtypelist[ i ], nofnode( i+1 ), NodeInPeriods( i+1 ) ] );

    finally
      enablecontrols;
    end;

   end;

  finally
    setcurrentdir( olddir );
  end;
except
 exit
end;
result := true;
end;
}


initialization

 errorlist := tstringlist.create;

finalization

 freeandnil( errorlist );
 finalize( ettempcounts );
 finalize( scounts );

end.
