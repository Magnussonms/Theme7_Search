unit uvariables;

interface

uses utypes, types, Graphics, stdctrls, classes, uxbintree, inifiles,
tdbdataset, VCLTee.TeeEditCha, VCLTee.Chart, VCLTee.TeEngine;

// U7const

//const

// maxmpsample = 10000;

// maxmastarr = 10000;

// maxarr     = 9999;

// dslength   = 10000;

// max_y      = 20000000;

//==============================

{ cid = 17;

 cn       = 0;

 cidleft  = 1;
 cidright = 2;

 cbser    = 3;
 ceser    = 4;

 cd1      = 5;
 cd2      = 6;

 clev     = 7;
 clen     = 8;

 cp       = 9;

 cburst = 10;

 cmind    = 11;
 cmaxd    = 12;

 cindep   = 13;
 csel     = 14;
 clumped   = 15;
 cextra   = 16;

 csamp    = 18;  // occurrs in n samples

 }
const

  SeriesPointerStyleNames : array[0..12] of string = ( 'Rectangle', 'Circle', 'Triangle', 'DownTriangle',
                        'Cross', 'DiagCross', 'Star', 'Diamond', 'SmallDot',
                        'Nothing', 'LeftTriangle', 'RightTriangle', 'Hexagon');

{TSeriesPointerStyle=( psRectangle, psCircle,psTriangle,psDownTriangle,
                        psCross,psDiagCross,psStar,psDiamond,psSmallDot,
                        psNothing,psLeftTriangle,psRightTriangle,
                        psHexagon,psVisual, psCustom ); }

  Penstylenames : array[0..4] of string = ( 'Solid', 'Dash', 'Dot', 'DashDot', 'DashDotDot' );

  bpParameterNames : array[ 0..8 ] of string = ('marker', 'marked', 'markerval', 'burst', 'hasburst', 'loop', 'packet', 'predictor', 'target' );

  colw = 64;

  zcrit = 1.5;

  ifrmultiruns = 0;

  InitialTimeScale = 'Original';
  OrdinalTimeScale = 'Ordinal';

  charteditorhidealltabs : TChartEditorHiddenTabs = ( [cetMain,cetGeneral,cetAxis,cetTitles,cetLegend,cetPanel,cetPaging,cetWalls,cet3D,cetSeriesGeneral,cetSeriesMarks,cetAllSeries,cetSeriesData,cetExport,cetExportNative,cetTools,cetPrintPreview]);

  printhiddentabbs : TChartEditorHiddenTabs = ([cetMain,cetGeneral,cetAxis,cetTitles,cetLegend,cetPanel,cetPaging,cetWalls,cet3D,cetSeriesGeneral,cetSeriesMarks,cetAllSeries,cetSeriesData,cetExport,cetExportNative,cetTools]);

  exporthiddentabs : TChartEditorHiddenTabs = ([cetMain,cetGeneral,cetAxis,cetTitles,cetLegend,cetPanel,cetPaging,cetWalls,cet3D,cetSeriesGeneral,cetSeriesMarks,cetAllSeries,cetSeriesData, cetExportNative,cetTools]);

  zztreeleftmargin  =  5;
  zztreerightmargin =  2;

var

 selarr22 : tbooleandynarray;

 bmx : tbits;

  Leftparaarr, Rightparaarr : tintegerdynarray;

  notemusic : boolean;

// Unewkeyvariables----------------------------------------



//-----------------------------------------


    colorlist : tstringlist;

    bytedataarr, bytedataarrcopy : Tbytedynarray;

    intcolorarr, intcolorarrcopy : tintegerdynarray;

    showprogressvar : boolean;

    parallel : boolean;

    seldefaults : array[0..1] of boolean;

    nindep, nburried, nbranch, ntopnodes,
    nisleftnode, nisrightnode, nisleftandrightnode, nisleftorrightnode : integer;

    left2rightarr, right2leftarr : tmpp;

    left2rightmat, right2leftmat : array of array of integer;

//attractors

    idattractor     : integer;
    stateseries : Tdyndouble_series;
    pocc        : extended;

    attractormat         : tmpp; //tintegerdyntable;

    minattractors, maxattractors : integer;

