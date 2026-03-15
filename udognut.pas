unit udognut;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VCLTee.TeEngine,
  VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart,
  Vcl.StdCtrls;

type
  Tfdognut = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    Chart1: TChart;
    Series1: TPieSeries;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fdognut: Tfdognut;

implementation

{$R *.dfm}

procedure Tfdognut.Button1Click(Sender: TObject);
begin
with chart1 do
begin
 series1.AddPie(222);
 series1.AddPie(222)
end;
end;

end.

