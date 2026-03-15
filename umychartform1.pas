unit umychartform1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart, vcltee.DbChart,
  Data.DB, FireDAC.Phys;

type
  TMyChartForm1 = class(TForm)
    DBChart1: TDBChart;
    Series1: TBarSeries;
    DBChart2: TDBChart;
    Series2: TBarSeries;
    Splitter1: TSplitter;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MyChartForm1: TMyChartForm1;

implementation

{$R *.dfm}

end.
