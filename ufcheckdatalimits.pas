unit ufcheckdatalimits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs;

type
  Tfcheckdatalimits = class(TForm)
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fcheckdatalimits: Tfcheckdatalimits;

implementation

{$R *.dfm}

uses udatamodule;

procedure Tfcheckdatalimits.FormShow(Sender: TObject);
begin
 {with dm.BaseTable do
 begin
   nx := 0;
   first;
   while not eof do
     inc( nx, fieldbyname('datapoints').asinteger );

   if nx > edulimit then
   begin
    showmessage('This THEME version is limited to ' + inttostr( nx ) + ' data points per project. ');
   end;
 end;}
end;

end.
