unit ufassociatesel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  Tfassociatesel = class(TForm)
    ListBox1: TListBox;
    ListBox2: TListBox;
    ListBox3: TListBox;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure ListBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    s: string;
  end;

var
  fassociatesel: Tfassociatesel;

implementation

{$R *.dfm}

procedure Tfassociatesel.FormCreate(Sender: TObject);
begin
 listbox1.clear;
 listbox2.clear;
 listbox3.clear;
end;

procedure Tfassociatesel.FormShow(Sender: TObject);
begin
 listbox1.Width := width div 3;
 listbox2.Width := width div 3;
 s := '';
end;

procedure Tfassociatesel.ListBox1Click(Sender: TObject);
begin
with sender as tlistbox do
 if ItemIndex > -1 then s := items[ itemindex ];
close;
end;

end.
