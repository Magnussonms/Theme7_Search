unit ThemeChartOptionsFrame;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCLTee.TeEngine, VCLTee.Chart, VCLTee.Series;

type
  TThemeChartOptions = class(TFrame)
    chkbxLegend: TCheckBox;
    lblSize: TLabel;
    trckbrSize: TTrackBar;
    lblLabelSize: TLabel;
    trckbrLabelSize: TTrackBar;
    splDivider: TSplitter;
    procedure chkbxLegendClick(Sender: TObject);
    procedure trckbrSizeChange(Sender: TObject);
    procedure trckbrLabelSizeChange(Sender: TObject);
  private
    FChart: TChart;
    FOptionsVisible: Boolean;
    FAutoHide: Boolean;

    procedure DoMouseLeave(SendeR: TObject);
  protected

  public
    constructor Create(AOwner: TComponent); override;

    procedure ShowOptions(const AAutoHide: Boolean);
    procedure HideOptions;

    property OptionsVisible: Boolean read FOptionsVisible;
  end;

implementation

{$R *.dfm}

{ TThemeChartOptions }

procedure TThemeChartOptions.chkbxLegendClick(Sender: TObject);
begin
  FChart.Legend.Visible := chkbxLegend.Checked;
end;

constructor TThemeChartOptions.Create(AOwner: TComponent);
begin
  if not (AOwner is TChart) then
    raise Exception.Create('Invalid owner');

  FChart := TChart(AOwner);

  inherited Create(AOwner);

  Visible := False;
  Align := alBottom;
  //Color := FChart.Color;
  OnMouseLeave := DoMouseLeave;
end;

procedure TThemeChartOptions.HideOptions;
begin
  AnimateWindow(Handle, 300, AW_VER_POSITIVE or AW_SLIDE or AW_HIDE);
  FOptionsVisible := False;
  FChart.Repaint;
  FAutoHide := False;
end;

procedure TThemeChartOptions.DoMouseLeave(Sender: TObject);
var
  Pt: TPoint;
begin
  // If these options are autoShown when mouse goes to bottom part of Chart, once it leaves control we'll hide it
  if FAutoHide then
  begin
    Pt := ScreenToClient(Mouse.CursorPos);
    if not ClientRect.Contains(Pt) then
      HideOptions;
  end;
end;

procedure TThemeChartOptions.ShowOptions(const AAutoHide: Boolean);
begin
  // Ensure that our quick controls are showing current values from Chart
  chkbxLegend.Checked := FChart.Legend.Visible;

  if (FChart.SeriesList.Count > 0) and (FChart.Series[0] is TPointSeries) then
    trckbrSize.Position := TPointSeries(FChart.Series[0]).Pointer.Size;

  trckbrLabelSize.Position := FChart.LeftAxis.LabelsFont.Size;

  Show;
  AnimateWindow(Handle, 300, AW_CENTER);
  FOptionsVisible := True;

  FAutoHide := AAutoHide;
end;

procedure TThemeChartOptions.trckbrLabelSizeChange(Sender: TObject);
begin
  FChart.LeftAxis.LabelsFont.Size := trckbrLabelSize.Position;
  FChart.LeftAxis.Items.Format.Font.Size := trckbrLabelSize.Position;
end;

procedure TThemeChartOptions.trckbrSizeChange(Sender: TObject);
var
  i: Integer;
begin
  // Set chart point size in all series
  for i := 0 to FChart.SeriesList.Count - 1 do
    if FChart.Series[i] is TPointSeries then
      TPointSeries(FChart.Series[i]).Pointer.Size := trckbrSize.Position;
end;

end.
