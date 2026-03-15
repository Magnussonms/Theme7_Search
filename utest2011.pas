unit utest2011;

interface

function MatTest2011(na, nab: Integer; phit, crit: Extended): Extended;
function GeneralTest2011(NTrials, Nsuccess: LongInt; ptrial: Extended): Extended;
function GeneralTest2017(NTrials, Nsuccess: LongInt; ptrial: Extended): Extended;
function POISSacc(NA, NAB: Integer; p: Extended): Extended;
function BinProbGE(NA, NAB: LongInt; p: Extended): Extended;
function MyBinomDis(NumTrials, NumHits: LongInt; ProbHit: Extended): Extended;

var
  N_BinProbGE, N_Poisac, N_Pnorma: Integer;

implementation

uses
  ubintest2011;

function MatTest2011(na, nab: Integer; phit, crit: Extended): Extended;
begin
  Result := ubintest2011.MatTest2011(na, nab, phit, crit);
end;

function GeneralTest2011(NTrials, Nsuccess: LongInt; ptrial: Extended): Extended;
begin
  Result := ubintest2011.GeneralTest2017(NTrials, Nsuccess, ptrial);
end;

function GeneralTest2017(NTrials, Nsuccess: LongInt; ptrial: Extended): Extended;
begin
  Result := ubintest2011.GeneralTest2017(NTrials, Nsuccess, ptrial);
end;

function POISSacc(NA, NAB: Integer; p: Extended): Extended;
begin
  Result := ubintest2011.POISSacc(NA, NAB, p);
end;

function BinProbGE(NA, NAB: LongInt; p: Extended): Extended;
begin
  Result := ubintest2011.BinProbGE(NA, NAB, p);
end;

function MyBinomDis(NumTrials, NumHits: LongInt; ProbHit: Extended): Extended;
begin
  Result := ubintest2011.MyBinomDis(NumTrials, NumHits, ProbHit);
end;

initialization
  N_BinProbGE := 0;
  N_Poisac := 0;
  N_Pnorma := 0;

end.
