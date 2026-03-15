unit ufrpaths;
// independent

interface

uses
 types, Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Vcl.ComCtrls, utypes, vcltee.TeEngine, vcltee.Series,
  vcltee.TeeProcs, vcltee.Chart, ufrsg_saveas, vcltee.TeCanvas;

const

 nodesizebase =  30;

type
  Tfrpaths = class(TFrame)
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    Image1: TImage;
    Splitter1: TSplitter;
    sbgridvisits: TSpeedButton;
    Chart1: TChart;
    Series1: TBarSeries;
    SpeedButton2: TSpeedButton;
    ListBox1: TListBox;
    ListBox2: TListBox;
    Timer1: TTimer;
    frsg_saveas1: Tfrsg_saveas;
    Pathtree: TTreeView;
    Button1: TButton;
    procedure DrawTeePath( points : tpoints );
    procedure DrawTeePathWithIntensity( points : tpoints; gridseq : TIntegerDynArray );
    function DrawTeeNetWork : boolean;
    procedure CosmeticProperties;
    function DrawTeeNodes : boolean;
    function  DrawNetWork : boolean;
    function ShowSizedColoredGridNodes( canvas : Tcanvas ) : boolean;
    function SetGridNodesSizeColor : boolean;
    procedure FrameResize(Sender: TObject);

    function  ExecPaths : boolean;
    procedure SpeedButton1Click(Sender: TObject);
    procedure ImageToclipboard;
    procedure sbgridvisitsClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
   function SetVirtualNodes( canvas : Tcanvas ) : boolean;
    procedure ListBox2Click(Sender: TObject);
    function getetname( strxx : string ) : string;
    procedure Image1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Timer1Timer(Sender: TObject);
    procedure ListBox2MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button1Click(Sender: TObject);

  private

  public

     pointsrect : trect;

  end;

var

  NodeSize,    NodeColorIntensity    : integer;
  LineDensity, LineColorIntensity : integer;

implementation
uses urawdata, uvariables, uselbuftools, Clipbrd, ustringlist,  upathcrosstab, unodeaspects,
uthegrid, uvisitcounts, ustringgrid, upaths {,  Main};

{$R *.dfm}

procedure Tfrpaths.Button1Click(Sender: TObject);
begin
if image1.Visible then
begin
  image1.Hide;
  Pathtree.show
end
else
begin
  Pathtree.Hide;
  image1.show
end;

end;

procedure Tfrpaths.CosmeticProperties;
begin
  Pathtree.Color := clSilver;
end;

procedure Tfrpaths.FrameResize(Sender: TObject);
begin

frsg_saveas1.align := alclient;
frsg_saveas1.Hide;

align := alclient;

if currentonly
 then listbox1.Hide
 else listbox2.hide;

if listbox1.visible then AdjustListboxWidth( listbox1 );
if listbox2.visible then AdjustListboxWidth( listbox2 ) ;

image1.Show;
image1.Align :=  alclient;
image1.Show;

Pathtree.Show;
Pathtree.Align :=  alclient;
Pathtree.Show;

panel1.Align := albottom;
chart1.align := alclient;
image1.align := alclient;

if nprim < 1 then exit;

if not execpaths then
begin
 exit;
end;

image1.hide;
Pathtree.Show;

end;


function Tfrpaths.DrawTeeNodes : boolean;
var i , w, k : integer; oldbrushcolor, oldpencolor : tcolor;
  mynode: TTreeNode;
begin
result := false;

