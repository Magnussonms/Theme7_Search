unit ufrstartstop;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, FireDAC.Comp.Client,
  utypes, types;

type
  Tfrstartstop = class(TFrame)
    TdbTable1: TFDTable;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses urawdata, udynlists, uvariables;

{$R *.dfm}



end.
