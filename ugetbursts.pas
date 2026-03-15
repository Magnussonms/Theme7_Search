unit ugetbursts;

interface

uses types, utypes, SysUtils, Forms;

Function RandomSerId2DynIntarr( var SimpleSer : TIntegerDynArray ) : boolean;

function SearchForBursts( idser : integer ) : boolean;

Function BurstSimple2Double( d2 : integer; A : TIntegerDynArray ; var indexdoubleser, doubleser :  tmpp;
         var minburstlen, maxburstlen : integer; var intradists, extradists, burstlengths : tdoubledynarray ) : integer;

var

 xintrabursts, xextrabursts, xburstlengths : TDoubleDynArray;

 xdoubleser, xindexdouble : tmpp;

implementation
uses umpmtfunctions, udyntools, udynsertools, Classes, uvariables,
usertools, Graphics, ExtCtrls, uburstdetector, dialogs, Math, udsort,
udistri, udistandtest; {ubintest2011,}

var xA, xB : TIntegerDynArray;

procedure DrawPointProcess(APaintBox: TPaintBox; const XMPP: tmpp; XScale, YScale: Integer; AColor: TColor; LineWidth: Integer);
var
  seriesIndex, pointIndex, x, y, baseline: Integer;
begin
  if APaintBox = nil then
    Exit;

  APaintBox.Canvas.Brush.Color := clWhite;
  APaintBox.Canvas.FillRect(APaintBox.ClientRect);
  APaintBox.Canvas.Pen.Color := AColor;
  APaintBox.Canvas.Pen.Width := LineWidth;

  baseline := APaintBox.ClientHeight - 10;
  for seriesIndex := 0 to High(XMPP) do
    for pointIndex := 0 to High(XMPP[seriesIndex]) do
    begin
      x := 10 + Round(XMPP[seriesIndex, pointIndex] * XScale);
      y := baseline - (seriesIndex * Max(YScale, 1) * 8);
      APaintBox.Canvas.MoveTo(x, baseline);
      APaintBox.Canvas.LineTo(x, y);
    end;
end;

Function BurstSimple2Double( d2 : integer; A : TIntegerDynArray ; var indexdoubleser, doubleser :  tmpp;
         var minburstlen, maxburstlen : integer; var intradists, extradists, burstlengths : tdoubledynarray ) : integer;
var i, j, n, k, kk, w, iintra, iextra, nbursts : integer; ongoing : boolean;
begin
result := 0;

// input error checks:
if ( d2 < 0 ) then
begin
 //('d2 < 0' );
 exit;
end;

if not assigned( A ) then
begin
 //('not assigned( A )' );
 exit;
end;

if length( A ) < 2 then
begin
// showmessage('length( A ) < 2' );
 exit;
end;
//end input error checks


// indexdoubleser: holds the b_e indices of bursts in some u_series
finalize( indexdoubleser );
setlength( indexdoubleser, 2, 10000 );  // overkill, should be less than the length of the u_series (A)
for i := 0 to high( indexdoubleser ) do
 for j := 0 to high( indexdoubleser[i] ) do
    indexdoubleser[ i, j ] := -1;

// burstlengths: holds the number of points in each burst
nbursts:=0;
finalize(  burstlengths );
setlength( burstlengths, 10000 );  // overkill, should be less than the length of the u_series (A)

//Get burst b_e index pairs into indexdoubleser[ , ] and store the number of of each burst in burstlengths[]
ongoing := false;
w       := 0;
n       := 0;
nbursts := 0;
minburstlen := maxint;
for i := 0 to high( A )-1 do
begin

  kk := A[ i+1 ] - A[ i ];

  if ( kk > d2 ) then
  begin
   if ongoing then {burst finished}
   begin
    indexdoubleser[ 1, n ] := i ; //A[ i ];
    if ( w <> ( indexdoubleser[ 1, n ] - indexdoubleser[ 0, n ] ) +1)
     then showmessage(inttostr( w ) + ' <> ' + inttostr( indexdoubleser[ 1, n ]  - indexdoubleser[ 0, n ]  +1));
    inc( n );
    if w < minburstlen then minburstlen := w;
    burstlengths[ nbursts ] := w;
    inc( nbursts );
   end;
   ongoing := false;
  end;

  if kk <= d2 then
  begin
   if n > high( indexdoubleser[0] ) then showmessage('n > high( indexdoubleser[0] )');
   if n <= high( indexdoubleser[0] ) then
   begin
    if not ongoing then
    begin
     indexdoubleser[ 0, n ] := i; //A[ i ];
     w := 1;
    end;
    indexdoubleser[ 1, n ] := i+1 ; // A[ i+1 ];
    inc( w );
    if w > maxburstlen then maxburstlen := w;
   end;
   ongoing := true;
  end;

