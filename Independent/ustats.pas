unit ustats;
// independent

interface

uses udynsort, types, utypes, udsort, DB, {DBTables,} TdbDataSet, Classes ;

function MyMeanAndStdDev( zz : tdoubledynarray; var xmean, xstd : extended  ): boolean;

function myintpower( base, power : integer ) : integer;

function PofComb( combarr : tintegerdynarray; piarr : Textendeddynarr ): extended;

Procedure GetpStats( kind : byte; idx : longint; var xMean, xMedian, xstd, xMin, xMax : double);

Procedure GetLevelpStats( currlev : longint;  xMean, xMedian, xstd, xMin, xMax : double);

function mediandyn( data : tdoubledynarray ) : double;
function median(   data : TpRealArray ; num : integer ) : double ;
function Median22( const SortedX: tintegerdynarray ): Extended;
function mean2(     data : TpRealArray ; num : integer ) : double ;

procedure Stats( var NumArray: TpRealArray; Count: integer; var sum, Mean,
            Median, StanDev, MinValue, MaxValue: extended);

implementation
uses umystatsandstrings, urawdata, ubpfunctions, uvariables,  SysUtils, udynlists, math, {ststat,} dialogs ;

var doubletemp : TpRealArray;


function MyMeanAndStdDev( zz : tdoubledynarray; var xmean, xstd : extended  ): boolean;
var i : integer; q : textendeddynarr;
begin
result := false;
try

  xmean := -1;
  xstd := 0;
  if length( zz ) < 1 then exit;

  setlength( q, length( zz ) );

  xmean := zz[ 0 ];

  if length( zz ) > 1 then
  begin
   for i  := 0 to High( zz ) do
     q[ i ] := zz[ i ] ;

    MeanAndStdDev( q, xmean, xstd );
  end;

except
 exit
end;
result := true;
end;


function myintpower( base, power : integer ) : integer;
var i : integer;
begin
  result := 1;
  for i := 1 to power do
     result := result * base;
end;

function PofComb( combarr : tintegerdynarray; piarr : Textendeddynarr ): extended;
var i, j :integer; pz : Textendeddynarr; px : extended;
begin
result := -1;
try
  try

   setlength( pz, length( piarr ));
   for i := 0 to high( piarr ) do
     pz[ i ] := piarr[ i ];

   px := 0;
   if length( combarr ) > 0 then
   for I := 0 to high( combarr ) do
   begin
    if px = 0
     then px := pz[ combarr[ i ]-1  ]
     else px := px * pz[ combarr[ i ]-1 ];
     pz[ combarr[ i ]-1 ] := -1;
   end;

   for i := 0 to high( pz ) do
   if pz[ i ] > -1 then
    if px = 0
     then px := ( 1 - pz[ i ] )
     else px := px * ( 1 - pz[ i ] );

   result := px;

  finally
    finalize( pz );
  end;
except
 exit
end;
end;

function mean2( data : TpRealArray ; num : integer ) : double ;

{ See also MODEof, Median, MidRange, StdDev, Stats }

var
   t   : integer;
   avg :double;

begin

mean2 := -999;

if num <= 0 then begin
// showmessage( 'mean: num <= 0 ');
 exit;
end;

   avg := 0;

   for t := 1 to num do avg := avg + data^[ t ] ;
   mean2 := avg / num ;

end;

function median( data : TpRealArray ; num : integer ) : double ;
{ See also Mean, StdDev, MODEof, MidRange .. }
var t, mid      : integer;
begin

   median := -99999;

   if num < 1 then exit;

   for t := 1 to num do doubletemp^[ t ] := Data^[ t ] ;

   SortSIR( doubletemp , num );

   if odd(num) then
      Median := doubletemp^[(num + 1) div 2]
   else
      begin
         Mid    := num div 2;
         Median := (doubletemp^[Mid] + doubletemp^[Mid + 1]) / 2.0
      end;

end;

function mediandyn( data : Tdoubledynarray ) : double ;
{ See also Mean, StdDev, MODEof, MidRange .. }
var t, mid      : integer;  temp : Tdoubledynarray;
begin
result := -99999;

   if length( data ) < 1 then exit;

   if length( data ) = 1 then
   begin
     result := data[ 0 ];
     exit;
   end;

   temp := copy( data, 0, length( data ));

 //  SortSIR( doubletemp , num );

   SorTDoubleDynArray( data );

try
   if odd(length(data)) then
      result := temp[(length(data) {+ 1}) div 2]
   else
      begin
         Mid    := length(data) div 2;
         result := (temp[Mid-1] + temp[Mid]) / 2.0
      end;
