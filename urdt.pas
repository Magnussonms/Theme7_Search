unit urdt;

interface

uses Classes, types, utypes, Grids, tdbdataset, uvariables;

function RemoveStartTimeEndEvents : boolean;

function AfterRawDataAdditionOrchange( xdname : string ): boolean;

//function GetAndCompileOnebyOne( alphabetical : boolean ) : boolean;

function RdtDataManip : boolean;

//function VarSelFilterLarr : boolean;

//function DataName2RawDataTable( dname: string ): boolean;

function RdtLarrSyntaxCheck(  arr : teventdynarr ): boolean;

function Rdt2Excel : boolean;

//function CheckReplaceDelete( larr : teventdynarr ) : boolean;

//function ReadRdtFromFile : boolean;

//function OpenLarrRDT : boolean;

function LarrRdtHasSampleMarkers( larr : teventdynarr ) : boolean;

procedure copyArec( r1, r2 : TRdtRec );  //not tested

//function AddALarr( Alarr : teventdynarr )  : boolean;

function SubSetLarrToLarr( deletelist : Tstrings; Alarr : teventdynarr; var Blarr : teventdynarr ) : boolean; // not tested

//function OpenRdt : boolean;

//procedure DeleteRDT;

//function RdtLarr2rdt : boolean;

//function FileArr2Rdt( clearrdt : boolean ) : boolean;

//function RDT2Larr : boolean;

//function RdtCols2Event : boolean;
function LarrCols2Events : boolean;

function Event2Rdtfieldsarr( eventstr : string  ) : boolean;
//procedure ItemReplacement( olditems, newitems : Tstrings );

//function LarrEvent2Cols( var r : TRdtRec ) : boolean;
//function LarrEvents2Columns( Larr : teventdynarr ) : boolean;

//function EventStr2FilteredEventStr( eventstr : TEventString; var filteredevent : TEventString ) : boolean;

function PreProcessFileDynRdt( dname : string ) : boolean; // internal only

//function ToRawDataTable( xthisdname : string ) : boolean;

function RDTLarr2Grid( Larr : teventdynarr; sg : tstringgrid ) : boolean;

//function DeleteRDTDataName( datanamevalue : string ) : integer;
//procedure ClearRDT;

//function RdtEvent2Columns : boolean;

//procedure Code2Rdt( code : string );

function DelimFile2FileLarr( filnam, delim : string; headings : boolean ) : boolean;

function ExcelFile2FileLarr( filnam : string ) : boolean;

//procedure FixRdtInfo;

//function Tsp2FileLarr( filnam: string )  : boolean;

//procedure RdtDiffDataNames2List( list : Tstrings );
function LarrDiffDataNames2List( alarr : teventdynarr ; list : Tstrings ) : boolean;

procedure GetLarrTimMinMax( larr : teventdynarr; var mintim, maxtim : integer );

//function checkDnameEventTimeLarr( RdtLarr : teventdynarr ) : boolean;

var

    rdtlist : Tstringlist;

    //eventarr : Trdtfieldsarr;

    sum, zqwmean, std, shortest, maxi  : extended;

    xmintim, xmaxtim : integer;

    checkdurationLimit : boolean;

    dnamelist, samplelabels : Tstringlist;

    xxlist : tstringlist;

    StopCompiling : boolean;

    maxsampleduration : integer;

implementation
uses umystatsandstrings, ueventtools, utabletoolsmixed, udynsort, SysUtils, dialogs, DB, udatamodule, Uxbintree, usortprocs, Controls,  umhs,
ushowprogress, {XLSmini,} {XLSUtilsMini, CellMini,} ubpfunctions, {ularrtools,} uetcounts,
udaddmhs, udataiotools, uvarioustools, forms, uchecklist, urdtlarrtools, TdbTypes, idglobal,  ustringgrid,
 uobspertools, uvvttools, umpmtfunctions, variants, urawdata, ustringlist, upromeminifile, ubasestats,
ufileetcounts, ubase, uindextools, uexcelread, udstring, ufindependvardialog, uio24,
utablestats, uproject, udynlists, CheckLst,  ujoindatanames, usearchparameters, utabletools, umodifiedtime, ufiletools;

var DifDatanames, wlist, xlist : Tstringlist;

//Type TS10 = string[100];

(*
function RdtCols2Event : boolean;
var sep : string[1]; eventstring : string;
i, firstcol : integer;
begin
result := false;

if not dm.VVT.Active then exit;
if not dm.rdt.Active then exit;

firstcol := dm.rdt.FieldCount - dm.vvt.FieldCount;

with dm.RDT do
 if active then
 begin
  first;
  edit;
  while not eof do
  begin
    eventstring := '';
    sep := '';
    if (trim( fieldbyname('event').asstring ) <> ':' ) and
       (trim( fieldbyname('event').asstring ) <> '&' ) then
    begin
      for i := firstcol to fieldcount-1 do
      begin
        if ( fields[ i ].AsString <> '' ) and fcheckvvtlist.Checklist.Checked[ i-firstcol ]
          then eventstring := eventstring + sep + fields[i].AsString;
        sep := ',';
      end;
      edit;
      fieldbyname('event').asstring := ' ' + eventstring;
     end;
    next;
  end;
 if state in [dsEdit, dsInsert] then post;
 end;

 result := true;

end;
*)
//-------------------

{
procedure rdtfieldsarr2LarrFields( var r : TRdtRec );
var i : Integer;
begin

 for i := 3 to dm.rdt.fieldcount-1 do
  r.fields[ i-3 ] := dm.rdt.fields[i].asstring;

end;
}




function RDT2Excel : boolean;
var i : integer;
begin
result := false;
(*
try

with fexcelread.XLSmini1,Sheets[0] do
begin

 ClearWorksheet;

 with dm.RDT do
 begin

  if not active then exit;
  disablecontrols;

  first;

  while not eof do
  begin

      for i := 0 to fieldcount-1 do
      if not VarIsNull( fields[i].Value )  then
      begin

        case fields[ i ].DataType of

          ftfloat, ftinteger : AsFloat[ i, recno-1 ] := fields[i].Value;

          ftstring : AsString[ i, recno-1 ] := fields[i].Value;

        end;

      end;
    next;
   end;

   enablecontrols;

  end;

  Filename := 'rdt.xls';
  Write;
 end;

except
 exit
end;
*)
result := true;
end;

procedure CopyArec( r1, r2 : TRdtRec );
var i : integer;
begin
with r1 do
begin
    Dataname := r2.Dataname;
    Tim      := r2.tim;
    Event    := r2.Event;
  {  nfields  := r2.nfields;
    for i := 0 to nfields-1 do r1.fields[i]   := r2.fields[i]; }   //15.04.03

end;
end;



