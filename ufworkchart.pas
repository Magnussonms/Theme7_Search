unit ufworkchart;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart,
  StdCtrls, Buttons;

type
  Tfworkchart = class(TForm)
    Chart1: TChart;
    Series1: TPointSeries;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fworkchart: Tfworkchart;

implementation
uses uthegrid;

{$R *.dfm}

procedure Tfworkchart.BitBtn1Click(Sender: TObject);
var i : integer;
begin
if assigned( vthegridclass ) then
with vthegridclass do
for i := 0 to high( thegrid ) do
with thegrid[i].node do
begin
  chart1.Series[0].addxy( x, y );


end;
end;

end.