except
  exit
end;

end;

function Median22(const SortedX: tintegerdynarray ): Extended;
var N: Integer;
begin
result := -maxint;

     N := High (SortedX) + 1;
     if N <= 0 then exit;

     if N = 1 then
          Result := SortedX [0]
     else if Odd (N) then
          Result := SortedX [N div 2]
     else
          Result := (SortedX [N div 2 - 1] + SortedX [N div 2]) / 2;

end;



function AllIdentical( x : TpRealArray; count : integer ) : boolean;
var i : integer; z : extended;
begin
result := false;

 if count > 0 then
  for i := 0 to count-1 do
   if x[ i ] <> x[ 0 ] then exit;

result := true;
end;


procedure Stats( var NumArray: TpRealArray; Count: integer; var Sum, Mean,
                Median, StanDev, MinValue, MaxValue: extended );
var
   J, K, Mid           : integer;
   Temp                : double;                          {Mod. #1}
   ValueSum, SquareSum : double;
begin
{   write('In STATS: count =',count,'    array=' ); readln;
   for j := 1 to count do writeln( NumArray^[ j ] :5:5 ); readln; }

   sum     := 0;
   mean    := 0;
   median  := 0;
   standev := 0;
   minvalue:= 0;
   maxvalue:= 0;

   if Count < 1 then  exit;

   for J := 2 to Count do
   begin
         Temp := NumArray^[J];
         K    := J - 1;
         while ( K > 0 ) and  (Temp < NumArray^[ K ] )  do
            begin
               NumArray^[ K + 1 ] := NumArray^[ K ];
               K := K - 1
            end;
         NumArray^[K + 1] := Temp
      end;

   ValueSum  := 0.0;
   SquareSum := 0.0;
   for J := 1 to Count do
      begin
         ValueSum  := ValueSum + NumArray^[ J ];
         SquareSum := SquareSum + sqr( NumArray^[ J ] )
      end;
   MinValue := NumArray^[1];
   MaxValue := NumArray^[Count];
   if odd(Count) then
      Median := NumArray^[(Count + 1) div 2]
   else
      begin
         Mid    := Count div 2;
         Median := (NumArray^[Mid] + NumArray^[Mid + 1]) / 2.0
      end;
   Mean := ValueSum / Count;

   if ( Count = 1 ) or AllIdentical( numarray, count ) then
      StanDev := 0.0
   else
      if  (SquareSum - Count * Mean * Mean) / (Count - 1) > 0.0 then
      StanDev := sqrt( (SquareSum - Count * Mean * Mean) / (Count - 1) );

   sum := valuesum;   
end;

Procedure GetpStats( kind : byte; idx : longint; var xMean, xMedian, xstd, xMin, xMax : double);
var  valuearr : tdoubledynarray;
Procedure xxx( px : branch );
begin
if px <> nil then
 with px^ do
 begin
   if left <> nil then xxx( left );
   if ( id > nprim ) then
   with bp[ id ]^ do
   begin
    if kind = 0 then adddouble( valuearr, node_p );
    if kind = 1 then adddouble( valuearr, cpf + cpb );
   end;
   if right <> nil then xxx( right );
 end;
end;
Begin
try

  finalize( valuearr );

  xxx( bp[ idx ] );

  xMean   := Mean( valuearr );
 // xMedian := ststat.Median( valuearr );
  xmin    := MinValue( valuearr );
  xmax    := MaxValue( valuearr );

  xstd := 0;
  if length(valuearr) > 1 then
   if xmax > xmin then
    xStd := Stddev( valuearr );

  finalize( valuearr );

except
  exit;
end;
end;

Procedure GetLevelpStats( currlev : longint;  xMean, xMedian, xstd, xMin, xMax : double);
var valuearr : tdoubledynarray; I: Integer;
begin
try

  finalize( valuearr );

  for i := nprim+1 to nnodes do
   with bp[ i ]^ do
    if level = currlev then
     adddouble( valuearr, node_p );

  xMean   := Mean( valuearr );
 // xMedian := ststat.Median( valuearr );
  xmin    := MinValue( valuearr );
  xmax    := MaxValue( valuearr );

  xstd := 0;
  if length(valuearr) > 1 then
   if xmax > xmin then
    xStd := Stddev( valuearr );

  finalize( valuearr );

except
  exit;
end;
end;


initialization

   new( doubletemp );

finalization

   dispose( doubletemp );

end.
