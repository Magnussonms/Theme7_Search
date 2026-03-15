unit uPQ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart, vcltee.DbChart,
  Data.DB;


const maxa = 100;

type
  Tfpq = class(TForm)
    DBChart1: TDBChart;
    DBChart2: TDBChart;
    Series3: TPointSeries;
    Series4: TPointSeries;
    Series5: TPointSeries;
    Series2: TPointSeries;
    Series1: TPointSeries;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public

 end;

var
  fpq: Tfpq;
  arr : array[ 0..maxa ] of integer;

  ciarr : array[1..300, 1..2 ] of integer;
  nci : integer;

  Eprobarr : array[ 1..200 ] of double;
  ne        : integer;

implementation
uses urawdata, uobspertools, ubpfunctions, utruth, uio24, uvariables, utypes, Math;

{$R *.dfm}

function GetPQc( r : branch; lim : integer ) : double;
var px : double;
  procedure xGetPQc( rr : branch);
  begin
   if rr <> nil then
   with rr^ do
   begin
    if left  <> nil then xgetpqc( left );

     if id > lim then
     begin
      if px = -1 then px := node_p else px := px * node_p;
     end;

    if right <> nil then xgetpqc( right );

   end;
  end;
begin
px := -1;

 xgetpqc( r );

result :=  px;

end;

procedure GetCIs(  root : branch; lim : integer );
  procedure xx( p : branch);
  begin
  if p <> nil then
   with p^ do
   begin
    if left <> nil then xx( left );
    if id > lim then
    begin
     inc( nci );
     ciarr[ nci, 1 ] := bd1;
     ciarr[ nci, 2 ] := bd2;
    end;
    if right <> nil then xx( right );
   end;
  end;
begin
 nci := 0;
 fillchar( ciarr, sizeof(ciarr), 0 );
 xx( root );
end;


procedure GetEprobs(  root : branch; lim, tottime : integer );
  procedure xx( p : branch);
  begin
  if p <> nil then
   with p^ do
   begin
    if left <> nil then xx( left );
    if id <= lim then
    begin
     inc( ne );
     Eprobarr[ ne ] := NofNode(id) / tottime;
    end;
    if right <> nil then xx( right );
   end;
  end;
begin
 ne := 0;
 fillchar( Eprobarr, sizeof(Eprobarr), 0 );
 xx( root );
end;

function IntervalLenOf( a, b : integer ): integer;
begin
 result := b - a + 1;
end;

function GetPQa( id : integer ) : double;
var i: integer; qw, z : double;
begin

result := 99;
qw := 0;

//with vtsp do
begin

  GetCIs( bp[ id ], Nprim );
  GetEprobs(  bp[ id ], Nprim, fGetObsTime );

end;

if ne <> nci+1 then
begin
 showmessage('GetPQa error');
 exit;
end;

for i := 2 to ne do
begin
 z := Eprobarr[ i ] * IntervalLenOf( ciarr[ i-1, 1 ], ciarr[i-1, 2 ] );
 if i = 2
  then qw := z
  else qw := qw * z;
end;

result := power( qw, NofNode(id));

end;


procedure GetPQRoundlogs( sel : char );
var i : integer; pp, sum: extended;
begin
fillchar( arr, sizeof(arr), 0 );
sum := 0;
pp := 0;
//if assigned( vtsp ) then
//with vtsp do
if patternsfound then
begin
 for i := nprim+1 to nnodes do
 if IsSelected( i ) then
 //if bp[i]^.level > 1 then
 begin
  if sel = 'c' then pp := GetPQc( bp[ i ], nprim ) ;
  if sel = 'a' then pp := GetPQa( i  ) ;
  if pp > 0 then pp := log10( pp ) else pp := 100;
  inc( arr[ round( abs(pp) ) ] ) ;
 end;
end;
end;

procedure Tfpq.FormShow(Sender: TObject);
var i : integer; pp1, pp2 : double; val1, val2 : integer;
begin

GetPQroundlogs( 'a' );
val1 := 0;
val2 := 0;

with dbchart1 do
begin
 series[ 0 ].clear;
 for i := 1 to 99 do
  if (arr[i] > 0) then Series[0].AddXY( i, arr[ i ] );
 update;
end;

GetPQroundlogs( 'c' );

with dbchart1 do
begin
 series[ 1 ].clear;
 for i := 1 to 99 do
  if (arr[i] > 0)  then Series[1].AddXY( i, arr[ i ] );
 update;
end;


with dbchart2 do
begin

   series[0].clear;
   series[1].clear;
   series[2].clear;

//   if assigned( vtsp ) then
//   with vtsp do
   if patternsfound then
   begin
    for i := nprim+1 to nnodes do
    if IsSelected( i ) then
    begin

     pp1 :=  GetPQa( i  );

     if (pp1 > 0) then
     begin
      val1 := round( abs( log10( pp1 )));
      series[0].AddXY( bp[i]^.level, val1 );
     end;

     pp2 := GetPQc( bp[i], nprim  );
     if ( pp2 > 0 ) then
     begin
      val2 := round( abs( log10( pp2 )));
      series[1].AddXY( bp[i]^.level, val2 );
     end;


     if (pp2 > 0 ) and ( pp1 > 0 ) then
      series[2].AddXY( bp[i]^.len, round( abs( val1 -val2 )) );

    end;
   end;
   update;
end;
end;

end.

