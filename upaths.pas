unit upaths;
// independent

interface

uses windows, Graphics, utypes, types, StdCtrls, ExtCtrls, Classes;

const topmar    = 20;
      bottommar = 20;

 pathlinewidthbase = 9;

type

Tpaths = class
    constructor Create;
    destructor Destroy; override;

    procedure DrawGradedPath(  points : tpoints );
    procedure DrawPath( points : tpoints );

    procedure DrawPathWithIntensity( points : tpoints; gridseq : TIntegerDynArray );

    procedure DrawPathOfNodeSequence( gridsequence : TIntegerDynArray; xwidth, yheight : integer);

    procedure DrawGradedLine( x1, y1, x2, y2, totpathlength, segno : integer;
                          var start : integer );
    function  DrawAllPaths( slist : tstrings; wwidth, wheight : integer ) : boolean;

    procedure AddNodeNumbers( points : tpoints; colo : tcolor );

    function  X_virt( X : integer; xwidth : integer  ) : integer;
    function  Y_virt( Y : integer; xheight : integer  ) : integer;
    procedure Points2Virt( points : tpoints; var vpoints : tpoints; qwidth, qheight : integer );
    function  VirtualOfPoint( p : tpoint; xwidth, xheight : integer  ): tpoint ;

    function  GetLoopingList( id : integer ): boolean;
    function  AdjustLeftRightMargins( canvas : Tcanvas; points : Tpoints; xmin, xmax : integer ) : boolean;

  private

   qlist : tstringlist;

   qztermlist : tptermlist;   

  public

   myrgbarr : array[ 0..2 ] of integer;

   leftmar, rightmar : integer;

end;

var

 vpaths : Tpaths;

 qbitmap : tbitmap;

implementation
uses urawdata, uselbuftools,  ubpfunctions, uvarioustools, utruth, uvariables,
upathcrosstab, idglobal,  ufrpaths, uvisitcounts,
Dialogs, uthegrid, upointtools,
SysUtils, Messages, Controls, Forms;

constructor Tpaths.Create;
begin
 inherited create;

 qlist := tstringlist.Create;

 new( qztermlist );

 leftmar :=  20;
 rightmar := 20;

end;

destructor Tpaths.Destroy;
begin
 inherited destroy;
 if assigned( qbitmap )   then freeandnil( qbitmap );
 if assigned( qlist )     then freeandnil( qlist );
 dispose( qztermlist );
end;


{procedure InitCounts( var countarr : TIntegerDynArray; val : integer );
var i : integer;
begin
 for i := 0 to high( countarr ) do countarr[i] := val;
end; }

procedure InitRealCounts( var countarr : TDoubleDynArray; val : double );
var i : integer;
begin
 for i := 0 to high( countarr ) do countarr[i] := val;
end;


function Tpaths.X_virt( X : integer; xwidth : integer ) : integer;
begin
with vthegridclass do
 result := leftmar +
  round( ( x - gXlow ) * (( {image1.}xwidth - leftmar - rightmar  ) / (gXhi-gxlow) ) );
end;

function Tpaths.Y_virt( Y : integer; xheight : integer ) : integer;
begin
with vthegridclass do
 result := topmar  +
  round( ( y - gylow ) * (( {image1.}xheight - topmar  - bottommar ) / (gyhi-gylow) ) ) ;
end;

procedure Tpaths.DrawGradedLine( x1, y1, x2, y2,
                         totpathlength, segno : integer;
                          var start : integer );
var i, sign: integer;
b, x, y, lastX, lastY, prob, len, xincr, k  : double; gradecolor, brushold : Tcolor;
begin
if not assigned( qbitmap ) then exit;

with qbitmap.Canvas do
begin

  brushold := Brush.color;

  if ( x1 = x2 ) and ( y1 = y2 )
   then exit;

  len := CofTriangle( abs( x1-x2), abs( y1-y2));

  if x1 <> x2
   then xincr := abs( x1 - x2 ) / len
   else
   begin
    len := abs( y1 - y2 );
    if len = 0 then exit;
    xincr := 0.5 / len;
   end;

  x := x1;
  y := y1;

  if x1 <> x2 then b := ( y1 - y2 ) / ( x1 - x2 )
              else b := ( y1 - y2 ) / 0.5;

  if x1 < x2 then sign := 1 else sign := -1;

  lastX := x1;
  lastY := y1;

  i := x1-1;
  k := 0;

    if linedensity > 0 then
    for i := 1 to round( len ) do
    begin

       x := x1 + ( i * sign * xincr );

       k := k + xincr ;
       y := y1 + round( k * b * sign );

      start := round( start + CofTriangle( abs( lasty - y ), abs( lastx - x )));
      prob := ( start / totpathlength );

      if prob < 0 then showmessage('prob < 0');
      if prob > 1 then prob := 1; //showmessage('prob > 1; = ' + floattostr( prob ));

      //Color intensity
      pen.color   := rgb( round((1-prob) * 255 ), 0, 0 );
      if linecolorintensity = 0 then pen.color := rgb( 255, 0, 0 );
      Brush.color := pen.color;
      //---------------------------------

      prob := prob * 0.9;

      if linedensity = 1 then prob := 1;

      ProbDrawPoint( qbitmap.canvas, prob, round(x), round(y), 1 );

      lastX := x;
      lastY := y;

     end;
   Brush.color := brushold;
  end 
