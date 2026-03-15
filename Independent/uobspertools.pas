unit uobspertools;

interface

uses uvariables, utypes, types;

procedure InitPeriods;

function Intarr2Periods( w : tintegerdynarray ): boolean;

function SerInPeriodes( idser : longint ) : integer;

Function CheckDoubleWithinPeriods( dseries : Tdyndouble_Series ) : boolean;
function NodeInPeriods( idnode : longint ) : integer;

function WritePeriodes( var tx : text ) : boolean;

function CreateProjectObsPerTable : boolean;
//function PeriodesToTable( dn : string ) : boolean;
function Periods2Obspertable: boolean;
function PeriodesFromTable( filterstr : string ) : boolean;

function Periods2DynIntervals( var intervals : TdynIntPairs): boolean;

function Periods2Dyndoubleseries( var intervals : Tdyndouble_Series ): boolean;
function InDyndoubleseriesInterval( var intervals : Tdyndouble_Series; v : integer ): integer;

function GetEventTypes : integer;

function NinPeriodList( id : integer; xarr : tdynintpair ) : integer;

//function Devide_times_by( Devider : integer ): boolean;

Function OkPeriodes : boolean;

function GetNSelectedSamples: integer;
function GetSampleSelectionDuration: integer;

function CountSetN_datapoints : longint;

function  fSetObsTime : longint;
Procedure SetObsTime;

function InterOfSerId( serid : integer; var data : TIntegerDynArray ) : boolean;

Function PeriodInterDynOfSER( series : TIntegerDynArray; var data : TdoubleDynArray ) : boolean;
Function SerDensity( ser : tintegerdynarray; denstype : integer ) : extended;

function getPeriodStart( numper : longint ) : longint;

function getPeriodEnd( numper : longint ) : longint;

function GetObsEnd   : longint;

function GetObsStart : longint;

Procedure SetPeriodStart( numper, starttime : longint );
Procedure SetPeriodEnd( numper, endtime : longint );

procedure SetPeriodStartOrEnd( numper, be, t : longint );

function getPeriodStartOrEnd( numper, be : longint ) : longint;

function GetNPeriods : longint;

function fGetObsTime : longint;

function fGetSampleDuration( k : integer ) : longint;

Function InPerNum( a : Longint ) : Longint;

var

     intervalarr : TdoubleDynArray;

     periodelist     : tperilist;

implementation
uses uio24, u7fastarrays, DB, udatamodule, urawdata, utruth, umpmtfunctions, ubpfunctions, tdbdataset, utabletools, sysutils, dialogs, math, uvarioustools, udynlists, classes, FireDAC.Comp.Client;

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

function DeleteObsPerRecords(const DataName: string): Boolean;
var
  wasActive: Boolean;
begin
  Result := False;
  with dm.obspertable do
  begin
    Connection := dm.FDConnection1;
    if TableName = '' then
      TableName := 'projectobspertable';
    if not ConnectionTableExists(Connection, TableName) then
      Exit(True);
    wasActive := Active;
    if not wasActive then
      Open;
    DisableControls;
    try
      Filtered := False;
      Filter := 'dataname=' + QuotedStr(DataName);
      Filtered := True;
      while not EOF do
        Delete;
      Filtered := False;
      Result := True;
    finally
      if not wasActive then
        Close;
      EnableControls;
    end;
  end;
end;

Function CheckDoubleWithinPeriods( dseries : Tdyndouble_Series ) : boolean;
var i : longint;
begin
result := false;
try

  for i := 0 to high( dseries[ 0 ] ) do
   if ( inpernum( Dseries[ 0, i ] ) = -1 ) or
      ( inpernum( Dseries[ 1, i ] ) = -1 ) or
      ( inpernum( Dseries[ 0, i ] ) <> inpernum( Dseries[ 1, i ] )) then
   begin
     showmessage('CheckDoubleWithinPeriods: ERROR');
     exit;
   end;

except
 showmessage('CheckDoubleWithinPeriods: Exception');
 exit;
end;
result := true;
end;

Procedure SetObsTime;
begin
  obstime := fSetObsTime;
end;

function   WritePeriodes( var tx : text ) : boolean;
var i: integer;
begin
result := false;

   if not OkPeriodes then begin
    showmessage(' Error in observation periods table ');
    exit;
   end;

  writeln( tx, n_periodes );

  {if assigned( samplelabels ) and ( periodlabels.count = 0 ) then
  periodlabels.Assign( samplelabels ); }

  for i := 1 to n_periodes do
  begin
   if periodlabels.Count < i
    then writeln( tx, PeriodeTAB[ i, 1 ], '  ', PeriodeTab[ i, 2 ] )
    else writeln( tx, PeriodeTAB[ i, 1 ], '  ', PeriodeTab[ i, 2 ], '  ', periodlabels[ i-1 ] );
  end;

