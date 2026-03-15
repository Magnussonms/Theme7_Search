unit uprocessing;

interface

 uses udatamodule;

function Record2ProcessingTable : boolean;

implementation
uses uvariables, urawdata;

function Record2ProcessingTable : boolean;
begin
result := false;
try

 with dm.Processingtable do
 if active then
 begin

   appendrecord( [ currentdataname, nnodes, nfastTests, nfreeTests, N_BinProbGE, N_Poisac, N_Pnorma,
                   zntests, xnsign, nsucces, ntreatnewci, nafterci, nGetSNDpair, nPairExists,
                   ndistandtest, nrightpairs, ntreatall, nGetSetSerIDpair, nsignrepeats, nstored,
                   nruntestfalse, nexcluded, nlumped ] );
 end;

except
 exit
end;
result := true;
end;

end.