end;

if n <= high( indexdoubleser[0]) then
begin
 if ongoing then indexdoubleser[ 1, n ] := high( A ); //A[ high( A ) ];
 if w < minburstlen then minburstlen := w;
 burstlengths[ nbursts ] := w;
 inc( nbursts );
end;
setlength( indexdoubleser, 2, n );
setlength( burstlengths, nbursts );
if  minburstlen <> minvalue( burstlengths ) then
 showmessage( 'minbustlen <> minvalue( burstlengths )' );

//----------------------------
// get the intraburst distance distribution
iintra:=0;
finalize( intradists );
setlength( intradists, 10000 );
for i := 0 to n-1 do
 for j := indexdoubleser[ 0, i ] to indexdoubleser[ 1, i ]-1 do
 begin
    intradists[ iintra ] := A[ j+1 ] - A[ j ];
    if intradists[ iintra ] > d2 then
    begin
     showmessage('Errror in BurstSimple2Double: intradist[ iintra ] > d2');
    end;

    inc( iintra );
 end;
 setlength( intradists, iintra );
//-------------------------------

//----------------------------
(* 10.10.05
// get the extraburst distance distribution
iextra:=0;
finalize( extradists );
setlength( extradists, 10000 );
for i := 0 to n-1 do
 for j := indexdoubleser[ 1, i ] to indexdoubleser[ 0, i+1 ]-1 do
 begin
    extradists[ iextra ] := A[ j+1 ] - A[ j ];
    if extradists[ iextra ] <= d2 then
    begin
     showmessage('Errror in BurstSimple2Double:' + floattostr( intradists[ iintra ] ) + '  > ' + inttostr( d2 ));
    end;
    inc( iextra );
 end;
 setlength( extradists, iextra );
//-------------------------------
*)

setlength( doubleser, length( indexdoubleser ), length( indexdoubleser[0] ));
for i := 0 to high( indexdoubleser ) do
 for j := 0 to high( indexdoubleser[i] ) do
    doubleser[ i, j ] := A[ indexdoubleser[ i, j ] ];
result := n;
end;



Function RandomSerId2DynIntarr(  var SimpleSer : TIntegerDynArray ) : boolean;
var i : integer;
dummy, dummy2 : integer;
begin
 result := false;
 dummy := random( 30 ) +5;
 setlength( simpleser, dummy );
 simpleser[ 0 ] := random( 100 );

 dummy2 := 10 + random( 10000 );
 for i := 1 to high( simpleser ) do
 begin
  if random < 0.5
   then simpleser[ i ] := simpleser[i-1] + random( dummy2 ) + 1
   else simpleser[ i ] := simpleser[i-1] + random( dummy2 div 100 ) + 1;
 end;

 result := true;
end;


function BurstDists( A, B : TIntegerDynArray; var distser : TIntegerDynArray; xmindistance : Integer ) : boolean;
var i, j, dist, nd : longint;  arr : TIntegerDynArray;
begin

result := false;

if not assigned( A ) then
begin
 //showmessage('BurstDists: not assigned( A )');
 exit;
end;
if not assigned( B ) then
begin
 //showmessage('BurstDists: not assigned( B )');
 exit;
end;

if length( A ) < 1 then
begin
 //showmessage('BurstDists: length( A ) < 1');
 exit;
end;
if length( B ) < 1 then
begin
 //showmessage('BurstDists: length( B ) < 1');
 exit;
end;

result := true;

