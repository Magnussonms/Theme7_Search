unit ufrlistbox;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, Grids, DBGrids, DBCtrls, Data.DB;

type
  Tfrlistbox = class(TFrame)
    DBGrid1: TDBGrid;
    procedure FrameResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses udatamodule, udbgridtools;

{$R *.dfm}

procedure Tfrlistbox.FrameResize(Sender: TObject);
begin
 dbgrid1.Align := alclient;
  with dbgrid1 do
  begin
    if Columns.Count > 0 then
      Columns[0].Width := 128;
    if Columns.Count > 1 then
      Columns[1].Width := 72;
    if Columns.Count > 1 then
      dbgrid1.Width := Columns[0].Width + Columns[1].Width + 5;
  end;
end;

end.
