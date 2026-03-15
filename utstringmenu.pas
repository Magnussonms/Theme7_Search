unit utstringmenu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons;

type
  Tftstringmenu = class(TForm)
    SpeedButton1: TSpeedButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ftstringmenu: Tftstringmenu;

implementation
uses utypes, ubpfunctions, uvariables, umhstools;
{$R *.dfm}

procedure Tftstringmenu.FormResize(Sender: TObject);
begin
if bp[ currentid ]^.marked
 then SpeedButton1.hint := 'Unmark Current Pattern'
 else SpeedButton1.hint := 'Mark Current Pattern';
end;

procedure Tftstringmenu.SpeedButton1Click(Sender: TObject);
begin
 bp[ currentid ]^.marked := not bp[ currentid ]^.marked;
 setCurridmhsparameter('marked', bp[ currentid ]^.marked);
 currentonly := true;
 FormResize(self);
end;

end.
