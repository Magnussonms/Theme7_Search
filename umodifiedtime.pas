unit umodifiedtime;
// independent

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls;

type
  Tfmodifiedtime = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    fdsg: TRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure fdsgClick(Sender: TObject);
    procedure ComboBox1Select(Sender: TObject);
  private
    { Private declarations }
  public
    xitemind : integer;
  end;

var
  fmodifiedtime: Tfmodifiedtime;
  NewString: string;

implementation
uses umystatsandstrings, uvariables, uindepvars, upromeminifile, {uindepvarselection,} ubase, dialogs;

{$R *.dfm}

procedure Tfmodifiedtime.FormShow(Sender: TObject);
begin
 fdsg.ItemIndex := 0;

 //indepvarname := '';

 ObsTimeLimitation := 'none';

end;

procedure Tfmodifiedtime.fdsgClick(Sender: TObject);
var
  ClickedOK: Boolean;
begin
try
  okbtn.Enabled     := true;

  if fdsg.itemindex = 3 then // join by independent variable

  ObsTimeLimitation := 'none';
  if fdsg.itemindex = 1 then ObsTimeLimitation := 'shortestfileduration';
  if fdsg.ItemIndex = 5 then
  begin
  repeat
    NewString := '';
    ClickedOK := InputQuery('Input Box', 'Enter Duration in Basic Units (Integer)', NewString );
    if ClickedOK then
     if IsStrNumeric( NewString, '0123456789' )then
     begin
      ObsTimeLimitation := newstring
     end
     else showmessage( newstring + ' is not an integer value');
   until ( clickedok = false ) or IsStrNumeric( NewString, '0123456789' );
  end;

except
 exit;
end;
end;

procedure Tfmodifiedtime.ComboBox1Select(Sender: TObject);
begin

okbtn.Enabled := true;
end;

end.
