unit uvideodialog;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls;

type
  TfVideoDialog = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    TimeFormat: TRadioGroup;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Label3: TLabel;
    procedure TimeFormatClick(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVideoDialog: TfVideoDialog;

implementation

uses upromeminifile;

{$R *.dfm}

procedure TfVideoDialog.TimeFormatClick(Sender: TObject);
begin
{if timeformat.ItemIndex = 0
 then bevel1.Enabled := false
 else bevel1.Enabled := true;}
end;

procedure TfVideoDialog.OKBtnClick(Sender: TObject);
begin
with fpromeminifile do
begin

  if timeformat.ItemIndex = 0 then
  begin
   setclocktime( 'No' );
  end;

  if timeformat.ItemIndex = 1 then
  begin
   setclocktime(     'Yes' );
   setframespersec(  edit1.Text );
   setcodingtimeres( edit2.Text );
  end;

 end;
end;

procedure TfVideoDialog.FormShow(Sender: TObject);
begin
with fpromeminifile do
begin
  if getclocktime = 'No'
   then timeformat.ItemIndex := 0
   else timeformat.ItemIndex := 1;

  {if timeformat.ItemIndex = 1 then
  begin
   edit1.Text := getframespersec;
   if trim( edit1.Text ) = '' then edit1.Text := '25';
   edit2.Text := getcodingtimeres;
   if trim( edit2.Text ) = '' then edit2.Text := '0.01';
  end;}
end;

{if timeformat.ItemIndex = 0
 then bevel1.Enabled := false
 else bevel1.Enabled := true;}
end;

end.

