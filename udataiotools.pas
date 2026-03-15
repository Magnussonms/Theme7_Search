unit udataiotools;

interface

uses classes, utypes, udynsort, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, upatout;

function ETCountsFromRDT( dname : string ): boolean;

function PeriodsFromRDT : boolean;

function RDTSampleETlistAndCounts( dname : string ) : boolean;

function RawDataTable2TXTfiles: boolean;

function PacketInfoToMHS( table : TFDTable; datnam: string ): boolean;

function PacketInfoToBASE( datnam: string ): boolean;

function UpEventTypeListList: boolean;

//function UpMHS: boolean;

function MhsRandomOutDat(datnam: string): boolean;

//function Reset2RawData: boolean;

function ETlist2ListList( etlist : tstringlist; var ListList : Tlistlist ) : boolean;

//function NewGetData(dn: string; updatecounts: boolean): boolean;

//function OutTsp(fname: string): boolean;
//function InRawAndPatternDat(datnam: string): boolean;
//function InRawTsp(fname: string): boolean;
//function OutTspDat(fname: string): boolean;

// function OutRawData(fname: string): boolean;
//function FromRawDataTable2MpMt(dname: string): boolean;

function Sample2RDT( dname : string; deletefirst : boolean ) : boolean;

// function WriteRawTsp(var tx: text): boolean;
// function ReadRawTsp(var tx: text): boolean;

// ---------------------------

//function WriteRawMP(var tx: text): boolean;
//function ReadRawMp(var tx: text): boolean;

// function WriteRawMt(var tx: text): boolean;
//function ReadRawMT(var tx: text): boolean;

// ------------------------------

//function WriteGeneratedMP(var tx: text): boolean;
//function ReadGeneratedMP(var tx: text): boolean;

//function WriteGeneratedMT(var tx: text): boolean;
//function ReadGeneratedMT(var tx: text): boolean;

//function WriteGeneratedMpMt(var tx: text): boolean;
//function WriteDoubleSeriesTable( table : TFDTable; dname: string; kindno, loopno : integer ): boolean;
//function WriteDoubleSeries22( dname: string; kindno, loopno : integer ): boolean;

//function ReadGeneratedMpMt(var tx: text): boolean;
//function ReadDoubleSeriesTable(dname: string): boolean;
// note: the "doubleseriesindex" must be set

// function MhsIn( dnam : string ) : boolean;
//function MhsOutDat( table : TFDTable; datnam: string; xkind, xloop : integer; deletefirst : boolean ): boolean;
function MhsOutDat( table : TFDTable; datnam: string; xkind, xloop : integer; filterstr : string ): boolean;
function MhsOutDat22( table : TFDTable; datnam: string; xkind, xloop : integer; filterstr : string ): boolean;

function MhsInDat(datanam: string ): boolean;

{function OutGeneratedData(fname: string; resetall : boolean ): boolean;
function InGeneratedData( fname: string ): boolean; }

function outGenData( dname : string ): boolean;
function inGenData( dname: string ): boolean;


function ReadEventTypesFromTspFile(var tx: text): boolean;

//function WriteAssocRec(var tx: text; i, j, k: integer): boolean;
//function ReadAssocRec(var tx: text; var assoc: Tassociaterec): boolean;

//function OutPacketArrayDAT( dname: string ): boolean;
//function InPacketArrayDat(  dname: string ): boolean;

function CheckPacketArray: boolean;

//function UpMHS22: boolean;

implementation

uses uio24, umastmpsample, umpptools, u7const, upattools, umystatsandstrings, variants, ufileetcounts, utreetools, ucitools, utabletools, urawdata, upacketfunctions, udaddmhs, udynlists,
  DB, udpdirec, udexclud, ubpfunctions, utspstats, utspstatstools, unodser, utframes,
  ueventtools, umpmtfunctions, udstring, math, utruth, usortprocs, uobspertools, udyncounters,
  uvisitcounts, ubasestats, u7paratools, u7vars,
  uspecialcounters, usertools, types, udmictoo,
  udiotool, udynsertools, usernew, usearchparameters, umhstools, dialogs, uvarioustools,
  udirectorytools, ustringlist, udatamodule, uvariables, sysutils, idglobal, uprojecttools,
  ushowprogress, u7fastarrays;

var
  iqq: integer;

function CreateRandomRealStatsTable: boolean;
begin
result := dm.CreateRandomRealStatsTable;
end;


function RawDataTable2TXTfiles : boolean;
var x : tstringlist; s : string; k : integer;
begin
result := false;
try
try

  x := tstringlist.create;

  k := 0;

  with dm.rawdatatable do
  if active then
  begin

   try

     disablecontrols;
     indexfieldnames := '';
     indexfieldnames := 'dataname;time;eventtype';
     first;
     x.clear;
     s := fieldbyname('dataname').asstring;
     x.add('Time' + tab + 'Event' );

     with fshowprogress do
     begin
       label1.visible := true;
       label2.visible := false;
       progressbar2.show;
       progressbar1.hide;
       label3.visible := true;
       with progressbar2 do
       begin
         min := recno;
         max := recordcount;
         position := min;
       end;
     end;

     fshowprogress.show;

     s := fieldbyname('dataname').asstring;

     while not eof do
     begin

        fshowprogress.progressbar2.position := recno;

        if fieldbyname('dataname').asstring <> s then
        begin

          inc( k );
          x.savetofile( addbackslashs( projectpath ) +  s + '.txt' );

          s := fieldbyname('dataname').asstring;
          x.clear;
          x.add('Time' + tab + 'Event' );

        end;

        x.add( inttostr( fieldbyname('time').asinteger ) + tab +
               fieldbyname('eventtype').asstring );
       next;
     end;
   finally
     inc( k );
     x.savetofile( addbackslashs( projectpath ) +  s + '.txt' );
     enablecontrols;
     showmessage( inttostr( k ) + ' file(s) saved to directory ' +  projectpath );
   end;
  end;

finally
  freeandnil( x );
end;

except
 exit
end;
result := true;
end;


(*
  function OutGeneratedData(fname: string; resetall : boolean ): boolean;
  var
    i, j, nindep: integer;
    tx: text;
    // old: string;
  begin
  result := false;
  try

     if nnodes > nprim then
     begin

       // Tmeporary 2019 aug 13
       if resetall then
         if not resetallokpatterns then exit;//}

        if not MhsOutDat( dm.MHStable, fname, 0, 0, 'dataname = ' + quotedstr( currentdataname ) ) then exit;

        if not WriteDoubleSeriesTable( dm.doubleseriestable, currentdataname, -1, -1 ) then exit;

       { if assigned(packetarray) then
          if not OutPacketArrayDAT(changefileext(fname + '_packets', '.pck')) then exit; }

     end;

  except
    exit
  end;
  result := true;
  end;
*)

function outGenData( dname: string ): boolean;
begin
result := false;
try

  setcurrentdir( syspath );

 // if not GenMastTofile( dname ) then exit;

  if not BpTofile( dname ) then exit;

  if not StoreGenserTofile( dname ) then exit;

except
  exit
end;
result := checkmastmpsample;
end;

function inGenData( dname: string ): boolean;
begin
result := false;
try

  if not BpFromFile( dname )   then exit;

  if not GetGenserFromfile( dname ) then exit;

except
  exit
end;
result := checkmastmpsample;
end;

{
function UpIdBossDir : boolean;
var
  i: longint;
begin
result := false;
try

  DeleteLLdir(pIdBossDir);

  if nnodes <= nprim then
    exit;

  for i := nprim + 1 to nnodes do
    if bp[i] <> nil then
      with bp[i]^ do
      begin

        ToLLdirec(pIdBossDir, left^.id, id, x, true);
        ToLLdirec(pIdBossDir, right^.id, id, x, true);

      end;

except
 exit
end;
result := true;
end;
}

(*
  function Reset2RawData: boolean;
  var i, j: integer;
  begin
  result := false;
  try

    finalize( lastshownids );

    SelectAllBPnodes;
    setnseries( nprim );

    setlength( xtimes, mp[ nseries + 1 ] );

    freebp( nprim + 1 );

    nnodes := nprim;

    N_patterns := nnodes - nprim;

    if not ( tdatatype = 'tstring' ) then
     if not CheckData09 then exit;

   // if not CheckDoubleSeriesInversion then exit;

  except
   exit
  end;
  result := true;
  end;

*)
{
function NewGetData(dn: string; updatecounts: boolean): boolean;
begin
  result := false;
  try


    if not InTspDat(dn) then
      exit;

  except
    exit
  end;
  result := true;
end;
}

function LoadPairsFromFile(filnam: string; var pairsarr: tdynintpair): boolean;
var
  i: integer;
  list: tstringlist;
  s, q: string;
begin
  result := false;
  try

    finalize(pairsarr);

    list := tstringlist.Create;
    if not fileexists(filnam) then
      exit;

    list.loadfromfile(filnam);
    setlength(pairsarr, list.count, 2);

    for i := 0 to list.count - 1 do
    begin
      s := list[i];
      q := copy(s, 1, pos(tab, s) - 1);
      pairsarr[i, 0] := strtoint(trim(q));
      pairsarr[i, 1] := strtoint(trim(copy(s, pos(tab, s) + 1, 999)));
    end;
    list.free;
  except
    exit;
  end;
  result := true;
end;

function ReadHeadingLines(var tx: text): boolean;
var
  i: integer;
  s: string;
