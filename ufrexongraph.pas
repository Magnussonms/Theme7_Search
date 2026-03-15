unit ufrexongraph;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls,
  vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, StdCtrls, vcltee.Series, Spin, ComCtrls,
  utypes;

type
  Tfrexongraph = class(TFrame)
    TheExonChart: TChart;
    Series1: TPointSeries;
    exonbottompanel: TPanel;
    Series2: TPointSeries;
    Series3: TPointSeries;
    Series4: TLineSeries;
    Series5: TPointSeries;
    terminalscheck: TCheckBox;
    Series6: TLineSeries;
    vertical: TCheckBox;
    SpinEdit2: TSpinEdit;
    Singleoccs: TCheckBox;
    Indeponly: TCheckBox;
    packetscheck: TCheckBox;
    Series7: TPointSeries;
    showleftlabels: TCheckBox;
    Series9: TPointSeries;
    Series8: TLineSeries;
    Series10: TLineSeries;
    Image1: TImage;
    ExonSplitter: TSplitter;
    procedure FrameResize(Sender: TObject);
    procedure SpinEdit2Change(Sender: TObject);
    function  Exondiagram( id : integer ): boolean;
    procedure SpinEdit1Change(Sender: TObject);
    procedure packetscheckClick(Sender: TObject);
    function SetSelection( checked : boolean ): boolean;
    procedure TheExonChartBeforeDrawAxes(Sender: TObject);
    function  Associates2Chart2011( serno, y : integer  ): boolean;
    function  AddAssociates( serno, y : integer ): boolean;
    procedure drawexonlabels(Sender: TObject);

    function WhenIsEventType: boolean;

    function DrawExonGraph( id : integer; occtrees : tbp; qyy : integer; showterminals, showpacketzones : boolean;
                        colotype, offset, occnum : integer; indeponly : boolean ): boolean ;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses udatamodule,  math, utreetools, uvariables, types, ubpfunctions, ucharttools, udyntools, udynlists, uobsperiods, uobspertools,
urawdata, umpmtfunctions, udiagramtools, udynsort, usertools, upacketfunctions,
upacket2010;

//var labelsarr : array of tlabel;

var doubleser :Tdyndouble_Series;
  offset : integer;
  occtrees : Tbp;

var idbuf : tintegerdynarray;

{$R *.dfm}


function MakeDoubleSer( n : integer ): boolean;
var i, t1, t2 :integer;
begin
result := false;
try

  t1 := 0;
  t2 := random( 100 ) +1;

  finalize( doubleser );
  for i := 0 to n do
  begin

   if not addintpair( doubleser, t1, t2 ) then exit;

   t1 := t2 + random( 500 ) +1 ;
   t2 := t1 + random( 100 ) +1 ;

  end;

except
 exit
end;
result := true;
end;



