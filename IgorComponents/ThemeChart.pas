unit ThemeChart;

interface

uses
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.ExtCtrls, VCLTee.TeeProcs,
  VCLTee.TeEngine, VCLTee.Chart,
  ThemeChartOptionsFrame;

type
  TThemeChart = class(TChart)
  private
    FQOptions: TThemeChartOptions;
    FQOAutoShow: Boolean;
    function GetQOShowing: Boolean;
  protected
    procedure SetParent(AParent: TWinControl); override;

    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;

    procedure ShowOptions;
    procedure HideOptions;

    property QuickOptions: TThemeChartOptions read FQOptions;
    property QOAutoShow: Boolean read FQOAutoShow write FQOAutoShow;
    property QOShowing: Boolean read GetQOShowing;
  end;

procedure Register;

implementation

uses
  ThemeUtils;

procedure Register;
begin
  RegisterComponents('ThemeControls', [TThemeChart]);
end;

{ TThemeChart }

constructor TThemeChart.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  FQOptions := TThemeChartOptions.Create(Self);
  FQOAutoShow := True;
end;

function TThemeChart.GetQOShowing: Boolean;
begin
  Result := FQOptions.OptionsVisible;
end;

procedure TThemeChart.HideOptions;
begin
  FQOptions.HideOptions;
end;

procedure TThemeChart.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;

  // If we're near bottom edge of the chart control then we'll show Options if it's configured as AutoShow
  if FQOAutoShow then
  begin
    if not QOShowing then
    begin
      if Y + FQOptions.Height > Height then
        ShowOptions;
    end
  end;
end;

procedure TThemeChart.SetParent(AParent: TWinControl);
begin
  inherited SetParent(AParent);

  if Assigned(Parent) then
    FQOptions.Parent := Self
  else
    FQOptions.Parent := nil;
end;

procedure TThemeChart.ShowOptions;
begin
  FQOptions.ShowOptions(FQOAutoShow);
end;

end.
