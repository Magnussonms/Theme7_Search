unit ufselecteventtypes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  Tfselecteventtypes = class(TForm)
    Selectiongroup: TRadioGroup;
    Edit1: TEdit;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    BitBtn1: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure ComboBox1Select(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fselecteventtypes: Tfselecteventtypes;

implementation
uses uio24,  uvariables, uvvttools, urawdata, ustringlist, udynlists;

{$R *.dfm}

procedure Tfselecteventtypes.BitBtn1Click(Sender: TObject);
var
  i: Integer; a, b : tstringlist; sel : boolean;
begin
try
  a := tstringlist.create;
  b := tstringlist.create;

  string2list( edit1.text,         ' ', a, false );

  for i := 0 to eventtypelist.count-1 do
     case selectiongroup.itemindex of

       0 : sel :=     ListInString( a, eventtypelist[ i ] );

       1 : sel := not ListInString( a, eventtypelist[ i ] );

     end;

finally
 freeandnil( a );
 freeandnil( b );
end;
end;

procedure Tfselecteventtypes.ComboBox1Select(Sender: TObject);
begin
with combobox1 do
  edit1.Text := edit1.Text + ' ' + Items[ itemindex ];
end;

procedure Tfselecteventtypes.FormShow(Sender: TObject);
begin
VarVal2ItemsList( combobox1.Items );
combobox2.items.assign( vvtclassnames );
end;

end.
