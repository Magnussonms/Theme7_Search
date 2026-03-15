unit ufoccsformat;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Samples.Spin, Vcl.ExtCtrls;

type
  TFoccsformat = class(TForm)
    cbOccurrences: TColorBox;
    SpinEdit1: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Foccsformat: TFoccsformat;

implementation
uses main, uvariables;

{$R *.dfm}

procedure TFoccsformat.CheckBox1Click(Sender: TObject);
begin
frcurrent.showoccsbottomaxis := tcheckbox( sender ).Checked;
end;

procedure TFoccsformat.CheckBox2Click(Sender: TObject);
begin
frcurrent.showoccsleftaxis := tcheckbox( sender ).Checked;
end;

procedure TFoccsformat.FormClose(Sender: TObject; var Action: TCloseAction);
begin
with frcurrent do
begin

  occurrencelinecolor := cboccurrences.Selected;
  occurrencelinewith  := spinedit1.Value;
  showoccsbottomaxis  := checkbox1.Checked;
  showoccsleftaxis    := checkbox2.Checked;

end;
end;

procedure TFoccsformat.FormCreate(Sender: TObject);
begin
with frcurrent do
begin

  occurrencelinecolor := cboccurrences.Selected;
  occurrencelinewith  := spinedit1.Value;
  showoccsbottomaxis  := checkbox1.Checked;
  showoccsleftaxis    := checkbox2.Checked;

end;
end;

end.
