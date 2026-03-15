unit ufburstformat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Samples.Spin, Vcl.ExtCtrls;

type
  Tfburstformat = class(TForm)
    cbtreenodecolor: TColorBox;
    SpinEdit1: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    ColorBox2: TColorBox;
    ColorBox3: TColorBox;
    Label3: TLabel;
    Label4: TLabel;
    BitBtn1: TBitBtn;
    penstylecombo: TComboBox;
    Label5: TLabel;
    Button1: TButton;
    FontDialog1: TFontDialog;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fburstformat: Tfburstformat;

implementation
uses main, uvariables;

{$R *.dfm}

procedure Tfburstformat.Button1Click(Sender: TObject);
begin
 if fontdialog1.execute then
  button1.Font := fontdialog1.Font;
end;

procedure Tfburstformat.FormClose(Sender: TObject; var Action: TCloseAction);
begin
with frcurrent do
begin
    burstnodecolor   := cbtreenodecolor.selected;
    burstborderwidth := spinedit1.Value;
    burstborderstyle := tpenstyle( penstylecombo.ItemIndex );
    burstfont        := button1.Font;
end;
end;

procedure Tfburstformat.FormCreate(Sender: TObject);
begin

cbtreenodecolor.itemindex := 0;
spinedit1.value           := 1;
button1.font              := font;
colorbox2.itemindex       := 0;
colorbox3.itemindex       := 0;

with penstylecombo.items do
begin
  clear;
  Add( 'Solid' );
  Add( 'Dot'   );
  Add( 'Dash'  );
  Add( 'DashDot');
  Add( 'DashDotDot');
end;
with frcurrent do
begin
    burstnodecolor   := cbtreenodecolor.selected;
    burstborderwidth := spinedit1.Value;
    burstborderstyle := tpenstyle( penstylecombo.ItemIndex );
    burstfont        := button1.Font;
end;
end;

end.