(*
function DrawPatternTree( id : integer; chart : tchart ): boolean;
var i, etn : integer; pnew : branch; xok : boolean;
begin
result := false;

try

 pnew := nil;
 etn  := 0;
 if not CopyTree( bp[ id ], pnew, etn ) then exit;
 etn  := 0;
 if not Terminalnumbering( pnew, etn, 100 ) then exit;
 xok := false;

 while not xok do
 begin
   xok := true;
   if not UpTreeOccTiming( pnew, xok ) then exit;
 end;

 with chart do
 begin

   for i := 0 to seriescount-1 do
    with series[i] do
    begin
     clear;
     xvalues.order          := loNone;
     yvalues.order          := loNone;
    end;

   {series[0].xvalues.order     := loNone;
   series[0].yvalues.order     := loNone;}

   title.Font.Size := 14;
   title.Caption   := 'ExonChart';
   title.visible   := false;

   Leftaxis.items.Clear;
   leftaxis.Labels        := false;
   Leftaxis.title.caption := '';

   leftaxis.Increment     := 1;

   leftaxis.Automatic   := false;
   leftaxis.inverted    := true;
   //leftaxis.automaticMinimum := true;
   //leftaxis.automaticMaximum := true;
   leftaxis.Minimum     := - 50;
   leftaxis.Maximum     := (LengthOfNode(id) * 100) -50;

   bottomaxis.title.Caption    := 'Level';
   bottomaxis.Inverted  := true;
   bottomaxis.Grid.Hide;
   bottomaxis.AutomaticMaximum := true;
   bottomaxis.AutomaticMinimum := true;

  // series[1].ColorEachPoint := false;

 end;

  if not DrawTreeLines( chart, 1, 0, pnew, false, true, false, patterntopcolor ) then exit;

  dispose( pnew );
  pnew := nil;
except
 exit
end;

result := true;

end;

function ConnectionGraph( occtrees : tbp; var chart : tchart ): boolean;
var i : integer; terminallist : tstringlist; t_list : TintegerdynTable;
begin
result := false;
try
try

 if not AddIdToTlist( occtrees, t_list ) then exit;

 if not SorTintegerdyntableByColumns( t_list, vararrayof([0, 1]), false ) then exit;

 terminallist := tstringlist.Create;

 with chart do
 begin

   leftaxis.automatic := false;
   leftaxis.Minimum := 0.5;
   leftaxis.Maximum :=  occtrees[0].len+1;
   leftaxis.visible := true;
   leftaxis.Labels := true;
   leftaxis.Grid.show;

   GetTerminalStrings( occtrees[0], terminallist );
   leftaxis.items.add( 0, ' ');
   for i := 0 to terminallist.count-1 do
      leftaxis.items.add( (i+1), terminallist[i]);

   leftaxis.items.add( bp[ occtrees[0].id ]^.len+1, ' ');
   leftaxis.items.add( bp[ occtrees[0].id ]^.len+2, ' ');

   if not DrawTlist( t_list, chart, 5 ) then exit;

 end;

finally
 freeandnil( terminallist );
end;
except
 exit
end;
result := true;
end;
*)

function Tfrexongraph.SetSelection( checked : boolean ): boolean;
var i, j : integer;
begin
result := false;
try

 finalize( idbuf );

 if not checked then
 begin
  for i := nprim+1 to high( bp ) do
  begin
   addint( idbuf, i );
   if indeponly.Checked and (not bp[ i ]^.indep ) then DeleteLast( idbuf )
  end
 end
 else
 begin
  for i := 0 to high( packetarray ) do
   if assigned( packetarray[ i ] ) then
   for j := 0 to 1 do
     if ( length( packetarray[ i, j ] ) > 0 ) then
     with packetarray[ i, j, 0 ] do
     begin
      addint( idbuf, packetid );
      if indeponly.Checked and (not bp[ i ]^.indep ) then DeleteLast( idbuf )
     end;
 end;
except
 exit
end;
result := true;
end;

{with bp[ spinedit1.value ]^ do
               for i := 1 to n do
                for j := getperiodstart( 1 ) to getperiodend( getnperiods ) do
                 series[ 0 ].addxy( j, 0, '', clyellow );}

{ with bp[ spinedit1.value ]^ do
               for i := 1 to n do
                for j := sert( b_ser, i ) to sert( e_ser, i ) do
                 series[ 1 ].addxy( j, 4, '', clbtnface ); }

procedure Tfrexongraph.packetscheckClick(Sender: TObject);
begin

 if not SetSelection( packetscheck.checked ) then exit;

 //spinedit1.OnChange(self);

end;

function AddVerticalLines( chart : tchart; serno, penwidth : integer; linecolo : tcolor; x : tintegerdynarray ): boolean;
var i : integer;
begin
result := false;
try

 with chart do
 begin
    LeftAxis.automatic := true;
    with series[ serno ] as tlineseries do
    begin
      //color     := linecolo;
      pen.Width := penwidth;
      pen.Style := psdot;
      for i := 0 to high( x ) do
      begin
       addxy( x[ i ],     LeftAxis.Minimum, '', linecolo );
       addxy( x[ i ],     LeftAxis.Maximum, '', linecolo );
       addnullxy( x[ i ], LeftAxis.Maximum );
      end;
    end;
  //invalidate;
  //refresh;
 end;

except
 exit
end;
result := true;
end;

procedure Tfrexongraph.TheExonChartBeforeDrawAxes(Sender: TObject);
begin
end;

