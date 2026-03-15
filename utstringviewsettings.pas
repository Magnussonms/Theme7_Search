unit utstringviewsettings;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  Tftstringviewsettings = class(TForm)
    rgOverwrite: TRadioGroup;
    RadioGroup2: TRadioGroup;
    BitBtn1: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ftstringviewsettings: Tftstringviewsettings;

implementation

{$R *.dfm}

end.
