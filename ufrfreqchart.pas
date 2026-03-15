unit ufrfreqchart;

interface

uses 
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, vcltee.DbChart, types,
  vcltee.Series, vcltee.TeeFunci, StdCtrls,
  Data.DB;

type
  Tfrfreqchart = class(TFrame)
    DBChart1: TDBChart;
    Series1: TBarSeries;
    Series2: TLineSeries;
    TeeFunction1: TAverageTeeFunction;
    Series3: TLineSeries;
    TeeFunction2: TMedianTeeFunction;
    Series4: TLineSeries;
    TeeFunction3: TModeTeeFunction;
    Panel1: TPanel;
    CheckBox2: TCheckBox;
    checkaverage: TCheckBox;
    checkmedian: TCheckBox;
    checkmode: TCheckBox;
    Series5: TLineSeries;
    Series6: TPointSeries;
    ListBox1: TListBox;
    procedure FrameResize(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    function  ExportChart(charteditor: TObject): boolean;
    function  clear : boolean;
    procedure DBChart1ClickSeries(Sender: TCustomChart; Series: TChartSeries;
      ValueIndex: Integer; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);

  private
    { Private declarations }
  public
   // vfretab : Tfreqtab;
  end;

implementation
uses uvariables, udistri, uobspertools, urawdata, ustringlist;


{$R *.dfm}

procedure Tfrfreqchart.CheckBox2Click(Sender: TObject);
begin
 listbox1.Visible := checkbox2.Checked;
end;

function Tfrfreqchart.clear : boolean;
var i, j :integer;
begin
result := false;
try

 with dbchart1 do
   for I := 0 to seriescount - 1 do
     series[0].clear;

 listbox1.clear;

except
 exit
end;
result := true;
end;

procedure Tfrfreqchart.DBChart1ClickSeries(Sender: TCustomChart;
  Series: TChartSeries; ValueIndex: Integer; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
if series.Title = 'Counts' then
   SetIndexOfLeftInteger( listbox1, 1, series.xValues.Items[ valueindex ] );
end;

function Tfrfreqchart.ExportChart(charteditor: TObject): boolean;
begin
  Result := True;
end;

procedure Tfrfreqchart.FrameResize(Sender: TObject);
begin

 align              := alclient;
 listbox1.Width     := Width div 6;
 listbox1.Visible   := checkbox2.Checked;
 dbchart1.Align     := alclient;

 with dbchart1 do
 begin

  series[ 0 ].Color := clblue;

  teefunction1.includenulls := true;
  teefunction2.includenulls := true;
  teefunction3.includenulls := true;

  if series[0].count > 0 then
  begin
   teefunction1.calculate( series[0], 0, series[0].count-1 );
   teefunction2.calculate( series[0], 0, series[0].count-1 );
   teefunction3.calculate( series[0], 0, series[0].count-1 );
  end;

  Series[1].CheckDataSource;
  Series[2].CheckDataSource;
  Series[3].CheckDataSource;

  Series[1].Title := 'Average';
  Series[2].Title := 'Median ';
  Series[3].Title := 'Mode   ';

  Series[0].Title := 'Counts';

  //memo.Visible := checkbox2.Checked;

  series[1].Visible := checkaverage.Checked;
  series[2].Visible := checkmedian.Checked;
  series[3].Visible := checkmode.Checked;
  series5.visible := false;
  series6.visible := false;

  if panel1.Visible then
   legend.visible := checkaverage.Checked or checkmedian.Checked or checkmode.Checked;

  dbchart1.show;

 end;

end;

end.
