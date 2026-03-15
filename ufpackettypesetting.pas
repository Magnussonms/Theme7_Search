unit ufpackettypesetting;
// independent
interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, udatamodule, Mask, DBCtrls, utypes;

type
  Tfpackettypesetting = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Label2: TLabel;
    Edit3: TEdit;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
  private
    { Private declarations }
  public

  end;

var
  fpackettypesetting: Tfpackettypesetting;

implementation
uses uvariables, usearchparameters;

{$R *.dfm}

procedure Tfpackettypesetting.OKBtnClick(Sender: TObject);
begin
 {with dpars do
 begin
  packetbasetype    := radiogroup1.ItemIndex;
  associatetype     := radiogroup2.ItemIndex;

  associatesigncrit := strtofloat( edit1.Text );
  packetminoccs     := strtoint( edit2.Text );
  magnetmaxoccs     := strtoint( edit3.Text );
 end;}
end;

procedure Tfpackettypesetting.FormShow(Sender: TObject);
begin
 edit1.Text := floattostr( currsearchparam[ ipacketsigncrit ] );
 edit2.Text := inttostr(   currsearchparam[ ipacketminoccs ] );
 edit3.Text := inttostr(   currsearchparam[ ipacketbasemaxoccs ] );
end;

end.