(*function AddALarr( Alarr : teventdynarr ) : boolean;
var  xcount, i, j : integer;
// copies alarr and blarr to wlarr and then replaces blarr by wlarr
begin
result := false;
try

 if not assigned( Alarr ) then
 begin
  result := true;
  exit;
 end;

 xcount := length( alarr );
 if assigned( dynrdt ) then xcount := xcount + length( dynrdt );

 if xcount < 1 then exit;

 if Assigned( wlarr ) then finalize( wlarr );
 //wlarr := teventdynarr.Create( xcount, sizeof( ARec ) );
 setlength( wlarr, xcount );

 j := -1;

 if assigned( dynrdt ) then
   for i := 0 to high( dynrdt ) do
   begin
     inc( j );
     wlarr[ j ] := dynrdt[ i ];
    end;

  if assigned( Alarr ) then
   for i := 0 to high( alarr ) do
   begin
     //Alarr.Get( i, arec );
     inc( j );
     //wlarr.Put( j, arec );
     wlarr[ j ] :=  alarr[ i ];
    end;

 CopyALarrToBlarr( wlarr, dynrdt );

 if assigned( wlarr ) then finalize( wlarr );

except
 exit
end;
result := true;
end;
*)

function SubSetLarrToLarr( deletelist : Tstrings; Alarr : teventdynarr; var Blarr : teventdynarr ) : boolean; // not tested
var  i : integer;
// creates in Xrdtlarr a copy of RdtLarr leaving out records with deletelist datanames
begin
result := false;
try

 if Assigned( Blarr ) then finalize( Blarr );
 if not assigned( Alarr ) then exit;
 if length( alarr ) < 1 then exit;

 for i := 0 to high( alarr ) do
 with alarr[ i ] do
 begin
   if ( dataname <> '' ) and ( deletelist.IndexOf( dataname ) = -1 )
    then AddRdtRec( blarr, alarr[ i ] );
 end;

except
 exit
end;
result := true;
end;


function LarrRdtHasSampleMarkers( larr : teventdynarr ) : boolean;
var i : integer; s : string;
begin
result := false;
try
   for i := 0 to high( larr ) do
   with larr[ i ] do
   begin
    s := event;
    if ( trim(s) = ':' ) or ( trim(s) = '&' ) then
    begin
     result := true;
     exit;
    end;
   end;
except
  exit
end;
end;

{function RDT2Larr : boolean;
var arec : TRdtRec;
begin
result := false;
try

 if not dm.rdt.Active then exit;
 if dm.rdt.isempty then exit;

 finalize( dynrdt );
 with dm.rdt do
 begin

  disablecontrols;
  filtered := false;

  //if not MyAddTableIndex( dm.RDT, 'newindex', 'dataname;time;event' ) then exit;

  indexname := 'rdt_index';

  first;
  while not eof do
  begin

    with arec do
    begin

      dataname := lowercase( fieldbyname('dataname').asstring );
      Tim      := fieldbyname('Time').asinteger ;
      Event    := lowercase( fieldbyname('Event').asstring );

      if ( trim(event) <> '&' ) and (trim(event) <> ':') then event := ' ' + trim(event);

      if trim(event) = ':' then event := '  :';
      if trim(event) = '&' then event := '&';

      //rdtfieldsarr2LarrFields( arec );

    end;

    addrdtrec( dynrdt, arec );

    next;
  end;

//if not LarrEvents2Columns( Alarr ) then exit;

  enablecontrols;

 end;

except
 exit;
end;
result := true;
end;
}
function LarrFields2Event( X : TCheckListBox; var e : TEventString ) : boolean;
var i : integer; sep : string[1];
begin
try
  result := false;
  e := '';
  sep := '';
  for i := 0 to vvtclassnames.count-1 {r.nfields-1} do
   if x.Checked[i] and ( rdtfieldsarr[ i ] <> '' )then
   begin
    e := e + sep + rdtfieldsarr[i];
    sep := ',';
    result := true;
   end;
except
 exit;
end;
end;

function LarrCols2Events : boolean;
var i : integer;
begin
result := false;

if not assigned( filedynrdt ) then exit;
if length( filedynrdt ) < 1 then exit;

for i := 0 to high( filedynrdt ) do
with filedynrdt[i] do
begin

    //get( i, arec );

    if (trim( Event ) <> ':' ) and
       (trim( Event ) <> '&' ) then
       begin

        if not Event2Rdtfieldsarr( event ) then exit;

        if assigned(fchecklist) then
          LarrFields2Event( fchecklist.CheckListBox1, event );

       end;

    //put( i, arec );

end;

result := true;

end;

//--------------------


(*
function OpenLarrRDT : boolean;
begin

 result := false;

 //if assigned( rdtlarr ) then freeandnil( rdtlarr );

 if not Rdt2Larr then exit;

 if not assigned( rdtlarr ) then exit;
 with mainform do
 try

 // sgsaveas.Hide;

  align := alclient;

  rdtlarr.Sort( SortDname_T_Event );

  //sgsaveas.Hide;

//  if not RdtLarr2Grid( rdtlarr, sgsaveas ) then exit;

  finally

   //  sgsaveas.show;

     hideall;

     show;

 end;

 if assigned( rdtlarr )
  then result := ( rdtlarr.Count > 0 );

end;


function OpenRdt : boolean;
begin
result := false;
try

 with dm.RDT do
 begin

   close;
   databasename := syspath;
   tablename := 'rdt';

   if exists then
   begin

    if not active
     then open;

    if not IsCompatibleRdtAndVvt then exit;

   end;
 end;

except
 exit
end;
result := true;
end;

procedure ClearRDT;
begin
 with dm.rdt do
 begin
  if active then
  begin
    active := false;
    emptytable
  end
  else
  begin
   databasename := projectpath;
   tablename    := 'base';
   if exists then emptytable
  end;
 end;

end;


procedure FixRdtInfo;
var s : string;
begin
dm.datanamelist.clear;
with dm1.rdt do
begin
 indexname := '';
 if not active then exit;
 first;
 if lowercase( trim( fieldbyname( 'Dataname' ).AsString )) = 'dataname' then delete;
 while not eof do
 begin
  s := trim( fieldbyname( 'Dataname' ).AsString );
  if dm1.datanamelist.IndexOf(s) = -1 then dm1.datanamelist.add(s);

  s := trim( fieldbyname( 'Event' ).AsString );
  if s = ':'  then s := '  :';
  if s <> '&' then s := ' ' + s;
  edit;
  fieldbyname( 'Event' ).AsString := s;
  next;
 end;
 indexname := 'RdtIndex';
end;
end;
*)

function GetfiledynrdtMinMax( var xmin, xmax : integer ): boolean;
var i, j :integer;
begin
result := false;
try

 xmin :=  maxint;
 xmax := -maxint;
 for I := 0 to High( filedynrdt ) do
 begin

   if filedynrdt[ i ].Tim < xmin then
     xmin := filedynrdt[ i ].Tim;

   if filedynrdt[ i ].Tim > xmax then
     xmax := filedynrdt[ i ].Tim;

 end;

except
 exit
end;
result := true;
end;

function DelimFile2FileLarr( filnam, delim : string; headings : boolean ) : boolean;
var xcount, i, j, start, ncols {, kx}: integer; s, dname : string;
   arec : TRdtRec;
function getTime( ss : string ) : integer;
var r : extended;
begin
 try
   r := strtofloat( trim( ss ) );
   if r > maxint then
   begin
     showmessage('Integer value ' + ss + ' is ' + floattostr( r  / maxint ) + ' times too large');
     showmessage('Maximum integer value is ' + inttostr( maxint ));
     result := -1;
   end;
   result := strtoint( trim( ss ) );
  except
    showmessage('File=' + filnam + ' error in time code');
    showmessage('Error in ' + filnam + ' at line no=' + inttostr( j + start ) + ' :"' + s + '"' );
    exit;
  end;
