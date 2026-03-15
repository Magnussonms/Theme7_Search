unit upointtools;
// independent

interface

uses Types, Graphics, windows, utypes, Classes, ExtCtrls;

procedure SetPoint( var point : Tpoint; x, y : integer );

procedure GetPoint_XY( point : Tpoint; var x, y : integer );

procedure SetNrandomPoints( var xpoints : tpoints; npoints, maxx, maxy : integer );
procedure GenerateRandomPoints( npoints, xmax, ymax : integer; var points : Tpoints);
procedure Points2StringList( points : Tpoints; list : Tstrings );

procedure GetPointsMinMax( xpoints : tpoints; var xmin, ymin, xmax, ymax : integer );

procedure PointsToOrigin( var xpoints : tpoints );

procedure GetPointsRect( xpoints : tpoints; var rect : Trect );

procedure CopyPoints1ToPoints2( points1 : tpoints; var points2 : tpoints );

function CofTriangle( a, b : double ) : double;
function PointDistance( a, b : tpoint ) : double;
function xyPointDistance( x1, y1, x2, y2 : double ) : double;

function  PathLineLength( points : Tpoints ) : double;

//------------------------------------
// Graphical routines
//

procedure DrawPolyPoints( canv : tcanvas; xpoints : tpoints; length, height : integer; dottype : char );

procedure DrawGradedPathSegment( canv : Tcanvas ; var start : double ; totpathlinelength : integer ;
                          x1, y1, x2, y2, segno : integer  );

procedure DrawGradedPolyLine( xpoints : tpoints; canvas : Tcanvas );

procedure Drawgraded( canv : tcanvas; x1, y1, x2, y2 : integer );

//------------------------------------

procedure ProbDrawPoint( canvas : tcanvas; prob : double; x, y : integer; pointsize : integer );

//------------------------------------

//var  points : tpoints;

var start : double;

implementation
uses SysUtils, Math, dialogs;

procedure CopyPoints1ToPoints2( points1 : tpoints; var points2 : tpoints );
var i : integer;
begin

 setlength( points2, high( points1 )+1 );

 for i := 0 to high( points1 ) do points2[i] := points1[i];

end;


procedure SetPoint( var point : Tpoint; x, y : integer );
begin
  point.x := x;
  point.y := y;
end;

procedure GetPoint_XY( point : Tpoint; var x, y : integer );
begin
  x := point.x ;
  y := point.y ;
end;

procedure DrawPolyLine( xpoints : tpoints; canvas : Tcanvas; xwidth : integer; colo : Tcolor );
begin
 with canvas do
 begin
  pen.width := xwidth;
  pen.color := colo;
  polyline( xpoints );
 end;
end;

procedure DrawGradedPolyLine( xpoints : tpoints; canvas : Tcanvas );
var i,  totlinlen : integer; start : double;
begin
 start := 0;
 totlinlen :=  round( PathLineLength( xpoints )); 

 for i := 0 to high( xpoints )-1 do
 with xpoints[i] do Drawgraded( canvas, x, y, xpoints[ i+1 ].x, xpoints[ i+1 ].y );

end;

procedure SetNrandomPoints( var xpoints : tpoints; npoints, maxx, maxy : integer );
var i : integer;
begin

  randomize;

  setlength( xpoints, npoints );

  for i := 0 to npoints-1 do SetPoint( xpoints[ i ], random( maxx ), random( maxy ) );

end;

procedure GetPointsRect( xpoints : tpoints; var rect : Trect );
var i : integer;
begin
with rect do
begin
 if length( xpoints ) = 0 then exit;

  rect.Left   := xpoints[0].X;
  rect.Right  := xpoints[0].x;
  rect.Bottom := xpoints[0].Y;
  rect.Top    := xpoints[0].Y;

 for i := 0 to high( xpoints ) do
 with rect, xpoints[i] do
 begin

   if x < left   then left   := x;
   if y < bottom then bottom := y;

   if x > right  then right   := x;
   if y > top    then top     := y;

  end;
 end;
end;


procedure GetPointsMinMax( xpoints : tpoints; var xmin, ymin, xmax, ymax : integer );
var i : integer;
begin

 if length( xpoints ) = 0 then exit;

  xmin   := xpoints[0].X;
  ymin   := xpoints[0].Y;

  xmax   := xpoints[0].x;
  ymax   := xpoints[0].Y;

 for i := 0 to high( xpoints ) do
 with xpoints[i] do
 begin
 
   if x < xmin   then xmin   := x;
   if y < ymin   then ymin   := y;

   if x > xmax   then xmax   := x;
   if y > ymax   then ymax   := y;

  end;

end;

{
procedure GetPointsMinMax( xpoints : tpoints; var xmin, ymin, xmax, ymax : integer );
var i : integer;
begin

 if length( xpoints ) = 0 then exit;

  xmin   := xpoints[0].X;
  ymin   := xpoints[0].Y;

  xmax   := xpoints[0].x;
  ymax   := xpoints[0].Y;

 for i := 0 to high( xpoints ) do
 with xpoints[i] do
 begin

   if x < xmin   then xmin   := x;
   if y < ymin   then ymin   := y;

   if x > xmax   then xmax   := x;
   if y > ymax   then ymax   := y;

  end;

end;
 }

procedure PointsToOrigin( var xpoints : tpoints );
var i, xlow, ylow, xhi, yhi : integer;
begin

