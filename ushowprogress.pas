unit ushowprogress;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls;

type
  Tfshowprogress = class(TForm)
    ProgressBar1: TProgressBar;
    ProgressBar2: TProgressBar;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Init;

  private
    { Private declarations }
  public

  end;

var
  fshowprogress: Tfshowprogress;

implementation
uses uvariables, udatamodule;

{$R *.dfm}

procedure Tfshowprogress.Init;
begin

 caption := projectname;

 label1.Caption := '';
 label2.Caption := '';
 label3.Caption := '';
 label4.Caption := '';

 label1.visible := false;
 label2.visible := false;
 label3.visible := false;
 label4.visible := false;

 progressbar1.hide;
 progressbar2.hide;

 progressbar1.Position := 0;
 progressbar2.Position := 0;

 application.ProcessMessages;

end;

procedure Tfshowprogress.FormCreate(Sender: TObject);
begin
 caption := '';
 label1.Caption := '';
 progressbar1.Position := 0;
 progressbar2.Position := 0;
end;

end.