end;
begin
result := false;
ncols := 0;
try

  if not fileexists( filnam ) then exit;

{  if not dm.vvt.active then
  begin
   showmessage('Error in Data Import; Category table not open.');
   exit;
  end;
  }

  if assigned( wlist ) then freeandnil( wlist );
  wlist := Tstringlist.create;
  wlist.LoadFromFile( filnam );

  if Wlist.count < 1 then
  begin
   showmessage('Input file ' + filnam + ' is empty');
   freeandnil( wlist );
   exit;
  end;

  if not headings then start := 0 else start := 1;

  if assigned( xlist ) then freeandnil( xlist );
  xlist := Tstringlist.create;

  //how many columns? First find a non-empty line:
  i := 0;
  repeat
   s := wlist[i];
   inc( i );
  until (s <> '') or ( i > wlist.count-1 );
  if trim( s ) <> '' then
  begin
    if pos( delim, s ) < 1 then
    begin
     if delim = tab  then showmessage('File does not seem to be TAB delimited');
     if delim <> tab then showmessage('File does not seem to be delimited by the specified delimiter=' + delim );
     exit;
    end;
    MyExtractTokens( s, delim, xlist );
    while xlist[ xlist.Count-1 ] = '' do xlist.Delete( xlist.Count-1 );

    ncols := xlist.count;
    if ncols < 2 then
    begin
     showmessage('Error : Too few columns in file ' + filnam);
     freeandnil( xlist );
     freeandnil( wlist );
     exit;
    end;
  end;
  dname := extractfilename( filnam );
  dname := copy( dname, 1, pos('.', dname )-1 );
  //---------------------------------------------------------------

  xcount := 0;
  for i := start to Wlist.Count-1 do
   if trim( Wlist[i] ) <> '' then inc( xcount );

  if Assigned( filedynrdt ) then finalize( filedynrdt );
  setlength( filedynrdt, xcount );

  fshowprogress.progressbar1.min := start;
  fshowprogress.progressbar1.max := wlist.count-1;
  i := -1;
  for j := start to Wlist.count-1 do
  if trim( Wlist[j] ) <> '' then
  begin

      fshowprogress.progressbar1.position := j;

      s := Wlist[j];

      myextracttokens( s, delim, xlist);

      if xlist.Count < ncols then
      begin
       showmessage( 'Error in ' + filnam + ' at line no=' + inttostr( j + start ) + ' :"' + s + '"' );
       finalize( filedynrdt );
       exit;
      end;

      with arec do
      begin

        if ncols = 3 then
        begin
          dataname := lowercase( xlist[0] );
          if dataname <> lowercase( justnames( filnam )) then
          begin
           showmessage('Error. Dataname value: ' +  dataname + ' <>  data file name: ' + justnames( filnam ) + '.  Must be identical.' );
           exit;
          end;

          tim := gettime( xlist[1] );
          if tim < 0 then exit;
          Event    := trim( lowercase( xlist[2] ));

          if pos( ' ', event ) > 0 then
          begin
           showmessage('Fatal format error: event in line ' + s + ' in ' + dname + ' contains a space');
           exit;
          end;

        end;

        if ncols = 2 then
        begin
          dataname := lowercase( dname );
          tim := gettime( xlist[0] );
          if tim < 0 then exit;
          Event    := lowercase( xlist[1] );

          if pos( ' ', event ) > 0 then
          begin
           showmessage('Fatal format error: event in line ' + s + ' in ' + dname + ' contains a space');
           exit;
          end;

        end;

        {if ncols = 1 then
        begin
          dataname := dname;
          inc( kx );
          Tim      := kx;
          Event    := lowercase( xlist[1] );
        end;}

        if trim(event) = ':' then
                              event := '  :';
        if trim(event) = '&' then
                              event := '&';

        if ( trim(event) <> '&' ) and (trim(event) <> ':')
         then event := ' ' + trim(event);

        inc( i );
        filedynrdt[ i ] := arec;
       end;
   end;

except
 exit
end;
result := true;
end;

function RemoveStartTimeEndEvents : boolean;
var i, j, k, tstart :integer; earr : TIntegerDynArray;
begin
result := true;
try

 k := vvtclassnames.IndexOf( 'b_e' );
 if k = -1 then exit;

result := false;

j := 0;
tstart := filedynrdt[ 0 ].Tim;

for i := 0 to high( filedynrdt ) do
 with filedynrdt[ i ] do
 begin

       filedynrdt[ j ].Tim   := filedynrdt[ i ].Tim;
       filedynrdt[ j ].Event := filedynrdt[ i ].Event;

       inc( j );

       if tim = tstart then
       begin
         if not EventType2DynArr( event, earr ) then exit;
         if earr[ k ] = 1 then dec( j );
       end;

 end;

 setlength( filedynrdt, j );

except
 exit
end;
result := true;
end;


function ExcelFile2FileLarr( filnam : string ) : boolean;
var xcount, i : integer; dname : string;
  Col,Row: integer;
 // CellName: string;
begin
result := false;
(*
try

  if not fileexists( filnam ) then exit;

  if not dm.vvt.active then
  begin
   showmessage('Error in Data Import; Category table not open.');
   exit;
  end;

  dname := extractfilename( filnam );
  dname := copy( dname, 1, pos('.', dname )-1 );

  i := -1;
  with fexcelread do
  begin

     XLSmini1.Filename := filnam ;
     XLSmini1.Read;

  with XLSmini1.Sheets[0] do
  if lastrow > 1 then
  begin

    if Assigned( filelarr ) then freeandnil( filelarr );
    filelarr := teventdynarr.Create( LastRow, sizeof( ARec ));
    filelarr.Clear;

    for Row := FirstRow+1 to LastRow do
    begin
      with arec do
      begin

         if ( LastCol = 2 ) then
         begin
           dataname := AsString[ 0, Row];
           tim      := round( AsFloat[ 1,Row ] );
           Event    := lowercase( AsString[ 2 ,Row ] );
         end;

         if ( LastCol = 1 ) then
         begin
           dataname := dname;
           tim   := round( AsFloat[ 0,Row ] );
           Event := lowercase( AsString[ 1 ,Row ] );
         end;

         if trim(event) = ':'
          then event := '  :';

         if trim(event) = '&'
          then event := '&';

         if ( trim(event) <> '&' ) and (trim(event) <> ':')
          then event := ' ' + trim(event);

         inc( i );
         fileLarr.Put( i, arec );

       end;
      end;
    end;
   end; 

except
 exit
end;

*)
result := true;
end;


