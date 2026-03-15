unit uftuplecombo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  Tftuplecombo = class(TForm)
    TupleSelCombo: TComboBox;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    BitBtn1: TBitBtn;
    procedure TupleSelComboSelect(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
  public

  end;

var
  ftuplecombo: Tftuplecombo;

implementation
uses upatout, urawdata, main, uvariables, udmictoo, ufshowstrings;

{$R *.dfm}

procedure Tftuplecombo.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  with ftuplecombo do
  begin

    left := x;

  end;
end;

procedure Tftuplecombo.FormMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
if ssctrl in shift then
begin

  ftuplecombo.Left := x;
  ftuplecombo.top  := ftuplecombo.top + y;

end;
end;

procedure Tftuplecombo.SpeedButton2Click(Sender: TObject);
var i : integer;
begin
with mainform do
  begin // Clear
 // TupleSelCombo.clear;
  if not PublicClearTupleSeries then exit;
end;
       {  if nqq > 0  then
         begin
         with zzchart do
           for I := 0 to nqq-1 do
            begin
              tupleseries[ i ].Clear;
              tupleseries[ i ].DisposeOf;
            end;
            nqq := 0;
         end;
end;}
end;

procedure Tftuplecombo.SpeedButton3Click(Sender: TObject);
begin
mainform.PublicAllTupleSeries2zzchart( currselid );
end;

procedure Tftuplecombo.TupleSelComboSelect(Sender: TObject);
var i, id : integer;
begin
with TupleSelCombo do
 if isinteger( items[ itemindex ] ) then
   begin

     id := strtoint( items[ itemindex ] );

     if id > nprim then
      with mainform do
      begin

       repatstring.Text := 'Id= ' + inttostr( id ) + '  ' +
            PatEleStringFunc( true, id, true, true );

       diapanel.Show;

       //  zztoppanel.Show;
       //  zzrighttoppanel.Show;

       repatstring.show;

     end;
   end
   else id := eventtypelist.IndexOf( items[ itemindex ] ) + 1;

   if id <= nprim then
     if not mainform.PublicSeries2zzChart( bp[ id ]^.b_ser, currterminal ) then
       showmessage('Series2xChart failed');

end;

end.
