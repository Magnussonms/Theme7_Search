unit utcycles;
// independent

interface

uses utypes, types;

function DseriesIsZone( crit : double; dseries : tmpp; zsimcheck : integer): extended;

function IdIsBlock( id : integer; crit : double ): extended;
function IdIsBlockBool( id : integer ): boolean;

function IdIsCycle( id : integer; crit : double ): double;

function IsCyclicalBool( id : integer ): boolean;
function IsNotCyclicalBool( id : integer ): boolean ;

function IdisCycleAndBlock( id : integer ) : boolean;

//function IsIdGhostCycleBool( id : integer ): boolean;

var zd1, zd2 : integer;

timegivercounts : tintegerdynarray;

implementation
uses urawdata, ubpfunctions, uvariables, udyncounters, udyntools, udoubleseries,
ucitools, UmictoolsNew, udynpattools, dialogs, usearchparameters, utci;

function DseriesIsZone( crit : double; dseries : tmpp; zsimcheck : integer): extended;
var qdab : TdAB; var qd1, qd2, qnab : integer; var p : extended;
begin
 result := 99;

 if DistAndTest150206( false, dseries[0], dseries[1], 0, 1, maxint, crit,
                             2, p, utci.wdab, utci.wfx, utci.wd1, utci.wd2, utci.wnab ) then result := p;

end;

function IdIsBlock( id : integer; crit : double ): extended;
var qdab : TdAB; qfx : T2dintegerdynarr; var p : extended; wDseriesX : tdyndouble_series;
 a, b : tintegerdynarray; qd1, qd2, qnab : integer;
begin
result := 99;
  MT_to_Dyn( bp[ id ]^.b_ser, a );
  MT_to_Dyn( bp[ id ]^.e_ser, b );

  {if not copytdab( wdab, qdab ) then exit;
  if not copyT2Dintegerdynarr( wfx, qfx ) then exit;
  if not CopyTdyndouble_Series( wDseries, wDseriesX ) then exit;}

//  with dpars do
   if DistAndTest150206( false, a, b, 1, 1, maxint, crit, currsearchparam[ iminimumab ],  p, qdab, qfx, qd1, qd2, qnab ) then result := p;

  {if not copytdab( qdab, wdab ) then exit;
  if not copyT2Dintegerdynarr( qfx, wfx ) then exit;
  if not CopyTdyndouble_Series( wDseriesX, wDseries ) then exit; }

end;

function IdIsBlockBool( id : integer ): boolean;
var qdab : TdAB; qfx : t2dintegerdynarr; var qd1, qd2, qnab : integer; var p : extended;
 a, b : tintegerdynarray;
begin
result := false;
try

   MT_to_Dyn( bp[ id ]^.b_ser, a );
   MT_to_Dyn( bp[ id ]^.e_ser, b );

//with dpars do
 result := DistAndTest150206( false, a, b, 0, 1, maxint, currsearchparam[ isignlevel ],
                             currsearchparam[ iminimumab ], p, qdab, qfx, qd1, qd2, qnab );
except
 showmessage('IdIsBlockBool exception error');
 exit;
end;
end;

function IdIsCycle( id : integer; crit : double ): double;
var qdab : TdAB; var qd1, qd2, qnab : integer; var p : extended;
 a, b : tintegerdynarray;
  I : integer;
begin
result := 99;
//with vtsp do
//begin
  MT_to_Dyn( bp[ id ]^.b_ser, b );
  MT_to_Dyn( bp[ id ]^.e_ser, a );
// end;

 for i := 1 to high( b ) do b[ i-1 ] := b[i];
 setlength( b, length( b )-1 );

 setlength( a, length( a )-1 );

//with dpars do
 if DistAndTest150206( false, a, b, 0, 0, maxint, crit,
                             currsearchparam[ iminimumab ]-1, p, utci.wdab, utci.wfx, qd1, qd2, qnab ) then result := p;

end;

