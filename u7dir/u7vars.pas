unit u7vars;

interface
uses types, utypes, u7types, classes;

var

 ixsmax, totunsign : integer;

  {nprim, nseries,} maxserlength, nmast, nextras, lastnmast, currlevel, rowlen : integer;

  mastlevelarr : tintegerdynarray;

   serfreqdir : tmpp;

   firstlast_ets_dir, besers_dir : btt2;

  //masterrecs  : Tmasterrecs;
  mastarr {, mastextras} : Tcirecs; //tmpp;

  mastex {, masttemp} : Tmasterrecs;

  mastfreqdir : tmpp;

  //wtable, wx : Tbranchpairtable; //Tpairstable; //array of array of tintpair;

  PrimserMaxlen  : integer;

  maxlevel : integer;

  normmast, paramast : integer;
  totndisters, totndists, totnsign, totncirecs, totnlist2freq, totxcount,
  totyreplace, totmpreplace, totmixedreplace : integer;

  dur,
  normtot, paratot, normtotfx,
  paratotfx, normsign, parasign, normtotds, paratotds,
  normnodes, normpatnodes, parapatnodes, paranodes : integer;

  durarr : tintegerdynarray;

  //mat : array of array of shortint;

  qxsigncrit : extended;
  qxminab, qxkind, qxmind, minsamples : integer;
  qxdaniel    : boolean;

  qw,repeats, qwpara : tstringlist;

implementation

initialization

  setlength( mastlevelarr, 1000 );

  qw            := tstringlist.Create;
  qwpara        := tstringlist.Create;
  repeats           := tstringlist.Create;

  qw.Sorted     := true;
  qwpara.Sorted := true;

end.

