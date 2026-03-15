unit ufplayparam;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Samples.Spin,
  Vcl.ComCtrls, Vcl.ExtCtrls;

type
  Tfplayparam = class(TForm)
    Panel1: TPanel;
    ProgressBar1: TProgressBar;
    btPlay: TButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fplayparam: Tfplayparam;

implementation

{$R *.dfm}

end.
