unit utypes;

interface

uses Graphics, Classes, Types, {DB, tdbdataset ,} DBGrids, idglobal, sysutils, DB,
Vcl.ComCtrls, VCLTee.TeEngine{, themeutils};

Const

  selindependent = true;

  selnotburried  = true;

 { branchonly  = false;

  toponly     = false; }


const

 bmsquare = 20000;

 cmaxsamples = 10000;

 maxcirecs = 10000;


//--------------------------------------------------

 DosDelimSet  : set of Char = ['\', ':', #0];

 StMaxFileLen  = 260;

 maxword = 65535;

 packetbasemaxoccurrences = 15;

 CombMAX = 100;

 TimesIncre = 10000;

 n_basevariables = 120;

 Sysdirname = 'sysdir';

 //WorkDirName = 'syswork';

 //TempDirName = 'systemp';

 TableDirName = 'sysouttables';

 basepres = 2;

 nbasevars = 121;

 //nllfilename = 'NLL.txt';

 QualfilterName  = 'QualFilterFile._t_' ;  //????? outdated, remove ??
 QuantFilterName = 'QuantFilterFile._t_';  //????? outdated, remove ??

 SelectedVarsFileName = 'selectedvars._t_';

 indepvartablename = 'indepvarstable';

 //Randomization types
 shufflepoints    = 'Shuffling';
 shuffleintervals = 'suffle intervals';
 rotateseries     = 'Rotation';
 //-----------------------------

 Delimiters: array[0..1] of Char = (tab, ';');

 maxprojectnamelength = 64;
 maxdatanamelength    = 64;
 maxeventlength       = 128;

 statnames : array[0..5] of string = ('mean','median','mode','std', 'min','max');
 paranames : array[0..7] of string = ('n','length','level','nswitches', 'nactors','d1','d2','p');

 ThemeVersion  = 5000;

 MaxSeries     = 200000;

// MaxTimePoints = 200000;
 MaxIds2017    = 50000; // changed from 30000 24.05.07
 MaxPatOccs    = 100000; //  changed from 50000 24.11.2014

 MaxPeriods    = 10000 ;
 MaxPerCol     =   2 ;

 MaxTerminals = 300 ;
 MinTermDim   = -1;
 MaxTermDim   = MaxTerminals;

 MaxStatArrays = MaxIds2017+1;
 MaxTruthCol   = 4 ;

 MaxLevels     = 50 ;
 MaxLen        = 100 ;

 MaxRawPoints  = 50000; // changed from 20000 24.05.07

 MaxfreMat     =  MaxIds2017 ;
 MaxfreCols    =    3 ;

 MaxVariables = 128 ;
 MaxVarPlus   = MaxVariables+1 ;

 maxclasslength = 32;
 maxitemlength = {16} 64; //temporary change from 16 to 64

 Ivalcol       = 2;
 Ifrecol       = 3;

 MaxTwEvent = 15 {30};
 MaxVVTab = 500 ;
 MaxAtoms = MaxVVTAB ;

 MaxActors     = 30;
 MaxParameters = 10;

 startstr = '  :';
 stopstr  = '&';

nsprm = 12;
n_Detectparameters = nsprm;

//  nsparam = 14;

//ipchangeratio ??

//iExclRedETs = ??

{iprotermsonly =
iupdateproterms

istatminoccs }


type

 tmhsrec = record
  dn : string[64];
  arr : array[ 0..38 ] of double;
 end;

 refdiarec = record
   a, b  : integer;

   color : integer;

   labellist  : tstringlist;
 end;
 Trefdiaarr = array of refdiarec;

 Tintpair = array[ 1..2 ] of integer ;
 pTintpair = ^Tintpair;

 BTT2  = ^NODE2;                      { define pointer type }
 NODE2 = record                   { template for tree node }
   intpair  : tintpair;                         { node value }
   LP, RP : BTT2                                { pointers }
 end;


// Tcirecspair = array[ 1..2 ] of integer ;

// tcirecspair = array[ 1..2 ] of Tptbranch;

ciRecord = record
  ida, idb, d1, d2, nab : integer;
  p : extended;
  zz : tintpair;
end;

  Textranodelist = array of ciRecord;
  Textranodes = array of Textranodelist;

   Ttwoints = Record
     a, b  : Integer;
   end;

   TOneInt = Record
     a  : Integer;
   end;

tdetectioncounters = record

    nfastTests   : integer;
    nfreeTests   : integer;

    N_BinProbGE  : integer;
    N_Poisac     : integer;
    N_Pnorma     : integer;

    zntests      : integer;
    xnsign       : integer;
    yntests      : integer;
    xnrecalc     : integer;
    ngeneral     : integer;
    xnskip       : integer;

    nsucces      : integer;
    ntreatnewci  : integer;
    nafterci     : integer;   // ok
    nreplaced    : integer;

    nserpairs    : integer;
    nnodepairs   : integer;

    nGetSNDpair  : integer;
    nPairExists  : integer;

    ndistandtest : integer;
    nrightpairs  : integer;
    ntreatall    : integer;
    nGetSetSerIDpair : integer;
    nsignrepeats  : integer;
    nstored       : integer;
    nruntestfalse : integer;

    nlumped, nexcluded : integer;

//    nexcluded     := GetNexcludedEventTypes;

end;


Tpointerdynarray = array of pointer;

 TFR = record

    nodecolor     : tcolor;
    nodelinewidth : integer;
    nodelinecolor : Tcolor;
    nodepointsize : integer;
    nodepointcolor : Tcolor;
    nodestyles    : Tfontstyles;
    nodefont      : Tfont;
  // Static Tree:

    treeformat       : byte;
  //  treeconnectionstyle :

    treebordercolor  : Tcolor;
    treeborderwidth  : integer;

    treeshapesize    : integer;

    treenodefont      : Tfont;
    treeterminalfont  : Tfont;
    treeterminalcolor : Tcolor;

    //-----

    loopscolor       : tcolor;
    loopsfont        : Tfont;

    loopsbordercolor : tcolor;
    loopsborderstyle : Tpenstyle;
    loopsborderwidth : integer;

    //-----

    burstnodecolor   : tcolor;
    burstborderwidth : integer;
    burstborderstyle : Tpenstyle;
    burstfont        : Tfont;
    //-----

    markercolor       : Tcolor;
    markerborderstyle : Tpenstyle;
    markerbordercolor : Tcolor;
    markerborderwidth : integer;

    markerfontcolor   : Tcolor;
    markerfontsize     : integer;
    markerfontstyle  : Tfontstyles;

    upper_case    : byte;

    //-----

    predictcolor       : Tcolor;
    predictborderstyle : Tpenstyle;
    predictbordercolor : Tcolor;
    predictborderwidth : integer;

    predictfont        : Tfont;
    predictfontcolor   : Tcolor;
    predictfontsize    : integer;

  //---------------------------
    retrodictcolor       : Tcolor;
    retrodictborderstyle : Tpenstyle;
    retrodictbordercolor : Tcolor;
    retrodictborderwidth : integer;

    retrodictfont        : Tfont;
    retrodictfontcolor   : Tcolor;
    retrodictfontstyle   : Tfontstyle;
    retrodictfontsize    : Integer;

  //---------------------------
    targetcolor       : Tcolor;
    targetborderstyle : Tpenstyle;
    targetbordercolor : Tcolor;
    targetborderwidth : integer;

    targetfont        : Tfont;
    targetfontcolor   : Tcolor;
    targetfontstyle   : Tfontstyle;
    targetfontsize    : integer;

    //-----


  // Connection Diagram:

    connectionLinesWidth  : integer;
    connectionLinesColor  : Tcolor;
    connectionlinestyles  : Tpenstyle;

    connectionspointsize  : integer;
    connectionpointstyle  : TSeriesPointerStyle;
    connectionspointcolor : Tcolor;

    showconnleftaxis      : boolean;
    showconnbottomaxis    : boolean;

  //
    sampleseplineswidth   : integer;
    sampleseplinescolor   : tcolor;
    sampleseplinesstyle   : Tpenstyle;

  // Occurrence diagram
    occurrencelinecolor   : Tcolor;
    occurrencelinewith    : integer;
    showoccsbottomaxis    : boolean;
    showoccsleftaxis      : boolean;
 end;


Tdiapointsandlines = record

 prefpointsize  : integer;
 prefpointcolor : Tcolor;

 preflinewidth  : integer;
 preflinecolor  : Tcolor;

end;


  Tmarkerdefrec = record
     dname      : string;
     markername : string;
     mpercent    : integer;
     markerpos  : integer;
     markerfilter : string;
  end;

 TmarkerRecs = array of Tmarkerdefrec;

 tpiarr = array[1..combmax] of extended;

// Tlistlist = array of tstringlist;

 Tdynbmarray = array of tbookmark;


TreePointer = ^BinNode;
BinNode = record
   entry        : string;
   entry2       : string;
   i, j, indx   : Longint;
   left, right  : TreePointer;
end;

Tmarkrec = record
  dataname   : string;
  name       : string;
  NdiffEventTypes, {only for items}
  NdiffPats, PercentDiffPats : integer; // in dataname
  PatOccs, PercentPatOccs    : integer; // in dataname
end;

Tmarkrecs = array of Tmarkrec;
//----------------

Tetcountrec = record

  selected, canbelumped, xrandomize : boolean;

  eventtypename : string;

  Ninproject, Nsamples, Ndatanames, percentdatanames : integer;

  wmin, wmax : integer;

  wmean, wstd, wmedian, wmode : extended;

end;
Tetcountarr = array of Tetcountrec;

//for each associate of each packet such a record is stored in packetarray[ packetbaseid - 1 ]
TassociateRec = record
  packetid    : integer;
  packet_pre, packet_post       : integer;

  associateid : integer;
  kind        : byte;

  associate_pre,
  associate_post : integer;

  associate_p : extended;
end;

PacketRec = record
  id : integer;
  positiveAssociates, negativeassociates : TassociateRec;
end;

// Removed TDBAdvGrid compatibility comment

Tmycolorlist = array of tcolor;

TArow = array[ 0..10 ] of integer;

TAtable = array of TArow;

//Tassociate     = array[ 0..7 ] of integer;
//Tassociatelist = array of Tassociate;

//TPosNegAssociates = array of Tassociatelist;


TassociateArray = array of TassociateRec;
TPacketArray    = array of array of TassociateArray;

 Tlistlist = array of tstringlist;

tmpp   = array of tintegerdynarray;

tdoublempp   = array of tdoubledynarray;

//tmpp16 = array of tworddynarray;

TMppArr = array of tmpp;

Tpointdynarray = array of tpoint;

Tvariantdynarray = array of variant;

Tpointsets = array of Tpointdynarray;

  ttemplatenode = record

    label1, label2 : string;

    Lo, Hi : integer;

  end;

 TIntStr = record

   x : integer;

   str : string;

 end;

 TVvtSort = record

   intarr : tintegerdynarray;

   x : integer;

   str : string[128];

   check : boolean;

 end;

{ Tcirec = record

   cs1, cs2 : integer;

   cd1, cd2 : integer;

   cnab : integer;

   cscrit, cp : extended;

   cfastCI : boolean;

   cfastprob : extended;

   cburstorcycle : boolean;

 end;

 Tcirecdynarray = array of Tcirec;

 Tcirecdyntable = array of Tcirecdynarray;}

  Period     = array[ 1..MaxPerCol ]  of integer ;
  Tperitab   = array[ 0..MaxPeriods ] of Period ;


  Tperiodsarr = array of array[0..1] of integer;

// TdAB = array of array of Integer;

 TdABrow = array[ 0..3 ] of integer;

 TdAB = array of TdABrow;

 Tptdab = array[ 0..6000, 0..2 ] of integer;

 //Tdsarray = array[ 0..10000 ] of integer; // !!!!!

 Tptds    = array[ 0..1 ] of tintegerdynarray; //Tdsarray;

// Tptdslist = array[ 0..20 ] of Tptds;  // parallel with cirecs and contains the dsseries
 Tptdslist = array of Tptds;  // parallel with cirecs and contains the dsseries

 Tlmt = array[ 0..100000 ] of integer;
 Tlmp = array[ 0..1000 ] of integer;

 T2Dintegerdynarr  = array of array of Integer;
 T2Ddoubledynarr   = array of array of double;
 T2Dsingledynarr   = array of array of single;

 T2Dbytedynarr     = array of array of byte;
 T2Dshortintdynarr = array of array of shortint;
 T2Dsmallintdynarr = array of array of smallint;
 T2Dwordintdynarr  = array of array of word;

 T3DSmallIntdynTable = array of array of array of SmallInt;

 T2Dbooleandynarr = array of array of boolean;

 Tstringlistdynarray = array of tstringlist;

 Textendeddynarr = array of extended;

 TDynIntStrArr = array of TIntStr;

 TdynVVTsortArr = array of Tvvtsort;

 //Tintervals = array of tdoubledynarray; // [ x1, x2 ]

 TMppArray = array of Tmpp;

 TstringdynTable  = array of string;

// TpointerdynTable = array of Tcirecdynarr;

 T2sideDir = array[ 0..1 ] of Tmpp;

// T2sidedir16 = array[0..1] of tmpp16;

 ttemplate = array of ttemplatenode;

 TListOfStringLists = array of tstringlist;

 TDynboolarr = array of boolean;

 Tpoints = array of tpoint;

// Tmvpp = array of TIntegerDynArray;

// TDynIntarr = TIntegerDynArray; //array of integer;
// TDynDoubleArr = TDoubleDynArray; //array of double;

 Tintpairarr = array of Tintpair;

 Tdoublepair = array[ 1..2 ] of double;
 Tdoubledynpairs = array of Tdoublepair;

 Tdynintpair = T2Dintegerdynarr;

 //Tdyndynarr = array of Tintegerdynarray;

 Tdoubledyndynarr = array of Tdoubledynarray;
 //Tintegerdyndynarr = array of Tintegerdynarray;

 textendeddynarry = array of extended;

 Textendeddyndynarr = array of textendeddynarry;

 Tdouble3dynarr = array of tdoubledyndynarr;

 Tsmallintdyndynarr = array of array of smallint;

 DelimSetType = set of char;

// Trdtfields = array[0..maxvariables-1] of string[maxitemlength];

 Trdtfields = array of string;

 Tvarvaldir = array of tstringlist;

//The Date Time Event record:

 TEventString = string {[ maxeventlength ]};
 TDataNameString  = string {[ maxdatanamelength ]};

 TrdtRec = record
    Dataname : TDataNameString;
    Tim      : Integer;
    Event    : TEventString;
    //nfields : integer;
    //fields : Trdtfields;
 end;

 TnewrdtRec = record
    Tim      : Integer;
    Event    : TEventString;
 end;

 Teventdynarr = array of Trdtrec;

 Tneweventdynarr = array of Tnewrdtrec;

 TMycompare = function( const a, b ) : integer;

 OccSeriesParam = array[ 0..MaxSeries+1 ] of Longint;
 TpOccseriesparam = ^OccSeriesParam;

 TpMP = TpOccseriesparam;

 TstatRow = array[ 1..10 ] of double;
 TstatMatrix = array[ 1..1000 ] of Tstatrow;
 TpStatMatrix = ^TstatMatrix;

 TDynSmallIntArray  = array of smallint;

 TIDSarray   = array[ 0.. MaxIds2017 ] of Longint ;{20.jul.98}
 TpIdsArray  = ^TidsArray;

 SeriesBoolParam = array[ 0..MaxSeries ] of boolean ;
 TpSeriesBoolParam = ^SeriesBoolParam;
 TpOKser           = ^SeriesBoolParam;

 TtermList = array[ MinTermDim..MaxTermDim ] of Longint ;
 TpTermList     = ^Ttermlist;

 TRealShortArr = array[0..100] of double;

 TRealArray  = array[ 0..MaxStatArrays ] of double;
 TpRealArray = ^TRealArray;

 Tintpair2 = array[ 0..1 ] of integer;

 //......................................................

Type


// MHS types:

branch = ^treenode ;

Treenode = record

  ID, iid      : integer ;

  left, right  : branch ;   // left and right branch pointers

  idleft,
  idright      : integer;

  ileftshape,
  irightshape      : integer;

//  coloredETlabel         :  TvvtGridList;

  rtupserid : integer;
  idofalts, tuplelen : integer;

  separ,
  indep,
  isburried,
  isbranch: boolean;
  isleftnode, isrightnode : integer;

  qmindist     : integer;
  qmaxdist     : integer;
  qsigncrit    : double;

  selected     : boolean;
                      //ser;
  canlumped    : boolean;
  leftlumped, rightlumped : boolean;
  lumped : boolean;

  canrand      : boolean;

  primitive    : boolean;

  N            : integer ;    // number of occurrences

  qFast         : boolean;
  qcitype       : boolean;
  nFastCI       : integer;
  qfastprob     : extended;

  Burst         : boolean;

  hasbursts : boolean;

  isBlock        : boolean;

  isCyclical     : boolean;

  GhostCycle   : boolean;

  HasLoop      : boolean;
  loop         : boolean;

  packet       : boolean;

  positive_pre, positive_post : integer;
  negative_pre, negative_post : integer;

  npositive, nnegative : integer;

  isposassociate, isnegassociate : boolean;

  NinSelectedSamples : integer;  // number of occs in a list of selected samples

  Percentsamples     : integer;  //number of samples id occurs in

//  leftnum,
//  rightnum : integer;      // utility: for numbering terminals, etc

  node_x, by, bt : double;    // used for drawing tree diagrams

  len          : integer ;   // number of terminals
  level        : integer ;   // hierarchy level

  bd1,
  bd2           : integer ;   // critical interval limits

  b_ser,
  e_ser        : integer ;  // begin-end double series

  CPF,
  CPB          : double;    // Conditional Probab. FORW & Backw

  CPpat        : double;

  node_p       : extended ; // associated p value

//  fastprob     : extended;

  nactors,
  nswitches    : longint;

  containdrop  : boolean ;  // is X% contained in an other pattern

  error        : byte;

  redun        : boolean;

  RightDensity : double;

  focalmarker, target, predictor, retrodictor : boolean;

  nodefr : TFR;

   lineno        : byte;

  terminalno   : double;
  wtime        : integer;

  statictreeshape : TTreeNode;

  node_Y     : double;

  marker    : boolean;
  marked    : boolean;
  markerval : integer;

  color : integer;

  shapeno : integer;

end;

// arrays

TLx = array[0..2000] of integer;
Tfx = array[ 0..2, 0..500 ] of integer;

Tbp = array of branch ;

Tptbrancharr = array[0..19] of integer;

Tptbp = array of Tptbrancharr;


tmatper = array[ 0..1 ] of integer;

Tmatperiods = array of tmatper;

TDataArray   = array[ -1..MaxPatOccs ] of longint;
TPatTab     = TDataArray;
TpPatTab    = ^TpatTab;

TdynIntPairs = array of tintpair;

Tdyndouble_Series = array[ 0..1 ] of tintegerdynarray;

Tdyndouble_Series_List = array of Tdyndouble_Series;

Tboolsamp = array[ 1..MaxPeriods ] of boolean;

Tpintpair = ^Tintpair;
TintpairArray = array[ 1..MaxIds2017 ] of Tpintpair;
TpIntpairArray = ^TintpairArray;

T3Ints = array[ 1..3 ] of longint;
TfreMat =  array[ 1..MaxFreMat ] of  T3Ints;
TpFremat = ^TfreMat;

TBoolTwoInt = function( x, y : Longint ) : boolean;

tfPointer = function( p : pointer ) : boolean;

Trawarr = array[ 1..MaxRawPoints ] of longint;
TpRawArr = ^Trawarr;

tvaronoff = array[ 1..maxvariables ] of boolean;

Tplinkrec = ^linkrec;  {numerical directory}
LinkRec = record
 value : Longint;
 nextp : Tplinkrec;
end;
//Tsersoffreq    = array[ 0..MaxPatOccs ] of Tplinkrec ;
//TpTsersoffreq  = ^Tsersoffreq;

Tstyles = array[ 1..MaxFreMat ] of byte;

TperiList = array[ 1..MaxPeriods ] of Longint;

Thmsd = ARRAY[ 1..4 ]  of  longint ;

Tdectiles = array[ 0..11 ] of double;

TpLLnode = ^TLLnode;
TLLnode = record
  value       : Longint;
  N_LL_node   : Longint;
  plink       : Tplinkrec;
  plow, phigh : TpLLnode ;
end;

TRealList      = array[ 1..MaxTerminals ] of real;
TermType       = array[ 1..MaxTerminals ] of Longint ;

Tcharbuf = array[ 0..3 ] of string;
TpCharbuf = ^Tcharbuf;

Tevent = array[ 0..MaxVariables ] of longint ;
//Tintegerdynarray  = tintegerdynarray;

TbyArray    = array[ 1..MaxVariables+MaxParameters ] of longint;

TParmVector = array[ 1..MaxParameters ] of real;

varvalfreq = record
 varfreqtab : array[ 1..MaxVariables+1,1..2 ] of Longint;
 valfreqtab : array[ 1..MaxVVtab+1, 1..2 ] of Longint;
end;

TstoreParameters = function( x : Longint; var vector : TparmVector ) : boolean;

TprocOneInt = Procedure( x : Longint );

Tplinkpair  =  array[ 1..2 ] of Tplinkrec ;
Tysofxtab2  =  array[ 0..MaxSeries ] of Tplinkpair;
TpTysofxtab2 = ^Tysofxtab2;

RPatWork = record

    ns      : Longint;
    OccTab  : TpPatTab ;

end;
TpPatWork   =  ^RPatWork ;

// procedures, functions

TProc       = procedure;
TfuncOneInt = function( x : Longint ) : Longint;

TfuncOneIntBool = function( x : Longint ) : boolean;

TextendedOfConst = function( const v : extended ) : extended;

TdoublefuncOneInt = function( x : Longint ) : double;

TdoubleFuncDynArr = function( x : Tdoubledynarray ) : double;

TPatFuncIntAndDouble = function( x : integer; v : double ) : double;

TbranchfuncDynArr = function( p : branch; var x : Tdoubledynarray ) : Longint;

Tlevlenfreqs = array[1..2 ] of Ttermlist;

Tidtyperec = record
  iloop  : smallint;
  zid    : smallint;
  zn     : smallint;
  zlen   : smallint;
  zlevel : smallint;
  cycle  : boolean;
  block  : boolean;
end;

Tidtypedynarr = array of Tidtyperec;

// Sample strings
SampleString = record
  name : string;
  s    : string;
end;

Tvarr = array of variant;

// function types

 Tfilefunction = function( filnam : string ) : boolean;

 Tdynintarrfunction = function( intarr : Tintegerdynarray ) : integer;

 T2dynintarrfunction = function( a, b : Tintegerdynarray ) : boolean;
 T3dynintarrfunction = function( a, b, c : Tintegerdynarray ) : boolean;

 TsomeFunction       = function( somepatternproc : TfuncOneInt ) : integer;

 TFuncBoolNoParam    = function : boolean;

 Tfilefunctionarray  = array of Tfilefunction;

 Tboolfunctionarray  = array of TFuncBoolNoParam;

 pzones = array[ 0..1 ] of Tdyndouble_Series;

VAR

 PatternFilter {, QuantPatFilter} : boolean;

 projectpath, syspath : string;

 VersionNumber  : integer;
 rawdata    : boolean;

 stopprocessing : boolean;

 //n_errornodes : longint;  // used by search module

 dataid : longint;

 CharSet1 : DelimSetType;


 randexcluarr : array[1..MaxIds2017] of boolean;
 randexclude : boolean;   

 tspinlist, tspoutlist : tstringlist;
 itspinlist, itspoutlist : integer;

 myminfloat : double;

// 2009 HeapStatus : THeapStatus;

 paranameslist : tstringlist;

//---------sample selection

 keepselected : boolean;
 sampleinstanceselarr : Tdynintpair;

 //patterntopcolor : integer;

 currentonly : boolean;
 
implementation
uses math;


var i : integer;

initialization

 paranameslist := tstringlist.create;
 for i := 0 to high( paranames ) do paranameslist.add( paranames[i] );

 CharSet1 := [ '0'..'9', 'a'..'z', 'A'..'Z', ',', ':', '&' , '=', '#', ' ', '_'];

 fillchar( randexcluarr, sizeof(randexcluarr ), true );
 randexclude := false;

 itspinlist := -1;

// myminfloat := power( 10, -100 ); // Berlin

finalization

  freeandnil( paranameslist );

end.




















