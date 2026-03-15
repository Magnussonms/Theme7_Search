unit urandchart;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, TeEngine, Series, ExtCtrls, TeeProcs, Chart, utypes;

type
  Tfrandchart = class(TForm)
    Chart1: TChart;
    Series1: TPointSeries;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frandchart: Tfrandchart;

  x : tmpp;

implementation

{$R *.dfm}

procedure Tfrandchart.FormShow(Sender: TObject);
var i, j : integer;
begin
 chart1.Align := alclient;
 with chart1 do
 begin
   series[0].Clear;
   with series[0] do
   for i := 0 to high( x ) do
   for j:= 0 to high( x[i] ) do
   begin
     addxy( x[ i, j ], i );
   end;
 end;
end;

end.
