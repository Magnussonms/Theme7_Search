unit ucluster;

// Step 1

// Start: initialize clustlist with all initially detected isolated rectangles in XY matrix.

// Setp 2: Find all critical pairs
// For all pairs of nodes a and b in clustlist create the minimum rect, R, which can contain both a.rect and b.rect
// THEN IF the density of R is >limit then add R as a new node in clustlist

// Stop rule: all pairs have been compared and no more rects can be added:

//   i := 0;
// while i < high( clustlist ) do
//    j := i+1 ;
//  while for j < high( clustlist ) do

// NB: every new node must be compared to all the others, but only in one direction as the similarity table is symmetric

// Step 3: Redundany Reduction
//
// Compare all pairs in clustlist (symmetric) and eliminate nodes with rects that are contained within one or more others.
//
// for i := 0 to high( clustlist ) do for j := i+1 to high( clustlist ) do ; similarity table is symmetric
//

interface

uses types, utypes;

type

 TNode = record

   rect      : trect;

   n : integer;

   xave, xmedian, xmode, xstd, xmin, xmax : double;

   yave, ymedian, ymode, ystd, ymin, ymax : double;

   density   : double;

 end;

tclustlist = array of Tnode;

function TrackToEvents( txy : tdoublempp; clustlist : tclustlist; k : integer; var timedeventlist : Teventdynarr ): boolean;

function IsRectAinB( a, b : trect ) : boolean;

function EliminateContainedRects( var clustlist : Tclustlist; kprim : integer  ): boolean;
function EliminateOverlappingRects( var clustlist : Tclustlist; start : integer ): boolean;

function CompareAndCluster( var clustlist : Tclustlist;  A : t2dintegerdynarr; critdens : double ): boolean;

function PointSetsToClustlist( Pointsets : tpointsets; var clustlist : Tclustlist ): boolean;
function ClustDensityStats( clustlist : Tclustlist; var ave, xmedian, std : double ): boolean;

function GetDensity( r : trect; xy : t2dintegerdynarr ): double;

function InclusiveRect( a, b : trect ): trect;

function InitNode( r : trect; xy : t2dintegerdynarr ): tnode;

function Add2ClustList( list : tclustlist; node : tnode ) : boolean ;

function RepeatedRects( var clustlist : Tclustlist; kprim : integer ): integer;

function RectInClustList( r : trect; clustlist : Tclustlist; first, last : integer ): integer;

function ContainedInClustList( r : trect; var clustlist : Tclustlist; kprim : integer ): boolean;

function PointsStats( points : tpointdynarray; xory : boolean; var xave, xmedian, xmode, xstd, xmin, xmax : double  ): boolean;

implementation
uses upointstools, urectstats, math, udynlists, dialogs, sysutils,
UmictoolsNew;


function RectOfPoint( p : tpoint; clustlist : tclustlist; k : integer; var rectno : integer; var r : trect ): boolean;
var i : integer;
begin
result := true;
try

  rectno := -1;
  for i := k to high( clustlist ) do
  begin
    if IsPointInRect( p, clustlist[ i ].rect ) then
    begin
      r      := clustlist[ i ].rect;
      rectno := i;
      exit;
    end;
  end;

except
 exit
end;
result := false
end;



function TrackToEvents( txy : tdoublempp; clustlist : tclustlist; k : integer; var timedeventlist : Teventdynarr ): boolean;
var i, t, rectno : integer; p: tpoint; r : trect;  rdtrec : trdtrec;
begin
result := false;
try
  finalize( timedeventlist );

  showmessage('high( txy )=' + inttostr( high( txy )));

  rectno := -1;
  
  for i := 0 to high( txy[0] ) do
  begin
  
     t   := round( txy[ 0, i ] );
     p.x := round( txy[ 1, i ] );
     p.y := round( txy[ 2, i ] );

     if not RectOfPoint( p, clustlist, k, rectno, r ) then
     begin
       if rectno > -1 then
       begin
        rdtrec.tim := t;
        rdtrec.Event := 'e,' + inttostr( rectno );
        rectno := -1;
       end   
     end
     else
     if i <> rectno then
     begin

       if rectno > -1 then
       begin
         rdtrec.tim := t;
         rdtrec.Event := 'e,' + inttostr( rectno );
         addrdtrec( timedeventlist, rdtrec );
       end;

       rectno := i;
       rdtrec.tim := t;
       rdtrec.Event := 'b,' + inttostr( rectno );
       addrdtrec( timedeventlist, rdtrec );

    end;
  end;
