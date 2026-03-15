unit utci;
{ jul 10 '98  BinProbGE was replaced by GeneralTestGE }

interface

uses
 types, vcltee.Chart, Classes, utypes;

procedure MT_to_Dynarr( serid : longint; var dynser : Tintegerdynarray );

function  SimuDistAndTest98( burst : boolean; cialgtype : integer; crit : double; minab, cilen : longint ) : boolean;

function CreateRandomDynSer( minvalue, maxvalue, nvalues: longint; var dynser : tintegerdynarray  ) : boolean;

var

    A_arr, B_arr : Tintegerdynarray;

  wdab : tdab;
  wfx : T2Dintegerdynarr;
  wd1, wd2, wnab : integer;

    wNA, wNB : longint;

    wmindist, wmaxdist : integer;

    wzp, wpsim : extended ;

    wdseries : Tdyndouble_Series;

    wCItype: integer;

implementation
uses uvariables, uobspertools, umpmtfunctions, uvarioustools, ucitools, umathlog,
Controls, Sysutils, Math, utest2011, dialogs, udynlists, udynsort;

var L_arr : Tintegerdynarray;


procedure MT_to_Dynarr( serid : longint; var dynser : Tintegerdynarray );
var i : longint;
begin
   //setlength( dynser, n_of_ser( serid ));
   finalize( dynser );
   for i := 1 to n_of_ser( serid ) do
    addint( dynser, SerT( serid, i ));
end;


function orderOK( dynser : tintegerdynarray ) : boolean;
var j : longint;
begin
result := false;
try

 for j := 0 to high( dynser )-1 do
 if dynser[j] >= dynser[ j+1 ] then exit;

except
 exit;
end;
result := true;
end;

function CreateRandomDynSer( minvalue, maxvalue, nvalues: longint; var dynser : tintegerdynarray  ) : boolean;
var c, n : longint;
begin
result := false;
try

 finalize( dynser );
 n := 0;
 while n < nvalues do
 begin
   c := random( maxvalue - minvalue ) + minvalue;
   if InPerNum( c ) > -1 then
   begin
    if not AddIntIfNew( dynser, c ) then exit;
    inc( n );
   end;
 end;

 if not SorTIntegerDynArray( dynser, 0 ) then exit;

 if not OrderOk( dynser ) then exit;

except
 exit;
end;
result := true;
end;


function SimuDistAndTest98( burst : boolean; cialgtype : integer; crit : double; minab, cilen : longint ) : boolean;
const multcrit = 10;
var i, j, nxx, mint, maxt, idummy, nloops : integer;
begin
result := false;
//if not assigned( vtsp ) then exit;

//with vtsp do
begin
 mint := mintime;
 maxt := maxtime;
end;

nloops := round( ( 1 / crit ) * multcrit );

  nxx := 0;
  for i := 1 to nloops do
  begin

   //use A series as is
   // regenerate random B series with NB points

    CreateRandomDynSer( mint, maxt, wNB, B_arr ); // series in Utsp

    idummy := wNB;
    wNB := 0;

    if DistAndTest150206( burst, A_arr, B_arr, cialgtype, wmindist, wmaxdist, crit, minab, wzp, wdab, wfx, wd1, wd2, wnab )
       and ( ( wd2-wd1+1 ) <= cilen ) then
       begin
         inc( nxx );
       end;

  end;

  wpsim := (nxx / nloops);

  result := wpsim < crit ;

end;


//---------------------------------------

(*
function tci.F2Fdyn : boolean;
var i, j : integer;
begin
result := false;
if nf < 1 then exit;
setlength( fdyn, nf );

for i := 0 to nf-1 do
 for j := 1 to 2 do
 begin
  fdyn[ i, j ] := f[ j, i+1];
 end;

result := true;
end;

function tci.FreqToCumulative(): boolean;
var i : integer;
begin
result := false;
if not assigned( fdyn ) then exit;
if high( fdyn ) < 2 then exit;
for i := 1 to high( fdyn ) do
 fdyn[ i, 2 ] := fdyn[ i, 2 ] + fdyn[ i-1, 2 ];
result := true;
end;


function tci.Ftochart( cumulative : boolean; chart : tchart ) : boolean;
var i, j : integer;
begin
result := false;
if not f2Fdyn then exit;
if cumulative then if not FreqToCumulative then exit;
with Chart do
begin
 series[0].Clear;
 for i := 0 to nf-1 do series[0].AddXY( fdyn[ i, 1 ], fdyn[ i, 2 ] );
end;
result := true;
end;

function TCI.GetCIpDist( na : integer; bdens : double ) : boolean;
var i, nabtemp, lentemp : integer; ptemp, lastp : double;
begin
result := false;
lastp := 0;
if nf < 1 then exit;
  with mainform.frcichart1.chart2 do
  begin
   series[0].clear;
  end;
  for i := 1 to nf do
  begin
   nabtemp := Foccs( 1, i );
   lentemp := F[ 1,  i ] +1 - mindist;
   ptemp := GeneralTestGEnew( na, nabtemp, 1. - power( 1.- bdens, lentemp ) );
   if ptemp < 99 then
   with mainform.frcichart1 do
   begin
    if ptemp <= 0.5 then
    begin
      chart2.series[0].AddXY( F[ 1, i ], ptemp );
      chart3.Series[0].AddXY( F[ 1, i ], ptemp - lastp );
    end;
    lastp := ptemp;
   end;
  end;
result := true;
end;

function TCI.GetMultipleCIs( na : integer; bdens, crit : double ) : boolean;
var i, nabtemp, lentemp, start, xstart, ix, d1x, d2x : integer; ptemp, lastp, px : double;
begin
result := false;
if nf < 1 then exit;
 { mainform.frcichart1.chart2.Series[0].Clear;
  mainform.frcichart1.chart3.Series[0].Clear;}

  start := 1;
  i := start;
  while start <= nf do
  begin
    d1x := -1;
    d2x := -1;
    lastp := 0;
    xstart := 99999999;
    for i := start to nf do
    begin
     //nabtemp := Foccs( 1, i );
     nabtemp := Foccs( start, i );
     lentemp := F[ 1,  i ] - F[ 1, start ] +1;
     ptemp := GeneralTestGEnew( na, nabtemp, 1. - power( 1.- bdens, lentemp ) );
     if ptemp < 99 then
     with mainform.frcichart1 do
     begin
      if ptemp <= 0.5 then
      begin
        {chart2.series[0].AddXY( F[ 1, i ], ptemp );
        chart3.Series[0].AddXY( F[ 1, i ], ptemp - lastp );}
        if ptemp <= crit then
        begin
         d1x := F[ 1, start ];
         d2x := F[ 1, i ];
         xstart := i +1;
         px := ptemp;
        end;
      end;
      lastp := ptemp;
     end;
    end;
    if d1x > -1 then
     showmessage('start=' + inttostr( start ) + '  d1x, d2x=' + inttostr(  d1x ) + ', ' + inttostr( d2x ) +
                 '   px=' + floattostr( px ));
    start := xstart;
   end;
result := true;
end;
 *)

//-----------------------------------------------------------
(*
function TCI.Dis2Fre : boolean;
var i, v, dummy: longint;
begin

result := false;

if not SortL then exit;

v  := -1;
nf := 0;

if length( L ) > 0 then
begin
 for i := 0 to high( L ) do
   if L[ i ] <> v then
   begin
     inc( nf );
     v := L[ i ];
     F[ 1, nf ] := v;
     F[ 2, nf ] := 1;
   end
   else inc( F[ 2, nf ] );

 dummy := Foccs( 1, nf );
 if dummy <> nd then
 begin
   showmessage('nd <> Foccs:' + 'nd=' + inttostr( nd ) + ' <> ' + inttostr( dummy ));
   exit;
 end;

end;

result := true;

end;
*)
(*
function TCI.DistAndTest98new05( free: boolean; Bdens, crit : double; minab : longint ) : boolean;
begin
  result := false;

  zp := 9;
  //nd := 0;

  if ( Na < minab ) or ( NB < minab ) then exit;

  if crit < 0 then exit;

  if not Distperi2006( A, B, mindist, L, dab ) then exit;
  nd := length( L );

  if ( nd > NA ) or ( nd > NB ) then
  begin
     {application.processmessages;}
     showmessage( 'nd > NA or nd > NB');
     exit;
   end;

 if not Dis2Fre then exit;

 if free then SearchFreeCIinwardnew( bdens, crit, zp, nf )
         else SearchFastCI( bdens, crit, zp, nf, mindist  );

 inc( ntests );
 if ( zp <= crit ) then
  inc( nsign );

 if ( nab < minab ) or ( zp > crit )
  then result := false
  else result := true;

end;




function TCI.Foccs( a, b : longint ) : longint;
var i, mx : longint;
begin
mx := 0;
if ( nf > 0 ) and ( a <= b )
 then for i := a to b do inc( mx, F[ 2, i ] )
 else mx := -1 ;

 Foccs := mx
end;


function TCI.Flen( a, b : longint ) : longint;
begin
flen := -1;
if ( nf > 0 ) and ( a >= 1 ) and ( a <= nf ) and ( b >= 1 ) and ( b <= nf ) then
 Flen := F[ 1, b ] - F[ 1, a ] +1;
end;
*)


//------------------------------

(*
procedure  TCI.SearchFastCInew( Bdens, crit : double; var p : double;
                                nxz : integer );
var i, Nabtemp, Lentemp : longint; ptemp, pold, newratio, dummy : double;
begin
ptemp := 999; p := 888; d1 := -1; d2 := -1; nab := -1;
if (nxz < 1) or ( na < 2 ) or ( nb < 2 ) then exit;

if pratio >= 99 then
begin
 SearchFastCI( Bdens, crit, p, nxz, mindist );
 exit;
end;

 setlength( Fpvals, nxz+1 ); //26.02.05

 nabtemp := Foccs( 1, nxz );
 lentemp := F[ 1,  nxz ] +1 - mindist;

 ptemp := GeneralTestGEnew( na, nabtemp, 1. - power( 1.- bdens, lentemp ) );
  Fpvals[ nxz ] := ptemp;   //26.02.05
 pold := ptemp;
 
 if ( ptemp <= crit ) then
 begin
   p := ptemp;
   d1  := mindist;
   d2  := F[ 1, nxz ];
   nab   := nabtemp;
 end;

 for i := nxz-1 downto 1 do
 begin

    nabtemp := Foccs( 1, i );
    lentemp := F[ 1,  i ] +1 - mindist;

    ptemp := GeneralTestGEnew( na, nabtemp, 1. - power( 1.- bdens, lentemp ) );

     Fpvals[ i ] := ptemp; //26.02.05   

    newratio := -1;
    if ptemp < 0 then ptemp := 0;
    if ( pold > 0 ) and ( ptemp < pold ) and ( ptemp >= 0 )then newratio := ( pold - ptemp ) / pold;
    if newratio > 1 then showmessage(floattostr(newratio) + ' > 1 ');

    if ( pold <= crit ) and ( newratio <= pratio ) then exit;

    if ( ptemp < crit ) then
    begin
      p := ptemp;
      d1  := mindist;
      d2  := F[ 1, i ];
      nab   := nabtemp;
      if ( newratio <= pratio ) then
      begin
       //showmessage( floattostr( Fpvals[ i ] ) + '  ' + floattostr( Fpvals[ i+1 ] ));
       inc( nfpvals );
       if nfpvals <= high( Fpvalsdynarr ) then Fpvalsdynarr[ nfpvals ] := Fpvals[ i+1 ] ;
       exit;
      end;
    end;

    pold := ptemp //min( ptemp, crit );


 end;
end;
*)


initialization

 finalize( L_arr );
 finalize( A_arr );
 finalize( B_arr );

finalization

 finalize( L_arr );
 finalize( A_arr );
 finalize( B_arr );

end.


