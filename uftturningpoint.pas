unit uftturningpoint;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, OKCANCL1;

type
  Tftturningpoint = class(TOKBottomDlg)
    Edit1: TEdit;
    Label1: TLabel;
    procedure HelpBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ftturningpoint: Tftturningpoint;

implementation

{$R *.dfm}

procedure Tftturningpoint.FormCreate(Sender: TObject);
begin
  inherited;
  edit1.Text := floattostr( 0.05 );
end;

procedure Tftturningpoint.HelpBtnClick(Sender: TObject);
begin
  Application.HelpContext(HelpContext);
end;

end.
 
