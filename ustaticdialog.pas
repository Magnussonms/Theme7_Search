unit ustaticdialog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  Tfstaticdialog = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    Findandshowmenulistbox: TListBox;
    procedure FindandshowmenulistboxClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fstaticdialog: Tfstaticdialog;

implementation

{$R *.dfm}

procedure Tfstaticdialog.FindandshowmenulistboxClick(Sender: TObject);
begin
 fstaticdialog.Close;
end;

procedure Tfstaticdialog.FormShow(Sender: TObject);
begin
 Findandshowmenulistbox.Align     := alclient;
 Findandshowmenulistbox.ItemIndex := -1;
end;

end.
