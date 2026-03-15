unit ufrnewmultiruns;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, vcltee.TeeProcs, vcltee.Chart,
   vcltee.Series,
  StdCtrls, Buttons, utypes, vcltee.teefunci, types,
  VCLTee.DBChart, Data.DB, vcltee.TeEngine;

type
  Tfrnewmultiruns = class(TFrame)
    ChartBook1: TPageControl;
    TabSheet1: TTabSheet;
    Chart1: TChart;
    Series5: TBarSeries;
    Series6: TBarSeries;
    Series7: TBarSeries;
    Series3: TLineSeries;
    Series9: TLineSeries;
    TabSheet2: TTabSheet;
    Chart2: TChart;
    TabSheet3: TTabSheet;
    Chart3: TChart;
    Series1: TBarSeries;
    Series8: TBarSeries;
    TabSheet4: TTabSheet;
    Chart4: TChart;
    BarSeries1: TBarSeries;
    BarSeries2: TBarSeries;
    Series2: TBarSeries;
    Series4: TBarSeries;
    Panel1: TPanel;
    btLengths: TBitBtn;
    btLevels: TBitBtn;
    btOccurrence: TBitBtn;
    ShufflingCheck: TCheckBox;
    RotationCheck: TCheckBox;
    EventTypes: TTabSheet;
    DBChart1: TDBChart;
    ListBox1: TListBox;
    Series13: TBarSeries;
    Series14: TLineSeries;
    Series15: TLineSeries;
    TabSheet5: TTabSheet;
    ListBox2: TListBox;
    DBChart2: TDBChart;
    BarSeries3: TBarSeries;
    btMarks: TBitBtn;
    procedure FrameResize(Sender: TObject);
    procedure HideAllCharts;

    procedure FinalizeAllDynArrays;


    function ProcessAndChart( paramname : string ) : boolean;
    procedure btLengthsClick(Sender: TObject);
    procedure btLevelsClick(Sender: TObject);
    procedure btOccurrenceClick(Sender: TObject);
    procedure Panel1Click(Sender: TObject);

    function  GetETrandomreal( ): boolean;
    procedure TabSheet5Show(Sender: TObject);
    procedure ChartBook1Resize(Sender: TObject);
    procedure btMarksClick(Sender: TObject);
    procedure DBChart1ClickSeries(Sender: TCustomChart; Series: TChartSeries;
      ValueIndex: Integer; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);
    procedure DBChart2ClickSeries(Sender: TCustomChart; Series: TChartSeries;
      ValueIndex: Integer; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);
    procedure DBChart2DblClick(Sender: TObject);

  private
    { Private declarations }
  public
    //ichartselector : integer;
    var w : tdoubledyndynarr;
  end;

var
  nnloops : integer;

implementation
uses ustringlist, usearchparameters, udirectorytools, urandomrealcharts, uvariables, math, ustats, ubpfunctions,
 udatamodule, umhstools, udstring, udyntools, ucreatetables, udynstats, udynlists,
 urawdata;

var
 etcountstable : tdouble3dynarr;

 randstats : tdoublempp;

{$R *.dfm}

procedure ClearChartSeries( chart : tchart );
var i : integer;
begin
with chart do
 for i := 0 to seriescount-1 do series[i].clear;
end;

procedure Tfrnewmultiruns.Panel1Click(Sender: TObject);
var tmpLineSeries : TLineSeries;
    dx: Double;
begin
 with chart4 do
 begin
  //Add a series to be used for an Average Function
  tmpLineSeries:=TLineSeries.Create(Self);
  AddSeries(tmpLineSeries);

  tmpLineSeries.Clear;
  tmpLineSeries.AddXY(series[0].XValues.First, series[0].YValues.First);
  tmpLineSeries.AddXY(series[0].XValues.Last, series[0].YValues.Last);

  dx := series[0].XValues.Last - series[0].XValues.First;
  if dx <> 0 then
    ShowMessage(FloatToStr((series[0].YValues.Last - series[0].YValues.First) / dx));

  //    *Note - When populating your input Series manually you will need to
  //    use the Checkdatasource method
  //    - See the section entitled 'Defining a Datasource'
  //Change the Period of the Function so that it groups averages
  //every 2 Points
 end;
end;

function GetEtRandRealTable : boolean;
var i, j :integer;  qmean, qstd : extended;
begin
result := false;
try

  setlength( randstats, 3, eventtypelist.count );
  for i := 0 to 2 do
    for j := 0 to eventtypelist.count-1 do
    begin
      MyMeanAndStdDev( etcountstable[ i, j ], qmean, qstd );
      if qmean <> -1
       then randstats[ i, j ] := qmean
       else randstats[ i, j ] := 0;
    end;