except
 exit
end;
result := true
end;

function GetArea( r : trect ): double;
begin
result := -1;
try
 result := round( (abs( r.right - r.left ) +1 ) * ( abs( r.bottom - r.top ) +1 ) );
except
 exit
end;
end;

function CompareAndCluster( var clustlist : Tclustlist;  A : t2dintegerdynarr; critdens : double ): boolean;
var i, j, k : integer;  r : trect; dens : double;
begin
result := false;
try

  k := high( clustlist );
  i := -1;
  while i < high( clustlist ) do
  begin
    inc( i );
    j := -1;
   while j < high( clustlist ) do
   begin
     inc( j );
     if i <> j then
     begin
   
        r := InclusiveRect( clustlist[ i ].rect, clustlist[ j ].rect );

        //if not ContainedInClustList( r, clustlist, k+1 ) then
        if RectInClustList( r, clustlist, k+1, high( clustlist ) ) = 0 then
        begin

          dens := ( clustlist[ i ].n + clustlist[ j ].n ) / getarea( r );
          
          if dens >= critdens then
          begin
             //Init a new node and add it to clustlist:

             setlength( clustlist, length( clustlist ) +1 );

             clustlist[ high( clustlist ) ].rect    := r;
             clustlist[ high( clustlist ) ].density := dens;
             clustlist[ high( clustlist ) ].n       :=  RectNonZeroCells( A, r );

             if not EliminateContainedRects( clustlist, k+1 ) then exit;

          end;
        end;
       end;
    end;
   end;
 except
  exit
end;
result := true;
end;

function IsRectAinB( a, b : trect ) : boolean;
begin
 result := ( a.Left >= b.left ) and ( a.Top >= b.Top ) and
           ( a.Right <= b.Right ) and ( a.Bottom <= b.Bottom );
end;

function IdentRects( a, b : trect ) : boolean;
begin
 result := ( a.Left = b.left ) and ( a.Top = b.Top ) and
           ( a.Right = b.Right ) and ( a.Bottom = b.Bottom );
end;

function Overlap( a, b : trect ) : boolean;
begin
 result := (inrange( a.Left, b.left, b.Right ) or inrange( b.left, a.left, a.right )) and
           (inrange( a.top, b.bottom, b.top ) or inrange( b.top, a.bottom, a.top ));

end;

function RepeatedRects( var clustlist : Tclustlist; kprim : integer ): integer;
var i, j, n : integer;
begin
result := 0;
try

  n := 0;
  for i := kprim to high( clustlist ) do
   for j := kprim to high( clustlist ) do
    if i <> j then
     if IdentRects( clustlist[ i ].rect, clustlist[ j ].rect )
      then inc( n );

 except
  exit
end;    
result := n;
end;

function RectInClustList( r : trect; clustlist : Tclustlist; first, last : integer ): integer;
var i, n : integer;
begin
result := 0;
try

  n := 0;
  for i := first to last do
     if IdentRects( clustlist[ i ].rect, r )
      then inc( n );

 except
  exit
end;    
result := n;
end;


function EliminateContainedRects( var clustlist : Tclustlist; kprim : integer ): boolean;
var i, j : integer;
begin
result := false;

try

  for i := kprim to high( clustlist ) do
   for j := kprim to high( clustlist ) do
    if i <> j then
     //if ( clustlist[ i ].n > -1 ) and ( clustlist[ j ].n > -1 ) then
     begin

        if IdentRects( clustlist[ i ].rect, clustlist[ j ].rect ) then
         showmessage('identical');

        if IsRectAinB( clustlist[ i ].rect, clustlist[ j ].rect )
         then clustlist[ i ].n := -1;

        if IsRectAinB( clustlist[ j ].rect, clustlist[ i ].rect )
         then clustlist[ j ].n := -1;

     end;
 except
  exit
end;

result := true;
end;

function ContainedInClustList( r : trect; var clustlist : Tclustlist; kprim : integer ): boolean;
var i : integer;
begin
result := true;

try

   for i := kprim to high( clustlist ) do
   begin

     if IdentRects( clustlist[ i ].rect, r ) then exit;

     if IsRectAinB( r, clustlist[ i ].rect ) then exit;

   end;
 except
  exit
end;

result := false;
end;

