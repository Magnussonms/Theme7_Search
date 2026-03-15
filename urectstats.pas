unit urectstats;

interface

uses types, utypes;

 function AddConnectedPoints( B : t2dintegerdynarr; p : tpoint; var points : Tpointdynarray ) : boolean;
 function GetAllContinuousAreas( A : t2dintegerdynarr; var pointsets : Tpointsets ) : boolean;   
 function GetAggregate( B : t2dintegerdynarr; p : tpoint; points : Tpointdynarray ) : boolean;

 function PointSet2Matrix( points : tpointdynarray; A : t2dintegerdynarr; B : t2dintegerdynarr ): boolean;
 function AllPointSets2matrix( pointsets : Tpointsets; A : t2dintegerdynarr; var B : t2dintegerdynarr ): boolean;

 function PointSetsStats( pointsets : tpointsets; var xmean, xmedian, xstd, xmin, xmax : double; var xn : integer ) : boolean;

 function InList( point : tpoint; points : tpointdynarray ): boolean;

 function nRepeatsInPoints( points : tpointdynarray ): integer;
 function RepeatsInPointSets( pointsets : tpointsets ) : integer;

 //-----------------------

 function RectSum( xy : t2dintegerdynarr; rect : trect ): integer;
 function RectNonZeroCells( xy : t2dintegerdynarr; rect : trect ): integer;

 function RectOverCount(  xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
 function RectUnderCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;

 function RectLeftOfCount(  xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
 function RectRightOfCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;

 //------------------------

 function RectSurroundCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;

implementation
uses upointstools, math, udynlists;

function PointSetsStats( pointsets : tpointsets; var xmean, xmedian, xstd, xmin, xmax : double; var xn : integer  ) : boolean;
var i, nn : integer;
x : tdoubledynarray;
begin
result := false;
try
  finalize( x );
  nn := 0;
  for i := 0 to high( pointsets ) do
  begin
   if not AddDouble( x, length( pointsets[ i ] )) then exit;
   inc( nn, length( pointsets[ i ] ));
  end;
  xmean   := mean( x );
//  xmedian := median( x );   // Berlin
  xstd    := stddev( x );
  xmin    := minvalue( x );
  xmax    := maxvalue( x );
  xn      := nn;
except
  exit
end;
result := true;
end;      

function PointSet2Matrix( points : tpointdynarray; A : t2dintegerdynarr; B : t2dintegerdynarr ): boolean;
var i : integer;
begin
result := false;

try

  for i := 0 to high( points ) do
   with points[ i ] do
    B[ x, y ] := A[ x, y ];

except
 exit
end;

result := true;
end;

function AllPointSets2matrix( pointsets : Tpointsets; A : t2dintegerdynarr; var B : t2dintegerdynarr ): boolean;
var i : integer;
begin
result := false;

finalize( B );
setlength( B, length( A ), Length( A[0] ));

try

 for i := 0 to high( pointsets ) do
  if not PointSet2Matrix( pointsets[i], A, B ) then exit;

except
 exit
end;

result := true;
end;


function PointSetsRects2Graph( pointsets : Tpointsets; A : t2dintegerdynarr; var B : t2dintegerdynarr ): boolean;
var i : integer; xr : trect;
begin
result := false;
try

 for i := 0 to high( pointsets ) do
 begin

   if not RectOfPoints( pointsets[ i ], xr ) then exit;

 end;

except
 exit
end;

result := true;
end;


function GetAllContinuousAreas( A : t2dintegerdynarr; var pointsets : Tpointsets ) : boolean;
var i, j : integer; B : t2dintegerdynarr;
begin
result := false;

try

  finalize( pointsets );

  for i := 0 to high( B ) do
   for j := 0 to high( B[ i ] ) do
   begin

      if ( B[ i, j ] > 0 ) then
      begin
        setlength( pointsets, length( pointsets ) +1 );
        if not AddConnectedPoints( B, point( i, j ), pointsets[ high( pointsets ) ] )
         then exit;
      end;

   end;

  finalize( B ); 
 except
  exit
 end;

result := RepeatsInPointSets( pointsets ) = 0;
end;


function InList( point : tpoint; points : tpointdynarray ): boolean;
var i : integer;
begin
result := false;

for i := 0 to high( points ) do
 if ( points[ i ].x = point.X ) and ( points[ i ].y = point.Y ) then
 begin
   result := true;
   exit;
 end;

end;

function nRepeatsInPoints( points : tpointdynarray ): integer;
var i, j, n : integer;
begin
result := 0;
try

  n := 0;
  for i := 0 to high( points ) do
   for j := i+1 to high( points ) do
    if i <> j then
     if ( points[ i ].x = points[ j ].x )
        and ( points[ i ].y = points[ j ].y )
        then inc( n );

except
   exit;
end;
result := n;
end;


function RepeatsInPointSets( pointsets : tpointsets ) : integer;
var i, nn : integer;
begin
result := -1;
try
 nn := 0;
 for i := 0 to high( pointsets ) do
  inc( nn, nRepeatsInPoints( pointsets[ i ] ));
except
 exit
end;
result := nn;
end;



function X_MinOfPoints( points : Tpointdynarray ) : integer;
var i, lim : integer;
begin
result := 123456789;
try

  lim := 123456789;
  for i := 0 to high( points ) do
    if lim > points[i].x then lim := points[i].x;

except
 exit
end;

result := lim;
end;

function X_MaxOfPoints( points : Tpointdynarray ) : integer;
var i, lim : integer;
begin
result := -123456789;
try

  lim := -123456789;
  for i := 0 to high( points ) do
    if lim < points[i].x then lim := points[i].x;

except
 exit
end;
result := lim;
end;


function AddConnectedPoints( B : t2dintegerdynarr; p : tpoint; var points : Tpointdynarray ) : boolean;
var k, i, j, xi, yj : integer; w : array[ 0..2 ] of integer;
begin
result := false;

setlength( points, 1 );
points[ high( points ) ] := p ;
B[ p.x, p.y ] := 0;

w[ 0 ] := -1;
w[ 1 ] :=  0;
w[ 2 ] :=  1;

try

 k := 0;
 while k <= high( points ) do
 begin
  with points[ k ] do
   for i := 0 to 2 do
   begin
   
     xi := x + w[ i ];
     if ( xi >= 0 ) and ( xi <= high( B )) then
     for j := 0 to 2 do
     begin
     
       yj := y + w[ j ];
       
       if ( yj >= 0 ) and ( yj <= high( B[ i ] )) then
       if B[ xi, yj ] > 0 then
       begin

        if not AddPoint( points, point( xi, yj )) then exit;
        B[ xi, yj ] := 0;
        
       end;

     end;
   end;
    inc( k );
  end;
  
except
 exit
end;
      
result := true;
end;

function GetAggregate( B : t2dintegerdynarr; p : tpoint; points : Tpointdynarray ) : boolean;
var i : integer;
begin
result := false;

try

  finalize(  points );
  setlength( points, 1 );

  points[ 0 ] := p;

  i := 0;
  while i <= high( points ) do
  begin
    AddConnectedPoints( B, points[ i ], points );
    inc( i );
  end;

 except
  exit
end;

result := true;
end;

//-----------------------------------------------------------

function RectSurroundCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
var n, y1, y2 : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;

  inc( n, RectOverCount(    xy, rect, distance ));

  inc( n, RectUnderCount(   xy, rect, distance ));

  inc( n, RectLeftOfCount(  xy, rect, distance ));

  inc( n, RectRightOfCount( xy, rect, distance ));

  with rect do
  begin

    y1 := min( top, bottom );
    y2 := max( top, bottom );

    dec( n, xy[ left, y1 ] );

    dec( n, xy[ right, y1 ] );

    dec( n, xy[ left, y2 ] );

    dec( n, xy[ right, y2 ] );

  end;

except
 exit
end;

result := n;
end;

function RectOverCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
var i, n, k, y1 : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;
  k := distance;
  with rect do
  begin

    y1 := min( top, bottom );

    if y1-k >=  0  then
       for i := left to right do
         inc( n, xy[ i, min( top, bottom ) -k ] );

  end;

except
 exit
end;       
result := n;
end;

function RectUnderCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
var i, n, k, y2 : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;
  k := distance;
  
  with rect do
  begin

    y2 := max( top, bottom );


    if y2 +k <= high( xy[ 0 ] ) then
       for i := left to right do
         inc( n, xy[ i, max( top, bottom ) +k ] );

  end;

except
 exit
end;
result := n;
end;

function RectLeftOfCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
var i, n, k, y1, y2 : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;
  k := distance;
  with rect do
  begin

    y1 := min( top, bottom );
    y2 := max( top, bottom );


    if left -k >= 0 then
     for i := y1 to y2 do
       inc( n, xy[ left  -k, i ] );

  end;

except
 exit
end;
result := n;
end;

function RectRightOfCount( xy : t2dintegerdynarr; rect : trect; distance : integer ): integer;
var i, n, k, y1, y2 : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;
  k := distance;
  with rect do
  begin

    y1 := min( top, bottom );
    y2 := max( top, bottom );

    if right +k <= high( xy ) then
     for i := y1 to y2 do
       inc( n, xy[ right +k, i ] );

  end;

except
 exit
end;
result := n;
end;
                
function RectSum( xy : t2dintegerdynarr; rect : trect ): integer;
var i, j, n : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;
  with rect do
  begin

    for i := left to right do
     for j := min( top, bottom ) to max( top, bottom ) do
      inc( n, xy[ i, j ] );

  end;

except
 exit
end;

result := n;
end;

function RectNonZeroCells( xy : t2dintegerdynarr; rect : trect ): integer;
var i, j, n : integer;
begin
result := -1;

if not assigned( xy ) then exit;

try

  n := 0;
  with rect do
  begin

    for i := left to right do
     for j := min( top, bottom ) to max( top, bottom ) do
      if xy[ i, j ] > 0 then
       inc( n );

  end;

except
 exit
end;

result := n;
end;



end.