try
  if not SetGridNodesSizeColor then exit;

  with Pathtree do
  begin

     oldbrushcolor := brush.color;
     //oldpencolor   := pen.color;

     with vthegridclass do
     for i := 0 to high( thegrid ) do
     with thegrid[ i ] do
     begin

       virtnode := vpaths.VirtualOfPoint( node, Pathtree.Width, Pathtree.Height );

       {gridnodesize := gridnodesize / 2;
       w := round( gridnodesize );
       if w < 3 then w := 3;}

       brush.color := gridnodecolor;
       //pen.Color     := brush.color;


       with virtnode do
       begin
         mynode := Pathtree.Items.Add(nil, IntToStr(i));
         mynode.Data := Pointer(i);
       end;

     //  textout( x, y, inttostr( thegrid[i].x ) + ', ' + inttostr( thegrid[i].y ));

     end;

     brush.color := oldbrushcolor;
     //pen.Color   := oldpencolor;

   end;
 except
  exit;
 end;
 result := true;
end;



function Tfrpaths.ShowSizedColoredGridNodes( canvas : Tcanvas ) : boolean;
var i , w, k : integer; oldbrushcolor, oldpencolor : tcolor;
begin
oldbrushcolor := clblack;
result := false;

try
  if not SetGridNodesSizeColor then exit;

  with canvas do
  begin

     oldbrushcolor := brush.color;
     oldpencolor   := pen.color;

     with vthegridclass do
     for i := 0 to high( thegrid ) do
     with thegrid[ i ] do
     begin

       virtnode := vpaths.VirtualOfPoint( node, image1.Width, image1.Height );

       gridnodesize := gridnodesize / 2;
       w := round( gridnodesize );
       if w < 3 then w := 3;

       brush.color := gridnodecolor;
       pen.Color     := brush.color;

       with virtnode do ellipse( x -w, y - w, x + w, y + w );

     //  textout( x, y, inttostr( thegrid[i].x ) + ', ' + inttostr( thegrid[i].y ));

     end;

     brush.color := oldbrushcolor;
     pen.Color   := oldpencolor;

   end;
 except
  exit;
 end;
 result := true;
end;

function Tfrpaths.SetVirtualNodes( canvas : Tcanvas ) : boolean;
var i , w, k : integer;
begin

 result := false;
 if not assigned( vthegridclass ) then exit;

 try

  with canvas do
     with vthegridclass do
     for i := 0 to high( thegrid ) do
      thegrid[ i ].virtnode := vpaths.VirtualOfPoint( thegrid[i].node, image1.Width, image1.Height );

 except
  exit;
 end;
 result := true;
end;


function Tfrpaths.SetGridNodesSizeColor : boolean;
var i , w, k : integer;
begin
result := false;

if not vetvisits.ETcountsToGridCounts then exit;

nodesize           := fNodeAspectDlg.SizeAspects.ItemIndex;
nodecolorintensity := fNodeAspectDlg.ColorAspects.ItemIndex;

with vthegridclass do
for i := 0 to high( thegrid ) do
 with thegrid[ i ], vpaths do
 begin

    // NODE SIZE

     if nodesize = 0 then gridnodesize := nodesizebase * 3 * rawprob;  ///!!!

     if nodesize = 1 then gridnodesize := nodesizebase * probasnode;
     if nodesize = 2 then gridnodesize := nodesizebase * probasorig;
     if nodesize = 3 then gridnodesize := nodesizebase * probasdest;

     for k := 0 to 2 do myrgbarr[k] := 0;

    // NODE COLOR

     if ( nodecolorintensity = 0 )  then myrgbarr[0] := round( 255 * rawprob  );

     if ( nodecolorintensity = 1 )  then myrgbarr[2] := round( 255 * probasnode  );
     if ( nodecolorintensity = 2 )  then myrgbarr[1] := round( 255 * probasorig );
     if ( nodecolorintensity = 3 )  then myrgbarr[0] := round( 255 * probasdest );

     gridnodecolor := rgb( myrgbarr[ 0 ] , myrgbarr[ 1 ], myrgbarr[ 2 ] );

 end;
result := true;
end;


function Tfrpaths.ExecPaths : boolean;
begin
result := false;
try

frsg_saveas1.Hide;

image1.Align := alclient;