function PointsStats( points : tpointdynarray; xory : boolean; var xave, xmedian, xmode, xstd, xmin, xmax : double  ): boolean;
var i : integer; w : tdoubledynarray;
begin
result := false;
finalize( w );
try

   for i := 0 to high( points ) do
     if xory then adddouble( w, points[i].x )
             else adddouble( w, points[i].y );

   if length( w ) < 2 then exit;          

   xave    := mean( w );
 //  xmedian := median( w );  // Berlin
 //  xmode   := mode( w );
   xstd    := stddev( w );
   xmin    := minvalue( w );
   xmax    := maxvalue( w );

   finalize( w );
 except
  exit
end;
result := true;
end;


function EliminateOverlappingRects( var clustlist : Tclustlist; start : integer ): boolean;
var i, j : integer;
begin
result := false;

try

  for i := start to high( clustlist ) do
   for j := i to high( clustlist ) do
    if i <> j then
     if ( clustlist[ i ].n > -1 ) and ( clustlist[ j ].n > -1 ) then
     begin

        if Overlap( clustlist[ i ].rect, clustlist[ j ].rect ) then
        begin
         if ( clustlist[ i ].density * clustlist[ i ].n ) >
            ( clustlist[ j ].density * clustlist[ j ].n )
          then clustlist[ j ].n := -1
          else clustlist[ i ].n := -1
        end;

     end;
 except
  exit
end;

result := true;
end;


function PointsToNode( points : tpointdynarray; var node : TNode ): boolean;
var ar : double;
begin
result := false;

try
    with node do
    begin

     if not RectOfPoints( points, rect ) then
     begin
      showmessage('RectOfPoints failed');
      exit;
     end;

     n     := length( points );

     if n <= 0 then
     begin
      showmessage('n=' + inttostr( n ));
      exit;
     end;

     ar    := getarea( rect ) ;
     density := -1;
     if ar > 0 then
       density :=  n / ar;


     xave    := -1;
     xmedian := -1;
     xmode   := -1;
     xstd    := -1;
     xmin    := -1;
     xmax    := -1;

     yave    := -1;
     ymedian := -1;
     ymode   := -1;
     ystd    := -1;
     ymin    := -1;
     ymax    := -1;

     if not PointsStats( points, true, xave, xmedian, xmode, xstd, xmin, xmax ) then exit;

     if not PointsStats( points, false, yave, ymedian, ymode, ystd, ymin, ymax ) then exit;

    end;
 except
  exit
end;

result := true;
end;

         
function PointSetsToClustlist(  Pointsets : tpointsets; var clustlist : Tclustlist ): boolean;
var i : integer;
begin
result := false;

try

  finalize( clustlist );

  for i := 0 to high( pointsets ) do
  begin

    setlength( clustlist, length( clustlist )+1 );

    pointstonode( pointsets[i], clustlist[ high(clustlist) ] );

  end;

except
  exit
end;

result := true;
end;

function ClustDensityStats( clustlist : Tclustlist; var ave, xmedian, std : double ): boolean;
var i : integer;
x : tdoubledynarray;
begin
result := false;

try

  finalize( x );
  for i := 0 to high( clustlist ) do
   adddouble( x, clustlist[i].density );

  ave    := mean( x );
//  xmedian := median( x );  // Berlin
  std    := stddev( x );

  finalize( x );

 except
  exit
end;

result := true;
end;


function OverlapRect( a, b : trect ): trect;
begin
 with result do
 begin

  left  := max( a.Left, b.Left );
  right := min( a.Right, b.Right );

  top    := max( a.top, b.top );
  bottom := min( a.bottom, b.bottom );

 end;
end;

function InclusiveRect( a, b : trect ): trect;
begin
 with result do
 begin

  left  := min( a.Left, b.Left );
  right := max( a.Right, b.Right );

  top    := max( a.top, b.top );
  bottom := min( a.bottom, b.bottom );

 end;
end;

function GetDensity( r : trect; xy : t2dintegerdynarr ): double;
var ar : double;
begin
result := -1;
try
  ar := GetArea( r );
  if ar > 0 then
   result := rectsum( xy, r ) / getarea( r );
except
 exit;
end;
end;

function InitNode( r : trect; xy : t2dintegerdynarr ): tnode;
begin
  with result do
  begin
   rect := r;
   {area := getarea( r );
   areacount := rectsum( xy, r );}
   density := getdensity( r, xy );
  end;
 end;


function Add2ClustList( list : tclustlist; node : tnode ) : boolean ;
begin
 setlength( list, length( list ) +1 );

 list[ high( list ) ] := node;

result := true;
end;


end.
