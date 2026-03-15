unit ufpredictionformat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Samples.Spin;

type
  Tfpredictionformat = class(TForm)
    Label10: TLabel;
    Label11: TLabel;
    btOk: TBitBtn;
    GroupBox1: TGroupBox;
    ColorBox2: TColorBox;
    GroupBox2: TGroupBox;
    SpinEdit1: TSpinEdit;
    SpinEdit2: TSpinEdit;
    FontDialog1: TFontDialog;
    ColorBox3: TColorBox;
    Label1: TLabel;
    SpinEdit3: TSpinEdit;
    GroupBox3: TGroupBox;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    ComboBox3: TComboBox;
    GroupBox4: TGroupBox;
    colorbox1: TColorBox;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Panel1Click(Sender: TObject);
    procedure Panel2Click(Sender: TObject);
    procedure Panel3Click(Sender: TObject);
    procedure colorbox1Change(Sender: TObject);
    procedure ColorBox2Change(Sender: TObject);
    procedure ColorBox3Change(Sender: TObject);
    procedure btOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fpredictionformat: Tfpredictionformat;

implementation
uses main, uvariables;

{$R *.dfm}

procedure Tfpredictionformat.btOkClick(Sender: TObject);
begin
with frcurrent do
begin

 predictcolor         := colorbox1.Selected;
 predictbordercolor   := colorbox1.Selected;

 predictborderwidth   := spinedit1.Value;

 predictborderstyle   := tpenstyle( combobox1.ItemIndex );

 predictfont          := panel1.Font;
 predictfontcolor     := panel1.Font.Color;
 predictfontsize      := panel1.font.size;

//---


 targetcolor         := colorbox2.Selected;
 targetbordercolor   := colorbox2.Selected;

 targetborderwidth   := spinedit2.Value;

 targetborderstyle  := tpenstyle( combobox2.ItemIndex );

 targetfont         := panel2.Font;
 targetfontcolor    := panel2.Font.Color;
 targetfontsize     := panel2.font.size;


 //---

 retrodictcolor         := colorbox3.Selected;
 retrodictbordercolor   := colorbox3.Selected;

 retrodictborderwidth   := spinedit3.Value;

 retrodictborderstyle   := tpenstyle( combobox3.ItemIndex );

 retrodictfont          := panel3.Font;
 retrodictfontcolor     := panel3.Font.Color;
 retrodictfontsize      := panel3.font.size;

end;
end;

procedure Tfpredictionformat.colorbox1Change(Sender: TObject);
begin
panel1.Color := tcolorbox( sender ).Selected;
end;

procedure Tfpredictionformat.ColorBox2Change(Sender: TObject);
begin
panel2.Color := tcolorbox( sender ).Selected;
end;

procedure Tfpredictionformat.ColorBox3Change(Sender: TObject);
begin
panel3.Color := tcolorbox( sender ).Selected;
end;

procedure Tfpredictionformat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

btok.Click;

end;

procedure Tfpredictionformat.FormCreate(Sender: TObject);
var i : integer;
begin
//---
  with combobox1.items do
  begin
    clear;
    for i := 0 to 4 do Add( penstylenames[i] );
  end;

  combobox2.items.Assign( combobox1.Items );
  combobox3.items.Assign( combobox1.Items );

  combobox1.ItemIndex := 0;
  combobox2.ItemIndex := 0;
  combobox3.ItemIndex := 0;

  colorbox1.itemindex := 14;
  colorbox2.ItemIndex :=  9;
  colorbox3.ItemIndex := 12;

  spinedit1.Value := 1;
  spinedit2.Value := 1;
  spinedit3.Value := 1;

  panel1.Font := font;
  panel2.Font := font;
  panel3.Font := font;


//---

btok.Click;


end;

procedure Tfpredictionformat.Panel1Click(Sender: TObject);
begin
with fontdialog1 do
 if execute then
  Tpanel(sender).Font := font;
end;

procedure Tfpredictionformat.Panel2Click(Sender: TObject);
begin
with fontdialog1 do
 if execute then
  Tpanel(sender).Font := font;
end;

procedure Tfpredictionformat.Panel3Click(Sender: TObject);
begin
with fontdialog1 do
 if execute then
  Tpanel(sender).Font := font;
end;

end.
