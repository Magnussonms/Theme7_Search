unit uftzones;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  Tftzones = class(TForm)
    Edit1: TEdit;
    Label1: TLabel;
    RadioGroup1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ftzones: Tftzones;

implementation
uses utzones;

{$R *.dfm}

procedure Tftzones.FormCreate(Sender: TObject);
begin
 edit1.Text := floattostr( 0.01 ) ;
end;

procedure Tftzones.RadioGroup1Click(Sender: TObject);
begin
 if radiogroup1.itemindex <> 1 then
  showmessage('Not yet implemented. Only the Patterns option is available as yet');
end;

end.