if DrawNetWork then
try
 vpathcrosstab.Mat2Chart( chart1, pathlinewidthbase );
 except
 exit;
end;

if not currentonly then
 if not {DrawTeeNodes} ShowSizedColoredGridNodes( qbitmap.Canvas ) then exit;

if assigned( qbitmap ) then
   image1.Canvas.CopyRect( image1.clientrect , qbitmap.canvas, image1.ClientRect );

except
  exit
end;
result := true;
end;

function Tfrpaths.getetname( strxx : string ) : string;
var ss : string;
begin
 ss := strxx;
 ss := trim( ss);
 delete( ss, 1, pos( ' ', ss ));
 ss := trim(ss);
 delete( ss, pos( ' ', ss ), 999 );
 result := ss;
end;

procedure Tfrpaths.DrawTeePathWithIntensity( points : tpoints; gridseq : TIntegerDynArray );
var  i : integer; oldwidth : integer;
     mynode: TTreeNode;
begin
  if not assigned(points) then
    Exit;
  if Length(points) < 2 then
    Exit;

  Pathtree.Items.BeginUpdate;
  try
    Pathtree.Items.Clear;
    for i := 0 to High(points) - 1 do
    begin
      mynode := Pathtree.Items.Add(nil, IntToStr(i));
      mynode.Data := Pointer(i);
      mynode.ImageIndex := -1;
    end;
  finally
    Pathtree.Items.EndUpdate;
  end;
end;

procedure Tfrpaths.DrawTeePath( points : tpoints );
var  i : integer;
begin
  if not assigned(points) then
    Exit;
  if Length(points) < 2 then
    Exit;

  Pathtree.Items.BeginUpdate;
  try
    Pathtree.Items.Clear;
    for i := 0 to High(points) - 1 do
      Pathtree.Items.Add(nil, IntToStr(i));
  finally
    Pathtree.Items.EndUpdate;
  end;
end;

function Tfrpaths.DrawNetWork : boolean;
var pathpoints, virtpathpoints : tpoints;
currid : integer;
gridnodesequence : TIntegerDynArray;
begin

result := false;

if assigned( vetvisits )
 then freeandnil( vetvisits );
vetvisits := Tetvisits.create;

if assigned( vpaths ) then freeandnil( vpaths );
vpaths := Tpaths.Create;

if assigned( vpathcrosstab ) then freeandnil( vpathcrosstab );
if not assigned( vthegridclass ) then exit; 
with vthegridclass do
 vpathcrosstab := Tpathcrosstab.create( length( thegrid ), length( thegrid ) );

qbitmap := tbitmap.create;
qBitmap.Width    := image1.Width;
qBitmap.Height   := image1.height;
image1.picture.bitmap := qbitmap;

try
 with qbitmap.canvas do
 begin

  brush.Color := clWhite;
//  fillrect( qbitmap. ); // 21.05.04

 // GetpointsRect( gridnodes, pointsrect );

  pen.color := clblack;
  rectangle( pointsrect );

  pen.color := clblack;
  //rectangle( clientrect );

  pen.width := 2;

end;
except
 exit;
end;

