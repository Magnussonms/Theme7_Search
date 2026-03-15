unit uexcelread;
// independent

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, {XLSMini, XLSUtilsMini, CellMini,} StdCtrls;

type
  Tfexcelread = class(TForm)
    Label1: TLabel;
    edFilename: TEdit;
    Button3: TButton;
    dlgOpen: TOpenDialog;
    btnClose: TButton;
    Read: TButton;
    listBox: TListBox;
    ProgressBar: TProgressBar;
    //XLSMini1: TXLSMini;
    procedure Button3Click(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure ReadClick(Sender: TObject);
//   procedure XLSProgress(Sender: TObject; Value: Integer);
    function ReadExcelFile( filnam : string ): boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fexcelread: Tfexcelread;

implementation

{$R *.dfm}

procedure Tfexcelread.Button3Click(Sender: TObject);
begin
  dlgOpen.FileName := edFilename.Text;
  if dlgOpen.Execute then
    edFilename.Text := dlgOpen.FileName;
end;

procedure Tfexcelread.btnCloseClick(Sender: TObject);
begin
  Close;
end;

function Tfexcelread.ReadExcelFile( filnam : string ): boolean;
{var
  Col,Row: integer;
  CellName: string;}
begin
result := false;
{

try

  ProgressBar.Position := 0;
  ProgressBar.Visible := True;

  XLSmini1.Filename := filnam ; //edFilename.Text;
  XLSmini1.Read;

  listBox.Clear;
  for Row := XLSmini1.Sheets[0].FirstRow to XLSmini1.Sheets[0].LastRow do begin
    for Col := XLSmini1.Sheets[0].FirstCol to XLSmini1.Sheets[0].LastCol do begin
      CellName := ColRowToRefStr(Col,Row,false,false) + ' ';
      // Read cell values according to the cell type.
      case XLSmini1.Sheets[0].CellType[Col,Row] of
        ctBlank,
        ctNone:
          break;
        ctFloat:
          listBox.Items.Add(CellName + FloatToStr(XLSmini1.Sheets[0].AsFloat[Col,Row]));
        ctString:
          listBox.Items.Add(CellName + XLSmini1.Sheets[0].AsString[Col,Row]);
        ctBoolean: begin
          if XLSmini1.Sheets[0].AsBoolean[Col,Row] then
            listBox.Items.Add(CellName + XLSmini1.StrTRUE)
          else
            listBox.Items.Add(CellName + XLSmini1.StrFALSE);
        end;
        ctNumberFormula,
        ctStringFormula,
        ctBooleanFormula,
        ctErrorFormula,
        ctArrayFormula:
          // GetAsFormula returns the formula. GetAsString returns the
          // result of the formula.
          listBox.Items.Add(CellName + XLSmini1.Sheets[0].AsFormula[Col,Row] + '=' + XLSmini1.Sheets[0].AsString[Col,Row]);
        else
          listBox.Items.Add('*' + CellName + XLSmini1.Sheets[0].AsString[Col,Row]);
      end;
    end;
  end;
  ProgressBar.Visible := False;
except
 exit
end;
}
result := true;
end;


procedure Tfexcelread.ReadClick(Sender: TObject);
begin
 if not ReadExcelFile( edFilename.Text ) then exit;
end;

{procedure Tfexcelread.XLSProgress(Sender: TObject; Value: Integer);
begin
  ProgressBar.Position := Value;
end;}

end.
