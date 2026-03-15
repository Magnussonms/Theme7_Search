unit udistri;

interface

uses types, utypes, vcltee.Chart, vcltee.TeEngine;

//function FreqToCumulDouble( fdyn : t2dintegerdynarr; survivers : boolean ): boolean;

function Ser2FreqChart( A : TIntegerDynArray;  chart : tchart; serno : integer;
 logbase : byte; cumul, percent : boolean   ) : boolean;

Function FromIdDistri( id : integer; ran, divi : integer; var xmean, xmedian, xstd, xvariance, xmode : extended;
         chart : tchart; logbase : integer ) : boolean;

Function RandomInterSeries(  serno : integer; i1, i2, nx : integer; var arr : TDoubleDynArray ) : integer;

Function NextDist( t, serid : integer; sameseries : boolean ) : integer;

Function Fre2ChartSer( Fre : T2Dintegerdynarr; chart : Tchart; serno : integer; logbase : byte ) : boolean;

Function FreDouble2ChartSer( Fre : tdoublempp; chart : Tchart; serno : integer; logbase : byte ) : boolean;

Function InterOfSer2FreqChart( data : TIntegerDynArray;  chart : tchart;  serno : integer;
  logbase : byte; cumulative, percent, survivers  : boolean   ) : boolean;

Function InterFromIdToAll( id : integer; var data : TIntegerDynArray; ran  : integer  ) : boolean;

//Function RandomInterSeries( i1, i2, nx : integer; var arr : TDoubleDynArray ) : integer;

implementation
uses ustats, uintervals, urawdata, uobspertools, ubpfunctions, umpmtfunctions, uvarioustools, uvariables, udynsertools, udyntools,
udaddmhs, math, dialogs, SysUtils, umhs, udsort, udynstats;

Function Fre2ChartSer( Fre : T2Dintegerdynarr; chart : Tchart; serno : integer; logbase : byte ) : boolean;
var i : integer;
begin
result := false;
if not assigned( fre ) then exit;
if length( fre ) < 1 then exit;
with chart do
begin
  series[serno].Clear;
  for i := 0 to high( fre ) do
  begin
   bottomaxis.logarithmic := false;  
   if logbase > 0 then
   begin
    bottomaxis.logarithmic := true;
    bottomaxis.logarithmicbase := logbase;
   end;
   series[serno].AddXY( fre[i, 0 ], fre[ i, 1 ] );
  end;
end;
chart.Update;
result := true;
end;

Function FreDouble2ChartSer( Fre : tdoublempp; chart : Tchart; serno : integer; logbase : byte ) : boolean;
var i : integer;
begin
result := false;
if not assigned( fre ) then exit;
if length( fre ) < 1 then exit;
with chart do
begin
  series[serno].Clear;
  for i := 0 to high( fre[ 0 ] ) do
  begin
   bottomaxis.logarithmic := false;
   if logbase > 0 then
   begin
    bottomaxis.logarithmic := true;
    bottomaxis.logarithmicbase := logbase;
   end;
   series[serno].AddXY( fre[ 0, i ], fre[ 1, i ] );
  end;
end;
chart.Update;
result := true;
end;


function TotalOccs( fdyn : t2dintegerdynarr; var total : integer ): boolean;
var i :integer;
begin
result := false;
try

  if not assigned( fdyn ) then exit;
  if length( fdyn ) < 1 then exit;

  total := 0;
  for i := 0 to high( fdyn ) do
   total := total + fdyn[ i, 1 ];

except
 exit
end;
result := true;
end;

function FreqToCumulDouble( fdyn : tdoublempp; survivers : boolean ): boolean;
var i, tot : integer;
begin
result := false;
try

  if not assigned( fdyn ) then exit;
  if length( fdyn ) < 2 then exit;

  tot :=  round( sumdouble( fdyn[ 1 ] ));

  for i := 1 to high( fdyn[0] ) do
   fdyn[ 1, i ] := fdyn[ 1, i ] + fdyn[ 1, i-1 ];

  if round( fdyn[ 1, high( fdyn[ 1 ] ) ] ) <> tot then exit;

  if survivers then
   for i := 0 to high( fdyn[ 1 ] ) do
    fdyn[ 1, i ] := tot - fdyn[ 1, i ];