(*
  function Tsp2FileLarr( filnam : string )  : boolean;
  var  count, i, j, k, nper : integer; dname : string; arec : TRdtRec;
  x : array[1..2] of integer;
  begin
  result := false;
  try

    if not InRawTsp( filnam ) then exit;

    dname := justnames( filnam );

    count := 0;
    for i := 1 to nprim do inc( count, nofnode(i) );
    inc( count, 2 * GetNPeriods );

    if Assigned( filedynrdt ) then finalize( filedynrdt );
    setlength( filedynrdt, count );

    with arec do
    begin
     dataname := dname;
     event := '';
     Tim := -1;
    end;

    for i := 0 to high( filedynrdt ) do
      filedynrdt[ i ] := arec;

  k := -1;
  with arec do
  begin

    nper := GetNPeriods;
    for i := 1 to nper do
    begin

         X[1] := getPeriodStart( i );
         X[2] := getPeriodEnd(   i );

         for j := 1 to 2 do
         begin

          Tim      := X[j];

          if j = 1 then Event    := '  :';
          if j = 2 then Event    := '&';

          inc( k );
          filedynrdt[ k ] := arec;
        end;
     end;


   //add the event occurrences

    for i := 1 to nprim do
    for j := 1 to nofnode( i ) do
    begin
        Tim      := sert( bp[i]^.b_ser, j ) ;
        Event    := ' ' + trim( lowercase( Eventtypelist[ i-1 ] ));
        if trimleft(event) = '&' then event := '&';

        inc( k );
        filedynrdt[ k ] := arec;
    end;

   end;

   SortEventdynarr( filedynrdt, SortDname_T_Event );

  except
   exit
  end;
  result := true;
  end;

*)


function GetDnamePeriods( larr : teventdynarr; dname : string ) : boolean;
var i, startperiod: integer; dxx, s : string;
begin
 result := false;

  //vtsp.Initperiods;

  dxx := '';
  startperiod := 0;

  for i := 0 to high( larr ) do
  with larr[ i ] do
  begin
   //larr.Get( i, arec );
   s := event;
   if trim( s ) = ':'
    then showmessage(':');
   if (( dataname = dname ) and ( dxx = '' )) or ( trim( s ) = ':' ) then
   begin
    startperiod := Tim;
    dxx := dname;
   end;

   if ( i = high( larr ) ) or (( dxx = dname ) and ( dataname <> dxx )) or ( trim( s ) = '&' ) then
   begin
    AddNewPeriod( startperiod, Tim );
    result := OkPeriodes;
    exit;
   end;

  end;
end;

(*
function VarSelFilterLarr : boolean;
var i : integer; s : Teventstring;
begin
result := false;
try

if not assigned( filedynrdt )
 then exit;


 for i := 0 to high( filedynrdt ) do
 with filedynrdt[ i ] do
 begin

   //get( i, arec );

   s := trim( event );

   EventStr2FilteredEventStr( s, event );

   if stopcompiling then exit;

   //put( i, arec );

 end;

except
 exit;
end;
result := true;
end;
*)
function IsDoubleOcc( arec1, arec2 : trdtrec )  : boolean;
begin
//assumes sorted by dataname, time, event
 result := false;
 if (arec1.Dataname = arec2.Dataname ) and
    (arec1.Event    = arec2.event ) and
    (arec1.Tim      = arec2.Tim )
  then result := true;
end;


procedure Larr2SerialTime( multiplier : integer );
var i, k : integer; s : string; arec : TRdtRec;
begin

 k := 0;

 for i := 0 to high( filedynrdt )do
 with filedynrdt[ i ] do
 begin

    //Get( i, arec );

    inc( k );

    s := trim( event );

    with arec do
    begin

     if s[1] = '&' then dec( k );    

     Tim := k * multiplier;

     // Put( i, arec );

     if s[1] = ':' then dec( k );

    end;
 end;
end;


procedure GetLarrTimMinMax( larr : teventdynarr; var mintim, maxtim : integer );
var i : integer;
begin
mintim := 999999999;
maxtim := - mintim;
 for i := 0 to high( larr ) do
 with larr[ i ] do
 begin
   if tim > maxtim then maxtim := tim;
   if tim < mintim then mintim := tim;
  end; 
end;

function ObsTimeLimitKeep( nowlength : integer ) : boolean;
begin
 result := true;
 if not checkdurationLimit then exit;
 
 if lowercase( ObsTimeLimitation ) = 'shortestfileduration'
  then result := nowlength < shortest;

 if maxsampleduration > -1
  then result := nowlength < maxsampleduration;
end;      

procedure ReplaceLumpDelete( larr : teventdynarr );
var i, j : integer;  lastrec : trdtrec;
 ix, jx, indx : longint;
 substitute : string;
begin

  lastrec := larr[ 0 ];
  for i := 0 to high( larr ) do
  with larr[ i ] do
  begin

    // ExtractTokenss( Event, ',', '"', false, xxlist );

    string2list( Event, ',', xxlist, false ); // Berlin

    with vbinVVT do
    for j := 0 to xxlist.count-1 do
     if DoubleGetIndexes( B_treeroot, xxlist[j], ix, jx, indx, substitute ) then
     begin
       xxlist[ j ] := substitute;
     end
     else
     begin

     end;

    lastrec := larr[ i ];
  end;
end;

function HasDoubleOccs( larr : teventdynarr; var ndoubles : integer ) : boolean;
var i : integer; s : string;
begin
//assumes sorted by dataname, time, event
result := false;
try

  ndoubles := 0;

  if length( larr ) > 1 then
  for i := 0 to high( larr )-1 do
  with larr[ i ]  do
  if event <> '' then  
    if IsDoubleOcc( larr[ i ], larr[ i + 1 ] ) then inc( ndoubles );

except
  exit
end;
result := ndoubles > 0;
end;

function DeleteDoubleOccs( larr :  teventdynarr) : boolean;
var i : integer;
begin
result := false;
try
//assumes sorted by dataname, time, event
 if length( larr ) > 1 then
 begin

  for i := 0 to high( larr )-1 do
  with larr[ i ] do
  if event <> '' then
  begin

    if IsDoubleOcc( larr[i], larr[i+1] )
     then event := '';

  end;
 end;
except
 exit;
end;
result := true;
end;

{procedure ItemReplacement( olditems, newitems : Tstrings );
var i, j : integer; arec : trdtrec;
begin
 for i := 0 to vvtclassnames.count-1 do
 begin
   j := olditems.indexof( rdtfieldsarr[ i ] );
   if j > -1 then rdtfieldsarr[ i ] := newitems[ j ];
  end;
end;
 }