begin
  result := true;
  randomizeddata := false;
  headinglines.Clear;
  try
    readln(tx, versionnumber);
  except
    exit;
  end;

  if versionnumber = 0 then
    exit;

  if versionnumber < 0 then
  begin
    randomizeddata := true;
    versionnumber := -versionnumber;
  end;

  if versionnumber div 1000 = themeVersion div 1000 then // msm 27.04.02
  begin
    nheadinglines := versionnumber mod 1000;
    if nheadinglines > 0 then
      for i := 1 to nheadinglines do
      begin
        readln(tx, s);
        headinglines.add(s);
      end;
  end
  else
  begin
    // showmessage('Wrong inputfile version =' + inttostr(versionnumber));
    // showmessage('Current Theme version ID number is ' + inttostr( ThemeVersion ));
    inc(errorcount);
    result := false;
  end;
end;

function ReadPeriodes(var tx: text): boolean;
var
  i: integer;
  s: string;
  xlist: tstringlist;
begin
  result := false;
  if stopprocessing then
    exit;

  Initperiods;
  periodlabels.Clear;

  readln(tx, n_periodes);

  if not inrange(n_periodes, 1, maxperiods) then
  begin
    showmessage('Too many or too few periodes (samples):' + inttostr(n_periodes)
      );
    stopprocessing := true;
    exit;
  end;

  xlist := tstringlist.Create;
  for i := 1 to n_periodes do
  begin
    readln(tx, s);
    while pos('  ', s) > 0 do
    begin
      system.delete(s, pos('  ', s), 1);
    end;

    s := s + ' ';
    myextracttokens(s, ' ', xlist);
    PeriodeTAB[i, 1] := strtoint(trim(xlist[0]));
    PeriodeTAB[i, 2] := strtoint(trim(xlist[1]));
    if xlist.count = 3 then
      periodlabels.add(trim(xlist[2]));
    // readln( tx, PeriodeTAB[ i, 1 ], PeriodeTab[ i, 2 ] );
  end;
  xlist.free;

  //here periods from table

  if not OkPeriodes then
  begin
    showmessage('Error in observation periods table ');
    exit;
  end;

  SetObsTime;

  if not Periods2DynIntervals( periodsdynarr ) then
    exit;

  result := true;
end;

procedure ReadSelVarList(var tx: text);
var
  i, n: integer;
  s: string;
begin
  selvarlist.Clear;

  readln(tx, n);
  if n > 0 then
    for i := 1 to n do
    begin
      readln(tx, s);
      selvarlist.add(s);
    end;
end;

function ReadEventTypeList(var tx: text): boolean;
var
  i, n: integer;
  s: string;
begin
  result := false;
  try

    eventtypelist.Clear;
    readln(tx, n);
    setlength(et_selectionarr, n);
    if n > 0 then
    begin
      for i := 0 to n - 1 do
      begin
        readln(tx, s);
        // et_selectionarr[ i ] := s[1] in ['a'..'z', '0'..'9', '_'];
        eventtypelist.add(s);
      end;
    end;
    nprim := n;
    nnodes := nprim;

    if not UpEventTypeListList then
      exit;

  except
    exit;
  end;
  result := true;
end;

function UpEventTypeListList: boolean;
var
  i, j: integer;
  list: tstringlist;
begin
  result := false;
  try
    try

      list := tstringlist.Create;

      if length( eventtypeListlist ) > 0 then
        for iqq := 0 to high( eventtypeListlist ) do
          freeandnil( eventtypeListlist[ iqq ] );

      finalize( eventtypeListlist );
      setlength( eventtypeListlist, eventtypelist.count );
      for i := 0 to eventtypelist.count - 1 do
      begin
        String2List( eventtypelist[i], ',', list, false );
        eventtypeListlist[ i ] := tstringlist.Create;
        for j := 0 to list.count - 1 do
          eventtypeListlist[ i ].add( list[ j ] );
      end;

    finally
      freeandnil(list);
    end;
  except
    exit
  end;
  result := true;
end;

function ETlist2ListList( etlist : tstringlist; var ListList : Tlistlist ) : boolean;
var
  i, j : integer;
  list: tstringlist;
begin
  result := false;
  try
    try

      list := tstringlist.Create;

      if length( Listlist ) > 0 then
        for i := 0 to high( Listlist ) do
          freeandnil( Listlist[ i ] );

      finalize( Listlist );

      setlength( Listlist, etlist.count );
      for i := 0 to etlist.count-1 do
      begin

       // extracttokenss( etlist[i], ',', '"', false, list );

        string2list( etlist[i], ',', list, false ); // Berlin

        Listlist[ i ] := tstringlist.Create;

        Listlist[ i ].assign( list );

      end;

    finally
      freeandnil(list);
    end;
  except
    exit
  end;
  result := true;
end;

function UpProjectETListList: boolean;
var
  i, j: integer;
  list: tstringlist;
begin
  result := false;
  try
    try

      list := tstringlist.Create;

      if length( eventtypeListlist ) > 0 then
        for iqq := 0 to high( eventtypeListlist ) do
          freeandnil( eventtypeListlist[ iqq ] );

      finalize( eventtypeListlist );
      setlength( eventtypeListlist, eventtypelist.count );
      for i := 0 to eventtypelist.count - 1 do
      begin
        String2List( eventtypelist[i], ',', list, false );
        eventtypeListlist[ i ] := tstringlist.Create;
        for j := 0 to list.count - 1 do
          eventtypeListlist[ i ].add( list[ j ] );
      end;

    finally
      freeandnil(list);
    end;
  except
    exit
  end;
  result := true;
end;

function ReadEventTypesFromTspFile(var tx: text): boolean;
var
  ok: boolean;
begin
  result := false;
  try

    if not ReadHeadingLines(tx) then
    begin
      exit;
    end;

    if not ReadPeriodes(tx) then
    begin
      exit;
    end;

    ReadSelVarList(tx); // read list of selected variable names // 15.11.00

    ok := ReadEventTypeList(tx);

  except
    exit
  end;
  result := ok;
end;

function InIdSerList01Dummy(var tx: text): boolean;
// dummy routine
var
  i, x, max, k: longint;
begin
  result := false;
  max := -1;
  try

    readln(tx, k);
    if k > 0 then
    begin
      for i := 1 to k do
      begin

        read(tx, x);

        // SETidlist( i, absint( x ));

        if i mod 10 = 0 then
          readln(tx)
      end;

      if nprim mod 10 <> 0 then
        readln(tx);
    end;

  except
    exit;
  end;
  result := true;
end;

(*
  function InMP(var tx: text): boolean;
  var
    i, x: integer;
  begin
    result := false;
    try

      readln(tx, x);

      if x < 0 then
        x := -x;
      nseries := x;

      if not(nseries >= 1) and (nseries <= maxseries) then
      begin
        showmessage('InMp: fatal error : nseries =');
        halt;
      end;

      for i := 1 to nseries + 1 do
        read(tx, mp[i]);

      mp[0] := mp[1];

      lastprimser := nseries;

    except
      exit
    end;
    result := true;
  end;
*)

(*
  function InMT(var tx: text): boolean;
  var
    v, i, last: integer;
  begin
    result := false;
    try

      finalize(xtimes);
      setlength(xtimes, 1);

      last := mp[nseries + 1];
      for i := 1 to last do
      begin
        read(tx, v);
        addint(xtimes, v);
      end;
      readln(tx);

      primserlength := length(xtimes);

      GetMinMaxTime;

    except
      exit;
    end;
    result := true;
  end;

*)
function InitPrimFreqs: boolean;
var
  i: longint;
  x: tintpair;
begin
result := false;
try

    setlength(bp, 1);

    for i := 1 to nprim do
    begin

      // addinitializedbranch;
      if not SetInitializedBranch(i) then exit;

      // x[1] := GETidlist(i);
      // x[2] := GETidlist(i);

      x[1] := i;
      x[2] := i;

      InitPrimNode( i, bp[i], n_of_ser(x[1]), x);

    end;
except
    exit;
end;
result := true;
end;



(*
  function UpMHS: boolean;
  var i : integer;
  begin
  result := false;
  try

    if not freebp( 0 ) then exit;

    if not InitPrimFreqs then exit;

    if not(CheckMhsMpMt and CheckLeftRightPointers) then exit;

  //debug:
    for I := 1 to nprim do
      with bp[i]^ do
       if not inrange( b_ser, 1, nseries ) then
        begin
          showmessage('not inrange( b_ser, 1, nseries )');
          exit;
        end;
  // end debug

  except
   exit
  end;
  result := true;
  end;
*)

(*
  function UpMHS22: boolean;
  var i : integer;
  begin
  result := false;
  try

    if not freebp( 0 ) then exit;

    if not InitPrimFreqs22 then exit;

    if not(CheckMhsMpMt and CheckLeftRightPointers) then exit;

  //debug:
   { for I := 1 to nprim do
      with bp[i]^ do
       if not inrange( b_ser, 1, nseries ) then
        begin
          showmessage('not inrange( b_ser, 1, nseries )');
          exit;
        end; }
  // end debug

  except
   exit
  end;
  result := true;
  end;
*)