except
 exit
end;
result := true;
end;

function Tfrnewmultiruns.GetETrandomreal: boolean;
var i, j :integer;
begin
result := false;
try

 finalize( etcountstable );
 setlength( etcountstable, 3, {project}eventtypelist.count );

 if not GetMhsEToccsforDname( dm.MHSTable,       currentdataname, etcountstable ) then exit;
 if not GetMhsEToccsforDname( dm.MHSRandomTable, currentdataname, etcountstable ) then exit;
 if not GetEtRandRealTable then exit;

 with dbchart1 do
 begin

   for I := 0 to 2 do
   begin
    series[ i ].clear;
    for j := 0 to High( randstats[ i ] ) do
     if randstats[ i, j ] > 0
      then series[ i ].AddXY( j, randstats[ i, j ])
      else
      begin
       if i = 0
        then series[ i ].Addxy( j, 0 )
        else series[ i ].Addxy( j, randstats[ i, j ] );
      end;
   end;
 end;

 listbox1.Clear;
 listbox1.items.Add('ET ID    Event Type');
 for j := 0 to eventtypelist.Count-1 do
    listbox1.Items.Add( leftpadded( inttostr( j + 1 ), 6 ) + '  ' + eventtypelist[ j ] );

 //--
 with dbchart2 do
 begin
    series[ 0 ].clear;
    for j := 0 to eventtypelist.count-1 do
     if nofnode( j + 1 ) > 0 then
      series[ 0 ].AddXY( j+1, randstats[ 0, j ] / nofnode( j + 1 ));  //GetProIdOfId( w[ j ] ) - 1
 end;

 listbox2.Clear;
 listbox2.items.Add('ET ID    Event Type');
 for j := 0 to eventtypelist.Count-1 do
    listbox2.Items.Add( leftpadded( inttostr( j + 1 ), 6 ) + '  ' + eventtypelist[ j ] );

except
 exit
end;
result := true;
end;


function Tfrnewmultiruns.ProcessAndChart( paramname : string ) : boolean;
var rantyp, i, j : integer;  RRbestlength : integer; rrdiffsum, rrdiffmax : double;
begin
result := false;
try

// if not CreateRandomRealStatsTable then exit;

 ClearChartSeries( chart1 );
 ClearChartSeries( chart2 );
 ClearChartSeries( chart3 );
 ClearChartSeries( chart4 );

 finalize( randrealcountarr );
 finalize( xrealstats );

 currentdataname := dm.basetable.fieldbyname('dataname').asstring;

 //----  For primitives only:

 if not GetETrandomreal then exit;

 //----  end for primitives only

 if not GetMHScountsforDname( dm.MHSTable, currentdataname, paramname, randrealcountarr ) then exit;

 if not GetDynDynStats( randrealcountarr[ 0 ], xrealstats ) then exit;
 if not RealToChart2010( chart1 ) then exit;

 if not GetMHScountsforDname( dm.MHSRandomTable, currentdataname, paramname, randrealcountarr ) then exit;

 for rantyp := 1 to high( randrealcountarr ) do
  begin

    if not GetDynDynStats( randrealcountarr[ rantyp ], ranstats ) then exit;

    if not RandomStatsTochart( chart1, rantyp ) then
          showmessage('RandomStatsTochart error');

    if not StatToChart( chart2, rantyp) then  // STD's from random average
         showmessage('StatToChart error');

   { if not ProbsToChart ( chart3, rantyp )then   // Probability of observed
         showmessage('ProbesToChart error'); }

    if not RRfreqDiffToChart( chart4, rantyp ) then
         showmessage( 'ProbesToChart error' );

    with chart1 do
    begin
       for I := 1 to seriescount-1 do
        series[i].visible := false;

       if ( currsearchparam[ irandomtype ] = 1 ) or ( currsearchparam[ irandomtype ] = 3 ) then
       begin
        series[1].visible := true;
        series[1].LegendTitle := 'Shuffle Mean';

        series[3].visible := true;
        series[3].LegendTitle := 'Shuffle +STD';
       end;

       if ( currsearchparam[ irandomtype ] = 2 ) or ( currsearchparam[ irandomtype ] = 3 ) then
       begin
        series[2].visible := true;
        series[2].LegendTitle := 'Rotation Mean';

        series[4].visible := true;
        series[4].LegendTitle := 'Rotation +STD';
       end;

       //==
       if currsearchparam[ irandomtype ] = 4 then
       begin
        series[1].visible := true;
        series[1].LegendTitle := 'Pos. Shuf. Mean';

        series[3].visible := true;
        series[3].LegendTitle := 'Pos. Shuf. +STD';
       end;

   end;
  end;

