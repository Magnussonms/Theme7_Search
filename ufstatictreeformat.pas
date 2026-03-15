unit ufstatictreeformat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.Samples.Spin;

type
  Tfstatictreeformat = class(TForm)
    Treeformatgroup: TRadioGroup;
    BitBtn1: TBitBtn;
    LinesDefault: TGroupBox;
    TreeLwSpin: TSpinEdit;
    StaticTreeLineColorBox: TColorBox;
    Label1: TLabel;
    Label2: TLabel;
    FontDialog1: TFontDialog;
    BitBtn2: TBitBtn;
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fstatictreeformat: Tfstatictreeformat;

implementation
uses uvariables, main;

{$R *.dfm}

procedure Tfstatictreeformat.BitBtn2Click(Sender: TObject);
begin
with fontdialog1 do
if execute then
begin
  bitbtn2.Font       := fontdialog1.Font;
  frcurrent.nodefont := fontdialog1.Font;
end;
end;

procedure Tfstatictreeformat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

with FRcurrent do
 begin

    treeformat        := Treeformatgroup.ItemIndex;

    treebordercolor   := statictreelinecolorbox.Selected;
    treeborderwidth   := TreeLwSpin.value;

 // treeshapesize    := ;

    treenodefont     := bitbtn2.Font;

    treeterminalfont := BitBtn2.font;

    treeterminalcolor := BitBtn2.font.Color;

  end;

end;

procedure Tfstatictreeformat.FormShow(Sender: TObject);
begin
treelwspin.Value                 := 1;
statictreelinecolorbox.ItemIndex := 0;
bitbtn2.Font                     := font;
treeformatgroup.ItemIndex        := 1;

with FRcurrent do
 begin

    treeformat        := Treeformatgroup.ItemIndex;

    treebordercolor   := statictreelinecolorbox.Selected;
    treeborderwidth   := TreeLwSpin.value;

 // treeshapesize    := ;

    treenodefont     := bitbtn2.Font;

    treeterminalfont := BitBtn2.font;

  end;

end;

end.
