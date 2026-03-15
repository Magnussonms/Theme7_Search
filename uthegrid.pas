unit uthegrid;
// independent

interface

uses Types, Graphics, utypes, Classes, Grids;

type

TTheGridRecord = record

 etname : string;

 node, virtnode, abspos : Tpoint;  // grid node

 gridnodesize : double;
 gridnodecolor : tcolor;

 NrawOccs : integer;
 RawProb  : double;

 NasPatNodes,  NasPatOrig,  NasPatInner,  NasPatDest : integer;

 ProbAsNode,   ProbAsOrig,  ProbAsInner,  ProbAsDest : double;  //pro of all visits etc in TheGrid

end;

TTheGridClass = class

  constructor Create;
  destructor Destroy; override;
  procedure  InitTheGridCounts;
  function   GridXY2points( var points : Tpoints): boolean ;
  function   GetEventGridIndex( ev : string ): integer;
  function   ReadGridFile : boolean;
  function   GetGridPointsMinMax( var xmin, ymin, xmax, ymax : integer ) : boolean;
  function   TheGrid2StringTable( sg : tstringgrid ) : boolean ;
  function   GridPointAt( i : integer ) : tpoint ;
  function   GetmaxVisits( kind : byte ) : integer ;
  function   NewGetVisitProbs : boolean;
  function   GetEventGridCoordinates( ev : string ): Tpoint;
  function   GetPointLabels( xm, ym : integer; nodelabels : Tstrings ) : boolean;
  procedure  GridEtnames2Stringlist( list : tstrings );
  function   GetEventGridVirtualCoordinates( ev : string ): Tpoint;

  private

   filestringlist : Tstringlist;

   axlist, bxlist : tstringlist;

  public

   TheGrid : array of TTheGridRecord;

   gxlow, gylow, gxhi, gyhi : integer;

end;

function ImportTheGrid: Boolean;

var  vthegridclass : Tthegridclass;

  xnodelabels : tstringlist;


implementation
uses umystatsandstrings, urawdata, ubpfunctions, uvariables, idglobal, ustringlist, SysUtils, Dialogs;

constructor Tthegridclass.Create;
begin
 inherited create;
 axlist := tstringlist.create;
 axlist.Sorted := true;
 bxlist := tstringlist.create;
 bxlist.Sorted := true;
end;

destructor Tthegridclass.Destroy;
begin
 inherited destroy;
 freeandnil( axlist );
 freeandnil( bxlist );
end;

function ImportTheGrid: Boolean;
begin
result := true;
if not fileexists( 'gridfile.nxy' ) then exit;
result := false;
try
   if assigned( vthegridclass ) then freeandnil( vthegridclass );
   if fileexists( 'gridfile.nxy' ) then
   begin
     vthegridclass := Tthegridclass.Create;
     if not vthegridclass.ReadGridFile then
     begin
       showmessage( 'Error/Warning reading gridfile: gridfile.nxy');
       freeandnil( vthegridclass );
     end;
   end;
except
 showmessage('OpenProjectTables: exception error 1');
 exit;
end;
result := true;
end;

procedure Tthegridclass.GridEtnames2Stringlist( list : tstrings );
var i, k : integer;
begin
 list.Clear;
 for i := 0 to high( thegrid ) do
 begin
   k := EventTypeList.indexof( thegrid[ i ].etname );
   if ( k > -1 ) and ( NofNode( k + 1 ) > 0 )
    then list.add( thegrid[ i ].etname );
 end;
end;            

function Tthegridclass.GetmaxVisits( kind : byte ) : integer ;
var i, maxval : integer;
begin
maxval := -99999;
with vthegridclass do
for i := 0 to high( thegrid ) do
with thegrid[ i ] do
begin
 if (kind=0) and ( NasPatNodes > maxval) then maxval :=  NasPatNodes;
 if (kind=1) and ( NasPatOrig > maxval)  then maxval :=  NasPatOrig;
 if (kind=2) and ( NasPatDest > maxval)  then maxval :=  NasPatDest;
end;
result := maxval;
end;

procedure Tthegridclass.InitTheGridCounts;
var i : integer;
begin
try
 for i := 0 to high( thegrid ) do
 with thegrid[ i ] do
 begin
   NrawOccs     := 0;
   NasPatNodes := 0;
   NasPatOrig  := 0;
   NasPatDest  := 0;
   ProbAsNode  := 0;
   ProbAsOrig  := 0;
   ProbAsDest  := 0;
 end;
