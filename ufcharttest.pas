unit ufcharttest;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VCLTee.TeEngine,
  VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart;

type
  Tfcharttest = class(TForm)
    Chart1: TChart;
    Series1: TLineSeries;
    Series2: TPointSeries;
    Series3: TFastLineSeries;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fcharttest: Tfcharttest;

implementation

{$R *.dfm}

procedure Tfcharttest.FormCreate(Sender: TObject);
var i : integer;
begin
with chart1 do
begin
 for i := 0 to seriescount-1 do

  series[i].FillSampleValues(10 + random( 10 ));
end;
end;

end.