// end attractors

  patsinrawoccno : integer;

  refdiaarr : Trefdiaarr;

  vlinecolors : Tmycolorlist;

  drawOccsidsarr: tintegerdynarray;

  previousselections : tmpp; //TintegerdynTable;

  FRcurrent : TFR;


  x_zzscaler : double;

// Static Tree:

  showstatictree, showterminals : boolean;

  Connection: TObject;

   x_staticscaler {, ystaticscaler} : double;

  qmaxtermwidth : integer;

  xstaticwidth : Integer;
  statictreewidthratio : integer;

  statictreebottommargin, statictreetopmargin : integer;

  newtreekind : boolean;

  qmin, qmax : integer;

  pmin, pmax : branch;

  sq: string;

  statictreefont : tfont;

// end static tree

// Connection Chart:


   connxlevel    : integer;
   connlinewidth : integer;

   connlineserno  : integer;
   connpointserno : integer;

 // end Connection Chart

// Occurrence Chart:

   occtermpointsize : integer;
   occpointcolor    : Tcolor;

   sampleseparationlinewidth : integer;

// end Occurrence Chart

  diapointsandlines : array[ 0..3 ] of Tdiapointsandlines;

  diapartstoshow    : array[ 0..5 ] of boolean;

  diaaaxistoshow    : array[ 0..1 ] of boolean;

  diapreretrocolor  : array[ 0..2 ] of Tcolor;

//  preretdyntable : tintegerdyntable;

  etmpcounts : tintegerdynarray; //not yet really used 2016 march 27

  preretroidslist    : tintegerdynarray;
  preretro_on        : boolean;

//  Markerrecs : TmarkerRecs;

  markerpercentcrit : integer;
  qconncolor       : tcolor;

  datalimit : integer;

  xcolumns,
  ycolumns : tmpp; //tintegerdyntable;

  burstlengths, burstdurs : tintegerdynarray;

  ranstats, xrealstats : tdoubledyndynarr;
  realdatafre : T2Dintegerdynarr;

  etshow : boolean;

  speedmem : boolean;

  ProLookUp : File;

 // ClassSelectionArr : tbooleandynarray;

//retropredir : T2sidedir;

  lastshownids : tintegerdynarray;
  //lsind : integer;
  //track     : boolean;

  latestids : tintegerdynarray;

// comparser:

 searchparamnames, defaultsearchparamarr, currsearchparam : Tvariantdynarray;

 nfastTests, nfreeTests, nfree2010: integer;

 N_BinProbGE, N_Poisac, N_Pnorma : integer;

 nsucces          : integer;
 ntreatnewci      : integer;
 nafterci         : integer;
 nGetSNDpair      : integer;
 nGetSetSerIDpair : integer;
 nPairExists      : integer;
 ndistandtest     : integer;
 ntreatall        : integer;
 nrightpairs      : integer;
 nsignrepeats     : integer;
 nstored          : integer;
 nruntestfalse    : integer;
 nexcluded        : integer;
 nlumped          : integer;

 SerPairs   : T2Dbytedynarr;
 NodePairs : T2Dbytedynarr;

 MarkerValueDir : tmpp; //TintegerdynTable;

 SelfAndSubs, BossIDs,
 IdsInPatsDir, MarkersInPatsdir,
 //singletarget_predictorsdir, singletarget_retrodictorsdir,
 predictedinpatsdir, retrodictedinpatsdir,
 predictsdir, predictedbydir, retrodictsdir, retrodictedbydir,
 predictorinpatsdir, retrodictorinpatsdir : tmpp; //TintegerdynTable;

 predictionpatslist, retrodictionpatslist,
 predictorslist, retrodictorslist,
 predictortargetslist, retrodictortargetslist : tintegerdynarray;

 predictorandtargetdir, retrodictorandtargetdir : Array of tmpp; //Tintegerdyntable;

 // Bossids is used during detection,

 // but ParentIds is established later as MHS data are read for analysizing patterns

 EtsInPatsDir : tmpp; //TintegerdynTable;

 lastsigncrit, wsigncrit : extended;

 percentkept : integer;