Procedure GEtOccTreeMinMaxBranchTime( p : branch; var vmin, vmax : integer );
begin
if p <> nil then
 with p^ do
 begin

  if left  <> nil then GEtOccTreeMinMaxBranchTime( left, vmin, vmax );

  if id <= nprim then
  begin
   if wtime < vmin then vmin := wtime;
   if wtime > vmax then vmax := wtime;
  end;

  if right <> nil then GEtOccTreeMinMaxBranchTime( right, vmin, vmax );

 end;
end;

Procedure xxx( px : branch; d : double );
begin
if px <> nil then
 with px^ do
 begin

  if id <= nprim then
    wtime := wtime + round( d );

  if left  <> nil then xxx(  left, d );

  if right <> nil then xxx( right, d );

 end;
end;

function TerminalTimes2OriginPlus( p : branch; d : integer ): boolean;
var vmin, vmax : integer;
begin
result := false;
try

   vmin := maxint;
   vmax := -vmin;
   GEtOccTreeMinMaxBranchTime( p, vmin, vmax );

   xxx( p, -vmin + d );

except
 exit
end;
result := true;
end;

function Tfrexongraph.WhenIsEventType: boolean;
var i :integer;
begin
result := false;
try

  align := alclient;

  with theExonChart do
    for i := 0 to seriesCount - 1 do
     Series[i].Clear;

  if ispacket( currentid )
    then Exondiagram( currentid )
    else
    begin
      image1.Hide;
      with theExonChart do
      begin

          if not Periods2Dyndoubleseries( qqints  ) then exit;

          title.Hide;

          bottomaxis.Automatic := false;
          bottomaxis.Minimum   := -maxint;

          bottomaxis.Maximum   := qqints[ 1, high( qqints[ 1 ] ) ] +2;
          bottomaxis.Minimum   := qqints[ 0, 0 ] -2;

          leftaxis.Automatic := false;
          leftaxis.Minimum   := - maxint;

          leftaxis.maximum :=  0.4;
          leftaxis.Minimum := -0.4;

          axes.left.labels := true;
          axes.left.items.clear;
          axes.left.items.add( 0, eventtypelist[ currentid-1 ] );
          for i := 1 to nofnode(currentid) do
            Series[4].addxy(sert(bp[currentid]^.b_ser, i), 0);

       end;

      if not AddSampleSeparationLines( theExonChart, clblue, 4 ) then exit;

    end;

except
 exit
end;
result := true;
end;


function Tfrexongraph.Exondiagram( id : integer ): boolean;
var i, occnumber : integer;
begin
result := false;
try

 with theExonChart do
 begin

   offset := -1;
   spinedit2.Enabled := false;
   occnumber := 0;

   for i := 0 to seriescount - 1 do
    series[i].clear;

   if indeponly.Checked then
     if ispattern( currentid ) then
       if not bp[ currentid ]^.indep then
       begin
        showmessage('dependent pattern');
        exit;
       end;

   title.Font.Size := 14;
   title.Caption   := 'theExonChart';
   title.visible   := false;

   leftaxis.Items.Clear;

   leftaxis.Increment := 1;
   leftaxis.inverted  := true;
   leftaxis.automatic := false;

   leftaxis.Maximum   := max( leftaxis.minimum+1, 1 );
   leftaxis.minimum   := 0.5;
   leftaxis.Maximum   := 2.5;

   leftaxis.Grid.Hide;

   bottomaxis.Grid.Hide;
   bottomaxis.AutomaticMinimum := false;
   bottomaxis.AutomaticMaximum := false;
   bottomaxis.automatic        := false;

   bottomaxis.Minimum := - 10;
   bottomaxis.Maximum := qqints[ 1, high( qqints[ 1 ] ) ] + 5;
   bottomaxis.Minimum := qqints[ 0, 0 ] - 5;

   if not PatUpTabs22( currentid ) then exit;
   if not GetOccTrees( currentid, occtrees ) then exit;

   {if bothgraphs.checked then
     if not ConnectionGraph( occtrees, chart1 ) then exit;}

//   leftaxis.visible := true;

   if vertical.Checked then
   begin

      offset := 5;