procedure SomePrimitiveIsSameCycle( wd1, wd2 : integer; R : branch; f : tfunconeintbool; var found : boolean );
var dummy : string;
begin
 if found then exit;

 if r = nil then exit;

   if (r^.left <> nil) then SomePrimitiveIsSameCycle( wd1, wd2, r^.left, f, found );

    if r^.id <= nprim then
    if f( r^.ID ) then
    begin
      found := overlap( zd1, zd2, wd1, wd2 );
      exit;
    end;

 if ( r^.right  <> nil ) then SomePrimitiveIsSameCycle( wd1, wd2, r^.right, f, found );

end;


function IsCyclicalBool( id : integer ): boolean;
var qdab : TdAB; qfx : T2dintegerdynarr;
qd1, qd2, qnab : integer;
p : extended;
a, b : tintegerdynarray;
i : integer;
dynabstab : tmpp;
idlist : tintegerdynarray;
begin
result := false;
{
try

  if not UpDynAbsTab06( id, dynabstab )then
   showmessage('UpDynAbsTab06 failed');

  result := false;
  zd1 := -1;
  zd2 := -1;

  try

    for i := 0 to lengthofnode( id )-1 do
    begin

     if DistAndTest150206( true, dynabstab[ i ], dynabstab[ i ], 0, 1, maxint,
       currsearchparam[ isignlevel ], currsearchparam[ iminimumab ]-1, p, qdab, qfx, qd1, qd2, qnab ) then
     begin
      zd1 := qd1;
      zd2 := qd2;
      result := true;
     end;

   end;
   except
    showmessage('IsCyclicalBool exception error 1 ');
   end;
except
 showmessage('IsCyclicalBool exception error 1 ');
end;
}
end;

function IsNotCyclicalBool( id : integer ): boolean ;
begin
 result := not IsCyclicalBool( id );
end;



(*
  function IsIdGhostCycleBool( id : integer ): boolean;
  var qdab : TdAB; qfx : t2dintegerdynarr;
  qd1, qd2, qnab : integer;
  p : extended;
  a, b : tintegerdynarray;
  i, k : integer;
  dynabstab : tmpp;
  idlist : tintegerdynarray;
  begin
  result := false;
  try

    if not IsCyclicalBool( id ) then exit;

    if not UpDynAbsTab06( id, dynabstab )then
     showmessage('UpDynAbsTab06 failed');

    finalize( idlist );
    GetTerminalIDs( bp[ id ], idlist );

    result := false;
    zd1 := -1;
    zd2 := -1;
  //  with dpars do
    for i := 0 to lengthofnode( id )-1 do
    begin

     MT_to_Dyn( bp[ idlist[i] ]^.b_ser, a ); //debugging

     if DistAndTest150206( true, dynabstab[ i ], dynabstab[ i ], 0, 1,maxint,
      currsearchparam[ isignlevel ], currsearchparam[ iminimumab ]-1, p, qdab, qfx, qd1, qd2, qnab ) then
     begin

      zd1 := qd1;
      zd2 := qd2;
      result := true;  //is a cyclical

      MT_to_Dyn( bp[ idlist[i] ]^.b_ser, a );

      if DistAndTest150206( true, a, a, 0, 1, maxint,
       currsearchparam[ isignlevel ], currsearchparam[ iminimumab ]-1, p, qdab, qfx, qd1, qd2, qnab ) then
      begin
       k := 0;
       if zd1 < qd1 then k := qd1 div zd1;
       if qd1 < zd1 then k := zd1 div qd1;
       k := k+1;
       if overlap( k*zd1, k*zd2, qd1, qd2 ) or overlap( zd1, zd2, k*qd1, k*qd2 ) then
       begin
        result := false;  //one primitive that makes the pattern cyclical is also cyclical with similar CI
        if not IncIntegerDynList( timegivercounts, idlist[ i ], 1 ) then
         showmessage( 'Fatal error in IsIdGhostCycleBool, IncDoubleDynList');
       end;
      end;
     end;
    end;
  except
   showmessage('IsIdGhostCycleBool');
   exit;
  end;
  end;

*)
function IsCycleBool( id : integer ): boolean;
var cycle : boolean;
begin
 cycle :=  IsCyclicalBool( id );
end;

function IdisCycleAndBlock( id : integer ) : boolean;
begin
 result := iscyclebool( id ) and idisblockbool( id );
end;



end.
