unit unodeaspects;
// independent

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls;

type
  TfNodeAspectDlg = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    ColorAspects: TRadioGroup;
    SizeAspects: TRadioGroup;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fNodeAspectDlg: TfNodeAspectDlg;

implementation

{$R *.dfm}

end.
