unit ufloopsformat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Samples.Spin;

type
  Tfloopsformat = class(TForm)
    BitBtn1: TBitBtn;
    colorbox1: TColorBox;
    Label1: TLabel;
    FontDialog1: TFontDialog;
    penstylecombo: TComboBox;
    colorbox2: TColorBox;
    Label2: TLabel;
    Label3: TLabel;
    SpinEdit1: TSpinEdit;
    Label4: TLabel;
    Edit1: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure penstylecomboSelect(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpinEdit1Change(Sender: TObject);
    procedure colorbox1Change(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  floopsformat: Tfloopsformat;

implementation
uses main, uvariables;
{$R *.dfm}

procedure Tfloopsformat.Edit1Click(Sender: TObject);
begin
if fontdialog1.Execute then
   edit1.Font := fontdialog1.Font;
end;

procedure Tfloopsformat.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  with FRcurrent do
  begin
    loopscolor       := colorbox1.Selected;
    loopsfont        := edit1.Font;
    loopsbordercolor := colorbox2.Selected;
    loopsborderstyle := tpenstyle( penstylecombo.ItemIndex );
    loopsborderwidth := spinedit1.Value;
  end;

  edit1.Color := colorbox1.Selected;
end;

procedure Tfloopsformat.FormCreate(Sender: TObject);
var i : integer;
begin
  with penstylecombo.items do
  begin
    clear;
    for i := 0 to 4 do
     Add( penstylenames[i] );
  end;

  with FRcurrent do
  begin
    loopscolor       := colorbox1.Selected;
    loopsfont        := edit1.Font;
    loopsbordercolor := colorbox2.Selected;
    loopsborderstyle := tpenstyle( penstylecombo.ItemIndex );
    loopsborderwidth := spinedit1.Value;
  end;

end;

procedure Tfloopsformat.FormShow(Sender: TObject);
begin
  edit1.Color := colorbox1.Selected;
end;

procedure Tfloopsformat.colorbox1Change(Sender: TObject);
begin
edit1.Color := colorbox1.Selected;
end;

procedure Tfloopsformat.penstylecomboSelect(Sender: TObject);
begin
FRcurrent.loopsborderstyle := tpenstyle( penstylecombo.ItemIndex );
end;

procedure Tfloopsformat.SpinEdit1Change(Sender: TObject);
begin
 frcurrent.loopsborderwidth := spinedit1.Value;
end;

end.
