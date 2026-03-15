Unit udstatis;
 
Interface

Uses StdCtrls, udsort, Math, utypes, umathlog, Grids, umhs ;

Const

  MaxStats = 15;

TYPE

     TStatFunc = function( x : TpRealArray ; n : integer ) : real;

     TrealRow = array[ 1..MaxStats ] of real;

     TStab = array[ 1..MaxTerminals ] of Trealrow;

     StatRec = record
     end;
     TpStatRec = ^StatRec;


TcStatistics = class

        Constructor create;
        Destructor destroy; override;

        Procedure SetStatLabels;
        procedure SetStabRowCol( numrow, col : longint; value : double );

//        function MeanIntervalOfSeries( serid : longint; vmhs : tmhs  ) : double;

        Procedure OutPatStats( idnode : longint; var memo : tmemo );
        Procedure OutPatStatsSG( idnode : longint; SG : Tstringgrid );

        Function SUM( NumArray : TpRealArray; count : integer ) : real;

        Procedure TenthTiles( data : TpRealArray; num : integer;
                var decarr : tdectiles );

        {function Power( Number, Exponent: real ): real;}

        function median(   data : TpRealArray ; num : integer ) : real ;
        function mean(     data : TpRealArray ; num : integer ) : real ;
        function baseline( data : TpRealArray ; num : integer) : real ;

        {function medianPattab( data : TpPatTab ; num : integer ) : real ;}
        function meanPattab( data : TpPatTab ; num : longint ) : real ;              

        Function StdDev( data : TpRealArray ; num : integer ) : real ;
        function MaxDev( data : TpRealArray ; num : integer; midval : real ) : real ;
        Procedure MinMax( data : TpRealArray ; num : integer; var min, max : real );

        Function MODEof( data : TpRealArray ; num : integer ) : real ;

        function GetDensity( DensEstType : longint; Itvseries : tppattab; n, npoints, T : longint ) : real;

   Private

       Stab       : Tstab;
       Slabels    : array[ 1..MaxStats ] of String[ 20 ];

   public

      realtemp : TpRealArray;
end;

var

 RealVector : TpRealArray;

 vStatistics : TcStatistics;

 LenFreqTab : array[ 1..MaxTerminals, 1..2 ] of integer;

Implementation
uses  ubpfunctions, uvariables, Sysutils;

Constructor TcStatistics.create;
begin
 New( realvector );
 new( realtemp );
end;

Destructor TcStatistics.destroy;
begin
 dispose( realtemp );
 dispose( realvector );
 inherited destroy;
end;

procedure TcStatistics.SetStabRowCol( numrow, col : longint; value : double );
begin

 stab[ numrow, col ] := value;

end;

function TcStatistics.GetDensity( DensEstType : longint; Itvseries : tppattab; n, npoints, T : longint ) : real;
var x : double ;
begin
 getdensity := 999;
 {if DensEstType =  1 then Getdensity := 1 / xMedian( Itvseries, n );}
 if DensEstType =  2 then begin
   x := MeanPattab( Itvseries, n );
   if x > 0 then Getdensity := 1 / x else GetDensity := 99;
  end;
 if DensEstType = 3 then Getdensity := npoints / T;
end;


procedure TcStatistics.SetStatLabels;
begin
Slabels[ 1 ] := 'MEAn';
Slabels[ 2 ] := 'MEDian';
Slabels[ 3 ] := 'STD';
Slabels[ 4 ] := 'STD/MEA';
Slabels[ 5 ] := 'Min';
Slabels[ 6 ] := 'Max';
Slabels[ 7 ] := 'Max-Min';
Slabels[ 8 ] := 'MD/STD';
Slabels[ 9 ] := 'MD/MED';
{Slabels[ 10] := 'p        ';}
Slabels[ 11 ] := 'Forwards';
Slabels[ 12 ] := 'Backward';
Slabels[ 13 ] := 'd1      ';
Slabels[ 14 ] := 'd2      ';
Slabels[ 15 ] := 'p       ';
end;



function TcStatistics.SUM( NumArray : TpRealArray; count : integer ) : real;
var i : integer;
    tot : real;
begin
Sum := 0;
tot := 0.0;
if count > 0 then for i := 1 to count do tot := tot + NumArray^[i] ;
sum := tot;
end;