//--------------------------------

 TimeDevider : integer;

 xxMPP : tmpp; //TintegerdynTable; // for randomizer

 on_random : boolean;

// link clusters

 clinkclusters : tmpp; //tintegerdyntable;

// ChartEditor

// from root
   VersionNumber  : integer;
   rawdata    : boolean;

   fasta : boolean;

 //  wlist : tptermlist;  {!!!! used in strange places !!! }

   //saveddata  : boolean;

//   pABdif  : Tpabdif; // used by search module

//   pefr : efr ;      // used by search module  { TODO -omsm -c??? : wlist is a strange variable }

//   n_errornodes : longint;  // used by search module

   dataid : longint;

   etnameslist : Tstringlist;

   L_samplenames : Tstringlist;

// end from root

// Detection parameters

//   dpars : Tdpars;



// Event-Types

     qqHighestLevel, qqRESmaxlen  : longint;

     et_selectionarr   : array of boolean;

     projectdatanames : tstringlist;

     ETsFoundInAllFiles, projecteventtypes : Tstringlist;
     projectETinsamples{, projectETnDnames} : tintegerdynarray;
     projectETdnames                      : Tstringlistdynarray;
     projectETsampleN                     : tdoublempp; //tdoubledyntable;

     projectitems : tstringlist;

     etlisttemp   : tstringlist;
     itemtemplist : tstringlist;

     ettempcounts, ettempsamples : tintegerdynarray;

// end Event-Types

// MpMt

   MinTime , MaxTime : integer ;

// end MpMt


// MHS

  ProIdsDir : tintegerdynarray;

  bp : Tbp;

  PatAbsRow {, PatIntRow}  :  TpTermlist;
  PatAbsTab, PatIntTab, PatPropTab : Tppattab;

  icurr : integer;

  Selarr : Tpfremat;

  terminalstringlist : Tstringlist; //08-OCT-03

  serdatchecount : longint;

  //pIDBossDir :  TpLLnode;

  N_patterns : longint;

// end MHS


// from uProject

  TimeScale            : string;
  ObsTimeLimitation    : string;

  N_eventtypesinproject : integer;

//

// T-Containers or T-frames

  FrameDir: T2sideDir;

  xyzonetoone : boolean;

  Tframeindex, Tframedindex : integer;

// Various

    //paranameslist : tstringlist;

    naftergetabintervals : integer;

    pathposcountarr : tmpp; //TintegerdynTable;

    MatchTermTable : tmpp; // TintegerdynTable;

// diagrams

 //VIC    redrawdiagram : boolean;

     candrawstatictree  : boolean;
     candrawconnections : boolean;
     candrawoccurrences : boolean;

    //labelpositions : tintegerdynarray;

//   negs : TintegerdynTable;

   randrealcountarr : Tdouble3dynarr;

   randrealstatsarr : tdoubledyndynarr;

   //lastshownids : tintegerdynarray;

   selectedetslist : tstringlist;

   snd, sndorg : T2sideDir;

   xxx : tmpp; //TintegerdynTable;

   //freqnodeofser : Tsmallintdyndynarr;

   Obstime         : integer;

   focnodes, condnodes, commontermlist : tintegerdynarray;

//   leftterminals, rightterminals, comterminals : tptermlist ;

//   leftterminals, rightterminals, comterminals : tintegerdynarray ;

   wlist : tstringlist; //tptermlist;  {!!!! used in strange places !!! }

   basetablefieldnames, mhsfieldnames : tstringlist;

//   burston : boolean;

   RedunDrops : longint;

   scopeindex : integer;

   etcolorlist : tmycolorlist;

   tspdatnam : string;

   errorcount    : integer;

   currentdataname        : string;

   readpatterns : boolean;

   currentid : integer;

    MyIniFile: TmemIniFile;
    projectinifile : string;
    projectname   : string;

    n_2disk : longint;

    n_replaced, n_added : longint;

   actorsequence : Tstringlist;
   //diffactorlist : Tstringlist;

   xfnlist : tstringlist;

   //indepvarname : string;

   selectiontemplate : string;

// end Variaous

// T-string view

//   patTstringcolor : Tcolor;

// end T-string view


// Visible frames etc.

     visiblearr : array of boolean;