result := true;
end;

function CreateProjectObsPerTable: boolean;
var i, j :integer;
begin
result := false;
try

  with dm.obspertable do
  begin
    close;
    tablename    := 'projectobspertable';
    Connection := dm.FDConnection1;
    if ConnectionTableExists(Connection, tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);

    FieldDefs.Clear;
    IndexDefs.Clear;
    FieldDefs.Add( 'dataname', ftString, 128, true );
    FieldDefs.Add( 'starts',   ftInteger, 0, true );
    FieldDefs.Add( 'stops',    ftInteger, 0, true );
    FieldDefs.Add( 'dur',    ftInteger, 0, true );
    FieldDefs.Add( 'label',    ftString, 255, false );

    IndexDefs.Add( 'obsperindex', 'dataname;starts', [ ixcaseinsensitive, ixprimary ] );

    CreateTable;
    open;

  end;

except
 exit
end;
result := true;
end;

(*function PeriodesToTable( dn : string ) : boolean;
var i, dur: integer;
begin
result := false;

  if not OkPeriodes then begin
   showmessage(' Error in observation periods table ');
   exit;
  end;

  if not DeleteFilteredRecords( dm.obspertable, 'dataname', dn ) then exit;

  with dm.obspertable do
  begin
    {close;
    databasename := syspath;
    tablename    := 'projectobspertable';
    if not exists  then exit;
    open;}

    for i := 1 to n_periodes do
    begin
      dur := PeriodeTAB[ i, 2 ] - PeriodeTab[ i, 1 ] + 1;
      if periodlabels.Count < i
       then appendrecord( [ dn, PeriodeTAB[ i, 1 ], PeriodeTab[ i, 2 ], dur ] )
       else appendrecord( [ dn, PeriodeTAB[ i, 1 ], PeriodeTab[ i, 2 ], dur, periodlabels[ i-1 ] ] );
    end;

   end;

result := true;
end;
*)

function PeriodesFromTable( filterstr : string ) : boolean;
var i, dur: integer; s : string;
begin
result := false;
try

  n_periodes := 0;

  with dm.obspertable do
  begin
    if Connection = nil then
      Connection := dm.FDConnection1;
    if not ConnectionTableExists(Connection, TableName) then exit;

    filtered := false;
    filter := filterstr;
    filtered := true;

    first;

    i := 0;
    periodlabels.Clear;

    while not eof do
    begin

       AddNewPeriod( fieldbyname('starts').asInteger, fieldbyname('stops').asInteger );

       if fieldbyname('label').asstring <> '' then
        periodlabels.Add( fieldbyname('label').asstring );

      next;
    end;
    filtered := false;
   end;

except
 exit
end;
result := true;
end;

function Periods2DynIntervals( var intervals : TdynIntPairs ): boolean;
var i, j : integer;
begin
result := false;
try

   finalize( intervals );
   setlength( intervals, N_Periodes );

   for i := 1 to N_Periodes do
    for j := 1 to 2 do
     intervals[ i-1, j ] := periodetab[ i, j ];

  except
   exit;
 end;
result := true;
end;

function Periods2Dyndoubleseries( var intervals : Tdyndouble_Series ): boolean;
var i, j : integer;
begin
result := false;
try

   finalize( intervals );

   if n_periodes > 0 then
   for i := 1 to N_Periodes do
    for j := 1 to 2 do
     Addint( intervals[ j-1 ], periodetab[ i, j ] );

  except
   exit;
 end;
result := true;
end;

function InDyndoubleseriesInterval( var intervals : Tdyndouble_Series; v : integer ): integer;
var i, j : integer;
begin
result := -1;
try

   for i := 0 to high( intervals[ 0 ] ) do
     if inrange( v, intervals[ 0, i ], intervals[ 1, i ] ) then
     begin
      result := i;
      exit;
     end;

   exit;
 except
  exit;
 end;
end;

function Devide_Periods_by( Devider : integer ) : boolean;
var i, j : integer;
begin
 result := false;

 if Devider = 0 then exit;
 if n_periodes <= 0 then exit;

 for i := 0 to n_periodes do
  for j := 1 to MaxPerCol do
   periodetab[ i, j ] := round( periodetab[ i, j ] div Devider );

 result := true;
end;

(*
  function Devide_times_by( Devider : integer ): boolean;
  begin
   result := false;
   if Devide_mt_by( Devider ) then
   result := Devide_periods_by( Devider );
  end;
*)

