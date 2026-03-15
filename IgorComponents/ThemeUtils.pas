unit ThemeUtils;

interface

uses
  SysUtils, Graphics;

type
  TvvtData = record
    Value: string;
    Font: TFont;
    Color: TColor;  // Duplicated from Font.Color, but stored for easy of access
  end;

  TvvtDataList = array of TvvtData;
  TvvtDataGrid = array of array of TvvtData;

  TvvtGridData = record
    Col: Integer;
    Row: Integer;
    Value: string;
    Color: TColor;
    Font: TFont;
  end;

  TvvtGridList = array of TvvtGridData;

  TStringArray = array of string;

  TFontHelper = class helper for TFont
  public
    function AsString: string;
    function FromString(const AValue: string): Boolean;
  end;

function GetTokens(const AStr: string; ADelimiters: TSysCharSet = [#9]; const AFieldCount: Integer = 0): TStringArray;
function GetTokensTrim(const AStr: string; ADelimiters: TSysCharSet = [#9]; const AFieldCount: Integer = 0): TStringArray;

function IsBetween(const AValue, AMin, AMax: Int64): Boolean;

implementation

{$IF CompilerVersion >= 22.0}
  {$DEFINE DELPHIXE_UP}
{$ENDIF}

function GetTokens(const AStr: string; ADelimiters: TSysCharSet = [#9]; const AFieldCount: Integer = 0): TStringArray;
var
  P, Start: PChar;
  Index: Integer;
begin
  if AFieldCount > 0 then
    SetLength(Result, AFieldCount)
  else
    Result := nil;

  if AStr = '' then
    Exit;

  Include(ADelimiters, #0);

  Index := 0;

  P := PChar(AStr);
  Start := P;
  repeat
    {$IFDEF DELPHIXE_UP} if CharInSet(P^, ADelimiters) then {$ELSE} if P^ in ADelimiters then {$ENDIF}
    begin
      if Index = Length(Result) then
        SetLength(Result, Index + 1);

      SetString(Result[Index], Start, P - Start);

      Inc(Index);
      Start := P + 1;

      if P^ = #0 then
        Break;
    end;

    Inc(P);
  until False;
end;

function GetTokensTrim(const AStr: string; ADelimiters: TSysCharSet = [#9]; const AFieldCount: Integer = 0): TStringArray;
var
  i: Integer;
begin
  // Wrapper oko GetTokens funkcije, samo dodatno trimujemo sva dobijena polja
  Result := GetTokens(AStr, ADelimiters, AFieldCount);

  for i := 0 to High(Result) do
    Result[i] := Trim(Result[i]);
end;

{ TFontHelper }

function TFontHelper.FromString(const AValue: string): Boolean;
var
  Fields: TStringArray;
begin
  // Example of format Tahoma, clRed, 10, 0 - Tahoma, red, size 10 and no styles
  Fields := GetTokensTrim(AValue, [','], 4);
  Name := Fields[0];
  if Fields[1] <> '' then
    Color := StringToColor(Fields[1]);

  Size := StrToIntDef(Fields[2], Size);
  Style := TFontStyles(Byte(StrToIntDef(Fields[3], Byte(Style))));
end;

function TFontHelper.AsString: string;
begin
  // Font is stored with Name, color, size and style
  Result := Format('%s, %s, %d, %d', [Name, ColorToString(Color), Size, Byte(Style)]);
end;

function IsBetween(const AValue, AMin, AMax: Int64): Boolean;
begin
  Result := (AValue >= AMin) and (AValue <= AMax);
end;

end.