(*
  function GetETs_MP_MT( xthisdname : string ) : boolean;
  var i, j, k, nerroccs, last_T : integer; s, ev, thisdname : string;
  etlist : Tstringlist; dummy : integer; arec, lastrec : trdtrec;
  begin
  result := false;
  try
  //assumes that filelarr has been sorted by dataname, time, event

  thisdname := lowercase( xthisdname );

  while hasdoubleoccs( filedynrdt, nerroccs ) do
   if not DeleteDoubleOccs( filedynrdt ) then exit;

  if HasDoubleOccs( filedynrdt, nerroccs ) then
  begin
   showmessage('GetETs_MP_MT   Error1: double occs in filelarr=' + inttostr( nerroccs));
   exit;
  end;

    //filelarr.sort( Dname_Event_Time );
    SortEventdynarr( filedynrdt, Dname_Event_Time );

  try

    ETlist := Tstringlist.create;
    Etlist.clear;

    j := 0;
    finalize( xtimes );
    nprim := 0;
    nnodes := 0;
    nseries := 0;
    lastrec.Dataname := '';

    s := 'adfasdfasdfasdfasdfdfasd';
    for i := 0 to high( filedynrdt ) do
    with filedynrdt[ i ] do
    begin

      //Get( i, arec );
      Dataname := lowercase( Dataname );
      if (Dataname <> thisdname) then
      begin
        showmessage('Larr2Tsp ERROR: Dataname <> thisdname');
        exit;
      end;

      if ( event <> '' ) and ObsTimeLimitKeep( tim ) then
      begin

        ev := trim(event);

        if ( ev <> ':' ) and ( ev <> '&' ) then
        begin

         inc( j );
         //AssE( j, Tim );
         if not SetIntegerList( xtimes, j, tim ) then exit;

         if ( event = s ) and ( tim = last_T ) then dec( j );
         last_T := tim;

         if Event <> s then
         begin
          Etlist.add( ev );
          inc( nprim );
          mp[ nprim ] := j ;
          //debug
          // if not IsOkSeries( nprim-1 ) then
          //  showmessage('GetETs_MP_MT error in series #' + inttostr( nprim-1 ));
          //debug
         end

        end;

        s := event;
        lastrec := filedynrdt[ i ];
    end;
  end;

    mp[ nprim+1 ] := j+1;

    setnseries( nprim );

   for i := 1 to nprim do
     if not IsOkSeries( i ) then showmessage('GetETs_MP_MT error in series');

   //MP[ nprim+1 ] := j; //error corrected 13.10.02 msm

   if not CheckXtimes then
   begin
     showmessage('GetETs_MP_MT: negative occurrence time error found by CheckXtimes');
     exit;
    end;

   eventtypelist.assign( EtList );

  finally
   freeandnil( etlist );
  end;
  except
   exit
  end;
  result := true;
  end;

*)


(*
function CheckReplaceDelete( larr : teventdynarr ) : boolean;
var i, j, m, k : integer; firstlis, lastlis, wqlist : tstringlist; deleteevent : boolean;
s : string;
//deletes all events containing '!'
begin
 result := false;

// missing check regarding extended vvt values!!!!

if not HasExtendedValues then
begin
 result := true;
 exit;
end;

 if not assigned( larr ) then exit;
 if length( larr ) < 1 then exit;

try

 UseInitial;

 firstlis := Tstringlist.create;
 lastlis := Tstringlist.create;
 if not GetExtendedVvtFirstLast( firstlis, lastlis ) then
 begin
  result := true;
  exit;
 end;
 if firstlis.count < 1 then
 begin
  result := true;
  exit;
 end;

 wqlist := tstringlist.create;
 k := 0;
 with vmhs do
  for i := 1 to high( larr ) do
  with larr[ i ] do
  begin

     ExtractTokensS(event, ',', '"', true, wqlist );

     deleteevent := false;
     for j := 0 to wqlist.count-1 do
     begin
       m := firstlis.indexof( wqlist[ j ] );
       if m > -1 then
       begin
          s := lastlis[m];
          if s = '-' then wqlist[ j ] := ''
          else
          if s = '!' then deleteevent := true
          else
           if ( s <> '!' ) and ( s <> '-' ) then wqlist[ j ] := s
         end;
     end;

     List2Code( wqlist, s );
     Event := s;

     if not deleteevent then
     begin
      larr[ k ] := larr[ i ];
      inc( k );
     end;

   end;
   setlength( larr, k );
   freeandnil( firstlis );
   freeandnil( lastlis );
   freeandnil( wqlist  );

   result := true;

  finally

  { vvvtextras.substitutesonly := true;
   vvvtextras.OpenVVT;}
   UseInitial;

  end;

end;
*)

function CheckTreatPeriods( thisdname : string ) : boolean;
var hassamplemarkers : boolean; x : string; arec : TRdtRec;
begin
result := true;
try

 {if fmodifiedtime.fdsg.itemindex = 2 then
 begin
  arec := filedynrdt[ 0 ];
  if not GetLarrPeriods( filedynrdt, thisdname ) then
  begin
   showmessage('Error in periods (samples)');
   result := false;
   exit;
  end;
  exit;
 end ;}

 HasSampleMarkers := LarrRdtHasSampleMarkers( filedynrdt );
 if not HasSampleMarkers then
     if not GetDnamePeriods( filedynrdt, thisdname ) then
     begin
      FixDataNameOverlapping( filedynrdt );
      if not OkPeriodes then
      begin
       showmessage( 'Error in Dname periods');
       result := false;
       exit;
      end;
     end;

 If HasSampleMarkers then
    if not GetLarrPeriods( filedynrdt, thisdname ) then
    begin
     FixSampleOverlapping( filedynrdt );
     if not GetLarrPeriods( filedynrdt, thisdname )then
     begin
      showmessage( 'Error in periods');
      result := false;
      exit;
     end;
    end;
except
  exit
end;
result := Periods2Obspertable;
end;

procedure ShortenDnameduration( maxdur : integer );
var i : integer;
begin
 DnameData2Origin( filedynrdt );
 for i := 0 to high( filedynrdt ) do
 with filedynrdt[ i ] do
 begin
    if event = '&' then
    begin
     tim := maxdur;
    end
    else
    begin
     if tim > maxdur then event := '';
    end
  end;
end;