except
 exit
end;
result := true;
end;

function AbsFreq2Percent( fdyn : tdoublempp ): boolean;
var i : integer;  x : tdoubledynarray; xsum : extended;
begin
try
result := false;

  if not assigned( fdyn ) then exit;
  if length( fdyn[0] ) < 2 then exit;

 // if not totaloccs( fdyn, sum ) then exit ;

  xsum := sumdouble( fdyn[ 1 ] );

  if xsum > 0 then
   for i := 0 to high( fdyn[ 0 ] ) do
   begin
    fdyn[ 1, i ] := ( fdyn[ 1, i ] / xsum ) * 100.;
   end;

except
 exit
end;
result := true;
end;

Function InterOfSer2FreqChart( data : TIntegerDynArray;  chart : tchart; serno : integer;
logbase : byte; cumulative, percent, survivers : boolean  ) : boolean;
var i : integer;  qfreq : tdoublempp;
begin
try
result := false;

if not DynInt2FreDouble( data, qFreq  ) then exit;

if percent then
 if not AbsFreq2Percent( qfreq ) then exit;

if cumulative then
 if not FreqToCumulDouble( qfreq, survivers ) then exit;

if not FreDouble2ChartSer( qfreq, chart, serno, logbase ) then exit;

except
 exit
end;
result := true;
end;

function Ser2FreqChart( A : TIntegerDynArray;  chart : tchart; serno : integer; logbase : byte; cumul, percent : boolean  ) : boolean;
var i, j :integer; Lx : tintegerdynarray; zdab : Tdab;
begin
result := false;
try

  if not GetABIntervals( A, A, 1, maxint, Lx, periodsdynarr, zdab ) then exit;
  finalize( zdab );

  InterOfSer2FreqChart( lx, chart, serno, logbase, cumul, percent, false );


except
 exit
end;
result := true;
end;

Function RandomInterSeries( serno : integer; i1, i2, nx : integer; var arr : TDoubleDynArray ) : integer;
// Measures nx distances each from a random time point within [ i1, i2 ] to the first concurrent or following point
// in a randomly chosen event-type-series
var i, j, xt, dt, k, m : integer; xarr : TDoubleDynArray;
begin
//showmessage('i1=' + inttostr( i1 ) + '  i2=' + inttostr( i2) + '   nx=' + inttostr( nx ));

result := 0;

randomize;
with vmhs do
begin
  m := -1;
  setlength( xarr, 10000 );
  for j := 0 to nx-1 do
  begin
  
    k := random( nprim ) +1;

    if serno < 0
     then xt :=  i1 + random( i2-i1 )
     else xt := sert( serno, 1 + random( n_of_ser(serno )));

    dt := NextDist( xt, bp[k]^.b_ser, false );
    if dt > -1 then
    begin
     inc( m );
     if m > high( xarr )
        then setlength( xarr, length(xarr) +1000 );
     xarr[ m ] := dt;
//     showmessage( inttostr( dt ));
    end;
  end;

  if m > -1 then
  begin
   setlength( arr, m+1 );
   for i := 0 to m do arr[ i ] := xarr[ i ];
   showmessage('min=' + floattostr( minvalue( arr )) + '    max=' + floattostr( maxvalue( arr )) +
   '   mean=' + floattostr( mean( arr )));

  end;
  result := m;
 end;
end;

function FirstConcurOrAfter( t, serid : integer; var ind : tintpair ) : integer;
var i, v : integer;
begin
i := ind[ 1 ];
with vmhs do
begin
  result := -1;
  if n_of_ser( serid ) < 1 then exit;
  while i <= ind[2] do
  begin
   v := sert( serid, i ) -t;
   if v >= 0 then
   begin
    result := v;
    ind[1] := i+1;
    exit;
   end;
   inc( i );
  end;
 end; 
end;


Function InterFromIdToAll( id : integer; var data : TIntegerDynArray; ran : integer ) : boolean;
var i, j, k, m, xt, v, perlen, nnn : integer; xarr : TIntegerDynArray;
lastindarr : array of tintpair;
begin

