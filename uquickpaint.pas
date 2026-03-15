unit uquickpaint;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls;

type
  Tfquickpaint = class(TForm)
    PaintBox1: TPaintBox;
    procedure PaintBox1Paint(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fquickpaint: Tfquickpaint;

implementation
uses usegmentclasses;

{$R *.dfm}

procedure Tfquickpaint.FormShow(Sender: TObject);
begin
 paintbox1.Align := alclient;
end;

procedure Tfquickpaint.PaintBox1Paint(Sender: TObject);
begin
if not DrawDoubleSeries( paintbox1 )
 then showmessage('Error in onpaint');
end;

end.