except
 exit
end;
result := true;
end;


procedure Tfrnewmultiruns.TabSheet5Show(Sender: TObject);
begin
 dbchart2.Align := alclient;
end;

procedure Tfrnewmultiruns.HideAllCharts;
begin
 chart1.hide;
 chart2.hide;
 chart3.hide;
 chart4.hide;
end;

procedure Tfrnewmultiruns.btLengthsClick(Sender: TObject);
begin
   if not ProcessAndChart( 'length' ) then exit;

   InitChart1( chart1, currentdataname, 'Length', nnloops );

   InitChart2( chart2, currentdataname, 'Length', nnloops );
   InitChart3( chart3, currentdataname, 'Length', nnloops );
   InitChart4( chart4, currentdataname, 'Length', nnloops );

end;

procedure Tfrnewmultiruns.btLevelsClick(Sender: TObject);
begin
  if not ProcessAndChart( 'level' ) then exit;

   InitChart1( chart1, currentdataname, 'Level', nnloops );

   InitChart2( chart2, currentdataname, 'Level', nnloops );
   InitChart3( chart3, currentdataname, 'Level', nnloops );
   InitChart4( chart4, currentdataname, 'Level', nnloops );
end;

procedure Tfrnewmultiruns.btMarksClick(Sender: TObject);
var i : integer;
begin
with chart1 do
 for I := 0 to 2 do
  series[ i ].marks.Visible := not series[ i ].marks.Visible;

with chart2 do
 for I := 0 to 1 do
  series[ i ].marks.Visible := not series[ i ].marks.Visible;

with chart4 do
 for I := 0 to 1 do
  series[ i ].marks.Visible := not series[ i ].marks.Visible;

with dbchart1 do
  series[0].marks.Visible := not series[ 0 ].marks.Visible;

with dbchart2 do
  series[0].marks.Visible := not series[ 0 ].marks.Visible;

 end;

procedure Tfrnewmultiruns.btOccurrenceClick(Sender: TObject);
begin
  if not ProcessAndChart( 'N' ) then exit;

   InitChart1( chart1, currentdataname, 'Occurrence', nnloops );

   InitChart2( chart2, currentdataname, 'Occurrence', nnloops );
   InitChart3( chart3, currentdataname, 'Occurrence', nnloops );
   InitChart4( chart4, currentdataname, 'Occurrence', nnloops );
end;

procedure Tfrnewmultiruns.ChartBook1Resize(Sender: TObject);
begin
  dbchart2.Gradient.Visible := false;
  dbchart2.walls.Visible    := false;
  dbchart2.BackColor        := clwhite;
end;


procedure Tfrnewmultiruns.DBChart1ClickSeries(Sender: TCustomChart;
  Series: TChartSeries; ValueIndex: Integer; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
 //showmessage( 'x=' + inttostr( ValueIndex ) );

 SetIndexOfLeftInteger( listbox1, 1, series.XValues.Items[ valueindex ] );
end;

procedure Tfrnewmultiruns.DBChart2ClickSeries(Sender: TCustomChart;
  Series: TChartSeries; ValueIndex: Integer; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
 //showmessage( 'x=' + inttostr( ValueIndex ) );

 SetIndexOfLeftInteger( listbox2, 1, series.XValues.Items[ valueindex ] );
end;

procedure Tfrnewmultiruns.DBChart2DblClick(Sender: TObject);
begin
  // Tee chart editor intentionally disabled to avoid dependency on external editor units.
end;

procedure Tfrnewmultiruns.FinalizeAllDynArrays;
begin
 finalize( w );
// finalize( qxq );
 finalize( ranstats );
 finalize( realdatafre );
// finalize( idtypearr );
end;

procedure Tfrnewmultiruns.FrameResize(Sender: TObject);
var i : integer;
begin
   chartbook1.Align := alclient;
   chart4.Align := alclient;
   chart3.Align := alclient;
   chart2.Align := alclient;
   chart1.Align := alclient;
//   InitChart1( chart1, currentdataname, nnloops );
//   InitChart2( chart2, currentdataname, nnloops );
//   InitChart3( chart3, currentdataname, nnloops );
//   InitChart4( chart4, currentdataname, nnloops );
   chart4.show;
   chart3.show;
   chart2.show;
   chart1.show;

   dbchart1.align := alclient;
end;

end.