(*
function TcStatistics.Power( Number, Exponent: real ): real;
begin

   if Number > 0.0 then                                 {Mod. #1}
      Power := exp( Exponent * ln(Number) )
   else                                               {Mod. #1,2}
      Power := 0.0                                    {Mod. #1,3}
end;
*)


function TcStatistics.mean( data : TpRealArray ; num : integer ) : real ;

{ See also MODEof, Median, MidRange, StdDev, Stats }

var
   t   : integer;
   avg :real;

begin

mean := -999;

if num <= 0 then begin
 writeln( 'mean: num <= 0 ');
 exit;
end;

   avg := 0;

   for t := 1 to num do avg := avg + data^[ t ] ;
   mean := avg / num ;

end;

function TcStatistics.meanPatTab( data : TpPattab ; num : longint ) : real ;

{ See also MODEof, Median, MidRange, StdDev, Stats }

var
   t   : longint;
   avg : longint;

begin
meanpattab := -1;
if num <= 0 then begin
 writeln('MeanPatTab num=' + inttostr( num ));
 exit;
end;

   avg := 0;

   for t := 1 to num do avg := avg + data^[ t ] ;

   if num > 0 then meanpattab := avg / num ;

end;

function TcStatistics.BaseLine( data : TpRealArray ; num : integer ) : real ;

{ See also MODEof, Median, MidRange, StdDev, Stats }

begin

 BaseLine := data^[1] / data^[2] ;

end ;



function TcStatistics.MaxDev( data : TpRealArray ; num : integer; midval : real ) : real ;

{ See also MODEof, Median, MidRange, StdDev, Stats }

var
   t   : integer;
   x   : real;

begin

maxdev := -99999;

if num <= 0 then exit;

x := Abs( data^[1] - midval );

   for t := 1 to num do

    if Abs( data^[ t ] - midval ) > x then x := Abs( data^[ t ] - midval );

MaxDev := x ;

end;

procedure TcStatistics.MinMax( data : TpRealArray ; num : integer; var min, max : real );

{ See also MODEof, Median, MidRange, StdDev }

var
   i   : integer;

begin

   min := 65000.00;
   max := -min;

   for i := 1 to num do begin

                         if Data^[ i ] < min then min := Data^[i];
                         if Data^[ i ] > max then max := Data^[i];

                        end;
end;

procedure TcStatistics.TenthTiles( data : TpRealArray; num : integer;
              var decarr : tdectiles );
var

   t  : integer;
   x, y         : real;
begin

{Writeln('TenthTiles: n =', num );}

for t := 1 to 10 do decarr[ t ] := -99.0 ;

{for t := 1 to 10 do write( decarr[ t ] :12:7 ) ; writeln;}

if num < 10 then exit;

x := 0.0 ;

for t := 1 to num do realtemp^[ t ] := Data^[ t ] ;

SortSIR( realtemp , num );

REPEAT

    x := x + 0.1 ;

    y := x * {rof(} num {)};

   if int( y ) < 1 then exit;

   decarr[ round( x * 10.2 ) ] := realtemp^[ round( x *  num )  ]

UNTIL x > 0.95 ;
end;


function TcStatistics.median( data : TpRealArray ; num : integer ) : real ;
{ See also Mean, StdDev, MODEof, MidRange .. }
var t, mid      : integer;
begin

   median := -99999;

   if num < 1 then exit;

   for t := 1 to num do realtemp^[ t ] := Data^[ t ] ;

   SortSIR( realtemp , num );

   if odd(num) then
      Median := realtemp^[(num + 1) div 2]
   else
      begin
         Mid    := num div 2;
         Median := (realtemp^[Mid] + realtemp^[Mid + 1]) / 2.0
      end;

end;



function TcStatistics.StdDev( data : TpRealArray ; num : integer ) : real ;

{ See also Mean, MODEof, Median, MidRange .. }


var

   t   : integer;
   std, avg : real;

BEGIN

StdDev := -1.0;

if num < 2 then begin
 writeln( 'mean: num < 2 ');
  exit;
end;

  avg := Mean( data, num );

  std := 0.0 ;

  for t := 1 to num do std := std + (( Data^[ t ] - avg ) * Data^[ t ] - avg ) ;

  std := std / num-1 ;

  StdDev := Sqrt( std );

END;

function TcStatistics.MODEof( data : TpRealArray ; num : integer ) : real ;

{ See also Mean, Median, StdDev , MidRange }


var
    t, w, count, oldcount : integer;
    md, oldmd : real;

begin

  oldmd := 0; oldcount := 0;

  for t := 1 to num do
  begin

   md := Data^[ t ] ;
   count := 1;

   for w := t+1 to num do
    if md = Data^[ w ] then count := count + 1;

   if count > oldcount then
   begin
     oldmd := md;
     oldcount := count;
   end;
  end;
   MODEof := oldmd ;
end;   

(*
  function TcStatistics.MeanIntervalOfSeries( serid : longint; vmhs : tmhs ) : double;
  var n : longint;
  begin
   vmhs.InterOfSER( serid, RealTemp, n );
   MeanIntervalOfSeries := Mean( RealTemp, n );
  end;
*)



Procedure TcStatistics.OutPatStats( idnode : longint; var memo : tmemo );
var i, j: longint;  x : string;
begin

SetStatlabels;

memo.lines.clear;

     for j := 1 to 9 do begin

       x := Slabels[ j ] ;

       for i := 1 to bp[idnode]^.len-1 do begin
         if length( x + floattostr( Stab[ i, j ] )) > 250 then begin
           memo.lines.add( x );
           x := '';
         end;
         x := x + floattostr( Stab[ i, j ] );
       end;

       if length(x) > 0 then memo.lines.add( x );

     end;
end;



Procedure TcStatistics.OutPatStatsSG( idnode : longint; SG : Tstringgrid );
var i, j: longint;
begin

SetStatlabels;

sg.colcount := bp[idnode]^.len;
SG.rowcount := 10;

with sg do
 for j := 1 to rowcount-1 do
 begin

  cells[ 0, j ] := Slabels[ j ] ;

  for i := 1 to colcount-1 do cells[ i, j ] := floattostr( Stab[ i, j ] );

 end;
end;



initialization
 vStatistics := TcStatistics.create;
finalization
 vStatistics.free;
end.
