unit uSelectString;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, OKCANCL1;

type
  TfSelectString = class(TOKBottomDlg)
    ComboBox1: TComboBox;
    procedure HelpBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ComboBox1Select(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fSelectString: TfSelectString;

implementation

{$R *.dfm}

procedure TfSelectString.ComboBox1Select(Sender: TObject);
begin
  inherited;
  okbtn.Enabled := true;
end;

procedure TfSelectString.FormShow(Sender: TObject);
begin
  inherited;
  okbtn.Enabled := false;
  combobox1.ItemIndex := -1;
  combobox1.Text := 'Select Independent Variable';
end;

procedure TfSelectString.HelpBtnClick(Sender: TObject);
begin
  Application.HelpContext(HelpContext);
end;

end.
 
