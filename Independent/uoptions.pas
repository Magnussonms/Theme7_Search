unit uoptions;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  TfOptions = class(TForm)
    OKBtn: TButton;
    Bevel1: TBevel;
    AlwaysLoadLastProjectCheck: TCheckBox;
    PlaySplashThemeCheck: TCheckBox;
    Maintainarawdatatablecheck: TCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fOptions: TfOptions;

implementation
uses uvariables;

{$R *.dfm}

end.