except
 exit;
end;
end;

function Tthegridclass.GridPointAt( i : integer ) : tpoint ;
begin
with vthegridclass do
begin
 result.X := thegrid[ i ].node.X;
 result.Y := thegrid[ i ].node.y;
end;
end;

function Tthegridclass.ReadGridFile : boolean;
var i, nn : integer; s, xstr, name : string; xlist : tstringlist;
begin
result := false;
try

 nn := 0;

 name := 'gridfile.nxy';

 filestringlist := Tstringlist.create;
 xlist := Tstringlist.create;

// gridlabels := Tstringlist.create;
// pathlabels := Tstringlist.create;

 if fileexists( name ) then
 begin

  filestringlist.LoadFromFile( name );

  if filestringlist.Count < 1 then
  begin
   showmessage('Warning: ' + name + ' is present but has no points');
   exit;
  end;

  nn := 0;
  for i := 0 to filestringlist.count-1 do
   if trim( filestringlist[i] ) <> '' then inc( nn );

  setlength( TheGrid, nn );

  nn := 0;
  for i := 0 to filestringlist.count-1 do
  begin

     s := lowercase( trim( filestringlist[ i ] ) );

     if s <> '' then
     begin

      xlist.Clear;
      extractstrings([tab, ' '], [], pchar( s ), xlist);

      xstr := xlist[0] ; //copy( s, 1, pos( ' ', s )-1 );

      TheGrid[ nn ].etname :=  xstr ;

      if not isstrnumeric( xlist[1], '0123456789-' ) then
      begin
       showmessage('not isstrnumerics( xlist[1] )=' + xlist[1] );
      end;

      if not isstrnumeric( xlist[2], '0123456789-' ) then
      begin
       showmessage('not isstrnumerics( xlist[2] )=' + xlist[2] );
      end;

      with thegrid[ nn ] do
      begin

       node.x := strtoint( xlist[1] );
       node.y := strtoint( xlist[2] );

       if xlist.Count > 3 then
       begin
         node.x := strtoint( xlist[1] );
         node.y := strtoint( xlist[2] );
       end;

      end;

      inc( nn );

   end;
  end;
 end;

 freeandnil( xlist );

 if nn < 2 then exit;

// if not GridXY2points( gridnodes ) then exit;

 if not GetGridPointsMinMax( gxlow, gylow, gxhi, gyhi ) then exit;

 // if not TheGrid2StringTable( sg ) then exit;

except
 exit
end;
result := true;
end;

function Tthegridclass.GetPointlabels( xm, ym : integer; nodelabels : tstrings ) : boolean;
var i, w : integer;
begin
result := false;
if not assigned( vthegridclass ) then exit;
nodelabels.clear;

with vthegridclass do
 for i := 0 to high( thegrid ) do
  with thegrid[ i ] do
  begin
//   virtnode := vpaths.VirtualOfPoint( node, image1.Width, image1.Height );

   gridnodesize := gridnodesize / 2;
   w := round( gridnodesize );
   if w < 5 then w := 5;

   with virtnode do
   if ( xm >= x-w) and ( xm <= x+w ) and ( ym >= y-w ) and ( ym <= y+w ) then
   begin
    result     := true;
    nodelabels.add( etname );
   end;
 end;
end;


function Tthegridclass.GetGridPointsMinMax( var xmin, ymin, xmax, ymax : integer ) : boolean;
var i : integer;
begin

result := false;

 if not assigned( TheGrid ) then exit;

  xmin   := TheGrid[0].node.X;
  ymin   := TheGrid[0].node.Y;

  xmax   := TheGrid[0].node.x;
  ymax   := TheGrid[0].node.Y;

 for i := 0 to high( TheGrid ) do
 with TheGrid[i].node do
 begin

   if x < xmin   then xmin   := x;
   if y < ymin   then ymin   := y;

   if x > xmax   then xmax   := x;
   if y > ymax   then ymax   := y;

  end;

result := true;

end;


function Tthegridclass.GridXY2points( var points : Tpoints): boolean ;
var i : integer;
begin
result := false;
if not assigned( thegrid ) then exit;

setlength( points, length( thegrid ));
for i := 0 to high( points ) do
 with points[ i ] do
 begin
   x := thegrid[i].node.x;
   y := thegrid[i].node.Y
 end;