end;


procedure Tpaths.DrawGradedPath( points : tpoints );
var  xrect : Trect; i, currposition, pathlentot : integer;
begin
if not assigned( qbitmap ) then exit;
with qbitmap.canvas do
begin

 brush.Color := clwhite;
 pen.Color := clred;
 font.Size := 14;

 currposition := 0;
 if not assigned( points ) then exit;
 if length( points ) < 2 then exit;

 pathlentot := round( PathLineLength( points  ) );

 for i := 0 to high( points )-1 do
  DrawGradedLine( points[i].X, points[i].Y, points[i+1].x, points[i+1].y,
                  pathlentot, i+1, currposition );

 end;
end;

procedure Tpaths.DrawPath( points : tpoints );
var  i : integer;
begin
with qbitmap.canvas do
begin

 brush.Color := clwhite;
 pen.Color := clred;
 font.Size := 14;

 if not assigned( points ) then exit;
 if length( points ) < 2 then exit;

 for i := 0 to high( points )-1 do
 begin
  moveto( points[i].X, points[i].Y );
//  textout( points[i].X, points[i].Y, inttostr( i+1 ) );
  lineto( points[ i+1 ].x, points[ i+1 ].y );
//  textout( points[i].X, points[i].Y, inttostr( i+2 ) );  
 end;
 end;
end;

procedure Tpaths.DrawPathWithIntensity( points : tpoints; gridseq : TIntegerDynArray );
var  i : integer; oldwidth : integer;
begin
  with qbitmap.canvas do
  begin

     brush.Color := clwhite;
     pen.Color := clred;
     font.Size := 14;

     if not assigned( points ) then exit;
     if length( points ) < 2 then exit;

     oldwidth := pen.Width;
     for i := 0 to high( points )-1 do
     begin
      moveto( points[i].X, points[i].Y );
      with vpathcrosstab do
      begin
       //pen.Width := 1;
       if xmin <> xmax
        then pen.width := RelativetoMax( gridseq[ i ], gridseq[ i+1 ], pathlinewidthbase ) +1
        else pen.Width := 2;
      end;
      lineto( points[ i+1 ].x, points[ i+1 ].y );
     end;

     pen.Width := oldwidth;
     
   end;
end;

procedure Tpaths.DrawPathOfNodeSequence( gridsequence : TIntegerDynArray; xwidth, yheight : integer );
var  i, k1, k2, xx, yy : integer;
begin

if not assigned( gridsequence ) then exit;
if length( gridsequence ) < 2 then exit;

with qbitmap.canvas do
begin

   brush.Color := clwhite;
   pen.Color := clred;
   font.Size := 14;

   with vthegridclass do
   for i := 0 to high( gridsequence )-1 do
   begin
    k1 := gridsequence[ i ];
    xx := thegrid[ k1 ].node.x;
    yy := thegrid[ k1 ].node.Y;
    xx := x_virt( xx, xwidth );
    yy := y_virt( yy, yheight );

    moveto( xx, yy  );

    k2 := gridsequence[ i+1 ];
    xx := thegrid[ k2 ].node.x;
    yy := thegrid[ k2 ].node.Y;
    xx := x_virt( xx, xwidth );
    yy := y_virt( yy, yheight );

    pen.Width := vpathcrosstab.RelativeToMax( k1, k2, pathlinewidthbase ) +1;
    lineto( thegrid[ k2 ].node.x, thegrid[ k2 ].node.Y );
   end;
   
 end;
end;


function Tpaths.VirtualOfPoint( p : tpoint; xwidth, xheight : integer ): tpoint ;
begin
with p do
begin
 result.X := X_virt( x, xwidth );
 result.Y := Y_virt( y, xheight );
end;
end;


procedure Tpaths.Points2Virt( points : tpoints; var vpoints : tpoints; qwidth, qheight : integer );
var i : integer;
begin
 setlength( vpoints, length( points ));
 for i := 0 to high( points ) do
 begin
  vpoints[ i ] := VirtualOfPoint( points[ i ], qwidth, qheight );
 end;
