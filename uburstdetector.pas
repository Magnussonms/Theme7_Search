unit uburstdetector;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, vcltee.TeEngine, vcltee.Series, vcltee.TeeProcs,
  vcltee.Chart;

type
  Tfburstdetector = class(TForm)
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    PaintBox1: TPaintBox;
    Label2: TLabel;
    Edit3: TEdit;
    Edit4: TEdit;
    Label3: TLabel;
    Edit5: TEdit;
    Label4: TLabel;
    Edit6: TEdit;
    Label5: TLabel;
    Edit7: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Edit8: TEdit;
    ListBox1: TListBox;
    Chart1: TChart;
    Chart2: TChart;
    Series1: TBarSeries;
    Series2: TBarSeries;
    Label1: TLabel;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fburstdetector: Tfburstdetector;

implementation
uses urawdata, ubpfunctions, uvariables, ugetbursts, umhs, udaddmhs;

{$R *.dfm}

procedure Tfburstdetector.BitBtn1Click(Sender: TObject);
var i : integer;
begin
 randomize;
 if not assigned( vmhs ) then exit;
 with vmhs do
 for i := 1 to nprim do
 begin
  edit1.text := inttostr( i );
  if SearchForBursts( bp[i]^.b_ser ) then application.ProcessMessages;
 end;
end;

end.
