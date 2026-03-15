unit ufmemory;
//  independent

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  Tfmemory = class(TForm)
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Edit10: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Edit6: TEdit;
    Edit7: TEdit;
    BitBtn1: TBitBtn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmemory: Tfmemory;

implementation

{$R *.dfm}

procedure Tfmemory.FormShow(Sender: TObject);
var myheapstatus : theapstatus;
begin
myheapstatus := getheapstatus;
with myheapstatus do
begin

edit1.Text := inttostr( TotalAddrSpace );
edit2.Text := inttostr( TotalUncommitted );
edit3.Text := inttostr( TotalCommitted );

edit4.Text := inttostr( TotalAllocated );
edit5.Text := inttostr( TotalFree );

edit6.Text := inttostr( FreeSmall );
edit7.Text := inttostr( FreeBig );
edit8.Text := inttostr( Unused );
edit9.Text := inttostr( Overhead );
edit10.Text := inttostr( HeapErrorCode );


end;
end;

end.
