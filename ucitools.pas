unit ucitools;
// independent

interface

uses types, utypes, usearchparameters, uobspertools;

const cDist = 3;

// 2013 May 31.
function GetExcludedDists( qFx : T2Dintegerdynarr; od1, od2 : integer; var outFx : T2Dintegerdynarr ) : boolean;
function  SecondaryInward( Fre : T2Dintegerdynarr; crit : extended; var p : extended; var suggestd2 : integer ) : boolean;
// end 2013 May 31.

//function GetBEpairExists( var pairexists : boolean; var xx : tintpair ) : boolean ;

function AddNode( id1, id2 : integer; xx : tintpair; xxp : extended ): boolean;

//function AddSeries2010( x : tintegerdynarray; var idser : integer) : boolean;

//function AddSeries22( x : tintegerdynarray; var idser : integer) : boolean;

function InMix : boolean;

function MT_to_Dyn( serid : integer; var x : tintegerdynarray ) : boolean;

function DistAndTest150206( univariate : boolean; A, B : Tintegerdynarray; cialg : integer;
mind, maxd : integer; crit : extended; minab: integer; var p: extended;
var qdab : tdab; var qFx : T2Dintegerdynarr; var qd1, qd2, qnab : integer ) : boolean;

var
  xtotalobstime: integer;

implementation

uses
  SysUtils, Math, Dialogs, uvariables, uintervals2,
  udynlists, umpmtfunctions, u7fastarrays, udistandtest;

function GetExcludedDists( qFx : T2Dintegerdynarr; od1, od2 : integer; var outFx : T2Dintegerdynarr ) : boolean;
begin
  Result := udistandtest.GetExcludedDists(qFx, od1, od2, outFx);
end;

function SecondaryInward( Fre : T2Dintegerdynarr; crit : extended; var p : extended; var suggestd2 : integer ) : boolean;
begin
  Result := udistandtest.SecondaryInward(Fre, crit, p, suggestd2);
end;

function Fast_CIinward( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; mindistance, maxdistance : integer;
  var qd1, qd2, qnab : integer; var p : extended ) : boolean;
begin
  Result := udistandtest.Fast_CIinward(na, nb, Fre, Bdens, crit, mindistance, maxdistance, qd1, qd2, qnab, p);
end;

function FreeSignMax2018( kind : byte; na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; minab : integer;
  mindistance, maxdistance : integer; var qd1, qd2, qnab : integer; var p : extended ) : boolean;
begin
  Result := Fast_CIinward(na, nb, Fre, Bdens, crit, mindistance, maxdistance, qd1, qd2, qnab, p);
  if Result and (qnab < minab) then
    Result := False;
end;

function AddNode( id1, id2 : integer; xx : tintpair; xxp : extended ): boolean;
begin
  // Placeholder to keep legacy call sites compiling.
  Result := False;
end;

function InMix : boolean;
begin
  // Placeholder to keep legacy call sites compiling.
  Result := False;
end;

function MT_to_Dyn( serid : integer; var x : tintegerdynarray ) : boolean;
var
  i: integer;
begin
  Result := False;
  try
    finalize(x);
    for i := 1 to NofSer(serid) do
      if not AddInt(x, SerT(serid, i)) then
        Exit(False);
    Result := True;
  except
    Exit(False);
  end;
end;

function DistAndTest150206( univariate : boolean; A, B : Tintegerdynarray; cialg : integer;
mind, maxd : integer; crit : extended; minab: integer; var p: extended;
var qdab : tdab; var qFx : T2Dintegerdynarr; var qd1, qd2, qnab : integer ) : boolean;
var Lx : tintegerdynarray;  i, x, sum, T, zindex  : integer; density : double; W : tdoubledynarray; //qdab : tdab;
xxp : extended;  xxd1, xxd2, xxnab, addedNab : integer; wwFx : T2Dintegerdynarr;
begin
result := false;
try

 inc( ndistandtest );

 x := 0;
 if univariate then x := 1;
 if length(A)-x < minab then exit;
 if length(B)-x < minab then exit;

 if not GetABIntervals( A, B, mind, maxd, Lx, periodsdynarr, qdab ) then exit;

 if length( lx ) < minab then exit;

 inc( naftergetabintervals );

 if not DynInt2Fre( Lx, qFx ) then exit;
 finalize( Lx );

// treat density types:

 if not inrange( currsearchparam[ usearchparameters.idensestimtype ], 1, 3 ) then
  showmessage('densitytype out of range');

 density := SerDensity( B, currsearchparam[ usearchparameters.idensestimtype ] );

 T := uobspertools.fGetObsTime;

 inc( zntests );

 case cialg of

   0 : if not FreeSignMax2018( 0, length(A)-x, length(B)-x, qFx,
                    density, crit, minab, mind, maxd, qd1, qd2, qnab, p ) then exit;

   1 : if not FreeSignMax2018( 99, length(A)-x, length(B)-x, qFx,
                    density, crit, minab, mind, maxd, qd1, qd2, qnab, p ) then exit;

  2 : if not Fast_CIinward( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd, qd1, qd2, qnab, p ) then exit;

  3 : if not Fast_CIinward( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd, qd1, qd2, qnab, p ) then exit;

//   2 : if not Free_Heuristic( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd, qd1, qd2, qnab, p ) then exit

 end;

//31. May 2013:
{ if cialg <= 1 then
  if not Extend_CI( qfx, length( a ) - x, qd1, qd2, qnab, density, p  ) then exit;
}
//end 31. May 2013

 if ( qnab < minab ) then exit;

 inc( xnsign );

except
  exit;
end;
result := true;
end;

initialization

 xtotalobstime := -1;

end.
