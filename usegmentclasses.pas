unit usegmentclasses;

interface

uses types, utypes,  udyntools, Graphics,
vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart;

const

mar = 20;

type

TSegmentClass = record
  ids : tintegerdynarray;
  ds  : tmpp;
end;

Tsegmentclasses = array of tsegmentclass;

//function GetAllSegmentClasses: boolean;

function DrawDoubleSeries( paintbox : Tpaintbox  ) :  boolean;

function SortSegmentclasses( var Arr: Tsegmentclasses ) : boolean;

function FreqChart( chart : Tchart): boolean;

//function AlwaysOverlapWithAllIds( x : tintegerdynarray; s : tmpp ) : boolean;

var segmentclasses : Tsegmentclasses;

implementation
uses urawdata, ubpfunctions, utruth, uvariables, udynlists, umhs,
udoubleseries, udaddmhs, dialogs,SysUtils ;

function Getmaxids : integer;
var i : integer; k : integer;
begin
k := -1;
for i := 0 to high( segmentclasses ) do
 with segmentclasses[ i ] do
  if length( ids ) > k then k := length( ids );

result := k;
end;

(*
  function AlwaysOverlapWithAllIds( x : tintegerdynarray; s : tmpp ) : boolean;
  var i : integer; a : tmpp;
  begin
  result := false;
  with vmhs do
   for i := 0 to high(x ) do
   begin
     MtToDoubleSer( bp[ x[ i ] ]^.b_ser, bp[ x[ i ] ]^.e_ser, a );
     if not AlwaysOverlap( s, a ) then exit;
   end;
  result := true;
  end;
*)



(*
  function GetAllSegmentClasses: boolean;
  var i, j : integer; b, c : tmpp;
  begin

  result := false;
  if not assigned( vmhs ) then exit;

  finalize( segmentclasses );

  with vmhs do
  begin

   //TruInit( nnodes, 1, 4, true );

   while CountSelectedIDs( nprim+1, nnodes ) > 0 do
     for i := nprim+1 to nnodes do
     if IsSelected( i ) and ( nofnode( i ) > 1 )then
     begin

          unselect( i );
          setlength( segmentclasses, length( segmentclasses ) +1 );

          with segmentclasses[ high( segmentclasses ) ] do
          begin
             addint( ids, i );
             MtToDoubleSer( bp[ i ]^.b_ser, bp[ i ]^.e_ser, ds );
          end;

          for j := nprim+1 to nnodes do
          if ( j <> i ) and IsSelected( j )and ( nofnode( j ) > 1 )then
          begin

            MtToDoubleSer( bp[ j ]^.b_ser, bp[ j ]^.e_ser, b );

            if nofnode( j ) = nofnode( i ) then
            with segmentclasses[ high( segmentclasses ) ] do
            if AlwaysOverlapWithAllIds( ids, b ) then
               if sumds( ds, b, c ) then
               begin

                  unselect( j );

                  addint( ids, j );

                  CopyDynDynArrs( c, ds );

               end;
           end;
           with segmentclasses[ high( segmentclasses ) ] do
             if length( ids ) < 3 then
              setlength( segmentclasses, length( segmentclasses )-1 );
      end;
  end;

  SortSegmentclasses( segmentclasses );

  showmessage('Max ids in class=' + inttostr( getmaxids ));

  result := true;
  end;
*)

function FreqChart( chart : Tchart): boolean;
var i : integer;
begin
result := false;
if not assigned( segmentclasses ) then exit;

with chart do
begin
 series[0].Clear;
 for i := 0 to high( segmentclasses ) do
  series[0].addxy( i, length( segmentclasses[ i ].ds ));

end;
result := true;
end;



function DrawDoubleSeries( paintbox : Tpaintbox ) :  boolean;
var i, j, xmax, x1, x2, y : integer; rw, rh : double;
begin
result := false;

if not assigned( segmentclasses ) then exit;
if length( segmentclasses ) < 1 then exit;

SortSegmentclasses( segmentclasses );

xmax := -1;
for i := 0 to high( segmentclasses ) do
with segmentclasses[i] do
 for j := 0 to high( ds ) do
  if ds[ j, 1 ] > xmax then xmax := ds[ j, 1 ];

with paintbox do
with canvas do
begin

rw := (paintbox.width   - (3*mar)) / xmax ;
rh := ( paintbox.height - (3*mar)) / length( segmentclasses );

brush.Color := clwhite;
fillrect( clientrect );

pen.color   := clblack;
pen.Width   := 3;

for i := 0 to high( segmentclasses ) do
with segmentclasses[i] do
if high( ds ) > 1 then
begin

   y := round( rh * i ) +mar;

   textout( mar div 2, y - ( textheight( '9' ) div 2 ), inttostr( length( ids )));

   for j := 0 to high( ds ) do
   begin

      x1 := mar+ round( rw * ds[ j, 0 ] ) +1;

      x2 := mar+ round( rw * ds[ j, 1 ] ) -1;

      moveto( x1, y);

      lineto( x2, y);

   end;
 end
end;

result := true;
end;

function SortSegmentclasses( var Arr: Tsegmentclasses ) : boolean;
var
   i : integer;
   J, K      : integer;
   ThisValue : tsegmentclass;                                    {Mod. #1}
begin
   result := false;

   if not assigned( arr ) then
   begin
    exit;
   end;

   if length( Arr ) < 0 then
   begin
    exit;                             {Mod. #2}
   end;

   //-------------------------

   for J := 1 to high( arr ) do
      begin
         ThisValue := Arr[J];
         K := J - 1;
         while (K > -1) and (length( ThisValue.ids ) > length( Arr[K].ids ) ) do            {Mod. #4}
            begin
               Arr[K + 1] := Arr[K];
               K := K - 1
            end;
         Arr[K + 1] := ThisValue
      end;

for i := 0 to high( segmentclasses )-1 do
 if length( segmentclasses[ i ].ids ) <  length( segmentclasses[ i+1 ].ids )
  then showmessage('Error sorting segmentclasses');

result := true;

{ writeln(Count, ' entries sorted') ;}                   {Mod. #3}
end;


end.