function GetEventTypes : integer;
var i : integer;
begin

  result := 0;

  if assigned( sampleinstanceselarr ) then
   for i := 1 to nprim do
    if NinPeriodList( i, sampleinstanceselarr ) <= 0 then unselect( i );

  for i := 1 to nprim do
   if IsSelected( i) then
   begin
    if nofnode( i ) > 0 then inc( result );
   end;

end;

function NinPeriodList( id : integer; xarr : tdynintpair ) : integer;
var i, j : integer;
begin

result := -1;

 if not assigned( xarr ) then exit;

 result := 0;

 with bp[ id ]^ do

  for i := 0 to high( xarr ) do
   for j := 1 to n do
    if inrange( inpernum( sert( b_ser, j )), xarr[ i, 0 ] , xarr[ i, 1 ] )
     then inc( result );

end;

function CountSetN_datapoints : longint;
var i : longint;
begin
result := 0;
try
 for i := 1 to nprim do
   if not assigned( sampleinstanceselarr )
   then inc( result, nofnode( i ) )
   else inc( result, NinPeriodList( i, sampleinstanceselarr ));
except
  exit
end;
end;

function GetNSelectedSamples: integer;
var i, n : integer;
begin
 result := 0;
 n := 0;
 for i := 0 to high( sampleinstanceselarr ) do
   n := n + sampleinstanceselarr[ i, 1 ] - sampleinstanceselarr[ i, 0 ] ;
end;

Function PeriodRangeDuration( i1, i2 : longint ) : longint ;
var i : integer;
begin

  result := 0;

  for i := i1 to i2 do
    if inrange( i, 1, n_periodes ) then
    begin
      result :=  result + ( PeriodeTab[ i, 2 ] - PeriodeTab[ i, 1 ] ) + 1 ;
    end;

end;

function GetSampleSelectionDuration: integer;
var i: integer;
begin
 result := 0;
  for i := 0 to high( sampleinstanceselarr ) do
   result := result + periodrangeduration( sampleinstanceselarr[ i, 0 ], sampleinstanceselarr[ i, 1 ] );
end;

function InterOfSerId( serid : integer; var data : TIntegerDynArray ) : boolean;
var i, n : integer; dynser : TIntegerDynArray; xdata : TdoubleDynArray;
begin
result := false;

n := n_of_ser( serid );

try

 // setlength( dynser, n );

  finalize( dynser );
  for i := 0 to n-1 do
   addint( dynser, sert( serid, i+1 ));

  finalize( data );
  if not PeriodInterDynOfSER( dynser, xdata ) then exit;

  for i := 0 to high( xdata ) do
    addint( data, round( xdata[ i ] ));

finally
 finalize( dynser );
end;
result := true;
end;


Function PeriodInterDynOfSER( series : TIntegerDynArray; var data : TdoubleDynArray ) : boolean;
var i, n : Longint;
begin
result := false;
try
  n := 0;
  if length( series ) < 2 then exit;
  for i := 0 to high( series )-1 do
   if inpernum(  series[ i+1 ] ) = inpernum( series[ i ] ) then inc( n );
  if n < 1 then exit;

  finalize( data );
  setlength( data, length( series )-1 );
  n := 0;
  for i := 0 to high( series )-1 do
   if inpernum( series[ i+1 ] ) = inpernum( series[ i ] )  then
   begin
    data[ n ] := series[ i+1 ] - series[ i ] ;
    inc( n ) ;
   end;
except
 exit
end;
result := true;
end;


Function SerDensity( ser : tintegerdynarray; denstype : integer ) : extended;
var  {w : tdoubledynarray;} val : double;
begin
result := 888;

try

 if not inrange( denstype, 1, 3 ) then
  showmessage('Density type out of range');

  if inrange( denstype, 1, 2 ) then
    PeriodInterDynOfSER( ser, intervalarr );  //ceate the interval tran

 case denstype of

    1 : if ( length( intervalarr ) >= 1 ) then
        begin

          showmessage('This option has be disactivated');
          exit;

         //   val := ststat.median( intervalarr );

         end;

     2 : if ( length( intervalarr ) >= 1 ) then
         begin

            val := mean( intervalarr );

            if val > 0 then result := 1 / val;

         end;

     3 : result := length( ser ) / fGetObsTime; // 1 / T  default

 end;
finally
  finalize( intervalarr );
end;
end;

procedure InitPeriods;
begin
 n_periodes := 0;
 //fillchar( periodetab, sizeof( periodetab ), 0 );
 finalize( periodsdynarR );
end;

