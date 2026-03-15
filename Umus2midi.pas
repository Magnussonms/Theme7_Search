unit Umus2midi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, MPlayer, FileCtrl;

type
  Tfmus2midi = class(TForm)
    BitBtn1: TBitBtn;
    MediaPlayer1: TMediaPlayer;
    Edit1: TEdit;
    procedure BitBtn1Click(Sender: TObject);
    procedure Mus2midiPlay( t2mfpath, musfilepath : string; playit : boolean  );
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmus2midi: Tfmus2midi;

implementation

//{$R *.DFM}         //temporary commenting out

procedure Tfmus2midi.Mus2midiPlay( t2mfpath, musfilepath : string; playit : boolean );
begin
(*6/9/2016 temporary
if not fileexists( musfilepath ) then exit;

A := musfilepath;
B := changefileext( musfilepath, '.mid');
C := t2mfpath + ' ' + A + ' ' + B;

 WinExec( PChar(C), sw_hide );
 application.ProcessMessages;

 if fileexists( b ) then
 with mediaplayer1 do
 begin
   filename := b;
   open;
   wait := true;
   play;
 end;
 *) //end 6/9/2016 temporary commenting out
end;

procedure Tfmus2midi.BitBtn1Click(Sender: TObject);
begin

 mus2midiplay( extractfilepath( paramstr( 0 )) + 't2mf.exe', edit1.text, true );

end;

end.