result := true;
end;

function Tthegridclass.GetEventGridIndex( ev : string ): integer;
var i : integer;
begin
result := -1;
if ev = '' then exit;
axlist.clear;

extractstrings([','], [], pchar( ev ), axlist );

for i := 0 to high( TheGrid ) do
begin

 bxlist.clear;
 extractstrings([','], [], pchar( thegrid[i].etname ), bxlist );

 if {ev = thegrid[i].etname} IdenticalLists( axlist, bxlist ) then
 begin
  result := i;
  exit;
 end;
end; 
 //showmessage('event type= ' + ev + ' not found in TheGrid' );
end;

function Tthegridclass.GetEventGridCoordinates( ev : string ): Tpoint;
var i : integer; px : tpoint;
begin
px.X := -1;
px.Y := -1;
result := px;
for i := 0 to high( TheGrid ) do
 if ev = thegrid[i].etname then
 begin
  result.x := thegrid[i].node.X;
  result.Y := thegrid[i].node.y;
  exit;
 end;
 //showmessage('event type= ' + ev + ' not found in TheGrid' );
end;


function Tthegridclass.GetEventGridVirtualCoordinates( ev : string ): Tpoint;
var i : integer; px : tpoint;
begin
//showmessage( ev );
px.X := -1;
px.Y := -1;
result := px;
for i := 0 to high( TheGrid ) do
 if ev = thegrid[i].etname then
 begin
  result.x := thegrid[i].virtnode.X;
  result.Y := thegrid[i].virtnode.y;
  exit;
 end;
 //showmessage('event type= ' + ev + ' not found in TheGrid' );
end;


function Tthegridclass.TheGrid2StringTable( sg : tstringgrid ) : boolean ;
var i : integer;
begin
result := false;
if not assigned( vthegridclass ) then exit;
with SG, vthegridclass do
begin

     colcount := 10;

     cells[ 0, 0 ] := 'Event Type';
     cells[ 1, 0 ] := 'X';
     cells[ 2, 0 ] := 'Y';
     cells[ 3, 0 ] := 'N';
     cells[ 4, 0 ] := 'AsTerm';
     cells[ 5, 0 ] := 'AsFirst';
     cells[ 6, 0 ] := 'AsLast';
     cells[ 7, 0 ] := 'P_Term';
     cells[ 8, 0 ] := 'P_First';
     cells[ 9, 0 ] := 'P_Last';
   rowcount := length( thegrid ) +1;
   for i := 0 to high( thegrid ) do
   with thegrid[i] do
   begin
     cells[ 0, i+1 ] := etname;
     cells[ 1, i+1 ] := inttostr(   node.X );
     cells[ 2, i+1 ] := inttostr(   node.Y );
     cells[ 3, i+1 ] := inttostr(   NrawOccs );
     cells[ 4, i+1 ] := inttostr(   naspatnodes );
     cells[ 5, i+1 ] := inttostr(   naspatorig );
     cells[ 6, i+1 ] := inttostr(   naspatdest );
     cells[ 7, i+1 ] := floattostrf( probasnode, ffFixed, 7,3 );
     cells[ 8, i+1 ] := floattostrf( probasorig, ffFixed, 7,3 );
     cells[ 9, i+1 ] := floattostrf( probasdest, ffFixed, 7,3 );
    end;
  end;
result := true;
end;

function Tthegridclass.NewGetVisitProbs : boolean;
var i: integer;
begin
result := false;

try

 // showmessage('NewGetVisitProbs: high( thegrid )= ' + inttostr( high( thegrid ) ));
  for i := 0 to high( thegrid ) do
  with thegrid[i] do
  begin
   probasnode  := 0;
   probasorig  := 0;
   probasdest  := 0;
  end;

  for i := 0 to high( thegrid ) do
  with thegrid[i] do
  if NrawOccs > 0 then
  try
   probasnode  := NasPatNodes / NrawOccs; //maxvisits ;
   probasorig  := NasPatOrig  / NrawOccs; //maxorigin ;
   probasdest  := NaspatDest  / NrawOccs; //maxdestin ;
   probasinner := probasnode - (probasorig + probasdest);
  except
    exit
  end
except
 exit;
end;
  result := true;

end;

initialization

 xnodelabels := tstringlist.create;

finalization

 freeandnil( xnodelabels );

end.

