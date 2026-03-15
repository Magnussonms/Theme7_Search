unit ThemeGrid;

interface

uses
  SysUtils, Classes, Types, Controls, Graphics, Grids,
  ThemeUtils;

type
  TThemeGrid = class(TStringGrid)
  private
    FFileName: string;
    FAutoSave: Boolean;

    function GetItemColor(ACol, ARow: Integer): TColor;
    procedure SetItemColor(ACol, ARow: Integer; const Value: TColor);
    function GetItemFont(ACol, ARow: Integer): TFont;
    procedure SetItemFont(ACol, ARow: Integer; const Value: TFont);

    class procedure IndexDefaultvvt;
  protected
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;

    procedure LoadContentFromFile(const AFileName: string; const AAutoSaveChanges: Boolean);
    procedure SaveContentToFile(const AFileName: string);

    procedure GetCellAndFont(const ACol, ARow: Integer; out AValue: string; out AFont: TFont);
    procedure SetCellAndFont(const ACol, ARow: Integer; const AValue: string; const AFont: TFont);

    function PickItemColor(const ACol, ARow: Integer): Boolean;
    function PickItemFont(const ACol, ARow: Integer): Boolean;

    class procedure LoadDefaultVVT(const AFileName: string);
    class function VVTLookup(const ACol, ARow: Integer): TvvtData; overload;
    class function VVTLookup(const AValue: string): TvvtGridData; overload;
    class function CSVTovvtGridData(const AValue: string): TvvtGridList;

    property ItemColor[ACol, ARow: Integer]: TColor read GetItemColor write SetItemColor;
    property ItemFont[ACol, ARow: Integer]: TFont read GetItemFont write SetItemFont;
  published

  end;

procedure Register;

implementation

uses
  Dialogs, Generics.Collections;

{$IF CompilerVersion >= 22.0}
  {$DEFINE DELPHIXE_UP}
{$ENDIF}

const
  GRD_FILE_EXT = '.vvt';
  GRD_FONT_EXT = '.vvf';

var
  DEFvvtFont: TFont; // Default font, equals to controls font
  vvtList: TvvtDataGrid;
  vvtListLookup: TDictionary<string, TvvtGridData>;

procedure Register;
begin
  RegisterComponents('ThemeControls', [TThemeGrid]);
end;

{ TThemeGrid }

constructor TThemeGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  FixedCols := 0;
  FixedRows := 1;
  FixedColor := clWhite;

  Options := Options + [goColSizing];
end;

class function TThemeGrid.CSVTovvtGridData(const AValue: string): TvvtGridList;
var
  Fields: TStringArray;
  i: Integer;
begin
  if Length(vvtList) = 0 then
    Exit;

  Fields := GetTokensTrim(AValue, [',']);

  SetLength(Result, Length(Fields));

  for i := 0 to High(Fields) do
    Result[i] := VVTLookup(Fields[i]);
end;

procedure TThemeGrid.DrawCell(ACol, ARow: Integer; ARect: TRect; AState: TGridDrawState);
begin
  Canvas.Font := GetItemFont(ACol, ARow);

  inherited;
end;

procedure TThemeGrid.GetCellAndFont(const ACol, ARow: Integer; out AValue: string; out AFont: TFont);
begin
  AValue := Cells[ACol, ARow];
  AFont := GetItemFont(ACol, ARow);
end;

function TThemeGrid.GetItemColor(ACol, ARow: Integer): TColor;
begin
  Result := GetItemFont(ACol, ARow).Color;
end;

function TThemeGrid.GetItemFont(ACol, ARow: Integer): TFont;
begin
  Result := TFont(Objects[ACol, ARow]);

  if not Assigned(Result) then
  begin
    Result := TFont.Create;
    Result.Assign(Self.Font); // For Item default font use themeGrid font
  end;
end;

class procedure TThemeGrid.IndexDefaultvvt;
var
  ColsIdx, RowsIdx: Integer;
  TempLookup: TvvtGridData;
begin
  vvtListLookup.Free;
  vvtListLookup := TDictionary<string, TvvtGridData>.Create(100);

  for ColsIdx := 0 to High(vvtList) do
  begin
    for RowsIdx := 0 to High(vvtList[ColsIdx]) do
    begin
      TempLookup.Col := ColsIdx;
      TempLookup.Row := RowsIdx;
      TempLookup.Value := vvtList[ColsIdx, RowsIdx].Value;
      TempLookup.Font := vvtList[ColsIdx, RowsIdx].Font;
      if Assigned(TempLookup.Font) then
        TempLookup.Color := TempLookup.Font.Color;

      vvtListLookup.AddOrSetValue(TempLookup.Value, TempLookup);
    end;
  end;
end;

