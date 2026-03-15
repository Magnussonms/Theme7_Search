unit ThemeListBox;

interface

uses
  SysUtils, Types, Classes, Controls, StdCtrls, Graphics,
  ThemeUtils;

type
  TThemeColorListBox = class(TCustomListBox)
  private
    function GetItemColor(AIndex: Integer): TColor;
    procedure SetItemColor(AIndex: Integer; const AValue: TColor);
  protected
    procedure DrawItem(Index: Integer; Rect: TRect; State: TOwnerDrawState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure KeyPress(var Key: Char); override;
  public
    constructor Create(AOwner: TComponent); override;

    procedure AddItemColor(const AValue: string; const AColor: TColor);

    function PickItemColor(const AItemIndex: Integer): Boolean;

    class function CSVTovvtData(const AValue: string): TvvtDataList;

    property ItemColor[Index: Integer]: TColor read GetItemColor write SetItemColor;
  published
    property Align;
    property AutoComplete;
    property Anchors;
    property BevelEdges;
    property BevelInner;
    property BevelKind;
    property BevelOuter;
    property BiDiMode;
    property Color;
    property Constraints;
    property Ctl3D;
    property DoubleBuffered;
    property Enabled;
    property Font;
    property Items;
    property ItemHeight;
    property ParentBiDiMode;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

procedure Register;

implementation

uses
  Dialogs,
  ThemeGrid;

procedure Register;
begin
  RegisterComponents('ThemeControls', [TThemeColorListBox]);
end;

{ TThemeColorListBox }

procedure TThemeColorListBox.AddItemColor(const AValue: string; const AColor: TColor);
var
  Idx: Integer;
begin
  Idx := Items.Add(AValue);
  ItemColor[Idx] := AColor;
end;

constructor TThemeColorListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  inherited Style := lbOwnerDrawFixed;

  Font.Style := [fsBold];
end;

class function TThemeColorListBox.CSVTovvtData(const AValue: string): TvvtDataList;
var
  i: Integer;
  Temp: TvvtGridList;
begin
  Temp := TThemeGrid.CSVTovvtGridData(AValue);

  SetLength(Result, Length(Temp));

  for i := 0 to High(Temp) do
  begin
    Result[i].Value := Temp[i].Value;
    Result[i].Color := Temp[i].Color;
  end;
end;

procedure TThemeColorListBox.DrawItem(Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  ItemTxt: string;
begin
  Canvas.FillRect(Rect);
  Canvas.Font.Color := ItemColor[Index];
  ItemTxt := Items[Index];
  Canvas.TextRect(Rect, Rect.Left, Rect.Top + (Rect.Bottom - Rect.Top - Canvas.TextHeight(ItemTxt)) div 2, ItemTxt);
end;

function TThemeColorListBox.GetItemColor(AIndex: Integer): TColor;
begin
  Result := TColor(Items.Objects[AIndex]);
end;

procedure TThemeColorListBox.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);

  if (Key = #13) and (ItemIndex >= 0) then
  begin
    PickItemColor(ItemIndex);
    Key := #0;
  end;
end;

procedure TThemeColorListBox.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Temp: Integer;
begin
  inherited MouseDown(Button, Shift, X, Y);

  // Select clicked item
  Temp := ItemAtPos(Point(X, Y), True);
  if Temp <> -1 then
    ItemIndex := Temp;

  // And select color for it
  if (Button = mbRight) and (ItemIndex >= 0) then
    PickItemColor(ItemIndex);
end;

function TThemeColorListBox.PickItemColor(const AItemIndex: Integer): Boolean;
var
  dlg: TColorDialog;
begin
  dlg := TColorDialog.Create(nil);
  try
    dlg.Color := GetItemColor(AItemIndex);
    Result := dlg.Execute;
    if Result then
    begin
      SetItemColor(AItemIndex, dlg.Color);
      Self.Invalidate;
    end;
  finally
    dlg.Free;
  end;
end;

procedure TThemeColorListBox.SetItemColor(AIndex: Integer; const AValue: TColor);
begin
  Items.Objects[AIndex] := TObject(AValue);
end;

end.