result := false;

m := 0;
xt := 0;

setlength( lastindarr, nprim );

perlen := getperiodend( 1 );
//showmessage('perlen=' + inttostr( perlen ));

setlength( xarr, 10000 );
randomize;
nnn := nofnode(id);
if ran > 0 then nnn := ran;
with vmhs do
 for i := 1 to nnn do
 begin
 
   if ran <= 0 then xt := sert( bp[id]^.b_ser, i );

   if ran > 0 then
   begin
    xt := random( perlen );
    //showmessage('xt=' + inttostr( xt ));
   end;

   with vmhs do
   for k := 1 to nprim do
   begin
    lastindarr[ k-1, 1 ] := 1;
    lastindarr[ k-1, 2 ] := nofnode( k );
   end;

   for j := 1 to nprim do
   if j <> id then
   begin
      v := FirstConcurOrAfter( xt, bp[ j ]^.b_ser, lastindarr[ j-1] );
      if v >= 0 then
      begin
       if m > high( xarr )
          then setlength( xarr, length(xarr) + 10000 );
       xarr[ m ] := v;
       inc( m );       
       if ran > 0 then
       begin
        //if v > 100000 then showmessage('j=' + inttostr(j) + '      xt=' + inttostr( xt ) + '      v=' + inttostr( v ));
       end;
      end;
    end;
  end;

  if m > -1 then
  begin
   setlength( data, m+1 );
   for i := 0 to m do data[ i ] := xarr[ i ];
  end;

result := m > -1;  
end;


Function FromIdDistri( id : integer; ran, divi : integer; var xmean, xmedian, xstd, xvariance, xmode : extended; chart : tchart; logbase : integer ) : boolean;
var i, nn : integer; data : TIntegerDynArray; xdata : TDoubleDynArray; fre : T2Dintegerdynarr; xeventtype : string; xt : integer;
begin
xt := 0;
result := false;
if not assigned( vmhs ) then exit;

   if id < 1 then exit;
   if id > nprim then exit;

   if not InterFromIdToAll( id, data, ran ) then showmessage('InterFromIdToAll = false');

   if divi > 0 then
    for i := 0 to high( xdata ) do xdata[i] := round( xdata[i] / divi );   

   CopyDynInt2Double( data, xdata );
   xVariance := totalvariance( xdata );

   mymeanandstddev( xdata, xmean, xstd );
 //  xmedian := median( xdata );  // Berlin
 //  xmode := mode( xdata );

   xeventtype := EventTypeList[id-1];
   nn := nofnode( id );

   if ran > 0 then
   begin
    xeventtype := 'RANDOM';
    nn         := ran;
  end;


   with chart do
   begin
    Title.Font.Size := 12;
    Title.Text.Clear;
    Title.Text.Add( 'Event-Type=' + xeventtype + '   N=' + inttostr( nn ));
    Title.Text.add( 'Sampe Size=' + inttostr( length( xdata ))
                    + '   Mean=' + FloatToStrF( xmean, ffFixed, 18, 2 )
                    + '   STD=' + floattostrf( xstd, ffFixed, 18, 2  )
                    + '   Median =' + FloatToStrF( xmedian, ffFixed, 18, 2 )
                    + '   Mode =' + FloatToStrF( xmode, ffFixed, 18, 2 ) );
   end;

   DynInt2Fre( data, Fre );

   Fre2ChartSer( fre, chart, 0, logbase );

   finalize( xdata );
   finalize( fre );

result := true;   
end;


Function NextDist( t, serid : integer; sameseries : boolean ) : integer;
var i, mindiff, xdt1, xdt2, n : integer;
begin
result := -1;
mindiff := 0;
xdt2 := 0;
if sameseries then mindiff := 1;
with vmhs do
begin
 n := n_of_ser( serid );
 for i := 1 to n do
 begin
  xdt1 := t - sert( serid, i );
  if i < n then xdt2 := t - sert( serid, i+1 );
  if (xdt1 >= mindiff) and ( not ( xdt2 >= mindiff  ))  then
  begin
    result := xdt1;
    exit;
  end;
 end;
end;
end;               

end.

