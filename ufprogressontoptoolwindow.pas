unit ufprogressontoptoolwindow;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls;

type
  Tfprogressontoptoolwindow = class(TForm)
    ProgressBar1: TProgressBar;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fprogressontoptoolwindow: Tfprogressontoptoolwindow;

implementation

uses Main;

{$R *.dfm}

procedure Tfprogressontoptoolwindow.FormCreate(Sender: TObject);
begin
 top := mainform.height div 5;
 left := mainform.width div 20;
end;

end.