procedure TThemeGrid.LoadContentFromFile(const AFileName: string; const AAutoSaveChanges: Boolean);
var
  ColsIdx, RowsIdx: Integer;
  vvtRec: TvvtData;
begin
  FFileName := AFileName;
  FAutoSave := AAutoSaveChanges;

  ColCount := 1;
  RowCount := 1;
  Cells[0, 0] := '';

  // vvt format that ThemeGrid uses stores both columns and rows in same file
  // for more details on the structure see LoadDefaultVVT

  // Since there could be only one vvt active in the application we'll
  // load it to default vvtList and then load it from there
  DEFvvtFont := Self.Font;
  LoadDefaultVVT(AFileName);

  for ColsIdx := 0 to High(vvtList) do
  begin
    for RowsIdx := 0 to High(vvtList[ColsIdx]) do
    begin
      vvtRec := vvtList[ColsIdx, RowsIdx];

      if ColsIdx = ColCount then
        ColCount := ColsIdx + 1;

      if RowsIdx = RowCount then
        RowCount := RowsIdx + 1;

      SetCellAndFont(ColsIdx, RowsIdx, vvtRec.Value, vvtRec.Font);
    end;
  end;

  if RowCount > 1 then
    FixedRows := 1;
end;

class procedure TThemeGrid.LoadDefaultVVT(const AFileName: string);
var
  s: TStrings;
  i, ColsIdx, RowsIdx: Integer;
  Temp: string;
  ItemFont: TFont;

  procedure ParseItem(const AValue: string);
  var
    Fields: TStringArray;
  begin
    // AValue is formatted as Col;Row;FontDetails (name, color, size, style)
    Fields := GetTokensTrim(AValue, [#9, ';'], 3);
    ColsIdx := StrToIntDef(Fields[0], MaxInt);
    RowsIdx := StrToIntDef(Fields[1], MaxInt);

    ItemFont := TFont.Create;
    try
      ItemFont.Assign(DEFvvtFont);
      ItemFont.FromString(Fields[2]);
    except
    end;
  end;

begin
  vvtList := nil;

  if not FileExists(AFileName) then
    Exit;

  ColsIdx := -1;
  RowsIdx := 0;

  // vvt format that ThemeGrid uses stores both columns and rows in same file
  // Columns are without indendation and rows belonging to that column are indented, for example:
  // A
  //  X
  //  Y
  // B
  //  C
  //  D
  // We have two columns A and B, columnA has two rows X and Y and ColumnB rows C and D.
  s := TStringList.Create;
  try
    s.LoadFromFile(AFileName);

    for i := 0 to s.Count - 1 do
    begin
      Temp := s[i];
      if Temp = '' then
        Continue;

      // Check if first char is " " or <tab>, if so that's a row Item
     {$IFDEF DELPHIXE_UP} if not CharInSet(Temp[1], [' ', #9]) then {$ELSE} if not (Temp[1] in [' ', #9]) then {$ENDIF}
     begin
        Inc(ColsIdx);
        if ColsIdx = Length(vvtList) then
          SetLength(vvtList, ColsIdx + 1);

        RowsIdx := 0;
        Temp := UpperCase(Trim(Temp))
      end
      else begin  // row item
        Inc(RowsIdx);
        Temp := LowerCase(Trim(Temp));
      end;

      if RowsIdx = Length(vvtList[ColsIdx]) then
        SetLength(vvtList[ColsIdx], RowsIdx + 1);

      vvtList[ColsIdx, RowsIdx].Value := Temp;
    end;

    // Now load fonts
    // Font details of items are stored in file with same name but extension .vvf, it only contains entry for
    // changed items, and is formated as ColIdx;RowIdx;FontDetails, for example:
    // 0;0;Tahoma, clRed, 10, 0;  first column and first row (column title) is, Tahoma, red
    // 2;1;Tahoma,clBlue, 10, 0;  third column and second row (first cell in a row) is blue
    Temp := ChangeFileExt(AFileName, GRD_FONT_EXT);
    if FileExists(Temp) then
      s.LoadFromFile(Temp);

    for i := 0 to s.Count - 1 do
    begin
      Temp := s[i];
      ParseItem(Temp);
      if (ColsIdx < Length(vvtList)) and (RowsIdx < Length(vvtList[ColsIdx])) then
      begin
        vvtList[ColsIdx, RowsIdx].Font := ItemFont;
        vvtList[ColsIdx, RowsIdx].Color := ItemFont.Color;
      end;
    end;
  finally
    s.Free;
  end;

  IndexDefaultvvt;
end;

procedure TThemeGrid.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Col, Row: Integer;
begin
  inherited MouseDown(Button, Shift, X, Y);

  // Right click chooses cell item color
  if Button = mbRight then
  begin
    MouseToCell(X, Y, Col, Row);
    if (Col >= 0) and (Row >= 0) then
    begin
      // Move focus to new cell, unless it was clicked to header (first, fixed row)
      if (Col >= FixedCols) and (Row >= FixedRows) then
        FocusCell(Col, Row, True);

      if ssCtrl in Shift then
        PickItemFont(Col, Row)
      else
        PickItemColor(Col, Row);
    end;
  end;
end;

function TThemeGrid.PickItemColor(const ACol, ARow: Integer): Boolean;
var
  dlg: TColorDialog;
  i: Integer;
begin
  dlg := TColorDialog.Create(nil);
  try
    dlg.Color := GetItemColor(ACol, ARow);
    Result := dlg.Execute;
    if Result then
    begin
      if ARow = 0 then  // Selecting column color sets same color to all of it's rows
      begin
        for i := 0 to RowCount - 1 do
          SetItemColor(ACol, i, dlg.Color);
      end
      else
        SetItemColor(ACol, ARow, dlg.Color);

      Self.Invalidate;

      if FAutoSave then
        SaveContentToFile(FFileName);
    end;
  finally
    dlg.Free;
  end;
end;

function TThemeGrid.PickItemFont(const ACol, ARow: Integer): Boolean;
var
  dlg: TFontDialog;
  i: Integer;
  Temp: TFont;
begin
  dlg := TFontDialog.Create(nil);
  try
    dlg.Font := GetItemFont(ACol, ARow);
    Result := dlg.Execute;
    if Result then
    begin
      // Create our local copy of selected font since dlg.Font will be released with dlg.Free
      Temp := TFont.Create;
      Temp.Assign(dlg.Font);

      if ARow = 0 then  // Selecting column color sets same color to all of it's rows
      begin
        for i := 0 to RowCount - 1 do
          SetItemFont(ACol, i, Temp);
      end
      else
        SetItemFont(ACol, ARow, Temp);

      Self.Invalidate;

      if FAutoSave then
        SaveContentToFile(FFileName);
    end;
  finally
    dlg.Free;
  end;
end;

procedure TThemeGrid.SaveContentToFile(const AFileName: string);
var
  GridItems, Colors: TStrings;
  i, j: Integer;
  Temp: string;
  ItemFont: TFont;

  function SaveItemFont: Boolean;
  begin
    // Check if font exists and is different to control font
    Result := Assigned(ItemFont) and (ItemFont.AsString <> Font.AsString);
  end;

begin
  GridItems := TStringList.Create;
  Colors := TStringList.Create;
  try
    for i := 0 to ColCount - 1 do
    begin
      for j := 0 to RowCount - 1 do
      begin
        GetCellAndFont(i, j, Temp, ItemFont);
        if j > 0 then         // column rows are stored indented with tab
          Temp := ' ' + Temp;

        GridItems.Add(Temp);
        // vvf file has following format Col Row FontInfo (Name, color, size, style)
        if (Trim(Temp) <> '') and SaveItemFont then
        begin
          Temp := Format('%d; %d; %s', [i, j, ItemFont.AsString]);
          Colors.Add(Temp);
        end;
      end;

      // We'll trim empty cells at end
      for j := GridItems.Count - 1 downto 1 do
        if GridItems[j] = ' ' then
          GridItems.Delete(j);
    end;

    GridItems.SaveToFile(AFileName);
    Colors.SaveToFile(ChangeFileExt(AFileName, GRD_FONT_EXT));
  finally
    GridItems.Free;
    Colors.Free;
  end;
end;

procedure TThemeGrid.SetCellAndFont(const ACol, ARow: Integer; const AValue: string; const AFont: TFont);
begin
  Cells[ACol, ARow] := AValue;
  Objects[ACol, ARow] := AFont;
end;

procedure TThemeGrid.SetItemColor(ACol, ARow: Integer; const Value: TColor);
var
  Temp: TFont;
begin
  Temp := GetItemFont(ACol, ARow);
  Temp.Color := Value;
  SetItemFont(ACol, ARow, Temp);
end;

procedure TThemeGrid.SetItemFont(ACol, ARow: Integer; const Value: TFont);
begin
  if Value.AsString <> Self.Font.AsString then // Save font if it's changed (differs from control's font)
    Objects[ACol, ARow] := Value;
end;

class function TThemeGrid.VVTLookup(const ACol, ARow: Integer): TvvtData;
begin
  if IsBetween(ACol, 0, High(vvtList)) and IsBetween(ARow, 0, High(vvtList[ACol])) then
    Result := vvtList[ACol, ARow]
  else
    FillChar(Result, SizeOf(Result), 0);
end;

class function TThemeGrid.VVTLookup(const AValue: string): TvvtGridData;
begin
  if Assigned(vvtListLookup) and not vvtListLookup.TryGetValue(AValue, Result) then
    FillChar(Result, SizeOf(Result), 0);
end;

end.