try

 vthegridclass.InitTheGridCounts;

  vpaths.leftmar :=  20;
  vpaths.rightmar := 20;


 if not vetvisits.GetEventTypeGridIndices then exit;

 if currentonly then
 begin
     currid := currentid;
     vetvisits.CountSequence( currid );
     vetvisits.GetIdGridSequence( currid, pathpoints );

    vetvisits.sequence2list( currid, listbox2.Items );

     vpaths.Points2Virt( pathpoints, virtpathpoints, image1.width, image1.height );

     if vpaths.GetLoopingList( currid ) then
        if vpaths.AdjustLeftRightMargins( qbitmap.canvas, virtpathpoints, 0, image1.width ) then
          vpaths.Points2Virt( pathpoints, virtpathpoints, image1.width, image1.height );

     //vpaths.DrawPath( virtpathpoints );

     vetvisits.GetIdNodeSequence( currid, gridnodesequence );
     vpathcrosstab.AddPath2CrossTab( gridnodesequence, 1 );
     vpathcrosstab.GetMatMinMax;
     setvirtualnodes( image1.Canvas );
     //vpaths.DrawPathWithIntensity( virtpathpoints, gridnodesequence );
     DrawTeePathWithIntensity( virtpathpoints, gridnodesequence );

    // vpaths.DrawPathOfNodeSequence( gridnodesequence, image1.width, image1.height );

     vpaths.AddNodeNumbers( virtpathpoints, clgreen );
   end
   else
    try
     listbox2.Hide;
     image1.Align := alclient;
     vpathcrosstab.AllPaths2PathCrossMat;
     vpaths.DrawAllPaths( listbox2.Items, image1.Width, image1.Height );
     try
      if assigned( vthegridclass ) then
       //showmessage('high( vthegridclass. thegrid )=' + inttostr( high( vthegridclass. thegrid )));
       if vthegridclass.NewGetVisitProbs  //showmessage( 'GetVisitProbs is true');
        then ShowSizedColoredGridNodes( qbitmap.canvas ) { DrawTeeNodes};
      except
       exit;
      end;
    except
     exit;
    end;
 except
  exit
 end ;

 //if assigned( vpaths ) then freeandnil( vpaths );
 result := true;

end;

function Tfrpaths.DrawTeeNetWork : boolean;
var pathpoints, virtpathpoints : tpoints;
currid : integer;
gridnodesequence : TIntegerDynArray;
begin

result := false;

if assigned( vetvisits )
 then freeandnil( vetvisits );
vetvisits := Tetvisits.create;

if assigned( vpaths ) then freeandnil( vpaths );
vpaths := Tpaths.Create;

if assigned( vpathcrosstab ) then freeandnil( vpathcrosstab );
if not assigned( vthegridclass ) then exit;
with vthegridclass do
 vpathcrosstab := Tpathcrosstab.create( length( thegrid ), length( thegrid ) );

try
  Pathtree.Items.Clear;
except
  Exit;
end;

try

 vthegridclass.InitTheGridCounts;

  vpaths.leftmar :=  20;
  vpaths.rightmar := 20;


 if not vetvisits.GetEventTypeGridIndices then exit;
 if currentonly then
 begin
     currid := currentid;
     vetvisits.CountSequence( currid );
     vetvisits.GetIdGridSequence( currid, pathpoints );

    vetvisits.sequence2list( currid, listbox2.Items );

     vpaths.Points2Virt( pathpoints, virtpathpoints, image1.width, image1.height );
     if vpaths.GetLoopingList( currid ) then
        if vpaths.AdjustLeftRightMargins( qbitmap.canvas, virtpathpoints, 0, image1.width ) then
          vpaths.Points2Virt( pathpoints, virtpathpoints, image1.width, image1.height );

     //vpaths.DrawPath( virtpathpoints );

     vetvisits.GetIdNodeSequence( currid, gridnodesequence );
     vpathcrosstab.AddPath2CrossTab( gridnodesequence, 1 );
     vpathcrosstab.GetMatMinMax;
     setvirtualnodes( image1.Canvas );
    // vpaths.DrawPathWithIntensity( virtpathpoints, gridnodesequence );
     DrawTeePathWithIntensity( virtpathpoints, gridnodesequence );

    // vpaths.DrawPathOfNodeSequence( gridnodesequence, image1.width, image1.height );

     vpaths.AddNodeNumbers( virtpathpoints, clgreen );
   end
   else
    try
     listbox2.Hide;
     image1.Align := alclient;
     vpathcrosstab.AllPaths2PathCrossMat;
     vpaths.DrawAllPaths( listbox2.Items, image1.Width, image1.Height );
     try
      if assigned( vthegridclass ) then
       //showmessage('high( vthegridclass. thegrid )=' + inttostr( high( vthegridclass. thegrid )));
       if vthegridclass.NewGetVisitProbs  //showmessage( 'GetVisitProbs is true');
        then ShowSizedColoredGridNodes( qbitmap.canvas ) { DrawTeeNodes};
      except
       exit;
      end;
    except
     exit;
    end;
 except
  exit
 end ;

 //if assigned( vpaths ) then freeandnil( vpaths );
 result := true;

