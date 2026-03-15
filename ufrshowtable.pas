unit ufrshowtable;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, Data.DB;

type
  Tfrshowtable = class(TFrame)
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

procedure Tfrshowtable.FrameResize(Sender: TObject);
begin
 dbgrid1.Align := alclient;
end;

end.
