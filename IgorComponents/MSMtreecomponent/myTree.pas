unit myTree;

interface

uses
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Comctrls, Vcl.Graphics,
  Vcl.ExtCtrls, VclTee.TeEngine, VclTee.Chart, VclTee.Series,
  System.Types, utypes, themeutils, ThemeGrid, urawdata;

type
  myTTree1 = class(TTreeView)
  private
    FPatternRoot: branch;
    FPatternLabels: TStringList;
    FLevelPoints: Tintegerdynarray;
    FMaxTerminalLabelWidth: integer;
    FTargetChart: TChart;
    FTerminalPoints: Tpointdynarray;
    FThemeGrid: TThemeGrid;
    function BranchLabel(p: branch): string;
    procedure AddBranchNode(ParentNode: TTreeNode; p: branch);
  public
    temp: TvvtGridList;
    listind, patlevel, nnonterm, currlev: integer;

    // Legacy tree component API maintained for now; prefer refactoring callers to modern VCL controls.
    property PatternRoot: branch read FPatternRoot write FPatternRoot;
    property PatternLabels: TStringList read FPatternLabels;
    property LevelPoints: Tintegerdynarray read FLevelPoints write FLevelPoints;
    property MaxTerminalLabelWidth: integer read FMaxTerminalLabelWidth write FMaxTerminalLabelWidth;
    property TargetChart: TChart read FTargetChart write FTargetChart;
    property TerminalPoints: Tpointdynarray read FTerminalPoints write FTerminalPoints;
    property ThemeGrid: TThemeGrid read FThemeGrid write FThemeGrid;

    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure Execute;
    function GetDisamb: branch;
    function Copy2Disamb(pq: branch): branch;
    function GetPatLabels(p: branch): boolean;
    function BuildTreeView: boolean;
    function NodeIndexAtPoint(pt: TPoint): integer;
    function RenderColoredLabel(xx, yy: integer; temp: TvvtGridList; alts: boolean; var k: integer): boolean;
    procedure ApplyConnectionColors(var p: branch; leftcolo, rightcolo: TColor);
    function RenderTerminalLabels: boolean;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Samples', [myTTree1]);
end;

constructor myTTree1.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ReadOnly := True;
  HideSelection := False;
  FPatternLabels := TStringList.Create;
end;

destructor myTTree1.Destroy;
begin
  FPatternLabels.Free;
  inherited Destroy;
end;

procedure myTTree1.Execute;
begin
  // Simplified replacement: no custom rendering step.
end;

function myTTree1.GetDisamb: branch;
begin
  Result := FPatternRoot;
end;

function myTTree1.Copy2Disamb(pq: branch): branch;
begin
  FPatternRoot := pq;
  Result := FPatternRoot;
end;

function myTTree1.GetPatLabels(p: branch): boolean;
begin
  Result := False;
  if p = nil then
    Exit;

  if p^.Left <> nil then
    GetPatLabels(p^.Left);
  if p^.level = 0 then
    FPatternLabels.Add(BranchLabel(p));
  if p^.Right <> nil then
    GetPatLabels(p^.Right);
  Result := True;
end;

function myTTree1.BranchLabel(p: branch): string;
begin
  Result := '';
  if p = nil then
    Exit;
  Result := IntToStr(p^.ID);
end;

procedure myTTree1.AddBranchNode(ParentNode: TTreeNode; p: branch);
var
  node: TTreeNode;
begin
  if p = nil then
    Exit;
  node := Items.AddChild(ParentNode, BranchLabel(p));
  node.Data := p;
  if p^.Left <> nil then
    AddBranchNode(node, p^.Left);
  if p^.Right <> nil then
    AddBranchNode(node, p^.Right);
end;

function myTTree1.BuildTreeView: boolean;
begin
  Result := False;
  Items.BeginUpdate;
  try
    Items.Clear;
    if FPatternRoot = nil then
      Exit;
    AddBranchNode(nil, FPatternRoot);
    FullExpand;
    Result := True;
  finally
    Items.EndUpdate;
  end;
end;

function myTTree1.NodeIndexAtPoint(pt: TPoint): integer;
begin
  Result := -1;
end;

function myTTree1.RenderColoredLabel(xx, yy: integer; temp: TvvtGridList; alts: boolean; var k: integer): boolean;
begin
  Result := False;
end;

procedure myTTree1.ApplyConnectionColors(var p: branch; leftcolo, rightcolo: TColor);
begin
  // Simplified replacement: no connection coloring.
end;

function myTTree1.RenderTerminalLabels: boolean;
begin
  Result := True;
end;

end.