setlength( arr, Max( length( A ), length( B )));
nd := 0;
i := 0;
j := 0;
while ( i <= high( A ) ) and ( j <= high( B ) ) do
begin

 dist := ( B[ j ] - A[ i ] );

 if ( dist < 1 ) then
 begin
   inc( j )
 end
 else
 if (( i < high( A ) ) and ( B[ j ] - A[ i + 1 ] >= xmindistance  )) then
 begin
  inc( i )
 end
 else
 begin
   if dist >= 1 then
   begin
    arr[ nd ] := dist;
    inc( nd );
   end; 
   inc( i );
   inc( j )
  end
 end;

 if assigned( distser ) then finalize( distser );
 if not nd > 0 then
 begin
 // showmessage( 'BurstDists: not nd > 0');
  exit;
 end;

 setlength( distser, nd );
 for i := 0 to nd-1 do distser[ i ] := arr[ i ];

 result := nd > 0;
end;


Function GetDistFre( A, B : TIntegerDynArray; var xF : T2Dintegerdynarr ) : boolean;
var i : integer;  C : TIntegerDynArray;
begin
 result := false;

 if not BurstDists( A, B, C, 1 ) then
 begin
  //showmessage( 'BurstDists returns false');
  exit;
 end;

 if not DynInt2Fre( C, xF ) then
 begin
  //showmessage( 'DynInt2Fre returns false');
  exit;
 end;

 result := true;
end;

function xFoccs( F : T2Dintegerdynarr; a, b : longint ) : longint;
var i, mx : longint;
begin
result := -1;
if not assigned( F ) then exit;
if ( length( f ) < 1 ) then exit;
if ( a < b ) then exit;

mx := 0;
for i := a downto b do inc( mx, F[ i, 2 ] );

result := mx
end;

function SearchFastCIDyn( F : T2Dintegerdynarr; Bdens, crit : double;
                          na, mindistance : integer; var d1, d2, nab : integer; var p : double ) : boolean;
var i, Nabtemp, Lentemp : integer; ptemp : double;
begin
result := false;

ptemp := 999; p := 888; d1 := -1; d2 := -1; nab := -1;
if not assigned( f ) then exit;
if length( f ) < 1 then exit;
if ( na < 2 ) then exit;

 for i := 0 to high( f ) do
 begin
  nabtemp := xFoccs( F, high( f ), i );
  lentemp := F[ i, 1 ] +1;
  lentemp := lentemp - mindistance; // !!!!!!!!!!!!

   ptemp := GeneralTestESBPCSDaniel( na, nabtemp, 1. - power( 1.- bdens, lentemp ) {exp( -bdens * lentemp )} );

 //   ptemp := 1. - BinomDist( nabtemp, na, 1 - power( 1.- bdens, lentemp), true );

  if ptemp <= crit then
  begin
    p := ptemp;
    d1  := mindistance {0} {F[ 1, ivalcol ]};  //!!!!!!!!!!!!!!!
    d2  := F[ i, 1 ];
    nab   := nabtemp;
    result := true;
   // showmessage('significant');
    exit;
  end
 end
end;


function GetU_CI_and_stats( A : TIntegerDynArray; obsdur : integer ): boolean;
Var i, j : integer;
B : TIntegerDynArray;
var F : T2Dintegerdynarr;
var xd1, xd2, xnab, xdur, xburstpoints, burstminlen, burstmaxlen : integer;
xp : double;
intramean, extramean, minburstlength, meanburstlength : double;
list : tstringlist;
begin
result := false;

// Search for a Fast_CI between A and its copy in B:
setlength( B, length( A ));
for i := 0 to high( A ) do B[i] := A[i];
if not GetDistFre( A, B, F ) then exit;  //A to B distances stored in F

