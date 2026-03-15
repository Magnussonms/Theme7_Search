unit u_n_k_generator;

interface

uses
  utypes;

var
  n: Integer;
  critcomblen: Integer;
  piarr: tpiarr;
  pGEcritlen: Extended;

function CalcMultivariateBinom(CritLen: Integer): Boolean;

implementation

uses
  System.Math;

function CalcMultivariateBinom(CritLen: Integer): Boolean;
var
  i: Integer;
  s: Extended;
begin
  // Compatibility fallback for legacy TurboDB-era combinatorics helper.
  // Produces a bounded probability proxy from the active interval probabilities.
  Result := False;
  pGEcritlen := 1.0;

  if CritLen < 0 then
    Exit;

  s := 0;
  for i := Low(piarr) to High(piarr) do
    s := s + piarr[i];

  if s < 0 then s := 0;
  if s > 1 then s := 1;

  // Conservative fallback: scale by requested critical length.
  if CritLen > 0 then
    pGEcritlen := Power(s, CritLen)
  else
    pGEcritlen := 1.0;

  if pGEcritlen < 0 then pGEcritlen := 0;
  if pGEcritlen > 1 then pGEcritlen := 1;

  Result := True;
end;

initialization
  n := 0;
  critcomblen := 0;
  pGEcritlen := 1.0;

end.