GetpointsMinMax( xpoints, xlow, ylow, xhi, yhi );

for i := 0 to high( xpoints ) do
with xpoints[i] do
begin
 x := x - xlow;
 y := y - ylow;
end;

end;

procedure DrawPolyPoints( canv : tcanvas; xpoints : tpoints; length, height : integer; dottype : char );
var i : integer;
begin
for i := 0 to high( xpoints ) do
with xpoints[i] do
begin
  if lowercase( dottype ) = 'e' then canv.ellipse( x - (length div 2), y -(height div 2), x + (length div 2), y +(height div 2));
  if lowercase( dottype ) = 'r' then canv.rectangle( x - (length div 2), y -(height div 2), x + (length div 2), y +(height div 2));
 end;
end;


{procedure FitPointsToRect( var xpoints : Tpoints; rect : trect );
var i : integer; xlow, ylow, xhi, yhi : integer;
begin

if high( xpoints ) < 1 then exit;
if high( gridpoints ) < 1 then exit;

GetPointsMinMax( gridpoints, xlow, ylow, xhi, yhi );

for i := 0 to high( xpoints ) do
with xpoints[i] do
begin
  x := leftmar + round( x * ((rect.Right - leftmar - rightmar )   / xhi ) );
  y := topmar  + round( y * (( rect.bottom - topmar - bottommar ) / yhi ) ) ;
end;

end;}

function CofTriangle( a, b : double ) : double;
begin

 result := sqrt( (a*a) + (b*b) );

end;

function PointDistance( a, b : tpoint ) : double;
var dx, dy : double;
begin

 dx := abs( a.X - b.X );
 dy := abs( b.Y - b.Y );
 
 result := sqrt( (dx*dx) + (dy*dy) );

end;

function xyPointDistance( x1, y1, x2, y2 : double ) : double;
var dx, dy : double;
begin

 dx := abs( X1 - X2 );
 dy := abs( y1 - Y2 );
 
 result := sqrt( (dx*dx) + (dy*dy) );

end;

function PathLineLength( points : Tpoints ) : double;
var i: integer; tot : double;
begin

 tot := 0;
 result := tot;

 if length( points ) < 2 then exit;

 for i := 0 to high( points )-1 do
  with points[i] do
   tot := tot + CofTriangle( abs( x - points[i+1].x), abs( y - points[i+1].y ));

  result := tot;

end;


procedure Drawgraded( canv : tcanvas; x1, y1, x2, y2 : integer );
var i, x, y, sign, k : integer;
b, lastX, lastY, p : double;
begin

  canv.textout( x1, y1, 'a' {inttostr( segno )});
  canv.textout( x2, y2, 'b' {inttostr( segno )});

  x := x1;
  y := y1;

  if ( x1 - x2 ) = 0 then exit;

  b := ( y1 - y2 ) / ( x1 - x2 );
//  if y2 < y1 then b := -abs(b);  

  with canv do
  begin
   moveto( x1, y1 );
   //lineto( x2, y1 + round( (x2-x1) * b ) );
  end;


  if x1 < x2 then sign := 1 else sign := -1;

  lastX := x1;
  lastY := y1;

  i := x1-1;
  k := 0;
  while ( i <> x2 ) do
  begin

     i := i + sign;

     x := i;

     inc( k );
     y := y1 + round( k * (b * sign) );

   //  start := start + CofTriangle( abs( lasty - y ), abs( lastx - x ));

   //  p := ( start / 100{totpathlinelength} );

     canv.Pen.Width := 2;
    { if random >=  0  then
     begin }
      canv.ellipse( x-1, y-1, x+1, y+1 ) ;
     //end;

     lastX := x;
     lastY := y;

   end;

 // canv.textout( x, y, 'stop' {inttostr( segno )});   
end;

procedure GenerateRandomPoints( npoints, xmax, ymax : integer; var points : Tpoints);
var i : integer;
begin
setlength( points, 2 +random( npoints ) );
for i := 0 to high( points ) do
 with points[i] do
 begin
  x := random( xmax );
  y := random( ymax );
 end;
end;

procedure Points2StringList( points : Tpoints; list : Tstrings );
var i : integer;
begin
list.clear;
for i := 0 to high( points ) do
 with points[ i ] do
  list.Add( inttostr( i+1 ) + '=   ' + inttostr( x ) + ', ' + inttostr( y ));  
end;

procedure ProbDrawPoint( canvas : tcanvas; prob : double; x, y : integer; pointsize : integer );
var w : integer;
begin
with canvas do
if random > prob then
begin
  w := pointsize div 2;
  if w < 1 then w := 1;
  canvas.ellipse( x-w, y-w, x+w, y+w ) ;
 end;
end;



procedure DrawGradedPathSegment( canv : Tcanvas ; var start : double ; totpathlinelength : integer ;
                                 x1, y1, x2, y2, segno : integer  );
var i : integer;  dx, dy, p, a, b : double;
xlow, ylow, xhi, yhi : integer;
begin

 a := 0;

  xlow := min( x1, x2 );
  ylow := min( y1, y2 );

  xhi := max( x1, x2 );
  yhi := max( y1, y2 );

  dy := y2 - y1;
  dx := x2 - x1;

  if dx = 0 then exit;

  b := dy / dx;

 with canv do
 begin
  pen.Color := clred;

  Drawgraded( canv, x1, y1, x2, y2 );
 end;
end;

end.
