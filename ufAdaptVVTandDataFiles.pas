unit ufAdaptVVTandDataFiles;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtDlgs, Vcl.StdCtrls, Vcl.Buttons;

type
  TfAdaptVVTandDataFiles = class(TForm)
    BitBtn1: TBitBtn;
    ODtext: TOpenTextFileDialog;
    Label1: TLabel;
    BitBtn2: TBitBtn;
    function AdaptVVTandTXT: boolean;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fAdaptVVTandDataFiles: TfAdaptVVTandDataFiles;

implementation
uses udirectorytools, udstring, uvvtopening, ushowprogress,
uvvttools, Main;

{$R *.dfm}

function TfAdaptVVTandDataFiles.AdaptVVTandTXT: boolean;
var i : integer; list : tstringlist; olddir, dname : string;
begin
result := false;
try
 try

  list := tstringlist.Create;

  olddir := getcurrentdir;

  if not setprojectdir then exit;

// vvt fix:

  if not VvtSetLetterStart then exit;

  if not OpenVVT( ) then exit;

// end vvt fix

  odtext.InitialDir := getcurrentdir;

  with odtext do
   if execute then
    with files do
     if count > 0 then
     for i := 0 to Count - 1 do
     begin

       fshowprogress.Show;
       fshowprogress.ProgressBar1.min := 0;
       if count > 1
        then fshowprogress.ProgressBar1.max := count - 1
        else fshowprogress.ProgressBar1.max := count;

         fshowprogress.ProgressBar1.position := i;

         list.loadfromfile( files[ i ] );

         if not TXT_RemoveDataNameColumn( list, dname ) then exit;

         if not TXT_NumberStartFix( list ) then exit;

         list.savetofile( files[ i ] );

         if dname <> ''
          then renamefile( files[ i ], changefileext( dname, '.txt' ));

       end;
finally
  freeandnil( list );
  setcurrentdir( olddir );
  fshowprogress.Hide;
end;
except
 exit
end;
result := true;
end;


procedure TfAdaptVVTandDataFiles.BitBtn1Click(Sender: TObject);
begin
 if not AdaptVVTandTXT then
  showmessage('Processing failed')
  else showmessage('Finished');
end;

end.