//      bottomaxis.AutomaticMinimum := false;
//      bottomaxis.Minimum          := 0;

      leftaxis.maximum            := nofnode( currentid ) + 1 ;
      leftaxis.Labels             := false;

      for i := 0 to high( occtrees ) do
        TerminalTimes2OriginPlus( occtrees[ i ], offset );

      if singleoccs.Checked then
      begin
        spinedit2.MinValue := 1;
        spinedit2.Maxvalue := nofnode( currentid );
        spinedit2.value    := 1;
        spinedit2.Enabled  := true;
        occnumber := 1;
      end

   end;

   if not vertical.Checked then
   begin
     leftaxis.Minimum := - 0.5;
     leftaxis.Maximum := 0.5;
//     leftaxis.visible := true;
     offset := -1;
   end;

   if not DrawExonGraph( id, occtrees, 0, terminalscheck.Checked, packetscheck.checked, 1,
                         offset, occnumber, indeponly.Checked ) then exit;

   (*
   if not vertical.Checked then
   if hasassoc then
   begin

     if not doubleseries2dyn( id, dser ) then exit;

     with packetarray[ id, 0, 0 ] do // the packet pre and post values are the same in all its assoicaterec
      if not AplusV1V2toC( dser, packet_pre, packet_post, packetser ) then exit; //the packet plus zones

     if not DoubleSeries2SegmentChart( chart1, 7, packetser, 0, -1 ) then exit;

     if not Associates2Chart( chart1, packetarray[ id, 0 ], packetarray[ id, 1 ], 6, {yy+}1  ) then exit;

   end;
   *)

  theExonChart.LeftAxis.Minimum := -1000;
  if length( posassociatelist ) = 0
   then theExonChart.LeftAxis.Maximum := 0.5
   else theExonChart.LeftAxis.Maximum := length( posassociatelist );

  if length( negassociatelist ) = 0
   then theExonChart.LeftAxis.Minimum := - 0.5
   else theExonChart.LeftAxis.Minimum := - length( negassociatelist );

  if not AddSampleSeparationLines( theExonChart, clblue, 4 ) then exit;

  //   if not AddVerticalLines( theExonChart, 9, 1, clgreen, pre_post_dser[ 0 ] ) then exit;
  //   if not AddVerticalLines( theExonChart, 9, 1, clred,   pre_post_dser[ 1 ] ) then exit;

 end;

except
 exit
end;
result := true;
end;



function LeftPad(S: string; Ch: Char; Len: Integer): string;
var
  RestLen: Integer;
begin
  Result  := S;
  RestLen := Len - Length(s);
  if RestLen < 1 then Exit;
  Result := S + StringOfChar(Ch, RestLen);
end;

function RightPad(S: string; Ch: Char; Len: Integer): string;
var
  RestLen: Integer;
begin
  Result  := S;
  RestLen := Len - Length(s);
  if RestLen < 1 then Exit;
  Result := StringOfChar(Ch, RestLen) + S;
end;

{Beispiel / Example}

{procedure TForm1.Button1Click(Sender: TObject);
begin
  Edit1.Text := Rightpad(Edit2.Text, '-', 30);
end;}

procedure Tfrexongraph.drawexonlabels(Sender: TObject);
var i, xoffset, xwidth : integer; yy : double; s : string;
begin
try

 with theExonChart do
  if leftaxis.Items.Count > 1 then
  begin

   // maxleftlabellength( theExonChart, xmaxlen, exmaxwidth );

//    image1.Stretch := true;


    Image1.refresh;

    // Image1.picture.bitmap.canvas.FloodFill(ClientWidth, ClientHeight, clWhite, fsBorder);

    Image1.Canvas.CopyMode := cmSrcCopy;

    Image1.Canvas.FloodFill(ClientWidth, ClientHeight, clwhite, fsBorder);

    Image1.picture.bitmap.Height := Image1.Height;
    Image1.picture.bitmap.width  := Image1.width;

    Image1.picture.bitmap.Canvas.brush.color := clwhite;
    with Image1.picture.bitmap.Canvas do
      fillrect(clientrect);

//    image1.picture.bitmap.Canvas.brush.Color := claqua;
//    image1.picture.Bitmap.canvas.FillRect( image1.ClientRect );

//    image1.picture.bitmap.Canvas.pen.width := 6;
//    image1.picture.bitmap.Canvas.ellipse( image1.ClientRect );

  with leftaxis do
    for i := 0 to Items.Count-1 do
    begin

       s := Items[ i ].Text;

       xwidth := image1.picture.bitmap.Canvas.TextWidth( s );

       xoffset := image1.Width - xwidth - 10;

       yy := CalcPosValue( round( Items[ i ].value ) );

       with image1.picture.bitmap.Canvas do TextOut( xoffset, round( yy ) - (textheight('asdf') div 2), s );

    end;
  end;

