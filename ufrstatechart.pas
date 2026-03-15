unit ufrstatechart;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart,
  Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  Tfrstatechart = class(TFrame)
    Panel1: TPanel;
    Splitter1: TSplitter;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    DataSource1: TDataSource;
    CheckBox1: TCheckBox;
    Panel2: TPanel;
    durationmemo: TMemo;
    durachart: TChart;
    Series1: TLineSeries;
    Series2: TPointSeries;
    TdbTable1: TFDTable;
    procedure FrameResize(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure CreateStateDurationTable(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure DuraChartResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses utypes, udirectorytools, udatamodule;

{$R *.dfm}

procedure Tfrstatechart.BitBtn1Click(Sender: TObject);
begin
with bitbtn1 do
 if Caption = 'Table' then
 begin
  DuraChart.hide;
  dbgrid1.Show;
  caption := 'Chart' ;
  hint    := 'Show Chart';
  CreateStateDurationTable(self)
 end
 else
 begin
  dbgrid1.Hide;
  DuraChart.Show;
  hint    := 'Show Table';
  caption := 'Table'
 end;
end;

procedure Tfrstatechart.DuraChartResize(Sender: TObject);
begin
 DuraChart.Color := clwhite;
end;

procedure Tfrstatechart.CheckBox1Click(Sender: TObject);
begin
if checkbox1.checked
 then panel2.show
 else panel2.Hide;
end;

function QuoteIdentSQLite(const Ident: string): string;
begin
  Result := '"' + StringReplace(Ident, '"', '""', [rfReplaceAll]) + '"';
end;

function ConnectionTableExists(const Conn: TFDCustomConnection; const TableName: string): Boolean;
var
  names: TStringList;
begin
  names := TStringList.Create;
  try
    Conn.GetTableNames('', '', TableName, names);
    Result := names.Count > 0;
  finally
    names.Free;
  end;
end;

procedure Tfrstatechart.CreateStateDurationTable(Sender: TObject);
var
  TableNameValue: string;
begin
  TableNameValue := 'StateDurations';

  with TdbTable1 do
  begin
    Close;

    if Connection = nil then
      Connection := dm.FDConnection1;

    TdbTable1.TableName := TableNameValue;

    if ConnectionTableExists(Connection, TableNameValue) then
      Connection.ExecSQL('DROP TABLE IF EXISTS ' + QuoteIdentSQLite(TableNameValue));

    FieldDefs.Clear;
    FieldDefs.Add('samplename', ftString, 64, True);
    FieldDefs.Add('statename', ftString, 64, True);
    FieldDefs.Add('tstart', ftInteger, 0, True);
    FieldDefs.Add('tstop', ftInteger, 0, True);
    FieldDefs.Add('duration', ftInteger, 0, True);

    IndexDefs.Clear;
    IndexDefs.Add('idx_state_durations', 'samplename;statename', []);

    CreateTable;
    Open;
  end;
end;


procedure Tfrstatechart.FrameResize(Sender: TObject);
begin
 dbgrid1.Hide;
 dbgrid1.align := alclient;
 panel2.Align := alright;
 panel2.Show;
 panel1.Align := alclient;
 DuraChart.align  := alclient;
 DuraChart.Show;
end;

end.