// end visible frames et.

  currselectionlist : tintegerdynarray;

  dynterms, dynterminalindices : T2dintegerdynarr; //array of array of integer;

  eventtypedynintarr : array of TIntegerDynArray;

  pidslist : TpTermlist;

// vvt variables:

    tdatatype : string;

//    varvaldir : Tvarvaldir;

    vvtlist : Tstringlist;


    B_treeroot : treepointer;

    itemsidsdir : tmpp; //tintegerdyntable;

    //substitutesonly : boolean; // !!!!

  //  codeworklist : tstringlist;


// end vvt variables


// Obsperiods

  //periodsdynarr : TdyndoubleSer;

  periodsdynarr    : TdynIntPairs;

  qqints : Tdyndouble_Series;

// end ObsPeriods

// Rdt

   //UseDataManip : boolean;

   dynrdt, workrdtlarr, wlarr: teventdynarr;

   filedynrdt : teventdynarr;

   rdtfieldsarr : trdtfields;

// end rdt

// from Utsp

   yntests, zntests, xnsign, xnrecalc, xnskip, ngeneral : integer;
   rawdispindex : byte;

// end from utsp

// uproject

  selecteddatanameslist : tstringlist;

// ushowprogress

    //rtypes : tstringlist;

// table generation

    singlefile : boolean;

    txparam, txpatdur, txpatstr, txintsel : text;

    includeets, includepats : boolean;

    fileempty : array[0..3] of boolean;

// Packets and Associates

packetarray : Tpacketarray;

packetsearchonly, randomizeddata : boolean;

xpacketsigncrit : extended;

posnegkind : integer;

posassoctestcount : integer;

xpacketminoccs, xpacketmaxoccs : integer;

posassociatelist, negassociatelist : tintegerdynarray;

packetcount, packetoccscount : integer;

FilePosAssociates, FileNegAssociates : integer;

pre_post_dser : Tdyndouble_Series;

PacketSer, BaseDoubleSer : Tdyndouble_Series;

zones : pzones;

scratchlist : tstringlist;


implementation
uses sysutils;

var i : integer;

initialization

  projectdatanames := tstringlist.create;

  percentkept := 100;

  L_samplenames := tstringlist.Create;

  vvtlist  := tstringlist.Create;
  //vvtitems := tstringlist.create;


  //UseDataManip := false;

  scopeindex := 0;

  new( pidslist );

  basetablefieldnames := tstringlist.Create;
  ETsFoundInAllFiles  := tstringlist.Create;
  projecteventtypes := tstringlist.Create;
  projecteventtypes.sorted := true;

  etnameslist := Tstringlist.create;

  actorsequence := Tstringlist.create;
  //diffactorlist := Tstringlist.create;

  selecteddatanameslist := tstringlist.create;

  new( selarr );

  includeets  := false;
  includepats := true;

  selectedetslist := tstringlist.create;
  terminalstringlist := Tstringlist.create; //08-May-09
  xfnlist := tstringlist.create;

  new( PatAbsRow );
  new( PatAbsTab );
  new( PatIntTab );
  new( PatPropTab );

  //new( comterminals );
  //new( leftterminals );
  //new( rightterminals );

  projectitems := tstringlist.Create;

  scratchlist := Tstringlist.Create;

  notemusic := true;


finalization
try

  projectdatanames.Clear;

  freeandnil( L_samplenames );

  freeandnil( vvtlist );

  freeandnil( selectedetslist );

  freeandnil( scratchlist );

  freeandnil( ETsFoundInAllFiles );
  freeandnil( etnameslist );
  dispose( pidslist );
  finalize( et_selectionarr );
  freeandnil( actorsequence );
  //freeandnil( diffactorlist );
  freeandnil( selecteddatanameslist );
  freeandnil( terminalstringlist );
  freeandnil( xfnlist );
  freeandnil( basetablefieldnames );

  dispose( selarr );

 // finalize( comterminals);
 // finalize( leftterminals);
 // finalize( rightterminals);

  dispose( PatAbsTab );
  dispose( PatIntTab );
  dispose( PatPropTab );

  dispose( PatAbsRow );

  freeandnil( projectitems );


except
 exit;
end;

end.
