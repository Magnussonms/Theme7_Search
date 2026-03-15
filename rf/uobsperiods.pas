UNIT  uobsperiods;
// independent

INTERFACE

uses types, dialogs, ustats, {umhs,} umathlog, utypes, SysUtils,
 Classes, umpmt;

 type

TObsPeriods  = Class( Tmpmt )

  constructor create;
  destructor  destroy; override;

  function Periods2StringList( list : tstringlist ): boolean;

//  function  fGetObsTime : longint;

//  Function InPerNum( a : Longint ) : Longint;

// 28.01.01  function  GetMaxCount : longint;

// 28.01.01  function GetTimePoint( i : longint ) : double;

  function GetNpoints : longint;

//  Procedure InterOfSER( serid : Longint; var data : Tprealarray; var n : Longint );

//  Procedure InterOfSER2( serid : Longint; var data : TpPatTab; var n : Longint );

  Procedure InterOfSERnew( series, periods : Tppattab; ns : longint; var data : TpPatTab; var n : Longint );

//  function Data2Origin : boolean; // 15.02.06

  PROCEDURE PeriodesOut( var tx : text );

  Function PeriodDuration( i : longint ) : longint ;

  function  RandomAndInAperiod : longint;

//  function  AdoublelPointsInPeriods( lastserid : longint ) : longint;

  Function PerTime( x, occtime : Longint ) : Longint;

  Procedure UpdatePeriodetab;

  procedure DeletePeriod( m : Longint );

  function MeanIntervalOfSeries( serid : longint ) : double;

  Procedure UpSerStats;

  function GetSampleLength( sampleno : integer ) : integer;

  procedure GetMinMaxSampleLength( var minlen, maxlen : integer );

 (*
  Function  OccInInterval( t1, t2 , Firstser, LastSer : integer ) : integer;
  Function  OccInPeriod( num, FirstSer, LastSer : integer ) : integer;

  function  EventTypesInPeriod( pernum : longint ) : integer;

  Procedure AdaptPeriLen( decale : Longint );

  function StartNewPeriod( syntax : boolean; T : longint; var mess : string ) : boolean;
  function EndCurrentPeriod( syntax : boolean; T : longint; var mess : string ) : boolean;

  function PointIsInAPeriod( t : longint ) : boolean;

  Procedure ReduceTimeResolution( divfact : integer );


   *)


   //----------------------------------------

//   function FromListReadPeriodes: boolean;
//   function ToListPeriodes : boolean;

   // rf 2006 jan 25

 private
     npoints : longint;
     doubleVector    : Tprealarray;
 public
     doubleTemp      : Tprealarray;

end;


implementation
uses urawdata, umpmtfunctions, uobspertools, uvarioustools, uvariables,
idglobal, udirectorytools, udynlists, udiotool, umictoolsnew, math, udstring;

constructor TObsPeriods.create;
begin
 inherited create;
try
 new( doubleTemp );
 new( doubleVector );
 except
  exit;
 end;
end;

destructor  TObsPeriods.destroy;
begin
try
 dispose( doubletemp );
 dispose( doubleVector );
except
 exit;
end;
 inherited destroy;   
end;

