unit ufGetNewIntPair;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, OKCANCL1;

type
  Tfgetnewintpair = class(TOKBottomDlg)
    Edit1: TEdit;
    Edit2: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure HelpBtnClick(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fgetnewintpair: Tfgetnewintpair;

  xmin, xmax : integer;

implementation

{$R *.dfm}

procedure Tfgetnewintpair.Edit1Exit(Sender: TObject);
var q : integer;
begin
  inherited;
  q := strtoint( edit1.Text );
  if q < xmin then edit1.Text := inttostr( xmin );
end;

procedure Tfgetnewintpair.Edit2Exit(Sender: TObject);
var q : integer;
begin
  inherited;
  q := strtoint( edit1.Text );
  if q < xmin then edit1.Text := inttostr( xmin );
end;

procedure Tfgetnewintpair.HelpBtnClick(Sender: TObject);
begin
  Application.HelpContext(HelpContext);
end;

end.
 
