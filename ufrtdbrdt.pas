unit ufrtdbrdt;

interface

uses 
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, DBCtrls, Grids, DBGrids, DB;

type
  Tfrtdbrdt = class(TFrame)
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    DataSource1: TDataSource;
    procedure FrameResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses udatamodule, urdt;

{$R *.dfm}

procedure Tfrtdbrdt.FrameResize(Sender: TObject);
begin
dbgrid1.Align := alclient;
end;

end.