if SearchFastCIDyn( F, length( A ) / obsdur, strtofloat( fburstdetector.edit3.text ),
 length(A), 1, xd1, xd2, xnab, xp ) then
 begin // CI found
     if BurstSimple2Double( xd2, A, xindexdouble, xdoubleser, burstminlen, burstmaxlen, xintrabursts, xextrabursts, xburstlengths ) > 1 then
     begin // burst double series stored in ??
      intramean := mean( xintrabursts );  // mean burst ??
      extramean := mean( xextrabursts );  // mean ??
      meanburstlength := mean( xburstlengths ); //??
      minburstlength  := minvalue( xburstlengths ); //??
        if burstminlen <> minburstlength then showmessage('burstminlen <> minburstlength'); //error check

      // Display stat results
      with fburstdetector do
      begin
       edit4.text := floattostr( intramean );
       edit5.text := floattostr( extramean);
       //edit6.text := floattostr( intramean / extramean);
       edit7.text := floattostr( minburstlength );
       edit8.text := floattostr( meanburstlength );

       // show list of all burst durations and the number of points in each:
       list := tstringlist.create;
       //chart1.Series[0].Clear;
       //chart2.series[1].clear;
       for i := 0 to high( xdoubleser[0] ) do
       begin
        xdur         := xdoubleser[ 1, i ] - xdoubleser[ 0, i ];
        xburstpoints := xindexdouble[ 1, i ] - xindexdouble[ 0, i ] +1;
        list.add( inttostr( xdoubleser[ 0, i ] ) + ', ' + inttostr( xdoubleser[ 1, i ] )+
         '  dur=' + inttostr( xdur ) + '   npoints=' + inttostr( xburstpoints ));

        {with chart1 do
        begin
         title.text[0] := 'Burst Durations';
         series[0].addxy( xdoubleser[ 0, i ], xdur );
        end;

        with chart2 do
        begin
         title.text[0] := 'Burst Points';
         series[1].addxy( xdoubleser[ 0, i ], xburstpoints );
        end;}

       end;

       listbox1.Items.Assign( list );
       list.Free;
       showmessage('Found');

  end;
 end;
 end;
 result := true;
end;


Function SearchForBursts( idser : integer ) : boolean;
var i, j : integer;  E : Tdoubledynarray;
mvpp : tmpp;
begin
 result := false;

 if idser < 1 then exit;
 if idser > getnseries then exit;

 //RandomSerID2DynIntarr( A );
 SerID2DynIntarr( idser, xA );  // copy a u-series from MT to dynamic array A
 setlength( xB, length( xA ));
 for i := 0 to high( xA ) do xB[ i ] := xA[i]; // copy it to dynamic array B also

 // ???
 setlength( E, length( xA));
 for i := 0 to high( xA ) do E[ i ] := xA[i];
 //if median( E ) >= ( mean( E ) * 0.9) then exit;

 // Draw the u-series as an mpp
 setlength( xxmpp, 3 );
 setlength( xxmpp[0], length( xA ) );
 for i := 0 to high( xA ) do xxmpp[ 0, i ] := xA[i];
 fburstdetector.paintbox1.Show;
 DrawPointProcess( fburstdetector.paintbox1, xxmpp, 10, 1, clred, 1 );
 application.processmessages;
 //showmessage( inttostr( idser ) + '   length(A)=' + inttostr( length(A)));

 if not GetU_CI_and_stats( xA, maxintvalue( xA ) {temporary} ) then exit;

  //Drawing in fburstdetector.paintbox1 the burst (b_e) double series as mpp:
   if assigned( xxmpp ) then finalize( xxmpp );
   setlength( xxmpp, 3 );
      // copy raw u_series to mpp[0]
   setlength( xxmpp[0], length( xA ));
   for i := 0 to high( xA ) do xxmpp[ 0, i ] := xA[i];
      // copy burst d_series to mpp[1..2]
   for i := 0 to high( xdoubleser ) do // high double series is 1
   begin
     setlength( xxmpp[1+i], length( xdoubleser[i]));
     for j := 0 to high( xdoubleser[i] ) do
      xxmpp[ 1+i, j ] := xdoubleser[ i, j ];
   end;
   DrawPointProcess( fburstdetector.paintbox1, xxmpp, 10, 1, clred, 1 );
   application.processmessages;
//    showmessage('d2=' + inttostr( xd2 ) + '    nab=' + inttostr( xnab ));
   application.processmessages;

 result := true;
end;


end.