except
 exit
end;
end;

procedure Tfrexongraph.FrameResize(Sender: TObject);
begin

//  if not etson then image1.Hide;

  theExonChart.Align := alclient;

  theExonChart.Show;

  exonbottompanel.color := clwhite;
  exonbottompanel.Hide;

  if not image1.Visible then exonsplitter.Hide;

  if ispacket( currentid ) then
    if not getpacketelements( currentid, dm.basetable.fieldbyname('dataname').asstring ) then exit;

end;

procedure Tfrexongraph.SpinEdit1Change(Sender: TObject);
begin
  if not Exondiagram( currentid ) then exit;
  singleoccs.Enabled := vertical.Checked;
end;

Procedure DrawTreeBranchSegments( px : branch; yy : integer; chart : Tchart; serno : integer; colotype : integer;  indeponly : boolean );
var j, tmin, tmax : integer;
begin
if px <> nil then
 with px^ do
 begin

  if id > nprim then
  if indep or ( not indeponly ) then
  begin

    tmin := maxint;
    tmax := -maxint;
    GEtOccTreeMinMaxBranchTime( px, tmin, tmax );

    if colotype = 1 then inc( icolo );
    if colotype = 0 then icolo := level;

    icolo := icolo mod high( colorlist );
    if colorlist[ icolo ] = clwhite then
    begin
      showmessage('colorlist[ icolo ] = clwhite');
    end;

    for j  := tmin to tmax do
      chart.Series[serno].addxy( j mod getperiodend( getnperiods ), yy, '', colorlist[ icolo ] );

  end;

  if left  <> nil then DrawTreeBranchSegments( left, yy, chart, serno,  colotype, indeponly );

  if right <> nil then DrawTreeBranchSegments( right, yy, chart, serno, colotype, indeponly );

 end;
end;

Procedure DrawTerminalTimes( px : branch; yy : integer; chart : Tchart; serno : integer );
begin
if px <> nil then
 with px^ do
 begin

  if id <= nprim then
    chart.Series[ serno ].addxy( wtime, yy );

  if left  <> nil then DrawTerminalTimes(  left, yy, chart, serno );
                                                                                                 //
  if right <> nil then DrawTerminalTimes( right, yy, chart, serno );

 end;
end;

function Tfrexongraph.AddAssociates( serno, y : integer ): boolean;
var i, j, associd, posneg : integer; dser : Tdyndouble_Series; x: array of tintegerdynarray;
begin
result := false;
try

  finalize( leftposarr );

  setlength( x, 2 );
  x[ 0 ] := posassociatelist;
  x[ 1 ] := negassociatelist;

  with theExonChart do
  begin

      leftaxis.maximum :=  length( x[ 0 ] ) + 0.4;

      for j := 0 to 1 do
          for I := 0 to high( x[ j ] ) do
          begin

            if j = 0
             then posneg := 1
             else posneg := -1;

            associd := x[ j ][ i];

            if not Doubleseries2dyn( associd, dser ) then exit;

            LeftAxis.Items.Add( y + ( (i+1) * posneg ), {'(' + inttostr( i+1 ) + ') ' +} eventtypelist[ associd-1 ] );

            setlength( leftposarr, length( leftposarr ) + 1 );
            with leftposarr[ high( leftposarr) ] do
            begin
               str   := eventtypelist[ associd-1 ];
               lefty := leftaxis.CalcPosValue( y + ( (i+1) * posneg ) );
            end;

            if associd <= nprim then
            begin
             if not Series2Chart( theExonChart, serno, dser[ 0 ], y, ( (i+1) * posneg )) then exit
            end
            else
            begin
             if not Series2Chart( theExonChart, serno, dser[ 0 ], y, ( (i+1) * posneg )) then exit;
             if not Series2Chart( theExonChart, serno, dser[ 1 ], y, ( (i+1) * posneg )) then exit
            end;

          end;
       end;
finalize( x);
except
 exit
end;
result := true;
end;

