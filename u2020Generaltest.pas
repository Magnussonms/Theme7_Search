unit u2020Generaltest;

interface

function GeneralTestESBPCSDaniel2020(NTrials, Nsuccess: Integer; pTrial: Extended; UseDaniel: Boolean): Extended;

implementation

uses
  utest2011;

function GeneralTestESBPCSDaniel2020(NTrials, Nsuccess: Integer; pTrial: Extended; UseDaniel: Boolean): Extended;
begin
  // Compatibility wrapper: route to available 2017 test implementation.
  Result := GeneralTest2017(NTrials, Nsuccess, pTrial);
end;

end.
