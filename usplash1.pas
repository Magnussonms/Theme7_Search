unit usplash1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, MPlayer;

type
  Tfsplash1 = class(TForm)
    Timer1: TTimer;
    Image1: TImage;
    MediaPlayer1: TMediaPlayer;
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    startup : boolean;
  public
    { Public declarations }
  end;

var
  fsplash1: Tfsplash1;

implementation
uses Main, umystatsandstrings, uoptions;

{$R *.dfm}

procedure Tfsplash1.Timer1Timer(Sender: TObject);
var s : string;
begin

 close;
end;

procedure Tfsplash1.FormCreate(Sender: TObject);
begin
 startup := true;
end;

procedure Tfsplash1.FormShow(Sender: TObject);
var s : string;
begin
 if foptions.PlaySplashThemeCheck.checked then
 begin
  s := addbackslashS(extractfilepath( paramstr(0))) + 'ThemeTheme.mp3';
  if not fileexists( s ) then s :=  addbackslashS(extractfilepath( paramstr(0))) + 'ThemeStef.wav';
  if fileexists( s ) then
  with  mediaplayer1 do
  begin
   filename:= s;
   open;
   Play;
  end;
 end;
end;

end.
