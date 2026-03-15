unit uftmusic;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  TfTmusic = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    ListBox1: TListBox;
    Panel2: TPanel;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    Splitter1: TSplitter;
    BitBtn3: TBitBtn;
    SaveDialog1: TSaveDialog;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fTmusic: TfTmusic;

implementation
uses udmusic;

{$R *.dfm}

procedure TfTmusic.BitBtn1Click(Sender: TObject);
begin
ftmusic.listbox1.clear;

 WriteBehaviourMusic( ftmusic.radiogroup1.itemindex , ftmusic.RadioGroup2.ItemIndex);
 ftmusic.listbox1.items.assign( musicdatalist );
end;

procedure TfTmusic.BitBtn3Click(Sender: TObject);
begin
with savedialog1 do
if Execute  then
  listbox1.Items.SaveToFile( filename );
end;

procedure TfTmusic.FormShow(Sender: TObject);
begin
listbox1.Clear;
musicdatalist.Clear;
end;

end.
