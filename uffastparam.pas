unit uffastparam;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  Tffastaparam = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ffastaparam: Tffastaparam;

implementation

{$R *.dfm}

procedure Tffastaparam.Button1Click(Sender: TObject);
begin
 modalresult := mrcancel;
end;

procedure Tffastaparam.Button2Click(Sender: TObject);
begin
 modalresult := mrok;
end;

procedure Tffastaparam.FormCreate(Sender: TObject);
begin
  edit2.Text := inttostr( maxint );
end;

end.
