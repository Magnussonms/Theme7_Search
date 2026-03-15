unit Udabout;

interface

uses windows, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, Grids;

type
  TfAboutBox = class(TForm)
    Panel1: TPanel;
    ProductName: TLabel;
    Comments: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    SplashImage: TImage;
    OKButton: TBitBtn;
    StaticText1: TStaticText;
    Label4: TLabel;
    buiddatelabel: TLabel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var

 fAboutBox: TfAboutBox;

implementation
//uses utci;

{$R *.DFM}

procedure TfAboutBox.FormShow(Sender: TObject);
begin
 fAboutBox.width := splashimage.Width + 5;
end;

end.