function Tfrexongraph.Associates2Chart2011( serno, y : integer  ): boolean;
begin
result := false;
try

   with theExonChart do
   begin

    leftaxis.inverted := false;
//    leftaxis.labels   := false;

    leftaxis.items.clear;

    LeftAxis.automaticminimum := true;
    LeftAxis.automaticmaximum := false;

    leftAxis.Items.Add( 0, 'Packet Base' );

//    rightaxis.Items.Clear;
//    rightAxis.Items.Add( 0, 'Packet Base' );

    if not AddAssociates( serno, y ) then exit;

   end;

except
 exit
end;
result := true;
end;

function Tfrexongraph.DrawExonGraph( id : integer; occtrees : tbp; qyy : integer; showterminals, showpacketzones : boolean;
                        colotype, offset, occnum : integer; indeponly : boolean ): boolean ;
var i, y, first, last : integer; posdser : Tdyndouble_Series;
begin
result := false;
try

 if showpacketzones and ispacket( id ) then
 begin

  if not doubleseries2dyn( id, posdser ) then exit;

  with bp[ id ]^ do
   if not AplusV1V2toC( posdser, min( negative_pre, positive_pre ), max( negative_post, positive_post ), pre_post_dser ) then exit;

  // AddVerticalLines( chart : tchart; serno, penwidth : integer; linecolo : tcolor; x : tintegerdynarray )
 end;

  y := qyy;
  first := 0;
  last  :=  high( occtrees );

  if occnum > 0 then  // one occ at the time
  begin
    first := occnum-1;
    last := first;
    with theExonChart do
    begin

     for i := 0 to seriescount-1 do
      series[i].clear;

     leftaxis.Minimum := occnum - 0.5;
     leftaxis.Maximum := occnum + 0.5;
//     leftaxis.Visible := true;
    end;
  end;

 // if id <= nprim then
  with theExonChart do
  begin
    bottomaxis.automaticminimum := false;
    bottomaxis.automaticmaximum := false;
    bottomaxis.Minimum := -9999;
    bottomaxis.Maximum := qqints[ 1, high( qqints[ 1 ] ) ] +5;
    bottomaxis.Minimum := qqints[ 0, 0 ];
//    bottomaxis.minimum := -99999;
//    bottomaxis.maximum := getperiodend( getnperiods ) + 5;
//    bottomaxis.minimum := getperiodstart( 1 ) - 5;
  end;

  for i := first to last do
  begin

    if offset > -1 then y := i + 1 ;

    if occnum > 0 then y := occnum;

    icolo := 0;
    if ispattern( id ) then
    begin
     DrawTreeBranchSegments( occtrees[i], y, theExonChart, 4, colotype, indeponly );

     if showterminals then
      DrawTerminalTimes( occtrees[i], y, theExonChart, 0 );
    end
    else
     with theExonChart do
        series[ 4 ].addxy( sert( bp[ currentid ]^.b_ser, i ), 0 );

    if showpacketzones then
     if ( offset = -1 ) and showpacketzones and ispacket( id ) then
      if not Associates2Chart2011( 6, qyy  ) then exit;

    if showpacketzones and ispacket( id ) then
    begin

     if not DrawDoubleSeriesSegments( theExonChart, 8, pre_post_dser, y, i+1, offset )  then exit;

     if not DrawDoubleSeriesGridLines( theExonChart, 9, pre_post_dser, y, i+1, offset ) then exit;

     //if not AddVerticalLines( chart, 9, 1, clblack, pkser[ 0 ] ) then exit;

     //if not AddVerticalLines( chart, 9, 1, clblack, pkser[ 1 ] ) then exit;

     //if not Associates2Chart( chart, packetarray[ id, 0 ], packetarray[ id, 1 ], 6, yy+1  ) then exit;

    end;

  end;

except
 exit
end;
result := true;
end;


procedure Tfrexongraph.SpinEdit2Change(Sender: TObject);
var i : integer;
begin
 with theExonChart do
  for i := 0 to seriesCount - 1 do
   series[i].Clear;

 if not DrawExonGraph( currentid, occtrees, round( theExonChart.leftaxis.maximum-1.5 ),
      terminalscheck.Checked, packetscheck.Checked, 1, offset, spinedit2.value, indeponly.Checked ) then exit;
end;

end.
