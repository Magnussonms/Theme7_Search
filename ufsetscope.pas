unit ufsetscope;
// INdependent

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  Tfsetscope = class(TForm)
    ScopeGr: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fsetscope: Tfsetscope;

implementation
uses uvariables;

{$R *.dfm}

procedure Tfsetscope.BitBtn2Click(Sender: TObject);
begin
 scopeindex := ScopeGr.ItemIndex;
end;

end.