end;


function Tpaths.DrawAllPaths( slist : tstrings; wwidth, wheight : integer ) : boolean;
var i, id, nnn, nx : integer; pathpoints, virtpathpoints : Tpoints;
gridnodeseq : TIntegerDynArray;
begin
result := false;
try
  if not assigned( vTheGridclass ) then exit;
  if not assigned( vetvisits ) then exit;

  vthegridclass.InitTheGridCounts;

//  if assigned( vtsp ) then
//   with vidselection do
//   begin
    nnn := length( selectiondynintbuf );
    for i := 1 to nnn do
    begin
     id := GetPatOfIndex( i );
     //fprogress.ProgressBar1.Position := round( ( i / nnn ) * 100 );
     try
      vetvisits.CountSequence( id );
      vetvisits.GetIDgridSequence( id,  pathpoints );
      vetvisits.GetIdNodeSequence( id, gridnodeseq );
      vetvisits.Sequence2list( id, slist );
      Points2Virt( pathpoints, virtpathpoints, wwidth, wheight );
      DrawPathWithIntensity( virtpathpoints, gridnodeseq );
     // DrawPath( virtpathpoints );
     except
      exit
     end;
    end;
{    if assigned( fprogress )
     then fprogress.release; }
 // end;
 except
  exit
 end;
 if assigned( gridnodeseq ) then finalize( gridnodeseq );
 result := true;
end;

procedure GetPointRepeats( points : Tpoints; list : Tstringlist );
var i, j : integer;
begin
list.clear;
for i := 0 to high( points ) do list.add( inttostr( i+1 ) );

for i := 0 to high( points ) do
 for j := 0 to high( points ) do
 if j <> i then
   if ( points[ i ].x = points[ j ].x ) and ( points[ i ].y = points[ j ].y ) then
   begin
    list[ i ] := list[ i ] + ', ' + inttostr( j+1 );
   end
end;

function Tpaths.GetLoopingList( id : integer ): boolean;
var i, j, nx : integer; p1, p2 : tpoint;
begin
result := false;
qlist.clear;
//if  assigned( vtsp ) then
//with vtsp do
//begin
  if not IsSelected(id) then exit;
  nx := 0;
  for i := 1 to lengthofnode(id) do qlist.add( inttostr( i ) );
  GetTermList( bp[ id ], qztermlist, nx ) ;
  with vthegridclass do
  for i := 1 to nx do
   for j := 1 to nx do
   if i <> j then
   begin
      p1 := GetEventGridCoordinates( EventTypeList[ qztermlist[ i ] -1 ] );
      p2 := GetEventGridCoordinates( EventTypeList[ qztermlist[ j ] -1 ]) ;
      if (p1.x = p2.x) and ( p1.y = p2.y ) then
      begin
       result := true;
       qlist[ i-1 ] := qlist[ i-1 ] + ', ' + inttostr( j );
      end;
    end;  
//end;
end;

function Tpaths.AdjustLeftRightMargins( canvas : Tcanvas; points : Tpoints; xmin, xmax : integer ) : boolean;
var i, qmax, qmin, qx, qy, d : integer;
begin

result := false;

qmin := 99999999;
qmax := 0;

for i := 0 to qlist.Count-1 do
 with canvas do
 with points[ i ] do
 begin
  qx := x + ( textwidth( qlist[i] ) div 2 );
  if qx > qmax then qmax := qx;
  if qx < qmin then qmin := qx;
 end;

 d := xmax - qmax;
 if d < rightmar then
 begin
   rightmar := rightmar + ( rightmar - d );
   result := true;
 end;

 d := qmin - xmin;
 if d < leftmar then
 begin
  leftmar := leftmar + ( leftmar - d );
  result := true;
 end;
 
end;


procedure Tpaths.AddNodeNumbers( points : tpoints; colo : tcolor );
var i : integer;
begin
with qbitmap.Canvas do
begin
   for i := high( points ) downto 0 do
   // if ( i > 0 ) and ( i < high( points )) then
    with points[ i ] do
    begin
     font.Color := colo;
     textout( x - ( textwidth( qlist[i]) div 2) , y - ( textheight( qlist[i]) div 2), {inttostr( i+1 )} qlist[i] );
    end;

    font.Color := clred;

    {textout( points[0].x - ( textwidth('a') div 2) , points[0].y - ( textheight('a') div 2), '1');

    font.Color := clblack;
    textout( points[ high( points ) ].x - ( textwidth('b') div 2) ,
            points[ high( points ) ].y - ( textheight('b') div 2), inttostr(length( points )));}
  end;
end;



end.
