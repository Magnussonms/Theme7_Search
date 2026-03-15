unit uquickchart;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart;

type
  Tfquickchart = class(TForm)
    Chart1: TChart;
    Series2: TLineSeries;
    Series1: TPointSeries;
    Series3: TLineSeries;
    Series4: TLineSeries;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fquickchart: Tfquickchart;

implementation

{$R *.dfm}

end.
