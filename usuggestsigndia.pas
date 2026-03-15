unit usuggestsigndia;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  Tfsuggestsigndia = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    Bevel1: TBevel;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Edit4: TEdit;
    Edit5: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Edit2: TEdit;
    edit3: TEdit;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fsuggestsigndia: Tfsuggestsigndia;

implementation

uses udatamodule;

{$R *.dfm}

procedure Tfsuggestsigndia.FormCreate(Sender: TObject);
begin

 edit1.text := floattostr( 10 );
 edit2.text := floattostr( 0.0001 );
 edit3.text := floattostr( 0.01 );

 edit4.text := floattostr( 2 );
 edit5.text := floattostr( 10 );

 with dm.basetable do
 begin
  if not active then exit;
  if isempty then exit;
  edit4.text := floattostr( fieldbyname('randomtype').asinteger );
  edit5.text := floattostr( fieldbyname('randomruns').asinteger );
 end;
 
end;

end.
