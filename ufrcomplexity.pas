unit ufrcomplexity;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, vcltee.TeEngine, ExtCtrls, vcltee.TeeProcs, vcltee.Chart, vcltee.DBChart,
  vcltee.Series,
  Data.DB;

type
  Tfrcomplexity = class(TFrame)
    DBChart1: TDBChart;
    Series1: TPointSeries;
    procedure FrameResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

procedure Tfrcomplexity.FrameResize(Sender: TObject);
begin
dbchart1.align := alclient;
end;

end.
