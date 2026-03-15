unit uDiaStringSelection;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  Tfdiastringselection = class(TForm)
    ListBox1: TListBox;
    Panel1: TPanel;
    OKBtn: TButton;
    Button1: TButton;
    procedure ListBox1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fdiastringselection: Tfdiastringselection;

implementation

{$R *.dfm}

procedure Tfdiastringselection.FormShow(Sender: TObject);
begin
 okbtn.Enabled := false;
end;

procedure Tfdiastringselection.ListBox1Click(Sender: TObject);
begin
okbtn.Enabled := true;
end;

procedure Tfdiastringselection.ListBox1DblClick(Sender: TObject);
begin
okbtn.Enabled := true;
okbtn.Click;
end;

end.
