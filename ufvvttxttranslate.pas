unit ufvvttxttranslate;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,

  ///LMDCustomComponent,
  ///LMDVistaDialogs,

  Vcl.StdCtrls, Vcl.FileCtrl, Vcl.Buttons, Vcl.ExtCtrls;

type
  Tfvvttxttranslate = class(TForm)
    Panel1: TPanel;
    btOK: TBitBtn;
    btCancel: TBitBtn;
    Memo1: TMemo;
    Panel2: TPanel;
    btclear: TBitBtn;
    btinsertfile: TBitBtn;
    ODdata: TOpenDialog;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
    procedure btclearClick(Sender: TObject);
    procedure btinsertfileClick(Sender: TObject);

  private
    { Private declarations }
  public
    var qlist, list1 : tstringlist;
  end;

var
  fvvttxttranslate: Tfvvttxttranslate;

implementation
uses
 idglobal, ustringlist, udirectorytools, uvvtopening, utypes;

{$R *.dfm}

procedure Tfvvttxttranslate.FormShow(Sender: TObject);
var I: Integer;
begin

  if not setprojectdir then exit;

  list1.LoadFromFile( 'vvt.vvt' );

// Remove empty lines
  i := 0;
  while i <= list1.Count-1 do
  begin
   if list1[ i ] = '' then list1.delete( i );
   inc( i );
  end;

//set all value prefix spaces to one
  for I := 0 to list1.Count-1 do
  if list1[ i ] <> '' then
   if ( list1[ i ][1] = ' ' ) or ( list1[ i ][1] = tab ) then
    list1[ i ] := ' ' + trim( list1[ i ] );

// copy to memo1
  memo1.lines.Assign( list1 );

end;

procedure Tfvvttxttranslate.btOKClick(Sender: TObject);
var i, nn : integer;
begin
memo1.lines.SaveToFile('vvt.vvt');
if not openvvt then exit;


nn := 0;
oddata.Title := 'Select All .txt Data Files in Project';
oddata.InitialDir := projectpath;
with oddata do
 if execute then
   for i := 0 to files.count-1 do
   begin
     qlist.LoadFromFile( files[ i ] );

     if not VvtTranslateData( qlist, list1, memo1.Lines ) then
     begin
      showmessage('Processing error in file ' + files[ i ] );
      inc( nn );
     end;

     qlist.SaveToFile( files[ i ] );
   end;

If nn > 0
 then showmessage('Finished with errors in ' + inttostr( nn ) + ' files')
 else showmessage('Finished');
end;

procedure Tfvvttxttranslate.btclearClick(Sender: TObject);
begin
memo1.Clear;
end;

procedure Tfvvttxttranslate.btinsertfileClick(Sender: TObject);
begin
(*
  with ODinsert do
  if execute then
  begin
    memo1.Lines.LoadFromFile(filename);
  end;
*)
end;

procedure Tfvvttxttranslate.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
 freeandnil( list1 );
 freeandnil( qlist );
end;

procedure Tfvvttxttranslate.FormCreate(Sender: TObject);
begin
 list1 := tstringlist.Create;
 qlist := tstringlist.Create;
end;

end.