end;

procedure Tfrpaths.SpeedButton1Click(Sender: TObject);
begin
 if currentonly
  then listbox2.visible := not listbox2.visible
  else listbox1.Visible := not listbox1.Visible;
 frameresize(self);
// Execpaths; 
end;

procedure Tfrpaths.ImageToclipboard;
begin
  ClipBoard.Clear;
  ClipBoard.Assign( Image1.Picture );
end;

procedure Tfrpaths.sbgridvisitsClick(Sender: TObject);
begin
 vetvisits.Counts( frsg_saveas1.sgsaveas );
 if not AdvAdjustTableAndColWidth( frsg_saveas1.sgsaveas, 10, clientwidth )
   then showmessage('Error in AdjustTableAndColWidth');

 listbox2.Hide;
 image1.Hide;
 speedbutton1.hide;
 frsg_saveas1.Show;
 //mainform.sbsave.enabled := true;
end;

procedure Tfrpaths.SpeedButton2Click(Sender: TObject);
begin
if chart1.Visible then
begin
 image1.show;
 frsg_saveas1.hide;
 chart1.hide;
 SpeedButton2.hint := 'Show Weight Distribution';
end
else
begin
 image1.hide;
 frsg_saveas1.hide;
 chart1.show;
 SpeedButton2.hint := 'Show Path Network';
 listbox1.hide;
end;
end;

procedure Tfrpaths.ListBox1Click(Sender: TObject);
var ev : string; px : tpoint;
begin
with listbox1 do
 ev := items[ itemindex ];

 px := vthegridclass.GetEventGridVirtualCoordinates( ev );

with image1.canvas do
begin
  moveto( px.X, px.Y );
  rectangle( px.X -3, px.Y - 3, px.x + 3, px.y + 3 );
  //image1.onclick(self);
 copymode := cmSrcInvert;
 textout( px.x, px.y, ev );
 copymode :=  cmSrcCopy;
end;

end;

procedure Tfrpaths.ListBox2Click(Sender: TObject);
var ev : string; px : tpoint;
begin
{ with listbox2 do
  ev := getetname( items[ itemindex ] );

 px := vthegridclass.GetEventGridVirtualCoordinates( ev );}

(*
with image1.canvas do
begin
 moveto( px.x, px.y );
 image1.Hint := 'Click node to see label';
 {copymode := cmSrcInvert;
 textout( px.x, px.y, ev );
 copymode :=  cmSrcCopy;}
end;
*)
end;

procedure Tfrpaths.Image1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var i, k : integer; s : string;
begin
if currentonly then exit;
image1.showhint := true;

timer1.enabled := false;
if vthegridclass.GetPointlabels( X, Y, xnodelabels ) then
with listbox1 do
begin
   s := '';
   for i := 0 to count-1 do selected[i] := false;
   multiselect := true;
   for i := 0 to xnodelabels.count-1 do
   begin
    k := items.indexof( trim( xnodelabels[i] ) );
    if k > -1 then
    begin
     selected[ k ] := true;
     s := s + xnodelabels[i] + '; ';
    end;
   end;
   delete( s, length( s )-1, 2 );
   image1.hint := s;
 end;
 //timer1.enabled := true;
end;

procedure Tfrpaths.Timer1Timer(Sender: TObject);
begin
image1.hint := 'Click node to see label';
timer1.enabled := false;
end;

procedure Tfrpaths.ListBox2MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
listbox2.hint := '';
end;

end.
