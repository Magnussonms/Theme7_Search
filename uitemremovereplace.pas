unit uitemremovereplace;

interface

uses
  DB, DBGrids, Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons;

type
  Tfcatremovereplace = class(TForm)
    Edit1: TEdit;
    RadioGroup1: TRadioGroup;
    Edit2: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label3: TLabel;
    Label4: TLabel;
    RestoreCheck: TCheckBox;
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    function CellClickHandler( var sval : string ) : boolean;
    procedure RestoreCheckClick(Sender: TObject);


  private
    { Private declarations }
  public
    replacement : string;
  end;

var
  fcatremovereplace: Tfcatremovereplace;

implementation
uses udatamodule, Main, udstring;

{$R *.dfm}

procedure Tfcatremovereplace.RadioGroup1Click(Sender: TObject);
begin
with radiogroup1 do
begin
 if itemindex in [0..2] then bitbtn1.enabled := true;
 if itemindex = 1 then replacement   := edit1.text + '';
 if itemindex = 2 then
 begin
  edit2.Enabled := true;
  activecontrol := edit2;
  label1.Enabled:= true;
 end
 else
 begin
  edit2.Enabled := false;
  //activecontrol := edit2;
  label1.Enabled:= false;
 end;
end;
end;

procedure Tfcatremovereplace.FormShow(Sender: TObject);
begin
edit2.Text     := '';
edit2.Enabled  := false;
edit1.ReadOnly := true;
label1.Enabled := false;
bitbtn1.Enabled := false;
end;

procedure Tfcatremovereplace.Edit2Change(Sender: TObject);
var i : integer;
begin
with sender as tedit do
with sender do
begin
text := trim( text );
for i := 1 to length( text ) do
 if not MyIsStrAlphaNumeric(text[i] {, '0123456789_'} ) then
  begin
   showmessage('Illegal Character, Must be AlphaNumeric' );
  end;
 end;
end;

function Tfcatremovereplace.CellClickHandler( var sval : string ) : boolean;
var s : string;
begin
restorecheck.Enabled := false;
radiogroup1.Enabled  := true;
edit2.Enabled        := true;

if trim( sVal ) <> '' then
begin
 fcatremovereplace := Tfcatremovereplace.Create(self);
 with fcatremovereplace do
 begin
   s := trim( sVal );
   if pos( '=', s ) > 0 then
   begin
    s := copy(s, 1, pos( '=', s )-1);
    restorecheck.Enabled := true;    
   end;

   edit1.Text := s;

//   label4.Caption := fields[ind].FieldName;

   showmodal;

   if modalresult = mrok then
   begin
       if restorecheck.checked then
       begin
        sval := s;
       end
       else
        case radiogroup1.ItemIndex of
         0 : sval := s + '=!';
         1 : sval := s + '=-';
         2 : sval := s + '=' + trim( edit2.Text );
        end;
     end;   
  end;
 end;
 result := true;
end;


procedure Tfcatremovereplace.RestoreCheckClick(Sender: TObject);
begin
if restorecheck.checked then
begin
 radiogroup1.Enabled := false;
 edit2.Enabled       := false;
 bitbtn1.Enabled     := true;
end
else
begin
 radiogroup1.Enabled := true;
 edit2.Enabled       := true;
end;
end;

end.