function Intarr2Obspertable( w : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  if not deletefilteredrecords( dm.obspertable, 'dataname', dm.basetable.fieldbyname('dataname').asstring ) then exit;

  j := 0;
  for i := 0 to high( w ) div 2 do
  begin
   dm.obspertable.appendrecord( [ dm.basetable.fieldbyname('dataname').asstring, w[ j ], w[ j+1 ] ] );
   inc( j, 2 );
  end;

except
 exit
end;
result := true;
end;

(*
  function FromRawDataTable2MpMt(dname: string): boolean;
  var
    i, j, nerroccs, startobs: integer; w : tintegerdynarray;
    s, slast: string; xmean, xstd, xmedian,xmode: extended;
  begin
  result := false;
  try

      finalize(lastshownids);

      //SelectAllBPnodes;
      setnseries(0);
      Initperiods;

      //ETlistFromEtCountTable( dname,

      eventtypelist.Clear;
      finalize( mp );

      finalize( xtimes );

  {
      for I := 0 to High( bp ) do
       if assigned( bp[ i ] ) then
       begin
        dispose( bp[ i ] );
        bp[ i ] := nil;
       end;

      finalize( bp );
      }

   //   if not freebp( 0 ) then exit;

      with dm.RawDataTable do
      begin
        try

          disablecontrols;

          if not active then exit;

          indexfieldnames := 'dataname;eventtype;time';

          filtered := false;
          filter   := 'dataname =' + quotedstr(dname);
          filtered := true;

          first;
          s := trim( fieldbyname('eventtype').AsString );

          if s <> ':' then
          begin
           s := trim( fieldbyname('eventtype').AsString );
           eventtypelist.add( s );
          end;

          j := 0;
          if not setintegerlist( mp, eventtypelist.count, j + 1 ) then exit;

          slast := s;

          finalize( w );

          while not eof do
          begin

            s := trim( fieldbyname('eventtype').AsString );

            if (s = ':') or (s = '&') then
            begin
              if s = ':' then
                addint( w, fieldbyname('time').AsInteger );
                //startobs := fieldbyname('time').AsInteger;
              if s = '&' then
                addint( w, fieldbyname('time').AsInteger );
                //addnewperiod(startobs, fieldbyname('time').AsInteger )
            end
            else
            begin

              if s <> slast then
              begin

                s := trim( fieldbyname('eventtype').AsString );
                eventtypelist.add( s );

                if not setintegerlist(mp, eventtypelist.count, j + 1) then
                  exit;

                slast := trim(fieldbyname('eventtype').AsString)

              end;

              inc(j);
              if not setintegerlist( xtimes, j, fieldbyname('time').AsInteger ) then exit;

            end;

            next;

          end;

          addint( xtimes, 0 );
          setintegerlist( mp, eventtypelist.count + 1, j + 1 );

         if not etmpoccs2intarray( etmpcounts ) then exit;

          nprim := eventtypelist.count;
          nnodes := nprim;
          nseries := nprim;

      // showmessage('getnmarked=' + inttostr( GetBpNmarked ));

          if not Intarr2Periods( w ) then exit;
          //if not Intarr2Obspertable( w ) then exit;
          finalize( w );

          if not UpEventTypeListList then exit;

        finally
          filtered := false;
          enablecontrols;
        end;

      end;

      if not CheckXtimes then
      begin
        showmessage(
          'ReadRawTsp: negative occurrence time error found in CheckXtimes');
        exit;
      end;

    except
      exit
    end;

    result := true;
  end;

*)
(*
  function ReadRawTsp(var tx: text): boolean;
  var s: string;
  begin
    result := false;
    try

    if not ReadHeadingLines(tx) then
    begin
    exit;
    end;

    if not ReadPeriodes(tx) then
    begin
    showmessage(
    'ReadRawTsp: Error reading period table. Tsp file may be corrupted.');
    exit;
    end;

    ReadSelVarList(tx); // read list of selected variable names // 15.11.00


    if not ReadEventTypeList(tx) then
    exit;

    if not InIdSerList01Dummy(tx) then
    begin
    showmessage('Error reading IdSerList');
    exit;
    end;

    if not ReadRawMp(tx) then
    exit;
    if not ReadRawMT(tx) then
    exit;

    if not UpMHS then
    exit; // establish the RAW DATA part of MHS

    // UpSerStats;   { TODO -omsm -c surely worth while : check if there is more than one poss value of density type?? }

  except
    exit
  end;
  result := true;
  end;

  *)

(*
  function ReadGeneratedMpMt(var tx: text): boolean;
  var
    olddir: string;
  begin
    result := false;
    try

      // tspdatnam := trim( fname );
      olddir := getcurrentdir;

      // ClearPermExclude(1, maxids);  // permanent id exclusion list initialized. //removed rf 2006 jan 25

      if not ReadGeneratedMP(tx) then
        exit;
      if not ReadGeneratedMT(tx) then
        exit;

      if not CheckXtimes then
      begin
        showmessage(
          'ReadGeneratedMpMt: negative occurrence time error found in CheckXtimes'
          );
        exit;
      end;

      { 27.01.2009     if fileexists( changefileext( fname, '.acs' )) then
        if not AssociatesFromFile( changefileext( fname, '.acs' ) ) then exit; }

      // UpSerStats;   { TODO -omsm -c surely worth while : check if there is more than one poss value of density type?? }

    except
      exit
    end;
    result := true;
  end;

  function WriteGeneratedMpMt(var tx: text): boolean;
  begin
    result := false;
    try


      // ClearPermExclude(1, maxids);  // permanent id exclusion list initialized. //removed rf 2006 jan 25

      if not WriteGeneratedMP(tx) then
        exit;
      if not WriteGeneratedMT(tx) then
        exit;

      { 27.01.2009     if fileexists( changefileext( fname, '.acs' )) then
        if not AssociatesFromFile( changefileext( fname, '.acs' ) ) then exit; }

      // UpSerStats;   { TODO -omsm -c surely worth while : check if there is more than one poss value of density type?? }

    except
      exit
    end;
    result := true;
  end;

*)
(*
  function WriteDoubleSeriesTable( table : TFDTable; dname: string; kindno, loopno : integer ): boolean;
  var i, j : integer;
  begin
  result := false;
  try

    if kindno = -1 then
     if not deletefilteredrecords( table, 'dataname', dname) then exit;

    with table do
    begin
      if not active then exit;

      for i := nprim + 1 to nnodes do
       with bp[ i ]^ do
        for j := 0 to n - 1 do
         if kindno < 0
         then appendrecord( [ dname, i, xtimes[ mp[ b_ser ] + j ], xtimes[ mp[ e_ser ] + j ] ] )
         else appendrecord( [ dname, kindno, loopno, i, xtimes[mp[b_ser] + j], xtimes[mp[e_ser] + j] ] )

    end;

  except
   exit
  end;
  result := true;
  end;
*)

function WriteDoubleSeries22( dname: string; kindno, loopno : integer ): boolean;
type
Tdsrec = record
 x : array[ 0..5 ] of integer;
end;
var id, j, k : integer; r : tdsrec; f : file of tdsrec;
begin
result := false;
try

 assign( f, 'dserfile' );
 rewrite( f );

 k := ssldatanames.IndexOf( dname );
 for id := nprim + 1 to high( mastarr ) do
 begin
  with r do
    for j := 0 to mastarr[ id, cn ] - 1 do
    begin
      x[ 0 ] := kindno;
      x[ 1 ] := loopno;
      x[ 2 ] := k;  // data name index in ssldatanames
      x[ 3 ] := id;
      x[ 4 ] := mpsample[ mastarr[ id, cbser ], j ];
      x[ 5 ] := mpsample[ mastarr[ id, ceser ], j ];
    end;

  write( f, r );

 end;

 closefile( f );

 // read-back data test:

 assign( f, 'dserfile' );
 reset( f );

  // read back data test: ------------------------------------------
 for id := nprim + 1 to high( mastarr ) do
  read( f, r );

 closefile( f );
 //-----------------------------------------------------------------

except
 exit
end;
result := true;
end;

(*
  function ReadDoubleSeriesTable(dname: string): boolean;
  var
    id, lastid, i, newserid, maxk: integer; serids : tintegerdynarray;
    w: Tdyndouble_Series;
  begin
  result := false;
  try

     finalize( freqserdir );
     if not Upfreqserdir( nprim ) then exit;

      with dm.doubleseriestable do
      begin

        if not active then exit;

        first;

        filtered := false;
        filter := 'dataname =' + quotedstr(dname);
        filtered := true;

        lastid := fieldbyname('id').AsInteger;
        finalize(w);
        maxk := -1;
        while not eof do
        begin

          if ( lastid <> fieldbyname('id').AsInteger ) then
          begin

            for i := 0 to 1 do
              if assigned( w[i] ) then
              begin

                if bp[ lastid ]^.n <> length( w[i] ) then
                begin
                  showmessage( 'ReadDoubleSeriesTable Error: bp[ lastid ]^.N <> length( w[i]' );
                  exit;
                end;

                if not FindFreqSerIds( w[ i ], serids ) then
                 exit;

                newserid := -1;
                if length( serids ) > 0 then newserid := serids[ 0 ]
                 else if not AddSeries2010( w[ i ], newserid ) then exit;

                if i = 0 then
                  bp[ lastid ]^.b_ser := newserid;

                if i = 1 then
                  bp[ lastid ]^.e_ser := newserid;

                if newserid > maxk then
                  maxk := newserid;

                if i = 1 then
                  with bp[ lastid ]^ do
                  begin

                    if not identser( b_ser, w[ 0 ] ) then
                      exit;

                    if not identser( e_ser, w[ 1 ] ) then
                      exit;

                  end;

              end;

            lastid := fieldbyname('id').AsInteger;
            finalize(w);
          end;

          if not addint(w[0], fieldbyname('t1').AsInteger) then
            exit;
          if not addint(w[1], fieldbyname('t2').AsInteger) then
            exit;

          next;
        end;

        for i := 0 to 1 do
          if assigned( w[ i ] ) then
          begin

            if not FindFreqSerIds( w[i], serids ) then
              exit;

            newserid := -1;
            if length( serids ) > 0 then newserid := serids[ 0 ]
              else if not AddSeries2010( w[ i ], newserid ) then
                  exit;

            if i = 0 then
              bp[lastid]^.b_ser := newserid;
            if i = 1 then
              bp[lastid]^.e_ser := newserid;

            if i = 1 then
              with bp[lastid]^ do
              begin
                if not identser( b_ser, w[ 0 ] ) then
                  exit;
                if not identser( e_ser, w[ 1 ] ) then
                  exit;
              end;
          end;

        finalize( w );

        filtered := false;
        nseries  := length(mp) - 2;

        for i := 1 to high( bp ) do
          with bp[ i ]^ do
          begin

            if ( nofser( b_ser ) = -1) or ( nofser( e_ser ) = -1 ) then
            begin
              showmessage('i=' + inttostr( i ) );
            end;

            if nofser( b_ser ) <> nofser( e_ser ) then
            begin
              showmessage('i  = ' + inttostr( i ) );
              exit;
            end;

          end;

      end;

   except
      exit
   end;
   result := true;
  end;

*)
(*
  function MhsFromTx : boolean;
  var k : integer;
  begin
  result := true;

  if eof( tx ) then exit;

  try
  readln( tx, Nnodes );
  except
  exit
  end;

  if nnodes <= nprim then
  begin
  result := true;
  exit;
  end;

  result := false;

  if not ( nnodes >= 1 ) and ( nnodes <= maxids ) then
  begin
  showmessage( 'umhs: nnodes=' + inttostr( nnodes ));
  exit;
  end;

  //nn := 0;

  try

  for k := nprim+1 to nnodes do
  begin

  if high( bp ) < k then setlength( bp, k+1 );
  if bp[k] = nil then new( bp[ k ] );

  with  bp[k]^ do
  begin

  id := k ;

  primitive := false;

  error := 0 ;

  readln( tx, idleft, idright, d1, d2, p, b_ser, e_ser );

  if not SetExclude( k, idright < 0 ) then exit;

  if idright < 0 then
  begin
  idright := -idright;
  patternfilter := true;
  end;

  redun := false;

  if  ( idleft <  0 )  then
  begin
  redun  := true;
  idleft := -idleft;
  if idleft > nnodes then
  begin
  showmessage( 'MHS data err idleft=' + inttostr( idleft ) );
  end;
  end;

  new( left );          {added 15.01.01}
  new( right );         {added 15.01.01}
  left^.ID  := idleft;  {added 15.01.01}
  right^.ID := idright; {added 15.01.01}

  if not (( idleft >=  1 ) and ( idleft <= nnodes )) then
  begin
  showmessage( 'MHS data err idleft=' + inttostr( idleft ) );
  halt( 0 );
  end;

  if not (( idright >=  1 ) and ( idright <= nnodes )) then
  begin
  showmessage( 'MHS data err idright=' + inttostr(idright) );
  halt( 0 );
  end;

  N := N_of_ser( b_ser ) ;
  //      inc( nn, N );

  if ( id > Nprim) and (N <= 0) then
  begin
  showmessage('MHSin: ERROR N <= 0');
  exit; // mod 19.10.07
  end;

  len := 1 ;

  level := 0;

  separ := true ;
  indep := true ;

  fastCI := false;
  nfastCI := 0;
  fastprob := 999;

  end;

  end;
  except
  exit;
  end;
  result := true;
  end;
*)

function MhsInDat(datanam: string ): boolean;
// Note that this routine reads only the relevant records from the table, that is,
// those with the specified dataname (datanam)
var
  k, mx, qwe, i: integer;
  s: string;
  w, xmhsfieldnames: tstringlist;  pxpx : branch;
begin
result := false;
try
  try

    finalize( lastshownids );

    with dm.MHStable do
    begin

      if not active then
        exit;

      indexfieldnames := 'dataname;id';

      filtered := false;
      filter := 'dataname =' + quotedstr( datanam );
      filtered := true;

      first;

      if isempty then
      begin
        result := true;
        exit;
      end;

      if recordcount = 0 then
      begin
        result := true;
        exit;
      end;

      xmhsfieldnames := tstringlist.Create;
      getfieldnames(xmhsfieldnames);

      nnodes := nprim + recordcount;

      first;
      k := nprim;
      if k + 1 <> fieldbyname('id').AsInteger then
      begin
        showmessage('id <> fieldbyname(id).AsInteger:' + inttostr(k)
            + '<>' + inttostr(fieldbyname('id').AsInteger));
      end;

      w := tstringlist.Create;
      getfieldnames(w);

      if length(bp) > nprim + 1 then
      begin
        if not freebp( nprim+1 ) then
          exit;
        setlength(bp, nprim);
      end;

      if not bp[ high(bp)]^.id = nprim then
      begin
        showmessage('bp fatal  error');
      end;

      while not eof do
      begin

        if not SetInitializedBranch(fieldbyname('id').AsInteger) then
           exit;

        k := bp[ high(bp)]^.id;
        mx := fieldbyname('id').AsInteger;
        if k <> mx then
        begin
          exit;
        end;
        mx := bp[mx]^.id;
        if k <> mx then
        begin
          exit;
        end;

        with bp[ high(bp)]^ do
        begin

          pxpx := bp[ high(bp)]; // 2.4.2015 debugging use only

          primitive := false;

          error := 0;

          n := fieldbyname('n').AsInteger;

          len  := fieldbyname('length').AsInteger;
          level := fieldbyname('level').AsInteger;

          idleft  := fieldbyname('idleft').AsInteger;
          idright := fieldbyname('idright').AsInteger;

          b_ser := fieldbyname('b_ser').AsInteger;
          e_ser := fieldbyname('e_ser').AsInteger;

          bd1 := fieldbyname('d1').AsInteger;
          bd2 := fieldbyname('d2').AsInteger;

          node_p := fieldbyname('p').asfloat;

          NinSelectedSamples := -1;
          if xmhsfieldnames.IndexOf('NinSelectedSamples') > -1 then
            NinSelectedSamples := fieldbyname('NinSelectedSamples').AsInteger;

          qFast := fieldbyname('fast').AsBoolean;

          burst     := fieldbyname('burst').AsBoolean;

          hasbursts := fieldbyname('pathasbursts').AsBoolean;

          isBlock := fieldbyname('block').AsBoolean;

          isCyclical := fieldbyname('cyclical').AsBoolean;

          ghostcycle := fieldbyname('ghostcycle').AsBoolean;

          hasloop := fieldbyname('hasloop').AsBoolean;

          packet := fieldbyname('packet').AsBoolean;

          //prepacket  := fieldbyname('prepacket').AsInteger;
          //postpacket := fieldbyname('postpacket').AsInteger;

          npositive := fieldbyname('posassociates').AsInteger;
          nnegative := fieldbyname('negassociates').AsInteger;

          isposassociate := fieldbyname('isposassociate').AsBoolean;
          isnegassociate := fieldbyname('isnegassociate').AsBoolean;

          marked := fieldbyname('marked').AsBoolean;

          pxpx^.nodefr.nodecolor := fieldbyname('nodecolor').AsInteger; //for debugging only;
          nodefr.nodecolor := fieldbyname('nodecolor').AsInteger;
          if nodefr.nodecolor < 0 then
           nodefr.nodecolor := 0;

          selected := fieldbyname('selected').AsBoolean;

          leftlumped := fieldbyname('lumped').AsBoolean;
          rightlumped := leftlumped;

          cpf := fieldbyname('cpf').Asfloat;
          cpb := fieldbyname('cpb').Asfloat;

          nactors   := fieldbyname('nactors').AsInteger;
          nswitches := fieldbyname('nswitches').AsInteger;;

         { if not SetExclude(k, idright < 0) then
          begin
            showmessage('SetExclude error  1');
          end;
          if idright < 0 then
          begin
            idright := -idright;
            patternfilter := true;
          end; }

          redun := false;

          if (idleft < 0) then
          begin
            redun := true;
            idleft := -idleft;
            if idleft > nnodes then
            begin
              showmessage('MHS data err idleft=' + inttostr(idleft));
            end;
          end;
          // ----------------------------
          try
            new(left); { added 15.01.01 }
            new(right); { added 15.01.01 }
          except
           exit
          end;
          left^.id  := idleft; { added 15.01.01 }
          right^.id := idright; { added 15.01.01 }

          if not((idleft >= 1) and (idleft <= nnodes)) then
          begin
            showmessage('MHS data err idleft=' + inttostr(idleft));
            halt(0);
          end;

          if not((idright >= 1) and (idright <= nnodes)) then
          begin
            showmessage('MHS data err idright=' + inttostr(idright));
            halt(0);
          end;

          if (id > nprim) and (n <= 0) then
            showmessage('MHSin: ERROR N <= 0');

          separ := true;
          indep := fieldbyname('independ').Asboolean;

          qcitype := false;
          nfastCI := 0;
          qfastprob := 999;

          error := 0;

         next;
        end;
       end;
       filtered := false;
      end;

      nnodes := bp[ high(bp)]^.id;

      if not UpLevLenLeftRightPointers then exit;

    finally
      freeandnil(xmhsfieldnames);
    end;

  except
    exit
  end;
  result := true;
end;

(*
function MhsIn(dnam: string): boolean;
var
  nn: integer;
  s, w, filnam: string;
begin
  result := false;
  try

    s := lowercase(extractfilename(dnam));

    { if pos( '.', s ) > 0
      then s := copy( s, pos( '.', s )-1 ); }

    w := ExtractFileExt(dnam);
    delete(s, length(s) - (length(w) - 1), 1000);
    projectpath := addbackslashs(projectpath);
    filnam := projectpath + patdirname + '\' + s + '_mhs.dat';

    if fileexists(filnam) then
    begin
      if not setpatdir then
        exit;
      if not OpenTable(dm.MHStable, patdirname, dnam + '_mhs') then
        exit;
      if not MhsInDat(s) then
        exit;
    end;

    try

      SetN_datapoints(CountSetN_datapoints);

      if not UpLevLenPlus96 then
        exit;

      CondProb;

      if not CheckMhsMpMt then
      begin
        showmessage('Serious data integrity error in MHSin');
        exit;
      end;

    except
      exit;
    end;

    nn := GetNpermexcluedPats;

  except
    exit
  end;
  result := true;
end;
*)


(*
  function InRawTsp(fname: string): boolean;
  var
    tx: text;
    olddir: string;
    i: integer;
  begin
  result := false;
  try
    try

    olddir := getcurrentdir;
    if not SetSysDir then
      exit;

    optextRead(tx, changefileext(fname, '.tsp'));

    if not ReadRawTsp(tx) then
    exit;

    finally
    closefile(tx);
    end;
    except
    exit
    end;
   result := true;
   end;

*)

(*
  function InRawAndPatternDat(datnam: string): boolean;
  var
    i, qwe, nfound: integer;
    filterstr, s: string;
    varr: tvarr;
  var
    olddir: string;
    tx: text;
  begin
  result := false;
  try


      finalize(lastshownids);

      olddir := getcurrentdir;
      if not SetSysDir then
        exit;

      // ClearPermExclude(1, maxids);  // permanent id exclusion list initialized. ???????????????

  //    SelectAllBPnodes;
      setnseries(0);
      Initperiods;

      //????:
      if fileexists(changefileext(datnam, '.ssm')) then
        if not LoadPairsFromFile(changefileext(datnam, '.ssm'),
          sampleinstanceselarr) then
          showmessage('Error loading sample selection file');
      //???end

      s := getcurrentdir;
      if not SetSysDir then exit;

      OpenTable(dm.RawDataTable, getcurrentdir, 'rawdatatable');

      if not FromRawDataTable2MpMt(datnam) then exit; //creates eventtypelist, MP and MT=xtimes

    //  if not GetDnameElistAndEcounts( fname ) then exit;

    //  if GetRawSampleETlistAndCounts( datnam ) then exit;
      if not BaseRawUpDateCounts( datnam ) then exit;

      finalize(eventtypedynintarr);

      if not Initialize2sidedir( FrameDir ) then exit;

      try

        if not UpMHS then
         exit; // establish the RAW DATA part of MHS

        CountSetN_datapoints; // added 5-may-05

        if not readpatterns then
        begin
          nnodes := nprim;
        end;

        filterstr := 'dataname = ' + quotedstr(datnam);

        if not CountFilteredRecords(dm.MHStable, filterstr, nfound) then
          exit;

        if readpatterns then
          readpatterns := nfound > 0;

        if readpatterns then
          if SetSysDir then
          begin

           { if not InGeneratedData(datnam) then
              exit; }

            filterstr := filterstr + ' AND ' + ' selected = ' + quotedstr( 'true' );

            if not CountFilteredRecords(dm.MHStable, filterstr, nfound) then
             exit;

            {if not dm.PacketTable.isempty then
            begin
              if not InPacketArrayDat(fname) then
                exit;

              if not SetBpPackets then
                exit;

              if not GetPacketCounts( positivepacketcount, negativepacketcount,
                posandnegpacketcount, packetcount) then
                exit;
            end; }

          end;

      finally
        setcurrentdir(olddir);

      end; // Reading file complete

      // directories, selection, counts, statistics:

  //    UpIdBossDir;

      N_patterns := nnodes - nprim;

      for i := nprim+1 to nnodes do
        with bp[i]^ do
          if not indep then
            unselect( i );

      if nnodes > nprim then
      begin
        if not InitFocpredtarg then exit;
        if not UpIdsInPatsDir  then exit;
        N_patterns := CountSelectedIDs( nprim+1, nnodes );
      end;

      for i := 1 to nnodes do
      with bp[i]^ do
      begin
        if not SearchParamTable2Arr( currsearchparam ) then exit;
        if getnperiods = 0 then exit;
        percentsamples := round(( NodeInPeriods( id ) / getnperiods ) * 100. );
        nodefr := frcurrent;
      end;

      if not ClearRelationalParameters then exit;

      { not Upbp_N then
        exit; // ?? }

      if not CheckData09 then
        exit; // ??

      {if nnodes > nprim then
        Exclude2Unselect(nprim + 1, nnodes);}

      if N_patterns > 0 then
        N_patterns := CountSelectedIDs( nprim+1, nnodes );

      if not SetBpPacket( datnam ) then exit;

      {if not CheckDoubleSeriesInversion then
        exit; }

      etshow := patternsfound;

      if nprim <> eventtypelist.count then
      begin
        showmessage('InRawAndPatternDat:  nprim <> eventtypelist.count');
        exit;
      end;

  except
    exit;
  end;


// showmessage('getnmarked=' + inttostr( GetBpNmarked ));

result := true;
end;
*)

function SavePairsToFile(filnam: string; pairsarr: tdynintpair): boolean;
var
  i: integer;
  list: tstringlist;
begin
  result := false;
  try
    list := tstringlist.Create;
    for i := 0 to high(pairsarr) do
    begin
      list.add(inttostr(pairsarr[i, 0]) + tab + inttostr(pairsarr[i, 1]));
    end;
    list.savetofile(filnam);
    list.free;
  except
    exit;
  end;
  result := true;
end;

procedure WriteHeadingLines(var tx: text);
var
  i: integer;
  s: string;
begin
  nheadinglines := headinglines.count;

  if randomizeddata then
    writeln(tx, -versionnumber + nheadinglines)
  else
    writeln(tx, versionnumber + nheadinglines);

  if nheadinglines > 0 then
    for i := 1 to nheadinglines do
    begin
      writeln(tx, s);
    end;
end;

procedure WriteSelVarList(var tx: text);
var
  i, n: integer;
begin
  n := selvarlist.Count;
  writeln(tx, n);
  if n > 0 then
    for i := 0 to n - 1 do
      writeln(tx, selvarlist[i]);
end;

procedure WriteEventTypeList(var tx: text);
var
  i: integer;
begin
  nprim := eventtypelist.Count;
  writeln(tx, nprim);
  if nprim > 0 then
    for i := 0 to nprim - 1 do
      writeln(tx, eventtypelist[i])
end;

function OutIdSerList01Dummy(var tx: text): boolean;
var
  i, sign, max { , nz } : longint;
begin
  result := false;

  max := -1;
  sign := 1;
  // nz  := 0;

  try

    writeln(tx, '0');

    (*
      for i := 1 to nprim do
      begin
      {11.01.01 if selected[i-1] then sign := 1 else sign := -1;}
      write( tx, GETidlist(i) * sign, ' ');
      if i mod 10 = 0 then writeln( tx );
      // if GETidlist( i ) = 0 then inc( nz );
      if GETidlist(i) > max then max := GETidlist(i);
      end;
      if nprim mod 10 <> 0 then writeln( tx );
      SetLastprimseries( max );
      if nnodes <= nprim then setnseries( max );
      // fetselection.SetEventTypes( nprim - nz );
      *)

  except
    exit;
  end;
  result := true;
end;

 (*
   unction OutMP(var tx: text): boolean;
   var
     i: integer;
   begin
     result := false;

     writeln(tx, nseries); { 12.11.00 }

     if not(nseries >= 1) and (nseries <= maxseries) then
     begin
       showmessage('OutMp: error nseries =' + inttostr(nseries));
       exit;
     end;

     for i := 1 to nseries + 1 do
     begin
       write(tx, mp[i]:10);
       if i mod 8 = 0 then
         writeln(tx);
     end;
     if nseries + 1 mod 8 <> 0 then
       writeln(tx);

     result := true;
   end;

   // Write and Read Raw MP
   function WriteRawMP(var tx: text): boolean;
   var
     i: integer;
   begin
     result := false;
     try

       writeln(tx, nprim); { 12.11.00 }

       for i := 1 to nprim + 1 do
       begin
         write(tx, mp[i]:10);
         if i mod 8 = 0 then
           writeln(tx);
       end;
       if nprim + 1 mod 8 <> 0 then
         writeln(tx);

     except
       exit
     end;
     result := true;
   end;

   function ReadRawMp(var tx: text): boolean;
   var
     i, x: integer;
   begin
     result := false;
     try

       readln(tx, x);

       if x < 0 then
         x := -x;
       nseries := x;

       if not nseries = nprim then
         exit;

       setlength(mp, nseries + 2);
       for i := 1 to nseries + 1 do
         read(tx, mp[i]);

       readln(tx);

       mp[0] := mp[1];

       lastprimser := nseries;

       if not lastprimser = nprim then
         exit;

     except
       exit
     end;
     result := true;
   end;
 *)
// ------------------------------

(*
  function WriteGeneratedMP(var tx: text): boolean;
  var
    i: integer;
  begin
    result := false;
    try

      writeln(tx, nseries - nprim); { 12.11.00 }

      if nseries > nprim then
        for i := nprim + 1 to nseries + 1 do
        begin
          write(tx, mp[i]:10);
          if i mod 8 = 0 then
            writeln(tx);
        end;

      if nseries + 1 mod 8 <> 0 then
        writeln(tx);

    except
      exit
    end;
    result := true;
  end;

*)
(*
  function ReadGeneratedMP(var tx: text): boolean;
  var
    i, x: integer;
  begin
    result := false;
    try

      readln(tx, x); { 12.11.00 }

      nseries := nprim + x;
      setlength(mp, nseries + 2);

      if x > 0 then
        for i := nprim + 1 to nseries + 1 do
        begin
          read(tx, mp[i]);
          if i mod 8 = 0 then
            readln(tx);
        end;

      if nseries + 1 mod 8 <> 0 then
        readln(tx);

    except
      exit
    end;
    result := true;
  end;

*)
(*
  function OutMT(var tx: text): boolean;
  var
    i, k, nn: integer;
  begin
    result := false;
    try

      k := 0;

      addint(xtimes, 0); // just for testing

      nn := mp[nseries + 1];
      for i := 1 to nn do
      begin
        inc(k);

        write(tx, xtimes[i]:15);

        if k mod 5 = 0 then
          writeln(tx);

      end;

      if k mod 5 <> 0 then
        writeln(tx);

    except
      exit
    end;
    result := true;
  end;

  // write and Read Raw MT
  function WriteRawMt(var tx: text): boolean;
  var
    i, k: integer;
  begin
    result := false;
    try

      k := 0;

      for i := 1 to mp[nprim + 1] - 1 do
      begin
        inc(k);

        write(tx, xtimes[i]:15);

        if k mod 5 = 0 then
          writeln(tx);

      end;

      if k mod 5 <> 0 then
        writeln(tx);

    except
      exit
    end;
    result := true;
  end;

  function ReadRawMT(var tx: text): boolean;
  var
    i, k, x: integer;
  begin
    result := false;
    try

      k := 0;

      // addint( xtimes, 0 );  // just for testing

      for i := 1 to mp[nprim + 1] do
      begin

        inc(k);

        read(tx, x);

        if not setintegerlist(xtimes, i, x) then
          exit;

        if k mod 5 = 0 then
          readln(tx);

      end;

      if k mod 5 <> 0 then
        readln(tx);

      // showmessage(inttostr( xtimes[ high( xtimes ) ] ));

    except
      exit
    end;
    result := true;
  end;

*)

// ------------------------------

(*
  function WriteGeneratedMT(var tx: text): boolean;
  var
    i, k: integer;
  begin
    result := false;
    try

      k := 0;

      addint(xtimes, 0); // just for testing

      for i := mp[nprim + 1] to mp[nseries + 1] do
      begin

        inc(k);

        write( tx, xtimes[i]:15);

        if k mod 5 = 0 then
          writeln(tx);

      end;

      if k mod 5 <> 0 then
        writeln(tx);

    except
      exit
    end;
    result := true;
  end;

  function ReadGeneratedMT(var tx: text): boolean;
  var
    i, k, x: integer;
  begin
    result := false;
    try

      k := 0;

      for i := mp[nprim + 1] to mp[nseries + 1] do
      begin

        inc(k);

        read(tx, x);

        if not setintegerlist(xtimes, i, x) then
          exit;

        if k mod 5 = 0 then
          readln(tx);

      end;

      if k mod 5 <> 0 then
        readln(tx);

      // showmessage( inttostr( xtimes[ high( xtimes )] ));

    except
      exit
    end;
    result := true;
  end;

*)
(*
  function WriteRawTsp(var tx: text): boolean;
  begin
    result := false;
    try

      versionnumber := themeVersion;
      WriteHeadingLines(tx);

      WritePeriodes(tx);

      if not Periods2Obspertable then
        exit;

      WriteSelVarList(tx);

      WriteEventTypeList(tx);

      OutIdSerList01Dummy(tx);

      if not WriteRawMP(tx) then
        exit;
      if not WriteRawMt(tx) then
        exit;

    except
      exit;
    end;
    result := true;
  end;

*)
function PeriodsFromRDT : boolean;
var e : string; i, ztime, starttime, endtime : integer;
begin
result := false;
starttime := 0;
endtime := 0;
try

  n_periodes := 0;
  initperiods;

  with dm.RawDataTable do
  begin

      if ( not active ) then exit;

      if isempty then
      begin
       result:= true;
       exit;
      end;

    try

      disablecontrols;
      filtered := false;

      indexfieldnames := 'dataname;eventtype;time';

      first;
      while not eof do
      begin

          e     := trim( fieldbyname('eventtype').AsString );
          ztime := fieldbyname('time').AsInteger;

          if e = ':' then
          begin
           inc( n_periodes );
           starttime := ztime;
          end;

          if '&' = e then
          begin
           //add period # nsamples end time her
            endtime := ztime;
            periodetab[ n_periodes, 1 ] := starttime;
            periodetab[ n_periodes, 2 ] := endtime;
          end;

         next;

      end;

    finally
      filtered := false;
      while controlsdisabled do
       enablecontrols;
    end;
  end;
except
 exit;
end;
result := true;
end;

function ETCountsFromRDT( dname : string ): boolean;
var i, j, ztime :integer; e : string;
begin
result := false;
try

  for I := 0 to High( ettempcounts ) do
   ettempcounts[ i ] := 0;

  for I := 0 to High( ettempsamples ) do
   ettempsamples[ i ] := 0;

  finalize( ettempcounts );
  finalize( ettempsamples );

  with dm.RawDataTable do
  begin

      if ( not active ) then exit;

      if isempty then
      begin
       result:= true;
       exit;
      end;

    try

      disablecontrols;
      filtered := false;

      if dname <> '' then
      begin
       filter   := 'Dataname = ' + quotedstr( dname );
       filtered := true;
      end;

      indexfieldnames := 'dataname;time;eventtype';

      first;
      while not eof do
      begin

          e     := fieldbyname('eventtype').AsString;
          ztime := fieldbyname('time').AsInteger;

          if ( pos( ':', e ) = 0 ) and ( pos( '&', e ) = 0 ) then
          begin

             i := etlisttemp.indexof( trim( e ));

             j := InPerNum( ztime );

             if j = -1 then
             begin
              showmessage( 'RDTSampleETlistAndCounts: inpernum = -1' );
              showmessage( 'Value=' + inttostr( ztime ) + ' is outside all observation periods' );
             end;

             if not IncIntegerDynList(    ettempcounts,   i, 1 )        then exit;
             if not SetIntegerList(       ettempsamples,  i, j {n_periodes} ) then exit;

          end;

         next;

      end;

    finally
      filtered := false;
      while controlsdisabled do
       enablecontrols;
    end;
  end;

except
 exit
end;
result := true;
end;


function RDTSampleETlistAndCounts( dname : string ) : boolean;
var e : string; i, j, ztime, starttime, endtime : integer;
begin
result := false;
try

  if not PeriodsFromRDT then exit;

  if not EtListFromRDT( dname, etlisttemp ) then exit;

  if not ETCountsFromRDT( dname ) then exit;

except
 exit;
end;
result := true;
end;

function Sample2RDT( dname : string; deletefirst : boolean ) : boolean;
var i : integer; e, oldindex : string;
begin // data copied from filedynrdt to Rawdatatable;
result := false;
try

  with dm.RawDataTable do
  begin
  try

    if not active then
     if not opentable( dm.RawDataTable, syspath, 'rawdatatable' ) then exit;

    if not active then exit;

    disablecontrols;

    edit;

    if deletefirst then
      begin
        filtered := false;
        if not isempty then
        begin
         filter   := 'dataname =' + quotedstr( dname );
         filtered := true;
         if recordcount > 0 then
         begin
           First;
           while not Eof do
             Delete;
         end;
        end;
        filtered := false;
      end;

    oldindex  := indexfieldnames;
    indexname := '';
    indexfieldnames := '';

    for i := 0 to high( filedynrdt ) do
      if ( filedynrdt[ i ].Event <> '' ) then
      with filedynrdt[ i ] do
      begin

        e     := trim( filedynrdt[ i ].Event );

        if ( e ) = ':'
         then e := '  :'
          else if e <> '&'
           then e := ' ' + e;

        appendrecord( [ dataname, e, tim ] );

     end;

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

(*
//  function OutRawData(fname: string): boolean;
  var
  olddir: string;
  tx: text;
  begin
  result := false;
  try

  currentdataname := fname;

  try

  olddir := getcurrentdir;
  if not settspdir then
  exit;


  if assigned( sampleinstanceselarr ) then
  begin
  SavePairsToFile( fname + '.ssm', sampleinstanceselarr );
  dm.SetFullSetOn;
  //dm.basetable.FieldByName('fullset').asstring := 'N';
  end;


  optextwrite(tx, changefileext(fname, '.tsp'));

  if not WriteRawTsp(tx) then
  exit;

  finally
  closefile(tx);
  end;

  except
  exit;
  end;
  result := true;
  end;
*)

function MhsOutDat( table : TFDTable; datnam: string; xkind, xloop : integer; filterstr : string ): boolean;
var i: longint; newdir, s: string;
begin
result := false;
try

    if filterstr <> '' then
    begin
     if not deletewithfilterstr( table, filterstr ) then exit;
    end;

    with table do
    begin
    try

      disablecontrols;
      if not active then exit;

      if datnam = '' then
           showmessage('datname=' + datnam );

      edit;

      if nprim >= nnodes then
      begin
       appendrecord([datnam]);
       edit;
       fieldbyname('selected').asboolean := false;
       fieldbyname('kind').asinteger     := xkind;
       fieldbyname('loop').asinteger     := xloop;
      end;

      if nprim < nnodes then
       for i := nprim + 1 to nnodes do
       with bp[i]^ do
       begin

            if bp[i]^.left = nil then
            begin
              showmessage('Pointer error in OutMHS: bp[ i ]^.left = nil');
            end;

            idleft  := bp[i]^.left^.id { leftid(  i ) } ;
            idright := bp[i]^.right^.id { rightid( i ) } ;
            if (idleft < 1) or (idright < 1) then
              showmessage('left/right id error');

            if redun then
              if idleft > 0 then
                idleft := -idleft;

            s := '';

            s := fpatelestring( true, i, false, false );

            appendrecord
                ([datnam, i, idleft, idright, b_ser, e_ser, {isselected( i )} bp[i]^.selected,
                islumped( i ), cpf, cpb, indep, redun, {IsExcluded(i)} false, n, len,
                level, nswitches, nactors, bd1, bd2, node_p, NinSelectedSamples, qFast,
                burst, hasbursts, isBlock, iscyclical, ghostcycle, hasloop,
                packet, min( positive_pre, negative_pre), max( positive_post, negative_post),
                npositive, nnegative, isposassociate, isnegassociate, marked, nodefr.nodecolor, xkind, xloop,
                s ]);

        end;

       if state = dsedit then
        post;

     finally
       enablecontrols;
     end;
    end;
except
  exit;
end;
result := true;
end;

function {ByteofBool}BoB( x : boolean ) : byte;
begin
 if x then
  result := 1
  else result := 0;
end;

function MhsOutDat22( table : TFDTable; datnam: string; xkind, xloop : integer; filterstr : string ): boolean;
type
 tmhsrec = record
  dn : string[64];
  arr : array[ 0..38 ] of double;
 end;
var i, j, q : integer; newdir: string; sl : tstringlist; r : tmhsrec; f : file of Tmhsrec; va :tvararray;
begin
result := false;
try

    sl := tstringlist.Create;
    assignfile( f, datnam + '.mhs');
    rewrite( f );

    if filterstr <> '' then
    begin
     if not deletewithfilterstr( table, filterstr ) then exit;
    end;

    with table do
    begin
    try

      disablecontrols;
      if not active then
        open;

      if datnam = '' then
           showmessage('datname=' + datnam );

      edit;

      if nprim >= nnodes then
      begin
       appendrecord([datnam]);
       edit;
       fieldbyname('selected').asboolean := false;
       fieldbyname('kind').asinteger     := xkind;
       fieldbyname('loop').asinteger     := xloop;
      end;

      if nprim < nnodes then
       for i := nprim + 1 to nnodes do
       with bp[i]^ do
       begin

            if bp[i]^.left = nil then
            begin
              showmessage('Pointer error in OutMHS: bp[ i ]^.left = nil');
            end;

            idleft  := bp[i]^.left^.id { leftid(  i ) } ;
            idright := bp[i]^.right^.id { rightid( i ) } ;
            if (idleft < 1) or (idright < 1) then
              showmessage('left/right id error');

            if redun then
              if idleft > 0 then
                idleft := -idleft;

            appendrecord
             ([ datnam, i, idleft, idright, b_ser, e_ser,
              isselected( i ), indep, redun, false {IsExcluded(i)}, n, len,
              level, nswitches, nactors, bd1, bd2, node_p, NinSelectedSamples, qFast,
              burst, hasbursts, isBlock, iscyclical, ghostcycle, hasloop,
              packet, min( positive_pre, negative_pre ), max( positive_post, negative_post ),
              npositive, nnegative, isposassociate, isnegassociate, marked, nodefr.nodecolor, xkind, xloop
              {, fpatelestring( true, i, false, false )} ]);

             sl.Add( inttostr( i ) + #9 + fpatelestring( true, i, false, false ) );

             with r do
             begin
               dn := datnam;
               arr[ 0 ] := i;
               arr[ 1 ] := idleft;
               arr[ 2 ] := idright;
               arr[ 3 ] := b_ser;
               arr[ 4 ] := e_ser; {isselected( i )}
               arr[ 5 ] := bob( bp[i]^.selected );
               arr[ 6 ] := bob( islumped( i ) );
               arr[ 7 ] := cpf;
               arr[ 8 ] := cpb;
               arr[ 9 ] := bob( indep );
               arr[ 10 ] := bob( redun );
               arr[ 11 ] := 0 ; //{IsExcluded(i)} false;
               arr[ 12 ] := n;
               arr[ 13 ] := len;
               arr[ 14 ] := level;
               arr[ 15 ] := nswitches;
               arr[ 16 ] := nactors;
               arr[ 17 ] := bd1;
               arr[ 18 ] := bd2;
               arr[ 19 ] := node_p;
               arr[ 20 ] := NinSelectedSamples;
               arr[ 21 ] := bob( qFast );
               arr[ 22 ] := bob( burst );
               arr[ 23 ] := bob( hasbursts );
               arr[ 24 ] := bob( isBlock );
               arr[ 25 ] := bob( iscyclical );
               arr[ 26 ] := bob( ghostcycle );
               arr[ 27 ] := bob( hasloop );
               arr[ 28 ] := bob( packet );
               arr[ 29 ] := min( positive_pre, negative_pre);
               arr[ 30 ] := max( positive_post, negative_post);
               arr[ 31 ] := npositive;
               arr[ 32 ] := nnegative;
               arr[ 33 ] := bob( isposassociate );
               arr[ 34 ] := bob( isnegassociate);
               arr[ 35 ] := bob( marked );
               arr[ 36 ] := nodefr.nodecolor;
               arr[ 37 ] := xkind;
               arr[ 38 ] := xloop;
             end;

             write( f, r );  // note !!

        end;

       if state = dsedit then
        post;

     finally
       sl.SaveToFile( datnam + '.txt' );
       sl.Free;
       closefile( f );

       assignfile( f, datnam + '.mhs' ); // read back
       reset( f );

       q := filesize( f );

       for i := 0 to q-1 do
        read( f, r );

       closefile( f );

       enablecontrols;
     end;
    end;


except
  exit;
end;
result := true;
end;

function PacketInfoToMHS( table : TFDTable; datnam: string ): boolean;
var
  i: longint;
  newdir: string;
begin
result := false;
try

    with table do
    begin
    try

      disablecontrols;
      if not active then exit;

      filtered := false;
      filter   := 'dataname = ' + quotedstr( datnam );
      filtered := true;

      edit;

      first;
      if recordcount > 0 then
      while not eof do
      begin
        with bp[ fieldbyname('id').AsInteger ]^ do
        begin

           edit;
           fieldbyname('packet').AsBoolean         := packet;

           fieldbyname('prepacket').AsInteger      := min( positive_pre, negative_pre );
           fieldbyname('postpacket').AsInteger     := max( positive_pre, negative_pre );

           fieldbyname('posassociates').AsInteger  := npositive;
           fieldbyname('negassociates').AsInteger  := nnegative;

           fieldbyname('isposassociate').AsBoolean := isposassociate;
           fieldbyname('isnegassociate').AsBoolean := isnegassociate;

        end;
       next;
      end;

      if state in [ dsedit, dsinsert ]
        then post;

      filtered := false;

     finally
       enablecontrols;
     end;
    end;
except
  exit;
end;
result := true;
end;

function PacketInfoToBASE( datnam: string ): boolean;
var
  i: longint;
  newdir: string;
  list1, list2 : tstringlist;
begin
result := false;
try
 try

    list1 := tstringlist.Create;
    list2 := tstringlist.Create;

    if not Associates2List( datnam, list1, list2 ) then exit;

    with dm.basetable do
    begin

      if not active then exit;

      edit;

      fieldbyname('packetsdiff').Asinteger  := packetcount;
      fieldbyname('NpacketOccs').AsInteger  := packetoccscount;

      fieldbyname('FileposAssociates').Asinteger := list1.Count;
      fieldbyname('FilenegAssociates').AsInteger := list2.Count;

      if state in [ dsedit, dsinsert ]
        then post;

    end;

 finally
   freeandnil( list1 );
   freeandnil( list2 );
 end;

except
  exit;
end;
result := true;
end;



function MhsRandomOutDat(datnam: string): boolean;
// NB: The corresponding MhsRandomInDat is a processing where all the datanames (establish a list)
// in the MHSrandomTable are treated on-by-one; reading each simply using the usual MhsInDat( )!
// To make this more efficient it may be useful to simplify MhsInDat so that it does not
// close and open the table for each dataname.

// for each dataname there will be one or two tables for the two randomization types that are applied.
// there will thus only be two different names per dataname (f.ex. dataname+S, dataname+R)
// the mhs's will be read from these tables and processed one-by-one with a special routine

// This should make the selection processing faster
// partly because it avoids creating & then deleteing a large number files

var
  i: longint;
  newdir: string;
begin
  result := false;

  try

    { if not dm.CreateMhsTable(datnam) then
      exit; }

    {if not upactorsandswitches then
      exit; }

    with dm.MHStable do
    begin

      edit;

      if nnodes > nprim then
        for i := nprim + 1 to nnodes do
          with bp[i]^ do
          begin

            // idleft  := i;
            // idright := i;

            if bp[i]^.left = nil then
            begin
              showmessage('Pointer error in OutMHS: bp[ i ]^.left = nil');
            end;

            idleft := bp[i]^.left^.id { leftid(  i ) } ;
            idright := bp[i]^.right^.id { rightid( i ) } ;
            if (idleft < 1) or (idright < 1) then
              showmessage('left/right id error');

            if redun then
              if idleft > 0 then
                idleft := -idleft;

            // if idright < 0 then idright := - idright;
           { if IsExcluded(i) and (idright > 0) then
              idright := -idright; }

            try

              appendrecord
                ([datnam, i, idleft, idright, b_ser, e_ser,
                isselected( i ), indep, redun, false {IsExcluded(i)}, n, len,
                level, nswitches, nactors, bd1, bd2, node_p, NinSelectedSamples, qFast,
                burst, hasbursts, isBlock, iscyclical, ghostcycle, hasloop,
                packet, min( positive_pre, negative_pre ), max( positive_post, negative_post ),
                npositive, nnegative, isposassociate, isnegassociate, marked, nodefr.nodecolor ]);

            except
              exit;
            end;

          end;
      if state = dsedit then
        post;
      close;
    end;

  finally
    // setcurrentdir( olddir );
  end;

  result := true;
end;

(*
  function OutTsp(fname: string): boolean;
  var
    i, nindep: integer;
    ok: boolean;
    olddir: string;
    tx: text;
  begin
    result := false;
    try
      try

        olddir := getcurrentdir;
        if not SetSysDir then
          exit;

        if assigned(sampleinstanceselarr) then
        begin
          SavePairsToFile(fname + '.ssm', sampleinstanceselarr);
          dm.SetFullSetOn;
          // dm.basetable.FieldByName('fullset').asstring := 'N';
        end;

        optextwrite(tx, changefileext(fname, '.tsp'));
        if not WriteRawTsp(tx) then
          exit;
        closefile(tx);

        // Remove generated data:

        if not SetSysDir then
          exit;
        if fileexists(changefileext(fname, '.tts')) then
          deletefile(changefileext(fname, '.tts'));

        if patternsfound then
          if SetSysDir then
          begin

            if not OutGeneratedData(fname, true) then exit;

            ClearBasePatStats( currentdataname, false );
            PatStats2Base( currentdataname, true );

            { Graph Theory:
              ok := CliqueBaseUpDate( dm.basetable, false, false );
              ok := CliqueBaseUpDate( dm.basetable, true,  false );
              ok := CliqueBaseUpDate( dm.basetable, false, true );
              ok := CliqueBaseUpDate( dm.basetable, true,  true );
              End Graph Theory }

            ok := ProcessingParameters2Base;

            if not GetGraphTheoryMEasures then
              exit;

          end;

        // if not AssociatesToFile( changefileext( fname, '.acs' ) ) then exit;

      finally
        setcurrentdir(olddir);
      end;
    except
      exit
    end;
    result := true;
  end;

  function OutTspDat(fname: string): boolean;
  var
    i, nindep: integer;
    ok: boolean;
    olddir: string;
    tx: text;
  begin
    result := false;
    try
      try

        olddir := getcurrentdir;
        if not SetSysDir then
          exit;

        if assigned(sampleinstanceselarr) then
        begin
          SavePairsToFile(fname + '.ssm', sampleinstanceselarr);
          dm.SetFullSetOn;
          // dm.basetable.FieldByName('fullset').asstring := 'N';
        end;

        if not Sample2RDT( fname, true ) then exit;

        if not SetSysDir then exit;

        if fileexists(changefileext(fname, '.tts')) then
          deletefile(changefileext(fname, '.tts'));

        if patternsfound then
          if SetSysDir then
          begin

            if not OutGeneratedData(fname, true) then exit;

            ClearBasePatStats( currentdataname, false );
            PatStats2Base( currentdataname, true );

            { Graph Theory:
              ok := CliqueBaseUpDate( dm.basetable, false, false );
              ok := CliqueBaseUpDate( dm.basetable, true,  false );
              ok := CliqueBaseUpDate( dm.basetable, false, true );
              ok := CliqueBaseUpDate( dm.basetable, true,  true );
              End Graph Theory }

            ok := ProcessingParameters2Base;

            if not GetGraphTheoryMEasures then
              exit;

          end;

        // if not AssociatesToFile( changefileext( fname, '.acs' ) ) then exit;

      finally
        setcurrentdir(olddir);
      end;
    except
      exit
    end;
    result := true;
  end;


*)
function CheckPacketArray: boolean;
var
  i, j, k: integer;
begin
  result := false;
  try

    for i := 0 to high(packetarray) do
      for j := 0 to 1 do
        for k := 0 to high(packetarray[i, j]) do
          with packetarray[i, j, k] do
          begin

            if packetid <> i then
              exit;

            if packet_pre > associate_pre then
              exit;
            if packet_post < associate_post then
              exit;

          end;

  except
    exit
  end;
  result := true;
end;

{
function WriteAssocRec(var tx: text; i, j, k: integer): boolean;
begin
  result := false;
  try

    with packetarray[i, j, k] do
    begin

      if packetbaseid <> i then
        exit;

      writeln(tx, packetbaseid);
      writeln(tx, packet_pre);
      writeln(tx, packet_post);

      writeln(tx, associateid);
      writeln(tx, associate_pre);
      writeln(tx, associate_post);

      writeln(tx, associate_p);

      writeln(tx, kind);

      if packet_pre > associate_pre then
        exit;
      if packet_post < associate_post then
        exit;

    end;

  except
    exit
  end;
  result := true;
end;


function WriteAssocRecDat(dname: string; i, j, k: integer): boolean;
begin
  result := false;
  try

    with dm.PacketTable do
    begin

      filtered := false;
      filter := 'dataname =' + quotedstr(dname);
      filtered := true;
      First;
      while not Eof do
        Delete;
      filtered := false;

      if assigned(packetarray[i, j]) then
        with packetarray[i, j, k] do
        begin

          if packetid <> i then
            exit;

          appendrecord([packetid, packet_pre, packet_post, associateid,
            associate_pre, associate_post, associate_p, kind]);

          if packet_pre > associate_pre then
            exit;
          if packet_post < associate_post then
            exit;

        end;
    end;

  except
    exit
  end;
  result := true;
end;


function ReadAssocRec(var tx: text; var assoc: Tassociaterec): boolean;
begin
  result := false;
  try

    with assoc do
    begin

      readln(tx, packetbaseid);
      readln(tx, packet_pre);
      readln(tx, packet_post);

      readln(tx, associateid);
      readln(tx, associate_pre);
      readln(tx, associate_post);

      readln(tx, associate_p);

      readln(tx, kind);

      if packet_pre > associate_pre then
        exit;
      if packet_post < associate_post then
        exit;

    end;

  except
    exit
  end;
  result := true;
end;


function OutPacketArrayDAT(dname: string): boolean;
var i, j, k : integer;
begin
result := false;
try

  if not CheckPacketArray then exit;

  with dm.PacketTable do
  begin

      if not active then exit;

      filtered := false;
      filter := 'dataname =' + quotedstr(dname);
      filtered := true;
      First;
      while not Eof do
        Delete;
      filtered := false;

      for j := 0 to 1 do
       for i := 0 to high( packetarray ) do
       if assigned( packetarray[ i ]) then
        if length( packetarray[ i, j ] ) > 0 then
         for k := 0 to high( packetarray[ i, j ] ) do
         with packetarray[ i, j, k ] do
            appendrecord( [ dname, packetid, packet_pre, packet_post,
                            associateid, associate_pre, associate_post, associate_p, kind ] );
  end;
except
  exit
end;
result := true;
end;
}

(*
function InPacketArrayDat( dname: string ): boolean;
var
  i, j: integer;
  x: Tassociaterec;
begin
result := false;
try

    finalize( packetarray );

    with dm.PacketTable do
    begin
    try

      filtered := false;
      filter := 'dataname =' + quotedstr(dname);
      filtered := true;

      if recordcount > 0 then
      while not eof do
      begin

        with x do
        begin

          packetid := fieldbyname('packetid').AsInteger;
          if packetid < 1 then
            exit;

          packet_pre := fieldbyname('packet_pre').AsInteger;
          packet_post := fieldbyname('packet_post').AsInteger;

          associateid := fieldbyname('packet_post').AsInteger;
          associate_pre := fieldbyname('associate_pre').AsInteger;
          associate_post := fieldbyname('associate_post').AsInteger;

          associate_p := fieldbyname('associate_p').asfloat;

          kind := fieldbyname('kind').AsInteger;

          if packetid > high(packetarray) then
            setlength(packetarray, packetid + 1, 2);

          addassociaterec(packetarray[packetid, kind], x);

        end;

        next;
      end;
    finally
      filtered := false;
    end;
    end;

    if not CheckPacketArray then
      exit;

except
    exit
end;
result := true;
end;
*)

initialization

  finalize(eventtypeListlist);

  etlisttemp   := tstringlist.create;
  itemtemplist := tstringlist.create;

finalization

  if length(eventtypeListlist) > 0 then
    for iqq := 0 to high(eventtypeListlist) do
      freeandnil(eventtypeListlist[iqq]);

  finalize(eventtypeListlist);

  freeandnil( etlisttemp );

end.
