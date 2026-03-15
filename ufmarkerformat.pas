unit ufmarkerformat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Samples.Spin;

type
  Tfmarkerformat = class(TForm)
    btok: TBitBtn;
    MarkerColorBox: TColorBox;
    Label1: TLabel;
    FontDialog1: TFontDialog;
    penstylecombo: TComboBox;
    cbMarkerlines: TColorBox;
    Label2: TLabel;
    Label3: TLabel;
    SpinEdit1: TSpinEdit;
    Label4: TLabel;
    Panel1: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure penstylecomboSelect(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpinEdit1Change(Sender: TObject);
    procedure MarkerColorBoxChange(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmarkerformat: Tfmarkerformat;

implementation
uses main, uvariables;
{$R *.dfm}

procedure Tfmarkerformat.FormClose(Sender: TObject; var Action: TCloseAction);
begin

with FRcurrent do
begin
  markercolor       := panel1.Color;
  markerfontcolor   := panel1.Font.Color;
  markerfontsize    := panel1.Font.Size;
  markerfontstyle   := panel1.Font.Style;

  markerbordercolor := cbmarkerlines.Selected;
  markerborderstyle := tpenstyle( penstylecombo.ItemIndex );
  markerborderwidth := spinedit1.Value;
end;

end;

procedure Tfmarkerformat.FormCreate(Sender: TObject);
var i : integer;
begin
  with penstylecombo.items do
  begin
    clear;
    for i := 0 to 4 do Add( penstylenames[i] );
  end;

//  panel1.Color := MarkerColorBox.selected;

with FRcurrent do
begin
  markercolor       := MarkerColorBox.selected;
  markerfontcolor   := round( abs( panel1.Font.color ));
  markerfontsize    := panel1.Font.Size;
  markerfontstyle   := panel1.Font.Style;

  markerbordercolor := cbmarkerlines.Selected;
  markerborderstyle := tpenstyle( penstylecombo.ItemIndex );
  markerborderwidth := spinedit1.Value;
end;

end;

procedure Tfmarkerformat.FormShow(Sender: TObject);
begin
 panel1.Color := MarkerColorBox.Selected;
end;

procedure Tfmarkerformat.MarkerColorBoxChange(Sender: TObject);
begin
panel1.Color := MarkerColorBox.Selected;
end;

procedure Tfmarkerformat.Panel1Click(Sender: TObject);
begin
if fontdialog1.Execute then
   panel1.Font := fontdialog1.Font;

   showmessage(inttostr( panel1.Font.Color ));
end;

procedure Tfmarkerformat.penstylecomboSelect(Sender: TObject);
begin
FRcurrent.markerborderstyle := tpenstyle( penstylecombo.ItemIndex );
end;

procedure Tfmarkerformat.SpinEdit1Change(Sender: TObject);
begin
 frcurrent.markerborderwidth := spinedit1.Value;
end;

end.