Function  OkPeriodes : boolean;
var i, j  : integer; ok : boolean;
begin

  result := false;

  if n_periodes < 1 then exit;  //17.09.04

  OK := true;
  for i := 1 to n_periodes do
    if ( periodetab[ i, 1 ] >= periodetab[ i, 2 ] ) then OK := false;

  for i := 1 to n_periodes-1 do
   for j := 1 to 2 do
     if ( periodetab[ i, j ] >= periodetab[ i+1, j ] ) then OK := false;

  result := ok;

end;

function  fSetObsTime : longint;
var i, time : integer;
begin
  time := 0;
  for i := 1 to n_periodes do time := time + (  periodetab[i,2] - periodetab[i,1] + 1 );
  result := time;
end;


function getPeriodStart( numper : longint ) : longint;
begin
  result := periodetab[ numper, 1 ];
end;

function getPeriodEnd( numper : longint ) : longint;
begin
  result := periodetab[ numper, 2 ];
end;

function GetObsEnd   : longint;
begin
  result := GetPeriodEnd( N_periodes );
end;


function GetObsStart : longint;
begin
  result := GetPeriodStart( 1 );
end;


Procedure SetPeriodStart( numper, starttime : longint );
begin
 periodetab[ numper, 1 ] := starttime;
end;

Procedure SetPeriodEnd( numper, endtime : longint );
begin
 periodetab[ numper, 2 ] := endtime;
end;

procedure SetPeriodStartOrEnd( numper, be, t : longint );
begin
if ( be >= 1 ) and ( be <= 2 )
 then periodetab[ numper, be ] := t
 else writeln('SetPerodStartOrEnd error');
end;

function getPeriodStartOrEnd( numper, be : longint ) : longint;
begin
if ( be >= 1 ) and ( be <= 2 )
 then GetperiodStartOrEnd := periodetab[ numper, be ]
 else
 begin
  GetperiodStartOrEnd := -999;
  writeln('GetPerodStartOrEnd error')
 end;
end;



function Periods2Obspertable : boolean;
var i, dur : integer; s : string;
begin
result := false;
try

 s := dm.basetable.fieldbyname('dataname').asstring;
 if not DeleteObsPerRecords(s) then exit;

 if n_periodes > 0 then
 with dm.obspertable do
 begin
   for i := 1 to n_periodes do
   begin
      dur := PeriodeTAB[ i, 2 ] - PeriodeTab[ i, 1 ] + 1;
      if periodlabels.Count < i
       then appendrecord( [ s, PeriodeTAB[ i, 1 ], PeriodeTab[ i, 2 ], dur ] )
       else appendrecord( [ s, PeriodeTAB[ i, 1 ], PeriodeTab[ i, 2 ], dur, periodlabels[ i-1 ] ] );
   end;
   if state in [dsedit] then
   begin
     post;
     edit;
   end;
 end;
except
exit;
end;
result := true;
end;

function GetNPeriods : longint;
begin
  result := N_periodes;
end;

function fGetObsTime : longint;
var i : integer; time : longint;
begin
 result := 0;

  time := 0;
  for i := 1 to n_periodes do
    time := time + ( periodetab[ i, 2 ] - periodetab[ i, 1 ] + 1 );

 result := time;
end;


function  fGetSampleDuration( k : integer ) : longint;
var i : integer; time : longint;
begin

  result := ( periodetab[ k, 2 ] - periodetab[ k, 1 ] + 1 );

end;

function Intarr2Periods( w : tintegerdynarray ): boolean;
var i, j, n :integer;
begin
result := false;
try

  initperiods;
  j := 0;
  n := length( w ) div 2;
  for i := 1 to n do
  begin
   addnewperiod( w[ j ], w[ j + n ] );
   inc( j );
  end;

except
 exit
end;
result := true;
end;

Function InPerNum( a : Longint ) : Longint;
var i : Longint;
begin
result := -1;
for i := 1 to n_periodes do
 if ( a >= periodetab[ i, 1 ] ) and ( a <= periodetab[ i, 2 ] ) then
 begin
   result := i;
   exit
 end;
end;


  function SerInPeriodes( idser : longint ) : integer;
  var i, num : longint;
  begin
  result := 0;
  try

    for i := 1 to GETnperiods do periodelist[ i ] := 0;

    for i := 0 to high( mpsample[ idser ] ) do
    begin
     num := inpernum( mpsample[ idser, i ] );
     if inrange( num, 1, GETnperiods ) then inc( periodelist[num] );
    end;

    num := 0;
    for i := 1 to GETnperiods do
     if periodelist[i] > 0 then inc( num );

  except
   exit;
  end;
  result := num;
  end;


function NodeInPeriods( idnode : longint ) : integer;
begin
  result := SerInPeriodes( bp[ idnode ]^.b_ser );
end;

end.
