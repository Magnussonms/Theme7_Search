unit ufretropreparams;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, Spin;

type
  Tfretropreparams = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    rg: TRadioGroup;
    Label1: TLabel;
    SpinEdit1: TSpinEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fretropreparams: Tfretropreparams;

implementation

{$R *.dfm}

end.