function PreProcessFileDynRdt( dname : string ) : boolean;
var i, j, nerroccs, offset, dxxx : integer;
arec, lastrec : TRdtRec;
begin
result := false;
try

   GetfiledynrdtMinMax( offset, dxxx );
   for I := 0 to High( filedynrdt ) do
      dec( filedynrdt[ i ].tim, offset );

 {if not VarSelFilterLarr
  then exit; //class selection filter  !!!!!!!!!!!!!!!!!!!!! }

 // if checkdurationLimit and (lowercase( ObsTimeLimitation ) = 'shortestfileduration' )
//   then ShortenDnameDuration( round( shortest ) );

 // if checkdurationLimit and IsStrNumerics( ObsTimeLimitation, '0123456789' )
 //  then ShortenDnameDuration( strtoint( ObsTimeLimitation ) );

 //if not CheckTreatPeriods( dname )
 //  then exit;

// get the event occurrences

 //if checkdurationLimit and ( lowercase( ObsTimeLimitation ) = 'shortestfileduration' ) then
// begin
 // if GetNPeriods > 1 then exit;
 //end;

// Replace, delete....

{ if not CheckReplaceDelete( filedynrdt  )  then
 begin
   showmessage('Error in CheckReplaceDelete');
   exit;
 end;}

 {SortEventdynarr( filedynrdt, Dname_Event_Time );
 while hasdoubleoccs( filedynrdt, nerroccs ) do
   if not DeleteDoubleOccs( filedynrdt ) then exit;

 if HasDoubleOccs( filedynrdt, nerroccs ) then
 begin
   showmessage('ToRawDataTable   Error1: double occs in filelarr=' + inttostr( nerroccs));
   exit;
 end; }

// if not GetETs_MP_MT( dname ) then exit;  //!!! processing here

 if checkdurationLimit and ( lowercase( ObsTimeLimitation ) = 'shortestfileduration') then
 begin
  SetPeriodEnd( 1, round( shortest-1 ));
 end;

 if checkdurationLimit and IsStrNumeric( ObsTimeLimitation, '0123456789' )  then
 begin
  SetPeriodEnd( 1, maxsampleduration );
 end;

 periodlabels.Assign( samplelabels );

except
 exit
end;
result := true;
end;

{
procedure RdtDiffDataNames2List( list : Tstrings );
begin
list.clear;

try

 dm.RDT.DisableControls;

with dm.RDT do
begin
 if not active then
 begin
  databasename := projectpath;
  tablename    := 'base';
  if exists
   then open
   else
   begin
     showmessage('Error: Base table not found');
     exit;
   end;
  end;

  first;
  while not eof do
  begin
   if list.IndexOf( fieldbyname('dataname').AsString ) = -1
    then list.add( fieldbyname('dataname').AsString );
   next;
  end;

 end;
finally
  dm.RDT.EnableControls;
end;
end;
}


function LarrDiffDataNames2List( alarr : teventdynarr ; list : Tstrings ) : boolean;
var i : integer;
begin
result := false;
try

  list.clear;

  if not assigned( alarr ) then exit;

  for i := 0 to high( alarr ) do
   with alarr[ i ] do
   begin
     if ( dataname <> '' ) and (list.IndexOf( dataname ) = -1)
      then list.add( dataname);
  end;

except
  exit
end;

result := true;
end;


(*
function Rdt2tsp( dname : string ) : boolean;
var dnam, dumm : string; t, n, i, dummy, j : integer;
begin
result := false;

 result := Larr2Tsp( dname );

end;
end;
*)


(*
function ReadRdtFromFile : boolean;
var i, j : integer; qlist : tstringlist; ev : string;
begin

result := Rdt2Larr( rdtlarr );

{
result := true;
if assigned( rdtlarr ) then freeandnil(rdtlarr );

if not fileexists( rdtfilename ) then  exit;

qlist := Tstringlist.Create;

if assigned( rdtlist ) then freeandnil( rdtlist );
rdtlist := Tstringlist.create;

//if not fileexists( rdtfilename ) then exit;
rdtlist.LoadFromFile( rdtfilename );

if rdtlist.count < 1 then exit;

if rdtlist.count < 1 then exit;

try

 rdtlarr := teventdynarr.Create( rdtlist.count, sizeof(arec));
 rdtlarr.Clear;
 except
  exit;
 end;

//fillchar( arec, sizeof( arec ), 0 );

arec.dataname := '';
arec.tim := -1;
arec.event := '';

j := -1;
with rdtlist do
 for i := 0 to count-1 do
 begin
  if i mod 100 = 0  then StatuslineProgress( 1, i, count );
  ExtractTokensS( rdtlist[i], ';', '"', false, qList );
  if qlist.Count = 3 then
  with arec do
  begin
   dataname := qlist[0];
   tim      := strtoint( qlist[1] );
   event    := ' ' + trim( qlist[2] );
   ev := event;
   if trim(ev) = ':' then event := '  :';
   if trim(ev) = '&' then event := '&';
   inc( j );
   rdtlarr.put( j, arec );
  end;
end;

//if j+1 < rdtlarr.count then rdtlarr.Count := J+1;

qlist.free;

//result := LarrEvents2Columns( rdtlarr );

result := true;
 }
end;
*)

function AfterRawDataAdditionOrChange( xdname : string ): boolean;
var
  I, ix, oldetcount, olditemcount : Integer; s : string; ww : tstringlist;
begin
result := false;
try

  with fshowprogress do
    begin
        label2.caption := 'Calculating raw data statistics..please wait..';
        screen.Cursor := crhourglass;
        application.ProcessMessages;
      end;

  try

//    if not CheckDoubleOccs( xdname ) then exit;

//    if not UpdateEtAndItemLists( xdname ) then exit;// Redundant ?? ??

{    if not UpdateCountstableFields( dm.itemrawdifftable, 'itemrawdifftable',  projectitems ) then exit;
    if not UpdateCountstableFields( dm.itemrawoccstable,  'itemrawoccstable',  projectitems ) then exit;

    if not UpdateCountstableFields( dm.itemdiffpatstable, 'itemdiffpatstable', projectitems ) then exit;
    if not UpdateCountstableFields( dm.itempatoccstable,  'itempatoccstable', projectitems ) then exit;}

    with dm.BaseTable do
    begin

       disablecontrols;

       indexname := '';
       indexdefs.Clear;
       indexfieldnames := 'dataname';

       if not locate( 'DATANAME', ( xdname ), [locaseinsensitive])
            then Appendrecord( [ xdname ] );

       edit;
       if not DefaultSearchParam2Table then exit;
  //
  //     if not FromRawDataTable2MpMt( xdname ) then exit; //creates eventtypelist, MP and MT=xtimes

       if not GetDnameElistAndEcounts( xdname ) then exit;

       if not RDTSampleETlistAndCounts( xdname ) then exit;

       if not UpEtCountsTable( xdname ) then exit; //NB: uses info from GetDnameElistAndEcounts

       if not BaseRawUpDateCounts( xdname ) then exit; //NB: uses info from GetDnameElistAndEcounts

//       if not RawDnameCalcStoreStats( xdname, true ) then exit;

     enablecontrols;

   end;                                ;

   with fshowprogress do
    begin
        label2.caption := 'Updating tables .. please wait..';
        screen.Cursor := crhourglass;
        application.ProcessMessages;
      end;

  if not OLDUpdateEventTypeTable then exit;

 finally

  // fshowprogress.hide;

  // screen.Cursor := crdefault;

 end;
except
 exit
end;
result := true;
end;

{function DataName2RawDataTable( dname: string ): boolean;
var
  I: Integer;
begin // all routines here work with filedynrdt as input
result := false;
try


except
 exit
end;
result := true;
end;

function GetAndCompileOnebyOne( alphabetical : boolean ) : boolean;
var i : integer;  dnlist : tstringlist;
begin
result := false;
try
 try

  dnlist := Tstringlist.create;
  dnlist.Sorted := alphabetical;
  if not LarrDiffDataNames2List( dynrdt, dnlist ) then exit;

  for i := 0 to dnlist.count-1 do
  if dnlist[i] <> '' then
  begin

    //useinitial; //??

    if not CopyLarrDnameToLarr( dnlist[i], dynrdt, filedynrdt ) then exit;

//    if not DataName2RawDataTable( dnlist[i] ) then exit;

  end;

finally
  freeandnil( dnlist );
end;
except
 exit
end;
result := true;
end;
*}


function RdtDataManip : boolean;
var joinalldatanames : string;
begin
result := false;
try

  ClearBase;
  setcurrentdir( projectpath );
//  if fileexists( 'base.net' ) then deletefile( 'base.net' );

  samplelabels.Sorted := true;
  if not GetdynarrDataNames( dynrdt, samplelabels ) then exit;  //????

  if fmodifiedtime.fdsg.itemindex = 2 then // create multi-sample file
  begin
   if not FixSampleOverlapping( dynrdt )            then exit;
   if not SetDataNamesTo( dynrdt, projectname ) then exit;
  end;

  {if fmodifiedtime.fdsg.itemindex = 4 then  // create a single period tsp file
  begin
   if not FixSampleOverlapping( dynrdt )        then exit;
   if not SetDatanamesTo( dynrdt, projectname ) then exit;
   if not SetMergePeriodLimits( dynrdt )        then exit;
  end;  }

  {if fmodifiedtime.fdsg.itemindex = 3 then
  begin
   if not FixSampleOverlapping( dynrdt ) then exit;
   if not SetDataNamesToIndepvarValue( dynrdt, indepvarname ) then exit;
  end;}

  checkdurationLimit := false;

  if ObsTimeLimitation = 'shortestfileduration' then
  begin
    GetColStats( dm.basetable, 'ObsTime', sum, zqwmean, std, shortest, maxi );
    checkdurationLimit := true;
  end;

  maxsampleduration := -1;
  if IsStrNumeric( ObsTimeLimitation, '0123456789' ) then
  begin
    maxsampleduration  := strtoint( ObsTimeLimitation );
    checkdurationLimit := true;
  end;

except
 exit
end;
result := true;
end;

(*
procedure Code2Rdt( code : string );
var s, x : string; indx, icol, irowdummy, rdvvvtoffset : integer;
begin
with dm do
begin
  if rdt.state <> dsedit then rdt.edit;
  rdvvvtoffset := rdt.fieldcount - dm.VVT.fieldcount;
  x := trim(code) + ',';
  if x = ',' then exit;
  while pos( ',', x ) > 0 do
  begin
   s := copy( x, 1, pos( ',', x )-1 );
  // s := fdbtools.ff(s);
  if not vbinVVT.GetIndexes( B_treeroot, s, icol, irowdummy, indx ) then
  begin
   if MessageDlg('Error in data: Value ' + s + ' not found in category table.  Stop now?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then exit;
  end
  else
  if (indx > -1 ) then rdt.fields[ rdvvvtoffset+icol ].asstring := s;
   delete( x, 1, pos( ',', x ) );
  end;
 end;
end;

function RdtEvent2Columns : boolean;
begin
result := false;
  with dm.rdt do
  begin
    if not active then
    begin
     databasename := projectpath;
     tablename := 'rdt';
     open;
    end;
    disablecontrols;
    first;
    while not eof do
    begin
     Code2Rdt( trim( fieldbyname( 'event').asstring ) );
     next;
    end;
    enablecontrols;
  end;
result := true;
end;


//-----------------------------Larr:

function LarrEvent2Cols( var r : TRdtRec ) : boolean;
var s, x : string; indx, icol, irowdummy, rdvvvtoffset : integer;
begin
 Event2Rdtfieldsarr( r.Event, r.fields );

  fillchar( r.fields, sizeof( r.fields ), 0 );
  x := trim(r.Event) + ',';
  if x = ',' then exit;
  while pos( ',', x ) > 0 do
  begin
   s := copy( x, 1, pos( ',', x )-1 );
   if pos( s[1], ':&*' ) > 0 then exit;
  // s := fdbtools.ff(s);
  if not vvvtextras.vbinVVT.GetIndexes( vvvtextras.B_treeroot, s, icol, irowdummy, indx ) then
  begin
    showmessage('Error in data: value not found in category table:' + s );
    exit
  end
  else
  if (indx > -1 ) then r.fields[ icol ] := s;
   delete( x, 1, pos( ',', x ) )
  end;

end;
*)

function Event2Rdtfieldsarr( eventstr : string ) : boolean;
var s, x, substitute : string; i, indx, icol, irowdummy, rdvvvtoffset : integer;
begin
result := false;
try

  finalize( rdtfieldsarr );
  setlength( rdtfieldsarr, vvtclassnames.Count );

  x := trim(eventstr);
  if x = '' then exit;
  if x[1] = ',' then exit;

  x := x + ',';
  while pos( ',', x ) > 0 do
  begin

      s := copy( x, 1, pos( ',', x )-1 );
      s := trim( s );

      if ( s = '' ) or ( pos( s[1], ':&*' ) > 0 ) then
      begin
       result := true;
       exit;
      end;

      // s := fdbtools.ff(s);
      if not vbinVVT.DoubleGetIndexes( B_treeroot, s, icol, irowdummy, indx, substitute ) then
      begin
       result := false;
       if MessageDlg('Error in data: Value ' + s + ' not found in category table.  Stop now?',
         mtConfirmation, [mbYes, mbNo], 0) = mrYes
        then
        begin
         stopcompiling := true;
         exit;
        end;
      end
      else
      if (indx > -1 ) then
      begin
       rdtfieldsarr[ icol ] := s;
      {if substitute <> ''
       then rdtfieldsarr[ icol ] := substitute;}
      end;

      delete( x, 1, pos( ',', x ) );

  end;

except
  exit;
end;
result := true;
end;

(*
function LarrEvents2Columns( larr : teventdynarr ) : boolean;
var i : integer;
begin
result := false;
if not assigned( dm.vvt ) then
begin
 showmessage('Error in LarrEvents2Columns: vvt not assigned');
 exit;
end;
if not assigned( larr ) then exit;

with larr do
for i := 0 to count-1 do
begin
  if i mod 100 = 0 then statuslinetext( 1, ProCentProgressBar( i, count-1 ));
  get( i , arec );
 // LarrEvent2Cols( arec );
  Event2Rdtfieldsarr( arec.Event, arec.fields );
  put( i, arec );
 end;

result := true;
end;
//----------------------------------------

procedure DeleteRDT;
begin
with dm.RDT do
begin
  close;
  databasename := projectpath;
  tablename    := 'rdt';
  if exists then
  begin
   if active then close;
   deletetable;
  end;
end;
end;

function DeleteRDTDataName( datanamevalue : string ) : integer;
var nn, nnx : integer;  f : string;  s : string;
begin
nn := 0;
s := lowercase( datanamevalue );
with dm.rdt do
begin
  if not active then exit;
 // f := 'DataName = ' + '''' + lowercase( datanamevalue ) + '''';
 // filter := f;
  filtered := false;
 // filtered := true;
  disablecontrols;
  first;
  nnx := 0;
  while not eof do
  begin
   if fieldbyname('DATANAME').asstring = s then inc( nn );
   next;
  end; 

  first;
  nn := 0;
  repeat
    if fieldbyname('DATANAME').asstring = s then
    begin
      delete;
      inc( nn );
     end
     else next; 
  until eof;
  if not nn = nnx then showmessage('Error removing data set');
  if state in [ dsedit, dsinsert ] then post;
  close;
  filtered := true;
  open;
  enablecontrols;
 end;
 result := nn;
end;
*)

function checkDnameEventTimeLarr( RdtLarr : teventdynarr ) : boolean;
var i, j, del, dropped : integer;
r1, r2 : TRdtRec;
begin
result := false;
try
i := 0;
j := 0;
del := 99;
dropped := 0;

if length( RdtLarr ) < 1 then exit;

while (length( rdtlarr ) > 0) and ( del > 0 ) do
begin
   del := 0;
   j := 0;
   for i := 1 to high( rdtlarr ) do
   begin
    //get( i-1, r1 );
    r1 := rdtlarr[ i-1 ];
    //get( i, r2 );
    r2 := rdtlarr[ i ];

    if (SortDname_T_Event( r1, r2 ) = 0) or (r1.Tim = -1) then
    begin
     inc( dropped );
     {with r2 do
      combobox1.Items.Add( dataname + '  ' + inttostr(tim) + '  ' + event ); }
     inc(del)
    end
    else
    begin

       inc( j );
       rdtlarr[ j ] := r2;
       //put( j, r2 );

     end;
   end;

   if j <= 0 then showmessage('j <= 0');
   setlength( rdtlarr, j+1 );
 end;
showmessage( 'dropped=' + inttostr( dropped ) );
except
 exit
end;
result := true;
end;

function IdentRecs( a, b : trdtrec ): Boolean;
begin
  with a do
  begin
   result := ( dataname = b.Dataname ) and
             ( tim      = b.Tim )      and
             ( event    = b.Event );
  end;
end;

function RdtLarrSyntaxCheck(  arr : teventdynarr ): boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to high( arr ) do
  with arr[ i ] do
  begin
    if Dataname = '' then exit;
    if Event    = '' then exit;
  end;

except
 exit
end;
result := true;
end;

(*
function FileArr2Rdt( clearrdt : boolean ) : boolean;
var i, j : integer; xlast : trdtrec; zlist : tstringlist;
begin
result := false;
try

  if not assigned( filedynrdt ) then
  begin
   showmessage('xRdtLarr2Rdt error: filearr is not assigned.');
   exit;
  end;

  if length( filedynrdt ) < 1 then
  begin
   showmessage('xRdtLarr warning: Larr is empty.');
   exit;
  end;

  if not RdtLarrSyntaxCheck( filedynrdt )
   then exit;

  SortEventdynarr( filedynrdt, SortDname_T_Event );

  if not RdtLarrSyntaxCheck( filedynrdt )
   then exit;

  try
    zlist := tstringlist.Create;
    GetdynarrDataNames( filedynrdt, zlist );
    for i := 0 to zlist.Count-1 do
     if not deletefilteredrecords( dm.RDT, 'dataname', lowercase( zlist[ i ] )) then exit;
  finally
    freeandnil( zlist );
  end;

   with dm.RDT do
   try
     close;
     databasename := projectpath;
     tablename    := 'rdt';

     if not exists then CreateRDT;

     open;
     disablecontrols;

     if clearrdt
      then emptytable;

     xlast.Dataname := '�s�s�s';
     edit;

      for i := 0 to high( filedynrdt ) do
      with filedynrdt[ i ] do
      begin

        if Event <> '' then
        if not identrecs( filedynrdt[ i ], xlast ) then
        begin

          xlast.dataname := Dataname;
          xlast.tim      := Tim;
          xlast.event    := Event;

          appendrecord( [ lowercase( dataname ), tim, event ] );

          {append;
          fieldbyname('dataname').AsString  := lowercase( dataname );
          fieldbyname('time').asinteger     := tim;
          fieldbyname('event').AsString     := event;}

          if not Event2Rdtfieldsarr( Event ) then exit;

          if not (( event = '  :' ) or ( event[1] = '&' )) then
          begin
             edit;
             for j := 0 to fieldcount-4 do
               fields[ 3 + j ].asstring := rdtfieldsarr[ j ];
          end;

        end;
   end;
 finally
     enablecontrols;
 end;
except
  exit
end;
result := true;
end;


function RdtLarr2rdt : boolean;
var i, j : integer;
begin
result := false;

if not assigned( rdtlarr ) then
begin
 showmessage('Larr2Rdt error: larr is not assigned.');
 exit;
end;

if length( rdtlarr ) < 1 then
begin
 showmessage('Larr2Rdt warning: Larr is empty.');
 exit;
end;

SortEventdynarr( RDTLARR, SortDname_T_Event );

with dm.rdt do
if not active then
begin
 CreateRDT;
end;

with dm.RDT do
begin
   close;
   open;
   emptytable;
   edit;

   with rdtlarr do
    for i := 0 to count-1 do
    begin

     if (rdtlarr.count > 10 ) and ( i mod (rdtlarr.count div 10) = 0 ) then

     get( i, arec );

      append;
      fields[0].AsString := lowercase(arec.dataname);
      fields[1].asinteger := arec.tim;
      fields[2].AsString  := arec.event;

     // appendrecord( [lowercase(arec.dataname),  arec.tim, arec.event ]);

     //  LarrEvent2Cols( arec );

      if not Event2Rdtfieldsarr( arec.Event ) then exit;

      if stopcompiling then exit;

      if ( arec.event <> '' ) and ( not (( arec.event = '  :' ) or ( arec.event[1] = '&' ))) then
         for j := 0 to {arec.nfields-1} fieldcount-4 do
           fields[3+j].asstring := rdtfieldsarr[j];
      end;
   end;

  with dm.RDT do
  begin
    if state in [dsedit, dsinsert]
     then post;
   EnableControls;
  end;

result := true;
end;
*)

(*
function EventStr2FilteredEventStr( eventstr : TEventString; var filteredevent : TEventString ) : boolean;
var s : TEventString;
begin

result := false;

if stopcompiling then exit;

s := eventstr;

if length(s) < 1 then exit;

if pos( s[1], ':&*' ) > 0 then exit;

filteredevent := '';

if Event2Rdtfieldsarr( s ) then
 if assigned(fchecklist) and LarrFields2Event( fchecklist.CheckListBox1, s ) then
 begin

   filteredevent := s;
   result        := true;

  end;

end;
*)

function RDTLarr2Grid( Larr : teventdynarr; sg : Tstringgrid ) : boolean;
var i, j : integer;
begin
result := false;
try

  ClearStringGrid( sg );

  with sg do
  begin
   rowcount := 2;
   colcount := 2;
  end;

 if not assigned( larr ) then exit;
 if length( larr ) < 1 then exit;

  sg.Align := alclient;
  with sg do
  begin
   rowcount := length( larr )+1;
   colcount := 4 + vvtclassnames.count;

   with sg do
   begin
    ColWidths[0] := 48;
    ColWidths[1] := 128;
    ColWidths[2] := 64;
    ColWidths[3] := 256;
    for j := 0 to vvtclassnames.count-1 do colwidths[4+j] := 64;
   end;

   cells[ 0, 0 ] := '';
   cells[ 1, 0 ] := 'Dataname';
   cells[ 2, 0 ] := 'Time';
   cells[ 3, 0 ] := 'Event';

   for j := 0 to vvtclassnames.count-1 do
    cells[ 4+j, 0 ] := vvtclassnames[j];

   for i := 0 to high( larr ) do
   with larr[ i ] do
   begin
     cells[ 0, i+1 ] := inttostr(i+1);
     cells[ 1, i+1 ] := Dataname;
     cells[ 2, i+1 ] := inttostr(tim);
     cells[ 3, i+1 ] := Event;
     if not Event2Rdtfieldsarr( event ) then exit;
     for j := 0 to vvtclassnames.count-1 do
       cells[ 4+j, i+1 ] := rdtfieldsarr[ j ];
   end;
  end;

except
 exit
end;
result := true;
end;


initialization

wlist := Tstringlist.create;
xxlist := Tstringlist.create;

samplelabels := tstringlist.Create;

//RegisterClass(teventdynarr);

finalization   

wlist.free;
xxlist.free;
samplelabels.Free;

finalize( dynrdt );
finalize( workrdtlarr );
finalize( wlarr );
if assigned( filedynrdt ) then finalize( filedynrdt );

end.