function TObsPeriods.Periods2StringList( list : tstringlist ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

   if n_periodes < 1 then exit;

   for i := 1 to N_Periodes do
    for j := 1 to 2 do
    begin
      s := '  :';
      if j = 2 then s := '&';
      list.add( s + tab + inttostr( periodetab[ i, j ]) );
    end;

except
 exit
end;
result := true;
end;


function TObsPeriods.GetSampleLength( sampleno : integer ) : integer;
begin
  GetSampleLength := -1;
  if ( sampleno > 0 ) and ( sampleno <= n_periodes ) then
    GetSampleLength := periodetab[ sampleno, 2 ] - periodetab[ sampleno, 1 ] +1;
end;

procedure TObsPeriods.GetMinMaxSampleLength( var minlen, maxlen : integer );
var i, d, k : integer;
begin
 minlen := 9999999;
 maxlen := -minlen;
 k :=  Getnperiods;
 for i := 1 to k do
 begin
  d := GetSampleLength( i ) ;
  if d < minlen then minlen := d;
  if d > maxlen then maxlen := d;
 end;
end; 


function TObsPeriods.GetNpoints : longint;
begin

  GetNpoints := npoints;

end;

(*
  function TObsPeriods.Data2Origin : boolean;
  var i, j : longint;
  begin
  result := false;
  if not assigned( mp ) then exit;

   for i := 1 to mp[ getnseries+1 ] do
     if not SetIntegerList( xtimes, i, gete( i ) - periodetab[ 1, 1 ]  ) then exit;
             // asse( i, gete( i ) - periodetab[ 1, 1 ] );

   for i := n_periodes downto 1 do
     for j := 2 downto 1 do dec( periodetab[ i, j ], periodetab[ 1, 1 ] );

  result := true;
  end;

*)
PROCEDURE TObsPeriods.PeriodesOut( var tx : text );
VAR i : longint;
begin
writeln( tx,  N_Periodes );
if n_Periodes <= 0 then exit ;

for i := 1 to N_periodes do begin
  writeln( tx,  PeriodeTab[ i, 1 ],'  ', PeriodeTab[ i,2 ] );
 end;
END;

Function TObsPeriods.PeriodDuration( i : longint ) : longint ;
begin

  result := -1;

  if inrange( i, 1, n_periodes ) then

    result :=  PeriodeTab[ i, 2 ] - PeriodeTab[ i, 1 ] + 1 ;

end;

function TObsPeriods.RandomAndInAperiod : longint;
var t : longint;
begin
  t := -999;
  while inpernum( t ) < 1 do t := random( getPeriodEnd( n_periodes ) );
  RandomAndInAPeriod := t;
end;


(*
  function TObsPeriods.AdoublelPointsInPeriods( lastserid : longint ) : longint;
  var i, nperiods , noutside : longint;
  begin
  nperiods := getnperiods;
  noutside := 0;
  for i := 1 to mp[lastserid+1]-1 do
    if not inrange( inpernum( gete( i )), 1, nperiods ) then
    begin
      writeln('Time outside periods t=' + floattostr( gete( i )));
      inc( noutside );
    end;
  AdoublelPointsInPeriods := noutside;
  end;
*)

Function TObsPeriods.PerTime( x, occtime : Longint ) : Longint;
begin
  PerTime := -1;
  if inrange( x, 1, n_periodes ) then PerTime := occtime - periodetab[ x, 1 ];
end;

Procedure TObsPeriods.UpdatePeriodetab;
var m, n, i : Longint;
{ Delete from periodetab : }
begin
 n := n_periodes ;
 m := 0 ;
 for i := 1 to n do begin
  inc( m );
  if periodetab[ m, 1 ]  <  0  then
  begin
   DeletePeriod( m );
   dec( n_periodes );
   dec( m );
  end;
end;
end;

procedure TObsPeriods.DeletePeriod( m : Longint );
var i, j : Longint;
begin
for i := m  to  n_periodes - 1 do for j := 1 to maxpercol do
  periodetab[ i, j ] := periodetab[ i+1, j ];
end;

(*
function TObsPeriods.PointIsInAPeriod( t : longint ) : boolean;
begin
  PointIsInAPeriod :=  inrange( inpernum( t ), 1, n_periodes );
end;



Function  TObsPeriods.OccInInterval( t1, t2 , Firstser, LastSer : integer ) : integer;
var i, n : integer;
begin

  n := 0 ;
  for i := mp[FirstSer] to mp[ LastSer+1 ] -1 do

   if inrange( GetE( i ), t1, t2 ) then  inc( n );

   OccInInterval := n;

end;

Function  TObsPeriods.EventTypesInPeriod( pernum : longint ) : integer;
var i, j, n, m : integer;
begin
 m := 0;
for i := 1 to nprim do begin
     n := 0;
  for j := mp[ bp[i]^.b_ser ] to mp[ bp[i]^.b_ser+1 ]-1 do begin

    if inrange( GetE( j ), periodetab[ pernum, 1 ], periodetab[ pernum, 2 ] ) then
    begin
     inc( n );
    end;

  end;

   if n > 0 then inc( m );
 end;

 EventTypesInPeriod := m;

end;


Function TObsPeriods.OccInPeriod( num, FirstSer, LastSer : integer ) : integer;
begin
 OccInPeriod := OccInInterval( periodetab[ num, 1 ], periodetab[ num, 2 ], FirstSer, LastSer );
end;


Procedure TObsPeriods.AdaptPeriLen( decale : Longint );
var i, n : Longint;
begin
n := n_periodes;
if ( decale mod n ) = 0 then exit;

for i := 1 to n_periodes do

 if PeriodDuration( i ) > PeriodDuration( ( i -1 + decale ) mod n ) then

     periodetab[ i, 2 ] :=
     periodetab[ i, 1 ] +  PeriodDuration( ( i -1 + decale ) mod n )

 else

     periodetab[ ( i -1 + decale ) mod n , 2 ] :=
     periodetab[ ( i -1 + decale ) mod n , 1 ] + PeriodDuration( i );

end;



function TObsPeriods.StartNewPeriod( syntax : boolean; T : longint; var mess : string ) : boolean;
begin
 StartNewPeriod := true;
 if n_periodes < maxperiods then begin
  inc( N_periodes );
  PeriodeTab[ N_Periodes, 1 ] := T ;
 end
 else
 begin
  StartNewPeriod := false;
  mess := 'Error: Too many periods';
  if not syntax then halt;
 end;
end;

function TObsPeriods.EndCurrentPeriod( syntax : boolean; T : longint; var mess : string ) : boolean;
begin
EndCurrentperiod := true;
if T <  PeriodeTab[ N_Periodes, 1 ] then
begin
 mess := 'Error: Period has negative duration!';
 EndCurrentPeriod := false;
 if not syntax then halt;
end
else
 PeriodeTab[ N_Periodes, 2 ] := T ;
end;


Procedure TObsPeriods.ReduceTimeResolution( divfact : integer );
var i : longint;
begin
 for i := 1 to GETnperiods do begin
   SETperiodStart( i, GETperiodStart( i ) div divfact ) ;
   SETperiodEnd(   i, GETperiodEnd( i ) div divfact ) ;
 end;

 for i := 1 to mp[ getnseries+1 ] -1 do AssE( i,( GetE(i) div divfact ));

 pefr.obstime := fGetObsTime;
 GetMinMaxTime;

end;


*)



(*
  Procedure TObsPeriods.InterOfSER( serid : Longint; var data : Tprealarray; var n : Longint );
  var i: Longint;
  { use ideally with STATS or meadian, mean ... of Ustatist unit }
  begin
  {writeln('InterofSER serid=',serid); readln;}
  n := 0;
  for i := mp[ serid ] to mp[ serid+1 ] - 2 do
  if mp[ serid + 1 ] - mp[ serid ] > 1 then
   if InPerNum( gete( i ) ) = inpernum( gete( i+1 ) ) then
   begin
    inc( n ) ;
    data^[ n ] := gete( i+1 ) - gete( i ) ;
   end;
  end;
*)

(*
  Procedure TObsPeriods.InterOfSER2( serid : Longint; var data : TpPatTab; var n : Longint );
  var i : Longint;
  { use ideally with STATS or meadian, mean ... of Ustatist unit }
  begin
  {writeln('InterofSER serid=',serid); readln;}
  n := 0;
  for i := mp[ serid ] to mp[ serid+1 ] - 2 do if mp[serid+1] - mp[serid] > 1 then
   if InPerNum( gete( i )) = InPerNum( gete( i+1 ) ) then
   begin
    inc( n ) ;
    data^[ n ] := gete( i+1 ) - gete( i ) ;
    {writeln( n, '  ' , data^[n] );}
   end;
  end;
*)


Procedure Tobsperiods.InterOfSERnew( series, periods : Tppattab; ns : longint; var data : TpPatTab; var n : Longint );
var i: Longint;
{ use ideally with STATS or meadian, mean ... of Ustatist unit }
begin
{writeln('InterofSER serid=',serid); readln;}
n := 0;
if ns > 1 then
for i := 1 to ns-1 do
 if periods^[ i ] = periods^[ i+1 ]  then
 begin
  inc( n ) ;
  data^[ n ] := series^[ i+1 ] - series^[ i ] ;
 end;
end;


function Tobsperiods.MeanIntervalOfSeries( serid : longint ) : double;
var n : longint;
begin
 n := 0;
 //InterOfSER( serid, doubleTemp, n );
 MeanIntervalOfSeries := Mean2( doubleTemp, n );
end;


Procedure Tobsperiods.UpSerStats;
//var i : Longint;
begin
 { finalize( baseprobarr );
  for i := 1 to getnseries do
  begin
    SetDoubleList( baseprobarr, getnseries, SerDensity( getnseries, densestimtype ));
    //SP^[i] := SerDensity( i, densestimtype );
  end; }
end;

//--------------------------------

{
function TObsPeriods.FromListReadPeriodes : boolean;
var i: integer;  s, z : string;
begin
result := false;
if stopprocessing then exit;

  //readln( tx, n_periodes );
  inc( itspinlist );
  n_periodes := strtoint( tspinlist[ itspinlist ] );

  if not inrange( n_periodes, 1, maxperiods) then begin
    showmessage('Too many or too few periodes (samples):' + inttostr( n_periodes));
    stopprocessing := true;
    exit;
   end;

  for i := 1 to n_periodes do
  begin
   //readln( tx, PeriodeTAB[ i, 1 ], PeriodeTab[ i, 2 ] );
   inc( itspinlist );
   s := tspinlist[ itspinlist ];
   z := copy( s, 1, pos(' ', s )-1);
   PeriodeTAB[ i, 1 ] := strtoint( z );
   z := copy( s, pos(' ', s )+1, length(s));
   PeriodeTAB[ i, 2 ] := strtoint( z );   
  end;

  if not OkPeriodes then begin
    showmessage(' Error in observation periods table ');
    exit;
  end;

  SetObsTime;

  result := true;
end;

function TObsPeriods.ToListPeriodes : boolean;
var i: integer;
begin
result := false;
if stopprocessing then exit;

  //readln( tx, n_periodes );

  tspoutlist.add( inttostr( n_periodes ));

  if not inrange( n_periodes, 1, maxperiods) then begin
    showmessage('Too many or too few periodes (samples):' + inttostr( n_periodes));
    stopprocessing := true;
    exit;
   end;

  for i := 1 to n_periodes do
  begin
   tspoutlist.add( inttostr( PeriodeTAB[ i, 1 ] ) + ' ' + inttostr( PeriodeTAB[ i, 2 ] ));
  end;

  if not OkPeriodes then begin
    showmessage(' Error in observation periods table ');
    exit;
  end;

  SetObsTime;

  result := true;
end;
}

end.
