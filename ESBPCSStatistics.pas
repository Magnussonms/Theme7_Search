unit ESBPCSStatistics;

interface

uses
  System.Math,
  System.SysUtils,
  ESBPCSGlobals;

function NormalDistGreater(const Mean, StdDev, Value: Extended): Extended;
function NormalDistLess(const Mean, StdDev, Value: Extended): Extended;
function BinomialLess(const P: Extended; const N, K: Integer): Extended;
function BinomialGreater(const P: Extended; const N, K: Integer): Extended;
function GetMedian(const Values: TESBLIntVector): Extended;
function GetMode(const Values: TESBFloatVector; var ModeValue: Extended): Boolean;

implementation

procedure SortIntArray(var Arr: array of Integer);
var
  i, j, key: Integer;
begin
  for i := Low(Arr) + 1 to High(Arr) do
  begin
    key := Arr[i];
    j := i - 1;
    while (j >= Low(Arr)) and (Arr[j] > key) do
    begin
      Arr[j + 1] := Arr[j];
      Dec(j);
    end;
    Arr[j + 1] := key;
  end;
end;

function NormalCDF(const Z: Extended): Extended;
const
  B1 = 0.319381530;
  B2 = -0.356563782;
  B3 = 1.781477937;
  B4 = -1.821255978;
  B5 = 1.330274429;
  Pn = 0.2316419;
  C2 = 0.3989422804014327;
var
  t, poly, density, x: Extended;
begin
  x := Z;
  if x < 0 then
  begin
    Result := 1.0 - NormalCDF(-x);
    Exit;
  end;

  t := 1.0 / (1.0 + Pn * x);
  poly := ((((B5 * t + B4) * t + B3) * t + B2) * t + B1) * t;
  density := C2 * Exp(-0.5 * x * x);
  Result := 1.0 - density * poly;
end;

function NormalDistGreater(const Mean, StdDev, Value: Extended): Extended;
var
  z: Extended;
begin
  if StdDev <= 0 then
  begin
    if Value > Mean then
      Result := 0
    else
      Result := 1;
    Exit;
  end;

  z := (Value - Mean) / StdDev;
  Result := 1.0 - NormalCDF(z);

  if Result < 0 then Result := 0;
  if Result > 1 then Result := 1;
end;

function NormalDistLess(const Mean, StdDev, Value: Extended): Extended;
var
  z: Extended;
begin
  if StdDev <= 0 then
  begin
    if Value < Mean then
      Result := 0
    else
      Result := 1;
    Exit;
  end;

  z := (Value - Mean) / StdDev;
  Result := NormalCDF(z);

  if Result < 0 then Result := 0;
  if Result > 1 then Result := 1;
end;

function BinomialLess(const P: Extended; const N, K: Integer): Extended;
var
  i, upperK: Integer;
  q, term, sum: Extended;
begin
  if N < 0 then
    Exit(0);

  if K < 0 then
    Exit(0);

  if K >= N then
    Exit(1);

  if P <= 0 then
    Exit(1);

  if P >= 1 then
  begin
    if K >= N then
      Exit(1)
    else
      Exit(0);
  end;

  q := 1.0 - P;
  term := Power(q, N); // P(X=0)
  sum := term;
  upperK := K;

  for i := 0 to upperK - 1 do
  begin
    term := term * (N - i) / (i + 1) * (P / q);
    sum := sum + term;
  end;

  if sum < 0 then sum := 0;
  if sum > 1 then sum := 1;
  Result := sum;
end;

function BinomialGreater(const P: Extended; const N, K: Integer): Extended;
begin
  Result := 1.0 - BinomialLess(P, N, K);
  if Result < 0 then Result := 0;
  if Result > 1 then Result := 1;
end;

function GetMedian(const Values: TESBLIntVector): Extended;
var
  work: array of Integer;
  n, mid: Integer;
begin
  n := Length(Values);
  if n = 0 then
    Exit(0);

  SetLength(work, n);
  Move(Values[0], work[0], n * SizeOf(Integer));
  SortIntArray(work);

  mid := n div 2;
  if Odd(n) then
    Result := work[mid]
  else
    Result := (work[mid - 1] + work[mid]) / 2.0;
end;

function GetMode(const Values: TESBFloatVector; var ModeValue: Extended): Boolean;
var
  i, j, bestCount, currentCount: Integer;
begin
  Result := False;
  ModeValue := 0;
  if Length(Values) = 0 then
    Exit;

  bestCount := 0;
  for i := 0 to High(Values) do
  begin
    currentCount := 0;
    for j := 0 to High(Values) do
      if SameValue(Values[j], Values[i], 1E-12) then
        Inc(currentCount);

    if currentCount > bestCount then
    begin
      bestCount := currentCount;
      ModeValue := Values[i];
      Result := True;
    end;
  end;
end;

end.
