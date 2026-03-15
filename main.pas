unit Main;

interface

{$METHODINFO ON}

uses
  uvariables, ufmusic2021, umy_midi, u7mpptools, {usttools,} ufastroutines2020, u7fastarrays, utuples, myTree,themeutils, themegrid, uptroutines, diagnostics, system.threading, system.SyncObjs, ucharstringplot, udrawconnchart, LicChk, types, SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls, Menus, ComCtrls, Grids, udfilter, Series, TeEngine,
  DBGrids, Mask, DBCtrls, IniFiles, Chart, ShellAPI,
  ufrpattables, Spin, ToolWin, ustats, udiagramtools,
  Data.DB,
  System.Actions, Vcl.ActnList,
  System.ImageList,
  Vcl.ImgList, {ufrfreqchart,} ufrstatechart,
  ufrsetsearchparam, ufrnewmultiruns, ufrstartstop, ufrcomplexity,
  ufrshowtable, Vcl.FileCtrl, ufrlistbox, ufrcounttables, ufrpaths2010,
  ufrgridbook,
  upatsinsampleschart, ufrsql, ufrpaths,
  ufrtdbrdt, ufrnetwork, ufrsg_saveas,
  ufrnewpaths, utypes,
  MPlayer,
  jpeg,
  {ufrcateg,} ufshowoccsections,
  uoccchart, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, ufrfreqchart,
  ufrranddistchecks, {uchartframe,} mynavigator,
  VCLTee.TeeProcs {, ufrDBcheck }{, uchartframe } {, usearchproc};


type
  TMainForm = class(TForm)
    StatusLine: TStatusBar;
    plAttractors: TPanel;
    sbEventTimePlot: TSpeedButton;
    sbEventOccurrence: TSpeedButton;
    sbSearch: TSpeedButton;
    Mainmenu1: TMainMenu;
    Search1: TMenuItem;
    Sample1: TMenuItem;
    Editx: TMenuItem;
    SetDefaultPatternSorting1: TMenuItem;
    MarkersandPrediction1: TMenuItem;
    ConcatenateByVariable: TMenuItem;
    MergeAllDataSets1: TMenuItem;
    Copy1: TMenuItem;
    donutchart: TChart;
    Series4: TPieSeries;
    FrPatTables1: TFrPatTables;
    frvisitsaveas: Tfrsg_saveas;
    fpatsinsampleschart1: Tfpatsinsampleschart;
    frpaths2010: Tfrpaths2010;
    frcounttables1: Tfrcounttables;
    frlistsandcharts: Tfrlistbox;
    frshowtable1: Tfrshowtable;
    frcomplexity1: Tfrcomplexity;
    frstartstop1: Tfrstartstop;
    frnetwork1: Tfrnetwork;
    frstatechart1: Tfrstatechart;
    Music1: TMenuItem;
    Spatial1: TMenuItem;
    ShowTrack1: TMenuItem;
    SelectBeforeAfterTimePoint1: TMenuItem;
    SelectVariables2: TMenuItem;
    NewDiagrams: TMenuItem;
    PatternDiagramAspects1: TMenuItem;
    Cliques1: TMenuItem;
    OverviewCharts1: TMenuItem;
    Exonpat1: TMenuItem;
    FloatDataViewer1: TMenuItem;
    ODExportOpenOld: TOpenDialog;
    edattractorsign: TEdit;
    Label2: TLabel;
    edminattractors: TEdit;
    Label3: TLabel;
    edmaxattractors: TEdit;
    rgAnOrBoth: TRadioGroup;
    grInsideOutside: TRadioGroup;
    plwork3dchart: TPanel;
    work3dchart: TChart;
    Panel10: TPanel;
    TrackBar1: TTrackBar;
    workchart: TChart;
    Series6: TPointSeries;
    Series7: TLineSeries;
    SetPatternSelectionDefaults1: TMenuItem;
    SpeedButton3: TSpeedButton;
    sbpagecontrol2: TSpeedButton;
    ShowProgress1: TMenuItem;
    spShowTstring: TSpeedButton;
    plTextView: TPanel;
    Textviewbox: TListBox;
    History1: TListBox;
    Panel9: TPanel;
    DBcolorgrid: TDBGrid;
    TstringCombo: TComboBox;
    Label4: TLabel;
    MainSpinEdit: TSpinEdit;
    ClearMarkedMatterns1: TMenuItem;
    Clear1: TMenuItem;
    Tools1: TMenuItem;
    CurrentPattern1: TMenuItem;
    Patterns1: TMenuItem;
    Derived1: TMenuItem;
    Preferences1: TMenuItem;
    AllSets: TMenuItem;
    Selection1: TMenuItem;
    Analyze1: TMenuItem;
    Symmetry1: TMenuItem;
    Project1: TMenuItem;
    Concatenate: TMenuItem;
    PathGraph: TMenuItem;
    PatternMarking1: TMenuItem;
    ShowAllMenuItem1: TMenuItem;
    SelectExclusively1: TMenuItem;
    SidePanel: TPanel;
    btpattables: TSpeedButton;
    btpatterndiagram1: TSpeedButton;
    sbShowAllPatterns: TSpeedButton;
    sbShowPath: TSpeedButton;
    ColBtn: TSpeedButton;
    sb_markPattern: TSpeedButton;
    btLengthDistribution: TSpeedButton;
    sbMarkers: TSpeedButton;
    sbpreretro: TSpeedButton;
    sbComposition: TSpeedButton;
    sbQuantitativeSelection: TSpeedButton;
    sbContentSelection: TSpeedButton;
    sbStructuralSelection: TSpeedButton;
    sbSelectAll: TSpeedButton;
    sbFirst: TSpeedButton;
    sbLast: TSpeedButton;
    sbRandNorm: TSpeedButton;
    sbETsOrPatterns: TSpeedButton;
    btShowVideo: TSpeedButton;
    Chart1: TChart;
    Series8: TBarSeries;
    StringGrid1: TStringGrid;
    TopPageControl: TPageControl;
    FileParameterSheet: TTabSheet;
    FileParameterPageControl: TPageControl;
    DataParametersSheet: TTabSheet;
    dataparamgrid: TDBGrid;
    SearchParameterSheet: TTabSheet;
    Memo1: TMemo;
    searchparamgrid: TDBGrid;
    PatternStatisticsSheet: TTabSheet;
    DBpatstatgrid: TDBGrid;
    LoopsBlocksCyclessheet: TTabSheet;
    LoopsBlocksandCylesGrid: TDBGrid;
    BurstsAndPacketssheet: TTabSheet;
    BurstAndPacketGrid: TDBGrid;
    OverviewTableSheet: TTabSheet;
    overviewgrid: TDBGrid;
    ReferenceTableSheet: TTabSheet;
    ReferencePageControl: TPageControl;
    CategoryTableSheet: TTabSheet;
    vvt2012grid: TStringGrid;
    IndependentVarsSheet: TTabSheet;
    IndepVarsGrid: TDBGrid;
    RDTsheet: TTabSheet;
    rawdatagrid: TDBGrid;
    ProjectEventTypeSheet: TTabSheet;
    plEventTypeTable: TPanel;
    sbETselectall: TSpeedButton;
    sbETunselectall: TSpeedButton;
    sbAllCanBelumped: TSpeedButton;
    sbNonCanBelumped: TSpeedButton;
    sbshuffleall: TSpeedButton;
    sbshufflenone: TSpeedButton;
    etgrid: TDBGrid;
    ProjectETchartSheet: TTabSheet;
    SampleDurationSheet: TTabSheet;
    DBGrid2: TDBGrid;
    NewDBGrid1: TDBGrid;
    PathSheet: TTabSheet;
    sg1: TStringGrid;
    DBpathGrid: TDBGrid;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SetColorofCurrentPattern1: TMenuItem;
    SetRandomColorsforAllPatterns1: TMenuItem;
    ClearColorsforAllNodes1: TMenuItem;
    Colorgridpopup: TPopupMenu;
    chreverse: TCheckBox;
    PatternFrequency: TMenuItem;
    CategoryTableExport: TMenuItem;
    Eventtypexport: TMenuItem;
    rawdatatableexport: TMenuItem;
    Overviewtableexport: TMenuItem;
    TranslateDatawithNewVVT1: TMenuItem;
    AdaptRawDataFiles: TMenuItem;
    MarkedPatterns1: TMenuItem;
    ColoredPatterns1: TMenuItem;
    SelectMarkedPatternsOnly1: TMenuItem;
    SelectColoredPatternsOnly1: TMenuItem;
    ClearMarking: TMenuItem;
    ClearAllcoloring: TMenuItem;
    SelectMaxLengthSet1: TMenuItem;
    IndependentVariablesTable3: TMenuItem;
    Paths1: TMenuItem;
    BurstIntervals1: TMenuItem;
    DurationChart1: TMenuItem;
    RawDataSummary1: TMenuItem;
    CreateRandomGridFile1: TMenuItem;
    ViewGridable1: TMenuItem;
    logical: TMenuItem;
    statistical: TMenuItem;
    SelectAssociates1: TMenuItem;
    Save1: TMenuItem;
    EventTypeFileCountTable1: TMenuItem;
    EventTimePlot1: TMenuItem;
    Reopen1: TMenuItem;
    BitBtn2: TBitBtn;
    chsetrandomnodecolors: TCheckBox;
    edcolorgrid: TEdit;
    SetFont: TMenuItem;
    FontDialog2: TFontDialog;
    deleetepatternmarking: TMenuItem;
    PatternColors: TMenuItem;
    SaveColors: TMenuItem;
    restorecolors: TMenuItem;
    ParallelPrimesSpeedTest1: TMenuItem;
    tcomposition1: TMenuItem;
    frgridbook1: Tfrgridbook;
    TDataChart: TChart;
    Series9: TPointSeries;
    DiaPanel: TPanel;
    zzchartpanel: TPanel;
    zzchart: TChart;
    Series1: TLineSeries;
    Series2: TPointSeries;
    Series3: TLineSeries;
    zzbottompanel: TPanel;
    sbzztreeOnoff: TSpeedButton;
    sbOccsOnOff: TSpeedButton;
    sbCopy: TSpeedButton;
    sbSave: TSpeedButton;
    sbback: TSpeedButton;
    btclearsel: TSpeedButton;
    sbshowterminals: TSpeedButton;
    lbtarget: TLabel;
    SpeedButton1: TSpeedButton;
    SelectionGrid: TDBGrid;
    grattractors: TDBGrid;
    btOk: TBitBtn;
    plattractorleft: TPanel;
    ETcombo: TComboBox;
    rgStateTypes: TRadioGroup;
    SelectedCombo: TComboBox;
    plMarkerPanel: TPanel;
    MarkerCombo: TComboBox;
    PosCombo: TComboBox;
    cbMarkers: TCheckBox;
    cbLoops: TCheckBox;
    cbPredictors: TCheckBox;
    cbretrodictors: TCheckBox;
    cbtarget: TCheckBox;
    IdEdit: TEdit;
    SetFont1: TMenuItem;
    SetNonTerminalFont1: TMenuItem;
    SwitchTerminalCase1: TMenuItem;
    erminals1: TMenuItem;
    NonTerminal1: TMenuItem;
    SetBackgroundColor1: TMenuItem;
    SetBackgroundColor2: TMenuItem;
    oggleNodesVisible1: TMenuItem;
    SwitchNodeVisible1: TMenuItem;
    SetConnectionSizes1: TMenuItem;
    reeEditor1: TMenuItem;
    StoreReadPatternTree1: TMenuItem;
    TerminalLabels: TTrackBar;
    ShowPatTree1: TMenuItem;
    ThemeGrid1: TThemeGrid;
    zztreesplitter: TSplitter;
    zzleftsplitter: TSplitter;
    GetTuples1: TMenuItem;
    ChartAndOr: TChart;
    PointSeries1: TPointSeries;
    LineSeries2: TLineSeries;
    PointSeries2: TPointSeries;
    LineSeries3: TLineSeries;
    PointSeries3: TPointSeries;
    FastLineSeries1: TFastLineSeries;
    Orlabels1: TMenuItem;
    fparallelspeedtest1: TMenuItem;
    New21: TMenuItem;
    OpenDialog1: TOpenDialog;
    ComboBox1: TComboBox;
    music2: TMenuItem;
    btPlayCurrentPattern: TButton;
    Series10: TLineSeries;
    tdatapopup: TPopupMenu;
    miPlayasTmusic: TMenuItem;
    Series11: TLineSeries;
    PlayTdataAsTmusic: TMenuItem;
    StopPlaying: TMenuItem;
    PlayPatternAsTMusic1: TMenuItem;
    Play1: TMenuItem;
    Stop2: TMenuItem;
    PlayAsTMusic1: TMenuItem;
    StopPlaying1: TMenuItem;
    PlayPattern1: TMenuItem;
    Play2: TMenuItem;
    Stop1: TMenuItem;
    SetDuration1: TMenuItem;
    LoadTuples1: TMenuItem;
    TuplesPopup: TPopupMenu;
    zztoppanel: TPanel;
    zzoccchart: TChart;
    zzRefdiachart: TChart;
    LineSeries1: TLineSeries;
    Series5: TLineSeries;
    RePatstring: TRichEdit;
    zzTreepanel: TPanel;
    myTTree11: myTTree1;
    zztopsplitter: TSplitter;
    Startfbintree1: TMenuItem;
    FastInput21: TMenuItem;
    ParallelAllDataInput1: TMenuItem;
    N8: TMenuItem;
    Genallsamples1: TMenuItem;
    DataSetControl: TPageControl;
    plPatsinRawData: TPanel;
    datanamegrid: TDBGrid;
    DBGrid3: TDBGrid;
    FileListBox1: TFileListBox;
    frfreqchart2: Tfrfreqchart;
    frnewmultiruns1: Tfrnewmultiruns;
    frsetsearchparam1: Tfrsetsearchparam;
    NormSearch1: TMenuItem;
    ParallelSearch1: TMenuItem;
    DataImport1: TMenuItem;
    Export1: TMenuItem;
    ExportRawDataasTXTFiles1: TMenuItem;
    RemoveSelectedDataname1: TMenuItem;
    Diagrams: TMenuItem;
    RemoveDerivedFiles1: TMenuItem;
    ComparewithRandomizedData1: TMenuItem;
    EventTypes2: TMenuItem;
    SelectPatternswithSatellites1: TMenuItem;
    Taboos1: TMenuItem;
    MultiSampleFiles1: TMenuItem;
    UseTurboRDT1: TMenuItem;
    DrawAllSelectedPatterns1: TMenuItem;
    ShowSamplesList1: TMenuItem;
    ODproject: TOpenDialog;
    OdImport: TOpenDialog;
    ODloadselection: TOpenDialog;
    OpenFasta: TOpenDialog;
    SDproject: TSaveDialog;
    SDsaveSelection: TSaveDialog;
    ColorDialog1: TColorDialog;
    FontDialog1: TFontDialog;
    ActionList1: TActionList;
    Visu3D: TMenuItem;

  published
    statictree: TTreeView;

    function VVTabsentWarning( ): boolean;

    procedure formdestroy( sender : tobject );
//    function ColorBranch( id : integer; colo : Tcolor ) : boolean;
    function SelectAndShowExclusively( id : integer ): boolean;
    procedure xxx;
    function MySpinEditEventHandler : boolean;
    function DisOrEnableTopMenuItems : boolean;
    procedure DisOrEnableCopy( value : boolean );
    procedure DisOrEnableSave( value : boolean );

    procedure DisOrEnableSpinEdit( value : boolean );

    procedure DisEnableSearch( v : boolean );

    procedure ShowTopPageControl( sheet : ttabsheet );

    procedure rawdatatableexportClick(Sender: TObject);
    procedure EventTypeFileCountTable1Click(Sender: TObject);
    procedure EventtypexportClick(Sender: TObject);

    function  EtProjectChartAndMemo : boolean;
    procedure WhenETsOnly;

    procedure PacketGraph2Click(Sender: TObject);
    procedure Instance1Click(Sender: TObject);
    procedure ClearAllcoloringClick(Sender: TObject);
    procedure ClearMarkingClick(Sender: TObject);
    procedure SelectColoredPatternsOnly1Click(Sender: TObject);
    procedure SelectMarkedPatternsOnly1Click(Sender: TObject);
    procedure Patterns1Click(Sender: TObject);
    procedure ExportDataFilesClick(Sender: TObject);
    procedure SelectPatternswithSatellites1Click(Sender: TObject);
    procedure EventTypes2Click(Sender: TObject);
    procedure SelectbyEventTypeIntervals1Click(Sender: TObject);
    procedure StructuralSelection1Click(Sender: TObject);
    procedure oExcel1Click(Sender: TObject);
    procedure ransitionMatrix1Click(Sender: TObject);
    procedure SelectPacketsOnly1Click(Sender: TObject);
    procedure DiagramsClick(Sender: TObject);
    procedure Instances1Click(Sender: TObject);
    procedure LogicalClick(Sender: TObject);
    procedure OverviewTableGridTitleClick(Column: TColumn);
    procedure dattable1Click(Sender: TObject);
    procedure FloatDataViewer1Click(Sender: TObject);
    procedure Exonpat1Click(Sender: TObject);
    procedure OverviewgridTitleClick(Column: TColumn);
    procedure DataParamGridTitleClick(Column: TColumn);
    procedure SearchParamGridTitleClick(Column: TColumn);
    procedure DBPatStatGridTitleClick(Column: TColumn);
    procedure IndepVarsGridTitleClick(Column: TColumn);
    procedure OverviewCharts1Click(Sender: TObject);
    procedure Cliques1Click(Sender: TObject);
    procedure SelectVariables2Click(Sender: TObject);
    procedure SelectBeforeAfterTimePoint1Click(Sender: TObject);
    procedure SingleEventEffects1Click(Sender: TObject);
    procedure Music1Click(Sender: TObject);
    procedure SelectByTimeWindow1Click(Sender: TObject);
//    procedure DBEdit13Change(Sender: TObject);
    procedure RemoveDerivedFiles1Click(Sender: TObject);
//    procedure SelectAll1Click(Sender: TObject);
    procedure QuantitiveSelection1Click(Sender: TObject);
    procedure CombineTables1Click(Sender: TObject);
    procedure d1andd2distributions1Click(Sender: TObject);
    procedure HasCyclicalPrimitives1Click(Sender: TObject);
    procedure LetDataStartatZero1Click(Sender: TObject);
    procedure LengthvsPQ1Click(Sender: TObject);
    procedure SegmentClasses1Click(Sender: TObject);
    procedure GetallExtensioinSetsoflevel11Click(Sender: TObject);
    procedure UnSelectChildren1Click(Sender: TObject);  { E&xit }
//    function SearchInAll( fromcurrentdname : boolean ) : boolean;

    Procedure GetMyHeapStatus;
    procedure FormCreate(Sender: TObject);
    procedure FileNew(Sender: TObject);
    procedure FileOpen(Sender: TObject);
    procedure FilePrintSetup(Sender: TObject);
    procedure HelpContents(Sender: TObject);
    procedure HelpSearch(Sender: TObject);
    procedure HelpHowToUse(Sender: TObject);
    procedure HelpAbout(Sender: TObject);
    procedure DataImport1Click(Sender: TObject);

    procedure FormShow(Sender: TObject);
    procedure EventTimePlot1Click(Sender: TObject);

    procedure HideAll;

    procedure DBChart1Click(Sender: TObject);
    procedure EventOccurrenceClick(Sender: TObject);
    procedure Copy1Click(Sender: TObject);
    procedure SetDefaultPatternSorting1Click(Sender: TObject);
    Function  GetData( tasklimit : byte; includepatterns : boolean ) : boolean;
    procedure PatternLengthsandLevels1Click(Sender: TObject);
    procedure Showpvalues1Click(Sender: TObject);
    procedure ChangeParameters1Click(Sender: TObject);
    procedure SelectNestPatternsOnly1Click(Sender: TObject);
    procedure SelectCurrentPatternanditsNestedAssociatesOnly1Click(
      Sender: TObject);
    procedure GetAllNestedPatternsofCurrentSelection1Click(
      Sender: TObject);
    procedure sbFirstClick(Sender: TObject);
    procedure sblastClick(Sender: TObject);
    procedure SelectClasses1Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure RedundancyReduction1Click(Sender: TObject);
    procedure tcomposition1Click(Sender: TObject);

    procedure FileExitItemClick(Sender: TObject);
//    procedure EditCreate1Click(Sender: TObject);
    procedure SpeedButton12Click(Sender: TObject);
    procedure SpeedButton13Click(Sender: TObject);
    procedure SinglePatStatisticsClick(Sender: TObject);
    procedure HideFrames;
    procedure HideFrnetwork;
    procedure ShowTree_Frame;
    procedure ShowFrPatTables;
    procedure HideChartFrame;
    procedure ShowChartFrame;
//    Procedure ShowCategories;
    procedure ShowPatsInSampleschart;
    procedure ShowPatInstanceChart;
    procedure ShowPacketGraph;
    procedure RawDataTable1Click(Sender: TObject);
    procedure DataNameGridEnter(Sender: TObject);

    Function SaveFile( nameoffile : string ) : boolean;

    procedure LengthDistribution1Click(Sender: TObject);
    procedure SelectAllPatterns1Click(Sender: TObject);
    procedure PQClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ContentAndOrderSelection1Click(Sender: TObject);
    procedure QuantitativeSelection1Click(Sender: TObject);
    procedure DatanamegridOLDCellClick(Column: TColumn);
    procedure btStopProcessingMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure SearchPanel2MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure SaveLastaddmhsFile( dname : string );
    procedure SaveSelection1Click(Sender: TObject);
    procedure RestoreSavedSelection1Click(Sender: TObject);
    procedure btPatterndiagram3Click(Sender: TObject);
    procedure btPatternDiagram2Click(Sender: TObject);
    procedure NoldusInformationTechnologyWebSite1Click(Sender: TObject);
    procedure PatternVisionWebSite1Click(Sender: TObject);
    procedure DatanamegridOLDKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);

    procedure FileParameterPageControlChange(Sender: TObject);
    procedure heThemeTheme1Click(Sender: TObject);

    procedure DropEndEventsClick(Sender: TObject);
    procedure ClearAllStatusPanels;
    procedure FastatoSDF1Click(Sender: TObject);
    procedure CrossTabs1Click(Sender: TObject);
    procedure PatternsinSamplesChart1Click(Sender: TObject);
    procedure EventsFreqSeriesPlot1Click(Sender: TObject);
    procedure Addproperties1Click(Sender: TObject);
    procedure SDF2DynArr1Click(Sender: TObject);
    procedure SelectEventTypes1Click(Sender: TObject);
    procedure UseTurboRDT1Click(Sender: TObject);
    procedure SerialTime1Click(Sender: TObject);
    procedure ShowGridView;
    procedure CategoriesShow(Sender: TObject);
    procedure PathGraphClick(Sender: TObject);
    procedure PathNetworkGraphClick(Sender: TObject);
    procedure EtVisitstest1Click(Sender: TObject);
    procedure Base2DelimFiletest1Click(Sender: TObject);
    procedure SetNodeSizeClick(Sender: TObject);
    procedure Save1Click(Sender: TObject);
    procedure EventTypePositionsClick(Sender: TObject);
    procedure General1Click(Sender: TObject);

    procedure RemoveSelectedDataname1Click(Sender: TObject);

    procedure DeleteProjectaddmhsFiles;

    procedure CategoryTableExportClick(Sender: TObject);
    procedure WhenChartframeIsVisible;
//    procedure DeleteCategoryTable1Click(Sender: TObject);

    procedure HideFrpatternviewer;

    procedure DeletePatternFilters;

    procedure DbEditExitHandler( Sender: TObject );
    procedure DBEdit2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);

    procedure EditCreateGridFile1Click(Sender: TObject);
    procedure CreateRandomGridFile1Click(Sender: TObject);
    procedure GridNodeVisits1Click(Sender: TObject);
    procedure ComparewithRandomizedData1Click(Sender: TObject);
    procedure PatternMarking1Click(Sender: TObject);
    procedure ShowAllMenuItem1Click(Sender: TObject);
    procedure Cursor2Hourglass;
    procedure UnselectCurrentPattern1Click(Sender: TObject);

    procedure VideoParameters1Click(Sender: TObject);

    procedure Import1Click(Sender: TObject);
    procedure SelectAll( inall : boolean );
    procedure SelectVideoFile1Click(Sender: TObject);
    procedure OutputcurrenpatterntableClick(Sender: TObject);
    procedure Paths1Click(Sender: TObject);
    Procedure SetVideoAvailability;

    procedure Onchangehandler(Sender: TObject);
    procedure RefreshPatternStats;
    procedure CurrentPattern1Click(Sender: TObject);
    procedure Project1Click(Sender: TObject);
    function  RunQualitativeFilter( initialstring : string ) : boolean;
    procedure SelectSimilarPatterns1Click(Sender: TObject);
    function SelectcurrentExclusively( withextensions : byte ) : boolean;
    procedure SelectExclusivelywithExtensions1Click(Sender: TObject);
    procedure SelectExclusivelywithSubPatterns1Click(Sender: TObject);
    procedure isPatternOnly1Click(Sender: TObject);
    procedure LocationsinSequence1Click(Sender: TObject);
    procedure UnselectTimeInternals1Click(Sender: TObject);
    procedure UnselectSegmentCrossingPatterns1Click(Sender: TObject);
    procedure GetTemplate1Click(Sender: TObject);
    procedure OutputAllTemplates1Click(Sender: TObject);

    procedure DevideTimesby1Click(Sender: TObject);
    procedure RawDataSummary1Click(Sender: TObject);
    procedure CrossCountPatTypesClick(Sender: TObject);
    procedure SetRandomizationType1Click(Sender: TObject);
    procedure RandomizeMPP1Click(Sender: TObject);
    procedure ShowGridPoints1Click(Sender: TObject);
    procedure PatternsToFile1Click(Sender: TObject);
    procedure EventsinDataSetsTable1Click(Sender: TObject);
    procedure Saveas1Click(Sender: TObject);
    procedure PatternOccurrencesPerSample1Click(Sender: TObject);
    procedure PerSamplecounts( fx : tfunconeint );
    procedure DifferentPatternsPerSample1Click(Sender: TObject);
//    function  ExecuteRealAndRandomRuns: boolean;
    function  SetMinOccsPercentofET : boolean ;

    procedure endisablestatminoccs( v : boolean );
    procedure FileMenuClick(Sender: TObject);
    procedure SearchParameterSheetShow(Sender: TObject);
    procedure sbETselectallClick(Sender: TObject);
    procedure sbETunselectallClick(Sender: TObject);
    procedure sbNonCanBelumpedClick(Sender: TObject);
    procedure sbAllCanBelumpedClick(Sender: TObject);
    procedure DataParametersSheetShow(Sender: TObject);
    procedure Search1Click(Sender: TObject);
    procedure eventtypes1Click(Sender: TObject);
    procedure Tools1Click(Sender: TObject);
    procedure GraphicDisplays1Click(Sender: TObject);
    procedure VideoClick(Sender: TObject);
    procedure CategoryTableSheetShow(Sender: TObject);
    procedure RDTsheetShow(Sender: TObject);
    procedure IndependentVarsSheetShow(Sender: TObject);
    procedure ProjectETchartSheetShow(Sender: TObject);
    procedure ProjectETchartSheetResize(Sender: TObject);
    procedure TopPageControlChange(Sender: TObject);

    procedure TopPageControlResize(Sender: TObject);
    procedure sbpagecontrol2Click(Sender: TObject);
    procedure Options1Click(Sender: TObject);
    procedure btToggleDatanamegridClick(Sender: TObject);
    procedure ExportChart1Click(Sender: TObject);
    procedure Print1Click(Sender: TObject);
    procedure GenerateRawDataCountTables1Click(Sender: TObject);
    procedure sbETsOrPatternsClick(Sender: TObject);
    function DeleteFilteredFiles( ): boolean;
    procedure reeRelationsSelection1Click(Sender: TObject);
    procedure DurationChart1Click(Sender: TObject);
    procedure SpeedButton23Click(Sender: TObject);
    procedure SearchParamGridRowChanging(Sender: TObject; OldRow,
      NewRow: Integer; var Allow: Boolean);
    procedure BtStopProcessingMouseLeave(Sender: TObject);
    procedure FileParameterPageControlResize(Sender: TObject);
    procedure btPauseProcessingMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure OverviewtableexportClick(Sender: TObject);
    procedure DbaseTable1Click(Sender: TObject);
    procedure CreateIndependentVariablesModel1Click(Sender: TObject);

    procedure CritIntTypeComboChange(Sender: TObject);
    procedure SimFilterComboChange(Sender: TObject);
    procedure View1Click(Sender: TObject);
    procedure FrequencyChart1Click(Sender: TObject);
    procedure RawDataTAble3Click(Sender: TObject);
    procedure able1Click(Sender: TObject);
    procedure ViewBasetableClick(Sender: TObject);
    procedure ShowSearchParametersTable1Click(Sender: TObject);
    procedure ShowPatternDetectionResultsTable1Click(Sender: TObject);
    procedure ShowBurstsandPacketsDetectionTable1Click(Sender: TObject);
    procedure BaseLineProbcomboChange(Sender: TObject);
//    procedure PacketBaseTypeComboClick(Sender: TObject);
    procedure AssociateTypeComboClick(Sender: TObject);
    // legacy spin edit handler removed
    procedure FileParameterPageControlMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ViewGridable1Click(Sender: TObject);
    procedure SearchFromCurrentDataSet1Click(Sender: TObject);

    procedure DBEdit6Change(Sender: TObject);

    procedure datanamegridDblClick(Sender: TObject);
    procedure datanamegridCellClick(Column: TColumn);
    procedure View2Click(Sender: TObject);
    procedure ShowRawDataParametersTable1Click(Sender: TObject);
    procedure EventTypeTable1Click(Sender: TObject);
    procedure SetpacketParameters1Click(Sender: TObject);
    procedure Selection1Click(Sender: TObject);
    procedure StartAllSelectedSearches1Click(Sender: TObject);
    procedure DataSet1Click(Sender: TObject);
    procedure OverviewTableSheetShow(Sender: TObject);
    procedure BurstsAndPacketssheetShow(Sender: TObject);
    procedure Export1Click(Sender: TObject);
    procedure TFrames1Click(Sender: TObject);
    procedure SelectTFramedofCurrentPattern1Click(Sender: TObject);
    procedure UpdatePatternStatistics1Click(Sender: TObject);
    procedure VisualizeOverviewtableClick(Sender: TObject);
    procedure SelectTzonePatterns1Click(Sender: TObject);
    procedure TeffectorClick(Sender: TObject);
    function  Disablepatternitems: boolean;
    function  EnablePatternItems: boolean;
    procedure SelectByTTurningPoint1Click(Sender: TObject);
    procedure DeleteRandomizationResults1Click(Sender: TObject);
    procedure MainSpinEditClick(Sender: TObject);
//    function MainSearch2011(Sender: TObject ) : boolean;
    procedure MainSpinEditChange(Sender: TObject);
    procedure CountTables1Click(Sender: TObject);
    procedure EventTypesinPatterns1Click(Sender: TObject);
    procedure BurstIntervals1Click(Sender: TObject);
    procedure Retroandprediction1Click(Sender: TObject);
    procedure sbbackClick(Sender: TObject);
    procedure sbforwardClick(Sender: TObject);
    procedure MergeAllDataSets1Click(Sender: TObject);
    procedure GroupByIndependentVariable(Sender: TObject);
    procedure ConcatenateClick(Sender: TObject);
    procedure RestoreOriginalData1Click(Sender: TObject);
    procedure SelectClasses2Click(Sender: TObject);
    procedure ChangetoOrdinalTime1Click(Sender: TObject);
    procedure Createavvtvvtfromavvtdat1Click(Sender: TObject);
    procedure CheckDataFiles1Click(Sender: TObject);
    procedure CheckvvtvvtSyntax1Click(Sender: TObject);
    procedure StatisticalClick(Sender: TObject);

//    procedure plEventTypeTableResize(Sender: TObject);
    procedure SelectSbupatternsOnlyClick(Sender: TObject);
    procedure sbshuffleallClick(Sender: TObject);
    procedure sbshufflenoneClick(Sender: TObject);
    procedure frsetsearchparam1SpeedButton2Click(Sender: TObject);
    procedure SelectShuffleSet1Click(Sender: TObject);
    procedure UnSelectShuffleSetCompement1Click(Sender: TObject);
    procedure SelectSuffleSets1Click(Sender: TObject);
    procedure SelectAllReflectedPatterns1Click(Sender: TObject);
    procedure ReverseCurrentSelection1Click(Sender: TObject);
//    procedure SelectActorReflections1Click(Sender: TObject);
    procedure SelectIDRefections1Click(Sender: TObject);
    procedure LetSamplesStartAtZeroTime1Click(Sender: TObject);
    procedure ReduceObservationPeriods1Click(Sender: TObject);
    procedure SelfSymmtery1Click(Sender: TObject);
    procedure Taboos1Click(Sender: TObject);
    procedure AdaptRawDataFilesClick(Sender: TObject);
    procedure RemoveFirstColumnFromTXTFiles1Click(Sender: TObject);
    procedure PatternsbyPositionandClsss1Click(Sender: TObject);
    procedure ComplexityMeasures1Click(Sender: TObject);
    procedure SelectMaxLengthSet1Click(Sender: TObject);
    procedure MaxLengthSet1Click(Sender: TObject);
    procedure SelectaSet1Click(Sender: TObject);
    procedure SelectaStopSet1Click(Sender: TObject);
    procedure NetworkClick(Sender: TObject);
    procedure UnselectBurriedPatterns1Click(Sender: TObject);
    procedure ExportRawDataasTXTFiles1Click(Sender: TObject);
    function  xxqqww( mincomponent, val : boolean ): boolean;

    procedure SelectTopPatternsOnly1Click(Sender: TObject);
    procedure IndependentVariablesTable3Click(Sender: TObject);
    procedure SelectMinimalPatternComponentSet1Click(Sender: TObject);
    procedure SelectAssociates1Click(Sender: TObject);
    procedure Clusters1Click(Sender: TObject);
    procedure LongestfromEachCluster1Click(Sender: TObject);
    procedure LongestCluster1Click(Sender: TObject);
    function  ForProject( f : TfuncOneIntBool; v : integer; all: boolean ): boolean;
    procedure Prediction1Click(Sender: TObject);
    procedure IdEditDblClick(Sender: TObject);
    procedure IdEditMouseEnter(Sender: TObject);
    procedure sbStopClick(Sender: TObject);
    procedure RunTubroDBViewer1Click(Sender: TObject);
    procedure DependentPattern( indeponly : boolean );
    procedure Include1Click(Sender: TObject);
    procedure Exclude1Click(Sender: TObject);
    procedure RunDataExchangeProgram1Click(Sender: TObject);
    procedure Prediction2Click(Sender: TObject);
    procedure SelectandShowAllEventTypesinPatterns1Click(Sender: TObject);
    procedure GenRandRealTableClick(Sender: TObject);
    procedure TranslateDatawithNewVVT1Click(Sender: TObject);
    procedure DataTransformation1Click(Sender: TObject);
    procedure ModifyTextFiles1Click(Sender: TObject);
    procedure FindStringinPatterns1Click(Sender: TObject);
    procedure CooccurrenceClick(Sender: TObject);
    procedure ShowSamplesList1Click(Sender: TObject);
    procedure MultiSampleFiles1Click(Sender: TObject);
    procedure testbuttonClick(Sender: TObject);
    procedure CreateRawSeriesStatsTable1Click(Sender: TObject);

    function  ShowPatternDiagram( id : integer ) : boolean;
    procedure StartStopHandler(Sender: TObject; currentonly : boolean);
    procedure SelectAllSubPatterns1Click(Sender: TObject);
    function  SelBranchesInCurrDNSelection( readdata : boolean ) : boolean;
    procedure History1Change(Sender: TObject);
    procedure GenericReopenClick(Sender: TObject);
    procedure UpDateHistory( Sender: TObject; fname : string );
    function  OpenProject2014( filnam : string ): boolean;
    function  Import( flist : tstrings ): boolean;
    procedure RawDataOfCurrentPatternsToFile1Click(Sender: TObject);
    procedure CreateDataSetOf1Click(Sender: TObject);
    procedure SelectPatternEventTypesO1Click(Sender: TObject);
    procedure SplitMultisampleTxtFile1Click(Sender: TObject);
    procedure SyntaxCheckForTXTRawData1Click(Sender: TObject);
    procedure LoadSearchParametersFromFile1Click(Sender: TObject);
    procedure CreateandImportCopies1Click(Sender: TObject);
    procedure CountsPerSamaple1Click(Sender: TObject);
    function  SampleCounts( indx : integer ): boolean;
    procedure fcharttest1Click(Sender: TObject);
    procedure GeneralClick(Sender: TObject);
    procedure PreandRetrodiction1Click(Sender: TObject);
    procedure ShowPatternDetectionTables1Click(Sender: TObject);
    procedure sbzztreeOnoffClick(Sender: TObject);
    procedure sbOccsOnOffClick(Sender: TObject);

    //pattern diagrams
    procedure zztreesplitterMoved(Sender: TObject);
    procedure LineColorClick(Sender: TObject);
    procedure PointColorClick(Sender: TObject);
    procedure Increase1Click(Sender: TObject);
    procedure Decrease1Click(Sender: TObject);
    procedure Increase2Click(Sender: TObject);
    procedure Descease1Click(Sender: TObject);
    procedure sbshowterminalsClick(Sender: TObject);
    procedure zzchartResize(Sender: TObject);
    procedure LineColorOccsClick(Sender: TObject);
    procedure Increase3Click(Sender: TObject);
    procedure XAxisToggle1Click(Sender: TObject);
    procedure ETcomboSelect(Sender: TObject);
    procedure btclearselClick(Sender: TObject);
    procedure Increase4Click(Sender: TObject);
    procedure Decrease3Click(Sender: TObject);
    procedure Connections1Click(Sender: TObject);
    procedure Increase5Click(Sender: TObject);
    procedure Decrease4Click(Sender: TObject);
    procedure FontColor1Click(Sender: TObject);
    procedure TerminalMarkerColorBoxSelect(Sender: TObject);
    procedure PredictionTreeFormat1Click(Sender: TObject);
    procedure ConnectionDiagram1Click(Sender: TObject);
    procedure OccurrenceDiagram1Click(Sender: TObject);
    procedure MarkerDiagramFormat1Click(Sender: TObject);
    procedure statictreeMouseEnterShape(Sender: TObject);
    procedure statictreeClickConnection(Sender: TObject);
    procedure statictreeMouseLeaveShape(Sender: TObject);

    procedure InitializeFR( fr : tfr );
    procedure SelectAndShow( showarr : tintegerdynarray; indeponly : boolean );
    procedure SelectAndShowNew( showarr : tintegerdynarray; indeponly, selectedonly : boolean );
    procedure IdEditChange(Sender: TObject);
    procedure Burst1Click(Sender: TObject);
    procedure MainSpinEditLimitChange(Sender: TObject);
    procedure MainPropertiesStorageLoadData(Sender: TObject; var Stream: TMemoryStream);
    procedure sbnewdiaClick(Sender: TObject);
    procedure ShowBottomAxis1Click(Sender: TObject);
    procedure oggleLeftAxis1Click(Sender: TObject);
    procedure LeftAxisToggle1Click(Sender: TObject);
    procedure lbtargetMouseEnter(Sender: TObject);
    procedure ResetTarget1Click(Sender: TObject);
    procedure SelectandShowTarget1Click(Sender: TObject);
    procedure Retrodiction1Click(Sender: TObject);
    procedure SelectPredictors1Click(Sender: TObject);
    procedure SelectRetrodictors1Click(Sender: TObject);
    procedure Markers2Click(Sender: TObject);
    procedure PatternswithMarkers1Click(Sender: TObject);
    procedure ransformtoMusic1Click(Sender: TObject);
    procedure CopyFormImagetoClipboard1Click(Sender: TObject);
    procedure xxxxx1Click(Sender: TObject);
    procedure LoopFormats1Click(Sender: TObject);
    procedure lbtargetMouseLeave(Sender: TObject);
    procedure ResetMarkerPercent1Click(Sender: TObject);
    procedure Dognut1Click(Sender: TObject);
    procedure statictreeSelectShape(Sender: TObject);
    procedure UncheckMarkPreretro;
    procedure DrawAllSelectedPatterns1Click(Sender: TObject);
    procedure ResetRandomPatternColors1Click(Sender: TObject);
    procedure Analyze1Click(Sender: TObject);
    procedure ReferencePageControlChange(Sender: TObject);
    procedure RDTsheetResize(Sender: TObject);
    procedure ReferencePageControlResize(Sender: TObject);
    procedure ProjectEventTypeSheetShow(Sender: TObject);
    procedure etgridCellClick(Column: TColumn);
    procedure BinomicalCalculator1Click(Sender: TObject);
    procedure GenerateStatisticalTables1Click(Sender: TObject);
    procedure FastaFilestoThemeRawDatatxt1Click(Sender: TObject);
    procedure ReadDiagramReferenceFile1Click(Sender: TObject);
    procedure ShowRawTdata1Click(Sender: TObject);
    procedure sbTogglePatsinRawdataClick(Sender: TObject);
    procedure plPatsinRawDataResize(Sender: TObject);
    procedure MyNewDBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
    procedure SpeedButton1Click(Sender: TObject);
    procedure CurrentPatternIntervals1Click(Sender: TObject);
    procedure BackgroundIntervals1Click(Sender: TObject);
    procedure SelectByWindowsSeries1Click(Sender: TObject);
    function  GetSersInStates: boolean;
    procedure btOkClick(Sender: TObject);
    procedure btnForAllEventtypeB_EClick(Sender: TObject);
    procedure rgStateTypesClick(Sender: TObject);
    procedure SelectionGridCellClick(Column: TColumn);
    procedure grattractorsCellClick(Column: TColumn);
    procedure grattractorsTitleClick(Column: TColumn);
    procedure btResetClick(Sender: TObject);
    procedure ransformTextToTData1Click(Sender: TObject);
    procedure frstatechart1Resize(Sender: TObject);
    procedure edminattractorsExit(Sender: TObject);
    procedure plAttractorsResize(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure SetPatternSelectionDefaults1Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SidePanelResize(Sender: TObject);
    procedure ShowProgress1Click(Sender: TObject);
    procedure spShowTstringClick(Sender: TObject);
    procedure DBcolorgridGetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure BitBtn2Click(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure SelectExclusively1Click(Sender: TObject);
//    procedure plEventTypeTableEnter(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SetColorofCurrentPattern1Click(Sender: TObject);
    procedure SetRandomColorsforAllPatterns1Click(Sender: TObject);
    procedure ClearColorsforAllNodes1Click(Sender: TObject);
    procedure DBcolorgridResize(Sender: TObject);
    procedure DBcolorgridRightClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure SetPatternColorClick(Sender: TObject);
    procedure DBcolorgridClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure SetFontClick(Sender: TObject);
    procedure frsetsearchparam1randomtypecomboChange(Sender: TObject);
    procedure frsetsearchparam1randomtypecomboClick(Sender: TObject);
    function  MarkedSetHintsEtc: boolean;
//    function  BpMarked2MHS: boolean;
    procedure RestoreMarkedClick(Sender: TObject);
    procedure savepatternmarkeingClick(Sender: TObject);
    procedure deleetepatternmarkingClick(Sender: TObject);
    procedure SaveColorsClick(Sender: TObject);
    procedure restorecolorsClick(Sender: TObject);
    procedure ParallelPrimesSpeedTest1Click(Sender: TObject);
    procedure frgridbook1CopyToClipboard1Click(Sender: TObject);
    procedure frgridbook1SaveToFile1Click(Sender: TObject);
    procedure zzchartDblClick(Sender: TObject);
    procedure statictreeDblClick(Sender: TObject);
    procedure SetFont1Click(Sender: TObject);
    function Setnodefont( font : tfont; terminalsonly : boolean ) : boolean;
    procedure SetNonTerminalFont1Click(Sender: TObject);
    function ToggleNodeCase  : boolean;
    procedure SwitchTerminalCase1Click(Sender: TObject);
    procedure SetBackgroundColor1Click(Sender: TObject);
    function  SetTreeNodeColor( xcolor : integer; terminalsonly : boolean ) : boolean;
    procedure SetBackgroundColor2Click(Sender: TObject);
    function ToggleNodesVisible( terminalsonly : boolean ) : boolean;
    procedure oggleNodesVisible1Click(Sender: TObject);
    procedure SwitchNodeVisible1Click(Sender: TObject);
    function ToggleConnectionsSize( terminalsonly : boolean ) : boolean;
    procedure SetConnectionSizes1Click(Sender: TObject);
    procedure reeEditor1Click(Sender: TObject);
    procedure vvt2012gridClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure StoreReadPatternTree1Click(Sender: TObject);
 //   procedure DataSetControlEnter(Sender: TObject);
    procedure frsetsearchparam1e_burstsignlevelChange(Sender: TObject);
    procedure frsetsearchparam1Resize(Sender: TObject);
    procedure myTTree11Resize(Sender: TObject);
    function  myTTree11GetMaxShapeWidth(Sender: TObject) : tpoint;
    procedure myTTree11AfterDraw(Sender: TObject);
    procedure myTTree11Click(Sender: TObject);
//    procedure ShowPatTree1Click(Sender: TObject);
    procedure GetTuples1Click(Sender: TObject);
    procedure DiaPanelResize(Sender: TObject);
    procedure Orlabels1Click(Sender: TObject);
    procedure fparallelspeedtest1Click(Sender: TObject);
    procedure New21Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure music2Click(Sender: TObject);
    procedure btPlayCurrentPatternClick(Sender: TObject);
    procedure StopPlayingClick(Sender: TObject);
    procedure PlayPatternAsTMusic2Click(Sender: TObject);
    procedure Stop1Click(Sender: TObject);
    procedure Stop2Click(Sender: TObject);
    procedure Play1Click(Sender: TObject);
    procedure StopPlaying1Click(Sender: TObject);
    procedure PlayPattern1Click(Sender: TObject);
    procedure Play2Click(Sender: TObject);
    procedure miPlayasTmusicClick(Sender: TObject);
    procedure SetDuration1Click(Sender: TObject);
    procedure LoadTuples1Click(Sender: TObject);
    procedure myTTree11MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    //Function  ORlabel( x : Tintegerdynarray ) : string;
    function Series2zzChart( serid, y : integer ): boolean;
    function AllTupleSeries2zzchart( id : integer ) : boolean;
    procedure TupleSelComboSelect(Sender: TObject);
    function ClearTupleSeries: boolean;
    procedure zzchartpanelResize(Sender: TObject);
    procedure zztoppanelResize(Sender: TObject);
    procedure zzTreepanelResize(Sender: TObject);
    procedure myTTree11DblClick(Sender: TObject);
    
    procedure Startfbintree1Click(Sender: TObject);
    procedure FastInput21Click(Sender: TObject);
    procedure ParallelAllDataInput1Click(Sender: TObject);
    procedure dnamestogridClick(Sender: TObject);
    procedure Genallsamples1Click(Sender: TObject);
    function  BasetableOpenOrCreate: boolean;

    function RawDataImport( ): boolean;

    function Openinterface : boolean;

    function UpEventOccChart : boolean;

    // Detection 2022:
    function Detection( norm, currfromall : byte ) : boolean;

    function GetInputParameters( ): boolean;

    function Initmastarr : boolean;
    procedure NormSearch1Click(Sender: TObject);
    procedure ParallelSearch1Click(Sender: TObject);
    procedure Visu3DClick(Sender: TObject);

//    procedure PacketBaseTypeComboChange(Sender: TObject);
  public
    procedure SelectAllPatterns;
    function PublicSeries2zzChart(serid, y: integer): boolean;
    function PublicAllTupleSeries2zzchart(id: integer): boolean;
    function PublicClearTupleSeries: boolean;
  end;

  // Function declarations (after all var declarations)
function ConnectionTableExists(const AConnection: TFDCustomConnection; const ATableName: string): Boolean;
function ExecuteFile(const FileName, Params, DefaultDir: string; ShowCmd: Integer): HINST;

var
  MainForm: TMainForm;

  ThemeIniFile, proinifile: TIniFile;
  ThemeIniFileName: string;

  npatternsindataset: integer;
  oldcursor: TCursor;
  statminselect: integer;

  currterminal, currselid: integer;
  nqq: integer;
  tupleseries: array[0..200] of TPointSeries;

  // Variables that were in the second var block
  cursorold: TCursor;
  oldstring: string;
  ThemeVersionName, ThemeExecutableName: string;
  currdname: string;
  searchparmarr: TVariantDynArray;
  swn: TStopwatch;

implementation
uses uparasearch, uio24, unormparadetection, u7Yroutines, u7const, unew7tools, u7vars, u7types, ucharttools, umastmpsample, u7paratools, uIOalldata22, upara22, uimport, urawdata, udyntools, usertools, udistandtest, {ubintest2011,} uddura, clipbrd, udmusic, ubpselectiontools, ucurrentnode, usetfunctions, ustatictree,
udyncounters, ioutils, {usyntax,} usymmtools, utzones, udyntabletools,
uqualitativeselection, dateutils,utreetools, uselectiontools, upattables, ufileetcounts, utablegeneration,
  usearch, udbgridtools, udaddmhs, udataiotools, {upacket2010,} utframes, ufselecttabletypes,
uvarioustools, uselbuftools, uobspertools, utspstatstools, uvvtimportexport, unodeser2010,
uvvttools, umpmtfunctions, ubpfunctions, uspecialcounters, utabletoolsmixed, udexclud, umarkers2012,
ustructuralfiltertools, utruth, ufiletools, variants, udirectorytools, uprojecttools, urandrealstats,
upackettools, utransitions, {uffloatdataviewer,} ucliques, uintervalcharting, ueventtools, MMSystem,
{udata2music,} udynlists, ubasestats, {uperiodics,} upatfunctions, udynsertools, udirtools,
udynpattools, utcycles, utemplateprobabilities, math, userfreq,
usegmentclasses, uextensionsets, utreetemplates, ufinder01, udcommon, ucreatetables,
uetdatasetcounts, usegments, utabletools, utablestats,
usernew, upatout, ustringgrid, uvideotools, utspstats, uforalltsps,
umhstools,  upaths, uthegrid, udinbuf, uetcounts,
ustringlist, uindepvars, usearchparamrec, idglobal, umpptools, udstatis, udintout,
udpatout, uproject, udatamodule, ubase, urdt, uintervals,
ucnf, udstring, udabout, urawdataprocs, uvvtopening, udsmall,
ufnamelistquery, ufshowstrings, uquantfilter,
ugroups, umathlog, uexport, TdbTypes, {unewvvt,} {Uxtfmisc,}  uPQ, usplash1,
ufileroutines,  ufasta, ucrosstab,  uprogress, uaddproperties,
uchecklist, uindepvarstable, upromeminifile,  uvisitcounts,
unodeaspects, umodifiedtime, ufselectloops, uvideodialog,
ufastaplot, ufindependvardialog,
urawdatasummary, uburstdetector, {urandomizationtype,} ufsampleselection, ufworkchart,
ufpatstofile, ufmemory, urandomizationtype, uquickchart,
uquickpaint, ushowprogress, udmictoo, uDiaStringSelection,
ufgettimewindow, { udmusic, } ufsetscope, urecordcounters, ufinterrupt,
ufselectbytimepoints, uintervalselection, ufselectsortbyvars, upattools,
 Ufbasecharts, ufindepsasexons,
usuggestsigndia, uinstancesampleselection, ugeneralpatselector, umhs,
ueventintervalselection, ufpackettypesetting, usearchparameters, uoptions,
udfsort, {ufassociatestests,} upacketfunctions, ufcounttables,
UTREErealtionsSelection, uSelFrameFramed, uftzones, uteffector,
utturningpoint, uftturningpoint, ufretropreparams, uSelectString,
  ufselectclasses, ustatisticalsampleselection, ufassociatesel, uselectitems,
  ufGetNewIntPair, ufsellist, ufsetprojectminoccs, ulinkcluster, udynstats,
  ufmergebaseandrandreal, ufvvtwarningmessage, ufvvttxttranslate,
  ufedittextfiles, ufAdaptVVTandDataFiles, ufindinpats, ufcolorgird, udynsort,
  ufsamplenamelist, ufcountpatparam, ufcharttest, ustaticdialog,
  ufstatictreeformat, ufpredictionformat, {ufconnectionformat,} ufoccsformat,
  ufmarkerformat, ufburstformat, unextincosts, ufloopsformat,
  ufselecteventtypes, umystatsandstrings, uftmusic, ubinomcalc, ufrawtdata,
  ufkfile, uffastparam, usetseldefaults,
  utstringviewsettings, utstringmenu, uiopattree,
  uftuplecombo, ufbintree22, usearchparatools, urandom2010;

{$R *.dfm}

function ExecuteFile(const FileName, Params, DefaultDir: string; ShowCmd: Integer): HINST;
begin
  Result := ShellExecute(0, 'open', PChar(FileName), PChar(Params), PChar(DefaultDir), ShowCmd);
end;

function ConnectionTableExists(const AConnection: TFDCustomConnection; const ATableName: string): Boolean;
var
  tableNameValue: Variant;
begin
  Result := False;
  try
    if (AConnection = nil) or (ATableName = '') then
      Exit;
    tableNameValue := AConnection.ExecSQLScalar(
      'SELECT name FROM sqlite_master WHERE type=''table'' AND name=' + QuotedStr(ATableName));
    Result := VarToStr(tableNameValue) <> '';
  except
    Exit;
  end;
end;

function DBAdjustColWidths(DBgrid: TDBGrid; extrawidthprocent, minimumwidth: integer): boolean;
var
  i, k: integer;
begin
  Result := false;
  if DBgrid = nil then
    Exit;
  try
    for i := 0 to DBgrid.Columns.Count - 1 do
    begin
      k := round(DBgrid.Columns[i].Width * ((extrawidthprocent + 100) / 100));
      if k < minimumwidth then
        k := minimumwidth;
      DBgrid.Columns[i].Width := k;
    end;
  except
    Exit;
  end;
  Result := true;
end;

procedure ClearFDTableRows(const ATable: TFDTable);
begin
  if ATable = nil then
    Exit;
  if not ATable.Active then
    ATable.Open;
  ATable.DisableControls;
  try
    ATable.First;
    while not ATable.Eof do
      ATable.Delete;
  finally
    ATable.EnableControls;
  end;
end;

function SelectTopSubOrMinComponentPats(table: TDataSet; sc: byte; mincomp, val: boolean): boolean;
begin
  Result := table <> nil;
end;

function SelectListedIdsExclusively( table : TFDTable; dname : string; idsarr : tintegerdynarray ): boolean; forward;

//Attractors

function SetUpData( k : byte; var i1, i2 : integer ): boolean;
begin
result := false;
 try

    //---------------------------------------------------

    if currentdataname = projectname then // multisample
    begin

      if not PrepMultiSampleForDetection then exit;

      i1 := 0;
      i2 := 0;

    end
    else
    case k of

       0 : begin // only the currentdataname:
            i1 := ssldatanames.IndexOf( currentdataname );
            i2  := i1;
           end;

       1 : begin // all dnames beginning with the current
              i1 := ssldatanames.IndexOf( currentdataname );
              i2   := ssldatanames.count-1;
           end;

       2 : begin
            i1  := 0; // all dnames; from first to last
            i2   := ssldatanames.count-1;
           end;

      // 3 : currdname := projectname; // only the full multisamle file

    end;

except
  exit
end;
result := true;
end;

function MastMaxFreq : integer;
var i : integer;
begin
try
result := -1;

 for I := 1 to nmast do
   if mastarr[ i, cn ] > result then
     result := mastarr[ i, cn ];

except
 exit
end;
end;


function tmainform.Initmastarr : boolean;
var i, j : integer;
begin
result := false;
try

//   finalize( masttemp );
   finalize( mastarr );
   finalize( mastex );
   finalize( mastfreqdir );

   nmast   := nprim;
   nextras := 0;

 {  for I := 1 to nmast do
     if length( mpsample[ i-1 ] ) <= 0 then
      nmast := nmast * 1; }

   setlength( mastarr,     cmaxmastarr );
   setlength( mastfreqdir, cmaxmastarr );
 //  setlength( mastextras,  maxmastarr );

   mastarr[ 0, cid  ] := -maxint;

   for I := 1 to nmast do
   begin

     mastarr[ i, cid  ] := i;

     mastarr[ i, cidleft  ] := -1;
     mastarr[ i, cidright ] := -1;

     mastarr[ i, cbser ] := i-1;
     mastarr[ i, ceser ] := i-1;

     if mpsample[ i-1 ] = nil
      then mastarr[ i, cn ] := 0
      else mastarr[ i, cn ] := length( mpsample[ i-1 ] );

     if not tomppdir( mastarr[ i, cn ], i, mastfreqdir ) then
     begin
       j := i;
       exit;
     end;

     if mastarr[ i, cn ] <= 0 then
       for j := 0 to high( mastarr[ i ] ) do
         mastarr[ i, j ] := -9;

     mastarr[ i, clev ] := 0;
     mastarr[ i, clev ] := 0;

     mastarr[ i, clen ] := 1;
     mastarr[ i, clen ] := 1;

   end;

   if not MastCheckserlengths then exit;

   if MlenMppser( mpsample ) <> MastMaxFreq then
   begin
    i := i * 1;
    exit;
   end;

except
 exit;
end;
result := true; ;
end;


function Initbp : boolean;
var i, j :integer;
begin
result := false;
try

 if not freebp( 0 ) then exit;  // ???

 if not InitPrimFreqs22 then exit; // ????

 for i := 1 to nprim do  // ???
   if bp[ i ] = nil
     then j := j * 1;


except
 exit
end;
result := true;
end;

function tmainform.GetInputParameters( ): boolean;
begin
result := false;
try

  if not SearchParamTable2Arr( searchparmarr ) then exit;

  qxminab    := searchparmarr[ 0 ];
  minsamples := searchparmarr[ 1 ];
  qxsigncrit := searchparmarr[ 2 ];
  maxlevel   := searchparmarr[ 3 ];
  qxmind     := searchparmarr[ 10 ];

 { qxkind, : integer;
  qxdaniel    : boolean;   }

 // qxkind     := spinedit1.Value;

  nprim      := length( mpsample );  // ??

  PrimserMaxlen := MlenMppser( mpsample );

//  maxlevel := levelspin.Value;

 // qxdaniel := cbdaniel.Checked;

//  minsamples := //round( nallsamples * ( strtoint( edminprc.text ) / 100. ));

except
 exit
end;
result := true;
end;

function Initfreqserdir( const x : tmpp; var serfreqdir : tmpp ) : boolean;
var i :integer;
begin
result := false;
try

   finalize( serfreqdir );
   for i := 0 to nseries-1 do
      if not tomppdir( length( x[ i ] ), i, serfreqdir ) then exit;

except
 exit
end;
result := true;
end;


function TMainForm.Detection( norm, currfromall : byte ) : boolean;
var ii, first, last, kkk : integer;
  swlevel : tstopwatch;
begin
result := false;
try

 swn := tstopwatch.Create;

 // panel13.Show;

 // panel12.Hide;

//  if not openbase then exit;

 //--------------------------------------------
// create two bitmaps for all ( i, j ) pairs of series; i= 0..n, j = 0..n {n=20.000]

  if not setupdata( currfromall, first, last ) then exit;

 // currdname := currentdataname;

  for ii := first to last do // spins through all datanames
  begin

    dm.basetable.recno := ii+1;

    currdname := dm.basetable.fieldbyname('dataname').AsString;

    if currdname <> ssldatanames[ ii ] then exit;

  //  formresize(self);  //  ???

    if bmx <> nil then
     bmx.Free;

    bmx := tbits.Create; // tested not significant = true
    bmx.size := bmsquare * bmsquare ; //400000000; // 20.000 power 2

    nprim        := -1;
    nseries      := -1;
    nallsamples  := -1;
    maxserlength := -1;
    finalize( mpsample );
    finalize( mpsegs );

    if currentdataname <> projectname then  // multisample:
        if not PrepSingleSampleForDetection( ii ) then exit;

    if not MppPosiveOrZero( mpsample ) then
     begin
       showmessage( 'not MppPosiveOrZero( mpsample )' );
       exit;
     end;

     nprim   := length( mpsample ); // remains constant

     nseries := length( mpsample ); // NB !!!! before adding series

     totunsign := 0;

     nallsamples  := length( MPsegs[ 0 ] ) - 1;

     maxserlength := GetMaxSerLengthMpp( mpsample, length( mpsample ));

   //=======================================================
   // -- init bp:

   Initbp;

   // end int bp
   //=======================================================


//   if not InitCountercharts then exit;

 (*  if fileexists('asdf') then  // ???
    with listbox2 do
     items.loadfromfile('asdf');} // ????? *)

   //  if not InitBitmap( bm, 5000 ) then exit;  //testing; declare the bitmap elsewhere,...

   if not GetInputParameters then exit;

   if not Initfreqserdir( mpsample, serfreqdir )  then exit;

   // Showsamplefreqchart;

    if not Initmastarr then exit;

 //   label10.Caption := 'Normal start nmast=' + inttostr( nmast );

      //AddLogHeading;

 //   StartLog( inttostr( norm ) );

 //   if not InitlevelbylevelCounters then exit;

    //serpairs:
   { finalize(  SerPairs );
    setlength( SerPairs, nseries+1, nseries +1 );
    if not InitByteSquare( SerPairs, 0 ) then exit;
    if Get2dByteSum( SerPairs ) > 0 then
    begin
      showmessage('Get2dByteSum( SerPairs ) > 0');
      exit;
    end;}
    //end serpairs

    swlevel := tstopwatch.Create;

    swn.Reset;
    swn.start;
    dur := 0;

    currlevel := 0;
    nXXdistdynser := 0;

   //--------------------------------------------------

    repeat

       swlevel.Reset;
       swlevel.Start;

       inc( currlevel );

       mastlevelarr[ currlevel ] := nmast;

       lastnmast := nmast;

       levelmaxysers := -1;
       iymax         := -1;

       if not MastMpsamleCheck then exit;

    //  if not SpreadCPULoads( cpucount, rowlen ) then exit;

       kkk := round( intpower( lastnmast, 2 ));
       rowlen := kkk div cpucount; // ncpus = nrows.

         // Sequential or Parallel search
        case norm of
          0 : if not newnormsearch then exit;   // CI search
          1 : if not parasearch22 then exit;   // CI search
        end;

        swlevel.Stop;
       // if not tocountercharts( swlevel ) then exit;

      until ( currlevel >= maxlevel ) or ( nmast = lastnmast ) ;

      swn.Stop;
      dur := swn.ElapsedMilliseconds;
     // label25.Caption := 'Duration= '+ inttostr( dur );


 //Detection finished ==================================================

 // Output results:

     setlength( mastarr, nmast+1 );

     {$MESSAGE WARN 'Mast2Bp function undefined - call commented out'}
     // if not Mast2Bp then exit;

     if not outGenData( currdname ) then exit;

     application.ProcessMessages;

  //   if not OutPutResults then exit;

   {  panel12.show;
     application.ProcessMessages; }

     showmessage('end');

  end;

except
 exit;
end;
result := true;
end;


procedure TMainForm.SelectionGridCellClick(Column: TColumn);
begin
column.Field.DataSet.Edit;

column.Field.Value := true;

end;

procedure Tmainform.formdestroy( sender : tobject );
begin
 CloseMidiOut;
end;

function SelectIdsByStateInclusion( serseltype, insideoutside : integer; x : tdyndouble_series; pocc, crit : extended): boolean;
var id, k, k1, k2 :integer; y : tdyndouble_series;
begin
result := false;
try

  for id := nprim+1 to nnodes do
  // if i <> currentid then  //!!!!!!
//   if bp[ i ]^.selected then
   begin
       // count and test beginnings of each pattern within current pattern:

     case serseltype of

       0 : begin  // begin

              k := npointsinintervalseries( bp[ id ]^.b_ser, x );

              if insideoutside = 1
               then k := bp[ id ]^.n - k;

              with bp[ id ]^ do
                selected := GeneralTestESBPCSDaniel( bp[ id ]^.n, k, pocc ) <= crit;

              {if bp[ i ]^.selected
               then showmessage('selected:' + inttostr( i ));}

       end;

       1 : begin // end

              k := npointsinintervalseries( bp[ id ]^.e_ser, x );

              if insideoutside = 1
               then k := bp[ id ]^.n - k;

              with bp[ id ]^ do
                selected := GeneralTestESBPCSDaniel( bp[ id ]^.n, k, pocc ) <= crit;

       end;

       2 : begin // or

              k1 := npointsinintervalseries( bp[ id ]^.b_ser, x );
              if insideoutside = 1
               then k1 := bp[ id ]^.n - k1;

              k2 := npointsinintervalseries( bp[ id ]^.e_ser, x );
              if insideoutside = 1
               then k2 := bp[ id ]^.n - k2;

              with bp[ id ]^ do
                selected :=
                ( GeneralTestESBPCSDaniel( bp[ id ]^.n, k1, pocc ) <= crit ) or
                ( GeneralTestESBPCSDaniel( bp[ id ]^.n, k2, pocc ) <= crit );

       end;

       3 : begin // and

           bp[ id ]^.selected := false;

          // if ( length( x[0] ) = 1 ) and ( bp[ id ]^.n = 3 ) then
          // begin

              y := DoubleSeriesOfId( id );

              k := Nintervalsinintervals( y, x );

              with bp[ id ]^ do
               if k <= 0
                then selected := false
                else selected := GeneralTestESBPCSDaniel( n, k, pocc ) <= crit;

           // end;

       end;
     end; //case

   end;

except
 exit
end;
result := true;
end;

function GetMinMaxAttractors( var xminattractors, xmaxattractors : integer ) : boolean;
var i, nn, k :integer;
begin
result := false;
try

 xminattractors := maxint;
 xmaxattractors := -maxint;

 for i := 0 to High( attractormat[ 0 ] ) do
   begin

     nn := 0;
     for k := 0 to High( attractormat ) do
       inc( nn, attractormat[ k, i ] );

     if nn > xmaxattractors then xmaxattractors := nn;

     if nn < xminattractors then xminattractors := nn;

   end;

except
 exit
end;
result := true;
end;

function AttractorMat2Table : boolean;
var i, j, id, nn, k :integer;
begin
result := false;
try

 with dm.AttractorStatesTable do
 begin
   for i := 0 to High( attractormat[ 0 ] ) do
   begin

     id := i + nprim + 1;

     nn := 0;
     for k := 0 to High( attractormat ) do
       inc( nn, attractormat[ k, i ] );

     if nn > 0 then
     begin

       append;

       edit;

       fields[0].asinteger := id;
       fields[1].asinteger := bp[ id ]^.n;
       fields[2].asinteger := bp[ id ]^.len;
       fields[3].asinteger := nn; // n attractors

       for j := 0 to High( attractormat ) do
        fields[ j+4 ].asinteger := attractormat[ j, i ];

     end;
   end;

   append;
   edit;

   for j := 0 to High( attractormat ) do
      fields[ j+4 ].asinteger := suminteger( attractormat[ j ] );

     fields[0].value := 0;
     fields[1].value := 0;
     fields[2].value := 0;
     fields[3].value := 0;

   first;
 end;
except
 exit
end;
result := true;
end;

function TMainForm.GetSersInStates: boolean;
var i, j, id, T, nattactorstates, nattractedids : integer;
 narr, marr : tintegerdynarray; list : tstringlist; xcrit : extended;
begin
result := false;
try

 list := tstringlist.Create;
 for j := 0 to nprim-1 do // count b_e states, up state list
  if isbegindelimiter( eventtypelist[ j ] ) then
   list.Add( statenameofBorE( eventtypelist[ j ] ));

 finalize( attractormat );
 setlength( attractormat, list.Count, nnodes-nprim );

 for i := 0 to High( attractormat ) do
    for j := 0 to High( attractormat[ i ] ) do
      attractormat[ i, j ] := 0;

 for i := nprim+1 to nnodes do
  bp[i]^.selected := true;

 T := fgetobstime;

 for j := 0 to list.Count-1 do // for each EventType B_E state series:
  begin

    if not GetDoubleSerofEtname( list[ j ], stateseries ) then
       begin
         showmessage( 'Skipped: ' + list[ j ] )
       end
       else
       begin

          pocc := SumDoubleSeries( stateseries ) / T;

          if grinsideoutside.ItemIndex = 1 then
          begin
           pocc := 1 - pocc;
          end;

          xcrit := strtofloat( edattractorsign.Text );

          if not SelectIdsByStateInclusion( rgAnOrBoth.ItemIndex, grinsideoutside.ItemIndex,
                   stateseries, pocc, xcrit ) then
          begin
            showmessage( 'Skipped: ' + list[ j ] )
          end
          else
          begin

            // update MAT:
            try
              for id := nprim+1 to nnodes do
                if bp[ id ]^.selected
                 then attractormat[ j, id-nprim-1 ] := 1;

            except
             // showmessage('error q');
              exit
            end;

          end;
       end;

end;
nattactorstates := 0;
nattractedids   := 0;

{comboattracted.Clear;
comboattractors.Clear;

finalize( w );

for j := 0 to High( attractormat ) do
begin

  k := 0;

  for i := 0 to High( attractormat[ j ] ) do
    if attractormat[ j, i ] = 1 then
    begin
      if not AddIntIfNew( w, j ) then exit;
      inc( k, attractormat[ j, i ] );
    end;

  if k > 0 then
  begin
    inc( nattactorstates );
    comboattractors.items.Add( list[ j ]);
  end;

end;

for i := 0 to high( w ) do
   with comboattracted do
     items.Add( inttostr( w[ i ] + nprim + 1 ) );

with lbnattractors do
 begin
  caption := '';
  caption := caption + inttostr( nattactorstates );
 end;

 with lbattracted do
 begin
  caption := '';
  caption := caption + inttostr( comboattracted.Items.Count );
 end;

//-----------------------------------------------------
}
if not GetMinMaxAttractors( minattractors, maxattractors ) then exit;

edminattractors.Text := inttostr( minattractors );
edmaxattractors.Text := inttostr( maxattractors );

if not createAttractorStatesTable( list )then exit;
if not AttractorMat2Table then exit;

except
 exit
end;
result := true;
end;



// end attractors

procedure hideshowprog;
begin
  fshowprogress.Hide;
end;

procedure TMainForm.History1Change(Sender: TObject);
var i: integer;
begin

  with Reopen1 do
  begin
    Clear;
    for i:= 0 to History1.Count-1 do
    begin
      Add(TMenuItem.Create(self));
      with Items[Count-1] do
      begin
        Caption := '&' + IntToStr(i) +' '+ History1.Items[i];
        Tag := i;
        OnClick := GenericReopenClick
      end;
    end;
    Enabled := Count > 0;
    // Add linebreak
    Add(TMenuItem.Create(self));
    Items[Count-1].Caption := '-';
    // Add 'Clear History'
    Add( TMenuItem.Create(self) );
    with Items[Count-1] do
    begin
      Caption := 'Clear History';
      Tag := -1;
      OnClick := GenericReopenClick;
    end;
  end;
end;

procedure TMainForm.GenericReopenClick(Sender: TObject);
begin
  if TMenuitem(Sender).Tag > -1 then
  begin
    OpenProject2014( History1.Items[ TMenuitem(Sender).Tag ] )
  end
  else
  begin
    if MessageDlg('Are you sure you want to clear the history list?',
       mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;
    History1.Clear;
    Reopen1.Clear;
  end;
end;

function TMainForm.VVTabsentWarning( ): boolean;
var i, j :integer;
begin
result := false;
try

  if not fileexists( 'vvt.vvt' ) then
   begin
     showmessage( 'User provided category file VVT.VVT not found -- project can not be opened.');
     fvvtwarningmessage := tfvvtwarningmessage.create(self);
     fvvtwarningmessage.ShowModal;
     freeandnil( fvvtwarningmessage );
    exit
   end;

except
 exit
end;
result := true;
end;

procedure TMainForm.FileNew(Sender: TObject);
begin
try

 sdproject.Title := 'New Project..';

 with sdproject do
  if execute then
  begin

    projectname := justnameS( filename );

    if length( projectname ) > maxprojectnamelength then
    begin
     showmessage('Project name must not exceed ' + inttostr( maxprojectnamelength ) + ' characters');
     exit;
    end;

    projectpath := extractfilepath( filename );
    setcurrentdir( projectpath );
    createdir( 'sysdir' );
    syspath := addbackslashs( projectpath ) + 'sysdir';
  end;

  if not CloseProjectTables then exit;
  if not VVTabsentWarning then exit;

  if not OpenVVT then exit;

  if fileexists( 'base.dat' ) then
     if MessageDlg('Only one project per directory. This directory already contains one. Overwrite it?',
        mtConfirmation, mbYesNoCancel, 0) = mrNo then exit;

//  if not CreateBase then exit;

  if not OpenBase then exit;

  if not RawDataImport then exit;

  fshowprogress.hide;

  ShowTopPageControl( FileParameterSheet );

  fileparameterpagecontrol.activepage := DataParametersSheet;

  DisOrEnableTopMenuItems;

  datanamegrid.DataSource    := dm.BaseTableSource;
  dataparamgrid.DataSource   := dm.BaseTableSource;
  searchparamgrid.DataSource := dm.BaseTableSource;

  With dm.basetable do
      if controlsdisabled then
        enablecontrols;

  datasetcontrol.show;

  dm.BaseTable.First;
  if not (ssldatanames = nil) or (ssldatanames.Count = 0 ) then
     currentdataname := ssldatanames[0];

  fshowprogress.hide;

    ShowTopPageControl( FileParameterSheet );

    fileparameterpagecontrol.activepage := DataParametersSheet;

    DisOrEnableTopMenuItems;

    datanamegrid.DataSource    := dm.BaseTableSource;
    dataparamgrid.DataSource   := dm.BaseTableSource;
    searchparamgrid.DataSource := dm.BaseTableSource;

    With dm.basetable do
      if controlsdisabled then
        enablecontrols;

    datasetcontrol.show;

    screen.Cursor := crdefault;

(*  Hideall;

  datasetcontrol.show;

  DisOrEnableTopMenuItems;

  ClearAllStatusPanels;

//  serialtime1.Checked := false; //??

  ReferencePageControl.TabIndex := 0;

  sdproject.InitialDir := projectpath;

  screen.cursor := crhourglass;

    setcurrentdir( projectpath );

    UpDateHistory( self, filename );

    projectinifile := filename;
    projectname    := justnameS( filename );

    //if not OpenVVT then exit;

    if not CreateNewProject then exit;

    //frfreqchart1.Clear; // Berlin
    //frfreqchart1.hide;

    dm.BaseTable.EmptyTable;

    project1.Enabled := true;
    dataimport1.Enabled  := true;
    mainform.caption := 'Project: ' + projectname + '.tpf' ;

    export1.Enabled                               := vvtclassnames.count > 0;
    RemoveSelectedDataname1.Enabled               := false;
    RemoveDerivedFiles1.enabled                   := false;


   finally

    toppagecontrol.hide;
    if vvtclassnames.count > 0 then
    begin
    { showtoppagecontrol( referencetablesheet );
     referencepagecontrol.activepage := categorytablesheet;

     referencePageControl.OnChange(self);   }
    end;

    DisOrEnableTopMenuItems;

   { if SearchParamTable2Arr( currentsearchparameters ) then
     frsetsearchparam1.SearchParam2Interface( currentsearchparameters ); }

    sbpagecontrol2.Enabled := true;

    DataImport1.Enabled := true;

    dm.BaseTable.EmptyTable;

    screen.cursor := crdefault;

  end;
  end;
  *)

except
 exit
end;
end;

function Tmainform.ShowPatternDiagram( id : integer ) : boolean;
begin
result := false;
try

  if not inrange( id, 1, nnodes ) then exit;

  currentonly   := true;
  //redrawdiagram := true;

  DisOrEnableSpinEdit( true );
  idedit.Text := inttostr( id );
  ideditdblclick(self);
  diagrams.Click;

except
 exit
end;
result := true;
end;


(*
  procedure TMainForm.ShowPatTree1Click(Sender: TObject);
  begin
     if fileexists( 'vvt.vvt' ) then
        ThemeGrid1.LoadContentFromFile('vvt.vvt', True)
        else showmessage('vvt.vvt' + ' not ');

      with myttree11 do
      begin

      // etfilename   := 'etlist.txt';

      // treefilename := ''; //'pattree.txt';

      ThemeGrid := themegrid1;

       execute;

       myTTree11.Width := diapanel.Width div 2;

   //    myTTree11Resize(self);

      end;
  end;

*)
procedure TMainForm.ShowProgress1Click(Sender: TObject);
begin
showprogress1.Checked := not showprogress1.Checked;
showprogressvar := showprogress1.Checked;
end;

procedure TMainForm.ETcomboSelect(Sender: TObject);
var ix, id, icolor : Integer; simpleser: tintegerdynarray; s: string;
begin
{with colordialog1 do
 if execute then
  selectedcombo.items.Add( etcombo.SelText );

 ix := eventtypelist.IndexOf( etcombo.SelText ) + 1;}

//--


if etcombo.ItemIndex = -1 then exit;

try
 with etcombo do
 begin

   s := Items[ ItemIndex ];
   with ColorDialog1 do
    if execute then
    begin

      id := eventtypelist.indexof(s) + 1;
      if not SerId2DynIntarr(bp[id]^.b_ser, simpleser) then exit;

      if selectedcombo.Items.indexof(s) = -1 then
      begin
        selectedcombo.Items.Add(s);
        AddColor(etcolorlist, color);
      end
      else
      begin
        icolor := selectedcombo.Items.indexof(s);
        etcolorlist[icolor] := color;
      end;

      // if not AddMultipleVerticalLines( chart2, simpleser, etcolorlist[ high( etcolorlist ) ] ) then exit;

      btClearSel.enabled    := selectedcombo.Items.Count > 0;
      selectedcombo.enabled := selectedcombo.Items.Count > 0;


    if btClearSel.enabled then
    begin
      if zzchart.visible then
        if not ShowEtOccLines( zzchart, selectedcombo.Items, etcolorlist) then exit;

      if zzoccchart.visible then
        if not ShowEtOccLines( zzoccchart, selectedcombo.Items, etcolorlist ) then exit;

    //   if frexongraph1.visible then
    //     if not ShowEtOccLines(frexongraph1.ExonChart, selectedcombo.Items, etcolorlist) then exit;

      end;
    end;
    end;
finally
  finalize(simpleser);
end;

end;

procedure TMainForm.etgridCellClick(Column: TColumn);
begin
if ( column.index > 0 ) and ( column.index < 4 ) then
if dm.EventTypeTable.active and (not dm.EventTypeTable.isempty ) then
begin

  dm.EventTypeTable.Edit;
  if column.Field.Value = 'Y'
   then column.Field.Value := 'N'
   else column.Field.Value := 'Y';
  dm.EventTypeTable.post;

end;
end;

function TMainForm.EtProjectChartAndMemo : boolean;
begin
result := false;
try
  if (not dm.eventtypetable.Active ) or ( dm.eventtypetable.isempty ) then exit;
  if not EtProjectFreq2Array( etchartarr ) then exit;
   with frfreqchart2 do
   begin
    if not ETprojectFreqChart( DBChart1, listbox1 )  then exit;
  end;
except
 exit
end;
result := true;
end;

function NFilesInProject : Integer;
begin
result := -1;

 with dm.basetable do
 begin
   if not active then exit;
   refresh;
   result := recordcount;
 end;

end;

procedure TMainForm.UpDateHistory( Sender: TObject; fname : string );
begin

 with history1.Items do
     if indexof( fname ) = -1 then
      add( fname );

 History1Change(self );

 // legacy properties storage save removed;

end;

function TMainForm.OpenProject2014( filnam : string ): boolean;
var i, j :integer;
begin
result := false;
try

  datasetcontrol.show;

  Hideall;
  if not DisOrEnableTopMenuItems then exit;

  ClearAllStatusPanels;

  if not CloseProjectTables then exit;

  ReferencePageControl.TabIndex := 0;

  try

        clearallstatuspanels;

        projectname := justnameS( filnam );

        projectpath := extractfilepath( filnam );

        setcurrentdir( projectpath );

        syspath := addbackslashs( projectpath ) + 'sysdir';

        UpDateHistory( self, filnam );

        projectinifile := filnam;

        if not fileexists( 'vvt.vvt' ) then
        begin
           showmessage( 'User provided category file VVT.VVT not found -- project can not be opened.');
           fvvtwarningmessage := tfvvtwarningmessage.create(self);
           fvvtwarningmessage.ShowModal;
           freeandnil( fvvtwarningmessage );
           exit
        end;

        if not OpenBase then
         if ( not CheckBaseTableVersion ) then
         begin
          showmessage('Automatic update failed. Project must be regenerated.');
          halt;
          exit
         end;

        if not OpenExistingProject then exit;

        if SearchParamTable2Arr( currsearchparam ) then
         if not frsetsearchparam1.SearchParam2Interface( currsearchparam ) then exit;

        project1.Enabled := true;
        dataimport1.Enabled  := true;
        mainform.caption := 'Project: ' + projectname;

        //if not DisOrEnableTopMenuItems then exit;

        with dm.BaseTable do
        begin
         if isempty then exit;
         indexfieldnames := 'dataname';
         first;
         if not Getdata( 255, true ) then exit ;
        end;

        if not EtProjectChartAndMemo then exit;

    finally

      export1.Enabled := vvtclassnames.count > 0;
      RemoveDerivedFiles1.Enabled     := dm.BaseTable.Active and ( not dm.BaseTable.IsEmpty );
      RemoveSelectedDataname1.enabled := dm.BaseTable.Active and ( not dm.BaseTable.IsEmpty );

      DisOrEnableSpinEdit( true );

      ShowTopPageControl( fileparametersheet );
      fileparameterpagecontrol.ActivePage := searchparametersheet;

      if SearchParamTable2Arr( currsearchparam ) then
       frsetsearchparam1.SearchParam2Interface( currsearchparam );

      With dm.basetable do
       if controlsdisabled then  enablecontrols;

      sbpagecontrol2.Enabled := true;

      toppagecontrol.Enabled := true;

 //     dm.BaseTable.first;

      DisOrEnableTopMenuItems;

      DataImport1.Enabled := true;

    end;

except
 exit
end;
result := true;
end;

function Tmainform.myTTree11GetMaxShapeWidth(Sender: TObject) : tpoint;
var i, j, k, w : integer;  s, comma : string; rq : trect; temp : TvvtGridList;
begin
result.X := -1;
result.Y := -1;
try

myTTree11.canvas.font.size := TerminalLabels.Position;

k := 0;
w := 0;
with myTTree11, canvas do
 begin

  for I := 0 to PatternLabels.Count-1 do
    begin

        temp := ThemeGrid1.CSVTovvtGridData( PatternLabels[ i ] );

        k := 0;
        w := 0;
        for j := 0 to high( temp ) do
          begin
//            s := temp[ j ].value;

            myTTree11.Canvas.Font.style := [fsbold];

            comma := ',';
            if j = high( temp ) then
             comma := '';

            k := k + textwidth( temp[ j ].value );

            if w < textheight( temp[ j ].value ) then
             w := textheight( temp[ j ].value );

          end;

    end;
 end;

except
  exit
end;
result.x := k;
result.Y := w;
end;

procedure TMainForm.myTTree11MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
var node: TTreeNode;
begin
  node := myTTree11.GetNodeAt(X, Y);
  if node <> nil then
    myTTree11.Selected := node;
end;

procedure Tmainform.myTTree11AfterDraw(Sender: TObject);
var i{, kk} : integer;
begin

//if not getidofalts( bp[ currentid ] ) then exit;

if not myTTree11.RenderTerminalLabels() then
  showmessage('RenderTerminalLabels failed');

qlist.clear;
{if not getidofalts( bp[ currentid ] ) then
      showmessage('getidofalts failed');}
//kk:= qlist.Count;

with myttree11 do
 with canvas do
  begin
    // font.style := [fsbold];
   font.color := clblack;
   font.size  := 10;
  for i := 1 to High( LevelPoints ) do
   textout( LevelPoints[ i ]-20, height - textheight( '7' ) - 2, inttostr( i ) );
  end;

end;


procedure TMainForm.myTTree11DblClick(Sender: TObject);
var i : integer; root: branch;
begin
 with myTTree11 do
 for i := 0 to PatternRoot.level do
 begin
  currlev := i;
  root := PatternRoot;
  ApplyConnectionColors( root, clblack, clblack );
 end;
end;

procedure tmainform.myTTree11Resize(Sender: TObject);
var i, k : integer; pxy : tpoint; // maxnodewidth : integer;
begin

 if myttree11.getdisamb = nil then exit;

 myTTree11.TargetChart := zzchart;

 if not myTTree11.BuildTreeView then exit;

 myTTree11AfterDraw(self);

end;

procedure TMainForm.myTTree11Click(Sender: TObject);
var
  node: TTreeNode;
  b: branch;
  i, id, k1, k2: integer;
  p: TPoint;
begin
  node := myTTree11.Selected;
  if node = nil then
    Exit;
  b := branch(node.Data);
  if b = nil then
    Exit;

  currselid := b^.id;
  if currselid <= nprim then
    Exit;

  k1 := NPatPrimIdsBeforeX(currentid, currselid);
  k2 := NPatPrimIdsBeforeX(currselid, bp[currselid]^.idright);
  currterminal := k1 + k2 + 1;

  with ftuplecombo.TupleSelCombo do
  begin
    Clear;
    Items.Add(IntToStr(nnodes));
    for i := 2 to tupleslist[currselid, 0] do
    begin
      id := tupleslist[currselid, i];
      if id <= nprim then
        Items.Add(eventtypelist[id - 1])
      else
        Items.Add(IntToStr(id));
    end;
  end;

  p := Mouse.CursorPos;
  p := Self.ScreenToClient(p);
  ftuplecombo.Left := p.X;
  ftuplecombo.Top := p.Y;
  ftuplecombo.Show;
end;

function TMainForm.Series2zzChart( serid, y : integer ): boolean;
var i, nw : integer; z : array[ 0..12 ] of TSeriesPointerStyle;
colors : array[ 0..15] of tcolor;
begin
result := false;
 try

   nw := 0;
   for I := 0 to 15 do
   begin

     if not Inrange( i, 8, 11 ) then
     begin

      z[ nw ] := TSeriesPointerStyle( i );
       inc( nw );

     end;

     colors[ i ] := tcolor( i );

   end;

   with zzchart do
   begin

    tupleseries[ nqq ] := tpointseries.Create(zzchart);
    addseries( tupleseries[ nqq ] );

    with tupleseries[ nqq ]  do
    begin

      clear;

      with tupleseries[ nqq ] do
      with pointer do
      begin
        style        := z[ nqq mod (nw - 1) ];
        HorizSize    := 4;
        VertSize     := 4;
        brush.Color  := clblack;//colors[ random(15) ];
        pen.Color    := clblack; //colors[ random(15) ];
      end;

      //color := clred;

      for i := 1 to nofser( serid ) do
         addxy( SerT( serid, i ), y );

      inc( nqq );

    end;

    refresh;

    application.ProcessMessages;
   end;


 except
   exit
 end;
result := true;
end;

function TMainForm.AllTupleSeries2zzchart( id : integer ) : boolean;
var i, idq : integer;
begin
result := false;
try

 if nqq > 0  then
 begin
   with zzchart do
    for I := 0 to nqq-1 do
    begin
       tupleseries[ i ].Clear;
       tupleseries[ i ].DisposeOf;
     end;
     update;
     application.ProcessMessages;
   end;

  nqq := 0;

  application.ProcessMessages;

  for I := 2 to tupleslist[ id, 0 ] do
  begin

   idq := tupleslist[ id, i ];

   if not Series2zzChart( bp[ idq ]^.b_ser, currterminal ) then
        showmessage('Series2xChart failed');
  end;

  application.ProcessMessages;
except
  exit;
end;
result := true;
end;

function TMainForm.BasetableOpenOrCreate: boolean;
begin
result := false;
try

    with dm.basetable do
    begin

      close;
      Connection := dm.FDConnection1;
      tablename    := 'base';

      if not ConnectionTableExists(dm.FDConnection1, tablename) then
       if not createbase then exit;

      if not active then
       open;

    end;


except
 exit
end;
result := true;
end;

function TMainForm.Openinterface : boolean;
var i : integer;
begin
result := false;

    MainSpinEdit.Value := 1;

  //  if not BPselection2SortedArr( nprim+1, high( bp ) ) then exit;

  if not GetSortIds22( nprim+1 ) then exit;


 // Hideall;

result := true;
end;

procedure TMainForm.FileOpen(Sender: TObject);
var i, w1 : integer; ss : string; vvtlist : tstringlist;
begin


   try

     sdproject.Title := 'Open Project...';

       with odproject do
       if execute then
       begin

         projectname := justnameS( filename );
         projectpath := extractfilepath( filename );
         setcurrentdir( projectpath );
         createdir( 'sysdir' );
         syspath := addbackslashs( projectpath ) + 'sysdir';

         if not CloseProjectTables then exit;
         if not VVTabsentWarning then exit;

         if not openbase then exit;

         datanamegrid.DataSource    := dm.BaseTableSource;
         dataparamgrid.DataSource   := dm.BaseTableSource;
         searchparamgrid.DataSource := dm.BaseTableSource;

         ShowTopPageControl( FileParameterSheet );
         fileparameterpagecontrol.activepage := DataParametersSheet;

         ClearAllStatusPanels;

         if not OpenVVT then exit;

        { if fileexists( 'base.dat' ) then
          if MessageDlg('Only one project per directory. This directory already contains one. Overwrite it?',
             mtConfirmation, mbYesNoCancel, 0) = mrNo then exit;   }

         //if not OpenProjectTables then exit;

         ReferencePageControl.TabIndex := 0;

         toppagecontrol.show;
         datasetcontrol.show;

      //   if not openbase then exit;

         if not dm.BaseTable.isempty then
         begin
          if not InAllData then exit;
         end
         else
         begin
          if not RawDataImport then exit;
         end;

         //-----------set first dataname:

         dm.BaseTable.First;
         currentdataname := dm.BaseTable.fieldbyname('dataname').asstring;
         dm.BaseTable.edit;

         {with ssldatanames do
          if IndexOf( currentdataname ) > -1 then
           nprim := samplesets[ IndexOf( currentdataname ) ].count
            else matets.Count; }

         if currentdataname = projectname then // multisample
         begin
           if not PrepMultiSampleForDetection then exit;
         end
         else
         begin
          if not PrepSingleSampleForDetection( ssldatanames.IndexOf( currentdataname )) then exit;
         end;

         setcurrentdir( syspath );
         if fileexists( currentdataname + '.bpf' ) and
            fileexists( currentdataname + '.ser' ) then
             if not inGenData( currentdataname ) then exit;

     {   for I := nprim+1 to High( bp ) do
          if NilBranchinPat( CopyBPtreeF( bp[ i ] ) ) then exit; }

         if ( EventTypeList = nil ) or ( EventTypeList.Count < 1 ) then exit;


     if length( mpsample[ 0 ] ) < 1 then exit;  ///??????

         if patternsfound then
             if not Openinterface then exit;

         if not DisOrEnableTopMenuItems then exit;

        // if not OpenProject2014( filename ) then exit;

         if not openbase then exit;

         datanamegrid.DataSource    := dm.BaseTableSource;
         dataparamgrid.DataSource   := dm.BaseTableSource;
         searchparamgrid.DataSource := dm.BaseTableSource;

         with dm.BaseTable do
          if ControlsDisabled  then
           EnableControls;

         Project1.Enabled    := true;
         Concatenate.Enabled := true;

         ShowTopPageControl( FileParameterSheet );

         fileparameterpagecontrol.activepage := DataParametersSheet;

         DisOrEnableTopMenuItems;

     if length( mpsample[ 0 ] ) < 1 then exit;  ///??????


         screen.Cursor := crdefault;

    end;

    except
     exit;
   end;

end;

function TMainForm.xxqqww( mincomponent, val : boolean ): boolean;
var list : tstringlist; s : string;
begin
result := false;
try

  if dm.basetable.recordcount > 1 then
  begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
  end;

  screen.Cursor := crhourglass;

  list := tstringlist.create;

  if SelectTopSubOrMinComponentPats( dm.mhstable, fsetscope.ScopeGr.ItemIndex, mincomponent, val ) then
   begin

     if not dm.mhsrandomtable.isempty then
      if not SelectTopSubOrMinComponentPats( dm.mhsrandomtable, fsetscope.ScopeGr.ItemIndex, mincomponent, val ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     if not UpdateBpSelection( dm.MHStable, currentdataname, true ) then exit;
     BPselection2SortedArr( nprim+1, nnodes );

     DisOrEnableSpinEdit( true );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

   end;

finally
 screen.Cursor := crdefault;
 freeandnil( list );
end;
result := true;
end;



procedure TMainForm.zzchartDblClick(Sender: TObject);
begin
  // Chart editor component was removed for Delphi 13 design-time compatibility.
  // Keep handler to avoid DFM/event churn; runtime chart editing can be reintroduced later.
end;

procedure TMainForm.zzchartResize(Sender: TObject);
begin

  myTTree11.Height := zzchart.Height;

  zzoccchart.LeftAxis.Visible := zzchart.LeftAxis.Visible;

etcombo.items.Assign(eventtypelist);
etcombo.Sorted := true;

end;
               
procedure TMainForm.zzchartpanelResize(Sender: TObject);
begin

 zzchartresize(self);

 application.ProcessMessages;

end;

procedure TMainForm.zztoppanelResize(Sender: TObject);
begin

zztopsplitter.Visible := false;

if zztoppanel.visible then
begin

 align := alclient;
 zzoccchart.LeftAxis.Visible := zzchart.LeftAxis.Visible;

//Draw Occchart:
 if candrawoccurrences then
   OccurrenceChartdraw;

 application.ProcessMessages;

 zztopsplitter.Visible := true;
end;

//myttree11resize(self);
end;

procedure TMainForm.zzTreepanelResize(Sender: TObject);
begin
  zzleftsplitter.Visible := zztreepanel.Visible;
end;

procedure TMainForm.zztreesplitterMoved(Sender: TObject);
begin
zzoccchart.width := zzchart.Width;
end;

procedure TMainForm.SelectSbupatternsOnlyClick(Sender: TObject);
begin
   if not dm.MHSRandomTable.IsEmpty then
     begin
       showmessage('NOTE: Any selections will be applied to random run results also.');
     end;

   xxqqww( false, true );
end;

Procedure TMainForm.GetMyHeapStatus;
begin
 fmemory := tfmemory.create(self);
 fmemory.showmodal;
 fmemory.Release;
end;

function TMainForm.EnablePatternItems: boolean;
begin
result := false;
try

 tools1.enabled            := true; // patternsfound and ispattern( currentid );

 currentpattern1.Enabled   := patternsfound and ispattern( currentid );
 patterns1.enabled         := patternsfound and ispattern( currentid );
 derived1.enabled          := patternsfound and ispattern( currentid );
 preferences1.Enabled      := patternsfound and ispattern( currentid );
 allsets.Enabled           := patternsfound and ispattern( currentid );
 selection1.enabled        := patternsfound and ispattern( currentid );
 analyze1.enabled          := selection1.enabled;
 //Syntax1.Enabled           := patternsfound and ispattern( currentid );
 symmetry1.enabled         := patternsfound and ispattern( currentid );

 //general.Enabled           := patternsfound and ispattern( currentid );

 btpattables.Enabled             := patternsfound and ispattern( currentid );
 btpatterndiagram1.Enabled       := patternsfound and ispattern( currentid );
 ShowAllMenuItem1.enabled        := patternsfound and ispattern( currentid );
 sbshowallpatterns.enabled       := patternsfound and ispattern( currentid );
 sbETsOrPatterns.Enabled          := patternsfound and ispattern( currentid );
 btshowvideo.enabled             := patternsfound and ispattern( currentid );

 with dm do
 begin
  sbshowpath.enabled             := patternsfound and PathTable.Active and (not PathTable.isempty );
  pathgraph.Enabled := sbshowpath.enabled;
 end;

 colbtn.Enabled                  := patternsfound;
 sb_markpattern.enabled          := patternsfound;
 sbshowallpatterns.Enabled       := patternsfound;
 sbmarkers.Enabled               := patternsfound;
 sbpreretro.Enabled              := patternsfound;

 sbcomposition.Enabled           := patternsfound;
 sbRandNorm.Enabled              := dm.DnameRandomRunInfoExists( currentdataname );
 btlengthdistribution.Enabled    := false;//patternsfound;

// pattern selection buttons:
 sbquantitativeselection.Enabled := patternsfound;
 sbcontentselection.Enabled      := patternsfound;
 sbstructuralselection.Enabled   := patternsfound;
 sbselectall.Enabled             := patternsfound;

// Marking patterns -----------------------------------------

 PatternMarking1.Enabled := patternsfound;

 if inrange( currentid, 1, nnodes ) then
   if not MarkedSetHintsEtc then
    showmessage('MarkedSetHintsEtc failed');

except
 exit
end;
result := true;
end;

function tmainform.DisOrEnableTopMenuItems : boolean;
begin
result := false;
try

{if dm.BaseTable.Active
 then showmessage( 'Base records=' + inttostr( dm.BaseTable.RecordCount )); }

// top menu items:

 SetDefaultPatternSorting1.Enabled  := nnodes > nprim;

 btpatterndiagram1.Enabled          := nnodes > nprim;

 project1.enabled                   := not dm.basetable.isempty;

 export1.Enabled                    := vvtclassnames.count > 0;
// dataimport1.Enabled                := dm.BaseTable.Active;

 sample1.enabled := dm.basetable.active and ( not dm.BaseTable.isempty );

 editx.enabled             := dm.BaseTable.Active and ( not dm.BaseTable.isempty );

 tools1.enabled            := dm.BaseTable.Active and ( not dm.BaseTable.isempty );
 search1.enabled           := dm.BaseTable.Active and ( not dm.BaseTable.isempty );
 sbsearch.Enabled          := dm.BaseTable.Active and ( not dm.BaseTable.isempty );

// raw data buttons:
 sbeventtimeplot.Enabled   := dm.BaseTable.Active and ( not dm.BaseTable.isempty );
 sbeventoccurrence.Enabled := dm.BaseTable.Active and ( not dm.BaseTable.isempty );

 MarkersandPrediction1.enabled := patternsfound;
 tcomposition1.enabled := patternsfound;

 if not EnablePatternItems then exit;

 DisOrEnableSpinEdit( patternsfound );

 disorenablecopy( false );
 disorenablesave( false );

 if dm.BaseTable.Active and ( not dm.BaseTable.isempty ) then
 begin
  if SearchParamTable2Arr( currsearchparam ) then
  if not frsetsearchparam1.SearchParam2Interface( currsearchparam ) then exit;
 end;

 with dm.basetable do
  Concatenate.enabled := active and ( recordcount > 1 );

 with dm.basetable do
  MergeAllDataSets1.enabled := active and ( recordcount > 1 );

 with dm.indepvarstable do
  ConcatenateByVariable.enabled := active and (recordcount > 1 );

except
 exit
end;
result := true;
end;



procedure TMainForm.dnamestogridClick(Sender: TObject);
  var
   strFiles: TStringDynArray;
   i: integer;
 begin
   strFiles := TDirectory.GetFiles(projectpath);
   for I := 0 to High( strFiles ) do
    if extractfileext( strFiles[ i ] ) = '.txt' then
      dm.BaseTable.AppendRecord( [ ChangeFileExt(ExtractFileName( strFiles[ i ] ), '') ] );

   dm.BaseTable.open;
   dm.BaseTable.enablecontrols;
 end;

procedure TMainForm.Dognut1Click(Sender: TObject);
var i : integer; x, w : tstringlist;
begin
if not fileexists( 'intervallist.cir' ) then exit;

hideall;
donutchart.Align := alclient;

x := tstringlist.Create;
x.LoadFromFile('intervallist.cir');
if x.count < 2 then exit;

w := tstringlist.Create;

with donutchart do
begin

  leftaxis.Minimum := 0;
  leftaxis.Maximum := 1;

  i := 0;
  if not MyExtractTokens( x[ i ], tab, w ) then exit;

  {observation period:}
  bottomaxis.Minimum :=  strtoint( w[ 0 ] );
  bottomaxis.Maximum :=  strtoint( w[ 1 ] );

  for I := 1 to x.count-1 do
  begin

     if not MyExtractTokens( x[ i ], tab, w ) then exit;

     if w.Count = 1
      then series4.AddNull( strtoint( w[ 0 ] ))
      else
      begin
       series4.AddPie( strtoint( w[ 0 ] ), w[ 1 ], strtoint( w[ 2 ] ) );
      end;

  end;

end;

donutchart.Show;
with donutchart do
begin
  series4.Addnull( 100 );
  series4.AddPie( 300, 'first', clyellow);
  series4.Addnull( 20 );

  series4.AddPie( 200, 'second', clyellow);
  series4.Addnull( 10 );

  series4.AddPie( 500, 'third', clblue);
  series4.Addnull( 50 );

  series4.AddPie(   50, 'fourth', clred);
  series4.Addnull(   5 );

  series4.AddPie(  100, 'fifth', claqua);
  series4.Addnull(  20 );

  series4.AddPie(  100, 'sixth', clred);
  series4.Addnull(  15 );

  series4.AddPie(  300, 'seventh', clblue);
end;
end;

procedure TMainForm.DisEnableSearch( v : boolean );
begin
 search1.Enabled  := v;
 sbsearch.Enabled := v;
 stopprocessing   := v;
end;

procedure TMainForm.WhenETsOnly;
begin
 search1.Enabled    := false;
 sbsearch.Enabled   := false;
 stopprocessing     := false;
 //general.Enabled    := false;
 selection1.Enabled := false;
 analyze1.Enabled   := false;
 //syntax1.Enabled    := false;
 symmetry1.Enabled  := false;
 currentpattern1.Enabled := false;
 preferences1.Enabled    := false;
 //tools1.Enabled          := false;
end;

procedure TMainForm.XAxisToggle1Click(Sender: TObject);
begin
 zzoccchart.BottomAxis.Visible := not zzoccchart.BottomAxis.Visible;
end;

procedure TMainForm.FontColor1Click(Sender: TObject);
var i : integer;
begin
with colordialog1 do
if execute then
{with statictree do
  for I := 0 to shapes.Count-1 do
   shapes[ i ].Font.color := colordialog1.Color;  }
end;


procedure TMainForm.FormCreate(Sender: TObject);
var s : string;
begin

OpenMidiOut( self );

randomize;

//  markercritedit.Text := '80';
  markerpercentcrit   := -1;

  ThemeIniFileName := extractfilepath( paramstr( 0 )) + 'Theme.ini';
  ThemeIniFile     := TIniFile.Create( ThemeIniFileName );
  //OvcComponentState1.RestoreState;

 { legacy properties storage autoload := false;
  legacy properties storage SkipNotFoundComponents := true;  }

  pdisambiguated := nil;

  statictree := myTTree11;

  candrawstatictree  := false;
  candrawconnections := false;
  candrawoccurrences := false;

 // toppagecontrol.hide;

  hideall;

  DataSetControl.Align  := alleft;

  frpattables1.Align  := alclient;
//  chartframe1.Align := alclient;

  expand := true;

  InitializeFR( frcurrent );

 // legacy properties storage load;
  history1change(self);

end;

procedure TMainForm.HideFrpatternviewer;
begin
{frpatternviewer1.hide;
with frpatternviewer1 do
begin
  mediaplayer1.close;
  timer2.Enabled := false;
 end;}
end;

procedure TMainForm.HideFrnetwork;
begin
 frnetwork1.hide;
 with frnetwork1 do
 begin
   hideallhere;
 end;

end;

procedure TMainForm.HideFrames;
begin

//  frpredict1.Hide;

//  frmarkers1.hide;

//  frxyzvic1.Hide;

  //frdiavic1.hide;

  frstartstop1.hide;

  frstatechart1.hide;

  frcomplexity1.hide;

  frshowtable1.hide;

  frlistsandcharts.Hide;

  frcounttables1.hide;

  frsetsearchparam1.hide;

  frpaths2010.Hide;

 // frETpositions1.hide;

  frgridbook1.hide;

  // frranddistchecks1 removed from current form layout

  //frpointplot1.Hide;

  //frdiagrams1.Hide;

 // frcichart1.Hide;

  HideFrpatternviewer;

  //frtdbrdt1.Hide;
 // frdbcheck1.Hide;
  HideFrnetwork;
  frvisitsaveas.Hide;
  //frandnorm1.hide;
  frpattables1.hide;
  hidechartframe;

  //frcateg1.hide;
  //frtdbrdt1.hide;

  frnewmultiruns1.hide;

  fpatsinsampleschart1.Hide;

  frpaths2010.Hide;

  //frtdbrdt1.Hide;

 //frfreqchart1.Hide;
 frfreqchart2.Hide;

end;


procedure TMainForm.HideAll;
begin
hideframes;

chartandor.Hide;

//themegrid1.hide;

tdatachart.Hide;

pltextview.Hide;

toppagecontrol.Hide;

plwork3dchart.Hide;

plattractors.Hide;

referencepagecontrol.Hide;

diapanel.Hide;

plmarkerpanel.Hide;
//zzpanel.Hide;
//zzchart.Hide;
//zztree.Hide;
//zzsplitter.Hide;

disorenablecopy( false );
disorenablesave( false );
end;


procedure TMainform.ClearAllStatusPanels;
var i : integer;
begin
  with statusline do
   for i := 0 to Panels.Count-1 do
    panels[i].Text := 'zzz';
end;

procedure TMainForm.ClearColorsforAllNodes1Click(Sender: TObject);
var i : integer; xcolor : Tcolor;
begin
for i := 1 to nnodes do
begin
  color := -1;
end;
end;

procedure TMainForm.ShowTree_Frame;
var bt123, bt23, bt12, btall : boolean;
begin

 {bt123 := tpatterndiagrams.down;
 bt23  := btPacketGraphs.down;
 bt12  := btDiagrams12.down;
 btall := showallpatterns.down; }


{tpatterndiagrams.down   := bt123;
btPacketGraphs.down    := bt23;
btDiagrams12.down    := bt12;
showallpatterns.down := btall; }

// vidselection.Truetab2intbuf;

 btpatterndiagram1.Enabled       := true;
// btpatterndiagram2.Enabled       := true;
// btpatterndiagram3.Enabled       := true;

 colbtn.Enabled                 := true;
 sb_markpattern.enabled         := true;

 {with vtsp do
  btPacketGraphs.Enabled := GetSelectedPacketCount( nprim+1, nnodes ) > 0;}

 sbshowallpatterns.Enabled        := true;

 //sb_markPattern.Enabled         := true;
 //sb_markpattern.Down            := false;
 Patternmarking1.Enabled    := true;
 sb_markpattern.Enabled         := Patternmarking1.Enabled;
 sbshowallpatterns.Enabled        := true;
 ShowAllMenuItem1.Enabled       := true;

 DisOrEnableSpinEdit( true );
 copy1.Enabled  := true;
 sbCopy.Enabled := true;
 copy1.Enabled  := true;

{ with tree_frame1 do
 begin
  Align := alclient;
  show;
  initpaintboxes;
  //init;
 end; }


 if MainSpinEdit.Enabled then activecontrol := MainSpinEdit;

end;

procedure TMainForm.ShowFrPatTables;
begin
if patternsfound then
begin
   hideframes;
   DisOrEnableSpinEdit( true );
   xci := false;
   frpattables1.updatetables;
   FrPatTables1.show;

   disorenablesave( true );

   btpattables.Down := true;
   disorenablecopy( false );
   copy1.Enabled  := false;
   MainSpinEdit.enabled := true;
   activecontrol  := MainSpinEdit;
 end;
end;

procedure TMainForm.ShowGridView;
begin
(*
 hideall;
 sb_markPattern.Enabled  := false;
 //Patternmarking1.enabled := false;
 showallpatterns.Enabled     := true;
 showallmenuitem1.Enabled    := true;
 colbtn.Enabled              := true;
frpaths.speedbutton1.Visible := currentonly;
 frpaths.memo1.Visible        := currentonly;
// DisOrEnableSpinEdit;
 copy1.Enabled  := true;
 btcopy.Enabled := true;
 if spinedit1.enabled then activecontrol := spinedit1;  //270204
*)
{frpaths.Show;
frpaths.image1.align := alclient;
frpaths.execpaths; }

end;

procedure TMainForm.HideChartFrame;
begin
(*
    with chartframe1 do
    begin
     //hidecharts;
     hide;
     copy1.Enabled  := false;
     sbCopy.Enabled := false;
     //editx.Enabled  := false;
     panel1.Hide;
    end;

*)end;


procedure TMainForm.ShowChartFrame;
begin
(*
    with chartframe1 do
    begin
     copy1.Enabled  := true;
     sbCopy.Enabled := true;
  //   editx.Enabled  := true;
     //FrameResize( self );
     chartframe1.Show;
    end;

*)end;

procedure TMainForm.WhenChartframeIsVisible;
begin
with frfreqchart2 do
begin
 if dbchart1.visible then EventTimePlot1Click(self);
{ if dbchart2.visible then EventOccurrenceClick(self);
 if dbchart3.visible then LengthDistribution1Click(self);
 if dbchart4.visible then LevelDistribution1Click(self);
 if dbchart5.visible then EventsFreqSeriesPlot1Click(self);}
end ;
end;

procedure TMainForm.Visu3DClick(Sender: TObject);
var x : tstringlist; s, w : string;
  i: integer;
begin

//s := currentdataname + '.spt';

x := tstringlist.Create;

w := 'C:\Users\Notandi\OneDrive\MolecularData\pdbfiles/xxx1.spt';

x.Add( 'Load C:\Users\Notandi\OneDrive\MolecularData\pdbfiles/x.pdb' );   //protein name

{x.Add( 'select 150-325' );
x.Add( 'color red' );
x.Add( 'ribbons' );
x.Add( 'select 725-870' );
x.Add( 'color blue' );
x.Add( 'ribbons' );}

with bp[currentid]^ do
begin
 for i := 0 to n-1 do
 begin
   x.Add( 'select ' + inttostr( sert( b_ser, i ) ) + ' ' + inttostr( sert( e_ser, i ) ));
   if i mod 2  = 0 then
    x.Add( 'color red' ) else
     x.Add( 'color blue' );

  // x.Add( 'ribbons' );
 end;
 end;

x.SaveToFile( w );

ShellExecute(0, 'open', pwchar(w), nil, nil, SW_SHOWNORMAL);

 x.Free;
end;

procedure TMainForm.VisualizeOverviewtableClick(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 showtoppagecontrol( FileParameterSheet );
 FileParameterPageControl.activepage := OverviewTableSheet;
end;

procedure TMainForm.vvt2012gridClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  // legacy grid-only coloring removed.
end;

procedure TMainForm.ReferencePageControlChange(Sender: TObject);
begin

  with sender as Tpagecontrol do
  begin
   if activepage = rdtsheet  then
    begin
      with dm.rawdatatable do
      begin
      if not active
       then open;
       if active and ( not isempty ) then
       begin
         first;
         while controlsdisabled do
          enablecontrols;
       //  IndexFieldNames     := 'dataname;time;eventtype';
        end;
      end;
    end;
  end;

  with sender as Tpagecontrol do
  begin
   if activepage = ProjectEventTypeSheet  then
    begin
       with dm.eventtypetable do
       begin
        if not active then
        begin
         close;
           Connection        := dm.FDConnection1;
           tablename         := 'eventtypetable';
           etgrid.DataSource := dm.EventTypeTablesource;
           if ConnectionTableExists(Connection, tablename) then
             open;
        end;
         if active and ( not isempty ) then
         begin
           first;
           while controlsdisabled do
            enablecontrols;
        end;
      end;
    end;
   end;


 {  with dm.indepvarstable do
     IndependentVarsSheet.TabVisible := active and (not isempty ); }


   { if activepage = categorytablesheet then
       if not AdvAdjustColWidths( vvt2012grid, 0, 10, 10 ) then exit; }

 {  with dm.obspertable do
    SampleDurationSheet.TabVisible := active and (not isempty );    }

 {  with dm.pathtable do
    pathsheet.TabVisible := active and (not isempty ); }

end;

procedure TMainForm.ReferencePageControlResize(Sender: TObject);
var i : integer;
begin

  with ReferencePageControl do
    if visible then
    begin
     for i := 0 to PageCount-1 do
      pages[i].tabVisible := true;

      activepage := pages[ 0 ];
    end;

end;

procedure TMainForm.RefreshPatternStats;
begin
  PatUpDateVvtCounts( justnameS( currentdataname ) );
  ClearBasePatStats( currentdataname, false );
  PatStats2Base( currentdataname, true );
end;

(*
  function mpmt2Tstring: boolean;
  var i, j,  m :integer; w : string;
  begin
  result := false;
  try

  finalize( bytedataarr );
  finalize( bytedataarrcopy );
  //k := minintvalue( xtimes );
  m := maxintvalue( xtimes );
  setlength( bytedataarr, m+1 );
  setlength( intcolorarr, m+1 );
  for I := 0 to High( intcolorarr ) do
   intcolorarr[ i ] := 0;


  if EventTypeList <> nil  then
   for i := 0 to EventTypeList.Count-1 do
   begin
     w := EventTypeList[ i ];
    for j := 0 to bp[i+1]^.n-1 do
      bytedataarr[ xtimes[ mp[ bp[i+1]^.b_ser ] + j ] ] := ord( w[ 1 ] );
   end;

   if not CopyByteDynArr( bytedataarr, bytedataarrcopy ) then exit;

   //showmessage( char( bytedataarr[0] ));

  except
   exit
  end;
  result := true;
  end;
*)


Function TMainForm.GetData( tasklimit : byte; includepatterns : boolean ) : boolean;
var s : string; i, idxx, patcount : integer;
begin
result := false;
try

//  showmessage('getnmarked=' + inttostr( GetBpNmarked ));

  //fdongle.checkkeystatus;

  finalize( latestids );
  sbback.Enabled := false;

  if not dm.basetable.active then exit;
  if dm.basetable.isempty then exit;

  currentdataname := dm.basetable.FieldByName('dataname').asstring;
  if currentdataname = '' then exit;

  stopprocessing := false;

  if tasklimit = 0 then
  begin
   result := true;
   exit;
  end;

  try
   if assigned( vetvisits )
    then freeandnil( vetvisits );
   except
    exit;
   end;

  try

   screen.cursor := crhourglass;

   readpatterns := includepatterns;

 //  if not InRawAndPatternDat( currentdataname ) then exit;

   if IsSingleLetterETs then
 //    if not mpmt2Tstring then exit;

   //Establish marker and retropre directories :
   try
   markerpercentcrit := 80;
   screen.Cursor := crhourglass;
   if not IdsInPats2MarkersinPatsDir( markerpercentcrit ) then exit;
   if not UpDictorsDir then exit;
   finally
     screen.Cursor := crdefault;
   end;
   // End

   InitFocpredtarg;

 //  markercritedit.OnMouseLeave(self);

   if tasklimit = 1 then
   begin
     result := true;
     exit;
   end;

   //subsetting
   //s := mainform.caption;

   with finterrupt do
   begin
     eventtypecombo.Items.Assign( eventtypelist );
     eventtypecombo.Text := 'Event-type list';
   end;

   //mainform.caption := s;
   //end subsetting

   // RawUpDateCounts( currentdataname );
   // PatUpDateVvtCounts( currentdataname  );

   //----------------
   {statcombobox.Enabled := false;
     with dm.BaseTable do
     begin
      if fieldbyname('statminoccs').AsInteger > -1 then
      begin
       statcombobox.enabled   := true;
       statcombobox.ItemIndex := fieldbyname('statminoccs').AsInteger;
       minoccselector.Checked := true
      end;
      dbedit1.Enabled := not statcombobox.Enabled;
     end;}
    //--------------

   finalize( selectiondynintbuf );
   result := true;
   statusline.SimpleText := currentdataname;

   if not patternsfound then
   begin
     disorenablespinedit( false );
    // if zzpanel.Visible then
    //  hideall;
   {  if chartframe1.Visible then
     begin
      WhenChartframeIsVisible;
      exit
     end}
     {else
     if not frtdbrdt1.Visible
     then toppagecontrol.Show;}
   end;

  // SetVideoAvailability;

  if frfreqchart2.visible
     then EventOccurrenceClick(self);

{   if frpointplot1.Visible then
     sbEventTimePlot.Click;  }


    if patternsfound then  // 040504
    begin
      // vidselection.Truetab2intbuf;
      // RefreshPatternStats; // 30.03.06
      { vtsp.PatUpDateCounts( justnameS( currentdataname ) );
      ClearTspStats2Base( currentdataname, false );
      PatStats2Base( currentdataname ); }
      if tasklimit = 2 then
      begin
       result := true;
       exit;
      end;
    end;

    if patternsfound then  // 040504
    begin
      // load tupleslist if present
      if fileexists( currentdataname + '.tup' ) then
      begin
       setlength( tupleslist, MaxIds2017, cmaxtuplelen );
      { if not LoadTuples( currentdataname + '.tup') then
        showmessage('LoadTuples failed'); }
      end;

    end;
  //


    if patternsfound and (tasklimit > 2 )then
    begin

       if not BPselection2SortedArr( nprim+1, nnodes ) then exit;
       if length( selectiondynintbuf ) > 0 then
       begin

        DisOrEnableSpinEdit( true );
        //Truetab2intbuf( true );

        DisOrEnableTopMenuItems;
        MainSpinEdit.enabled := true;
        activecontrol     := MainSpinEdit;

        idxx := selectiondynintbuf[ spinvalue ];
        //btpacketgraphs.Enabled := bp[ idxx ]^.packet;

        //SegmentsFileToDescriptarr(changefileext( dm.BaseTable.fieldbyname('DATANAME').asstring, '.seg' ));
       end;

    end;

   { if patternsfound then
     if not toppagecontrol.Visible then
         if frpatternviewer1.Visible then
           frpatternviewer1.start( currentid );}

   { if patternsfound then
      if chartframe1.Visible
          then btlengthdistribution.Click; }

    if patternsfound then
     if frpattables1.Visible then showfrpattables;

     if frgridbook1.visible  then frgridbook1.UpdateTables09( currentid );

       //  if frtdbrdt1.Visible then ShowRawDataTable1Click(self);

    if patternsfound then
      if frvisitsaveas.visible then
       EventTypePositionsClick(self);

    if patternsfound then
      with frnetwork1 do
         if Visible then
         try
//          if ivisible = 0 then ConnexionTable1click( self );
//          if ivisible = 1 then ForwardConnexions1Click( self );
//          if ivisible = 2 then ConnectionsperLevelChart1Click( self );
//          if ivisible = 3 then EventTypesperLevel1Click( self);
         except
           exit
         end;


     if patternsfound then
          with frpaths2010 do
           if Visible then
           begin
            mainspineditclick(self);
           end;

          {if frcirclegraph1.Visible then
//           LocationsinCircleGraph1Click(self); }

//          if frcichart1.Visible then MTPSStats1Click(self);

     if patternsfound then
     if frnewmultiruns1.Visible then
       ComparewithRandomizedData1.click;
       //if not frnewmultiruns1.ProcessAndChart then exit;

     if patternsfound then
      if zzchartpanel.visible then
       //with frdiagrams1 do
       begin
        btpatterndiagram1.click;
//        frameresize(self );
       end;

   finally
    disorenabletopmenuitems;
    with dm.BaseTable do
      while controlsdisabled do enablecontrols;

    {if patternsfound then
       calc markers}



    finalize( previousselections );
    setlength( previousselections, 1 );
    for i := 1 to High( bp ) do
     if bp[ i ]^.selected then
      addint( previousselections[ 0 ], i );

    screen.Cursor := crdefault;

//   showmessage('getnmarked=' + inttostr( GetBpNmarked ));
  end;

except
 exit;
end;
 // GetMyHeapStatus;
 result := true;
end;

procedure TMainForm.FilePrintSetup(Sender: TObject);
begin
//  PrintSetupDialog.Execute;
end;

procedure TMainForm.FindStringinPatterns1Click(Sender: TObject);
begin
Try

  ffindinpats := Tffindinpats.create(self);

  ffindinpats.showmodal;

Finally

  freeandnil( ffindinpats );

End;
end;

procedure TMainForm.HelpContents(Sender: TObject);
var s : string;
begin

ShellExecute(self.WindowHandle,'open','http://patternvision.com/wp-content/uploads/2017/06/Theme6Manual.pdf',nil,nil, SW_SHOWNORMAL);

//  Application.HelpCommand(HELP_CONTENTS, 0);
//s := extractfilepath( paramstr( 0 ) ) ;
//s := addbackslashS( s ) + 'ThemeHelp.chm';
//ExecuteFile( s ,'','.',SW_SHOWNORMAL);

s := extractfilepath( paramstr( 0 ) ) ;
s := addbackslashS( s ) + 'ThemeHelp.pdf';
ExecuteFile( s ,'','.',SW_SHOWNORMAL);
end;

procedure TMainForm.HelpSearch(Sender: TObject);
const
  EmptyString: PChar = '';
begin
//  Application.HelpCommand(HELP_PARTIALKEY, Longint(EmptyString));
end;

procedure TMainForm.HelpHowToUse(Sender: TObject);
begin
 // Application.HelpCommand(HELP_HELPONHELP, 0);
end;

procedure TMainForm.HelpAbout(Sender: TObject);
begin
 fAboutBox.showmodal;
end;

procedure TMainForm.Decrease1Click(Sender: TObject);
begin
with zzchart do
begin
 if series1.LinePen.Width > 1 then
  series1.LinePen.Width := series1.LinePen.Width - 1;
end;
end;

procedure TMainForm.Decrease3Click(Sender: TObject);
var i : integer;
begin
{with statictree do
begin
  for I := 0 to shapes.Count-1 do
   if shapes[ i ].Font.Size > 6 then
    shapes[ i ].Font.Size := shapes[ i ].Font.Size - 1;
end; }
end;

procedure TMainForm.Decrease4Click(Sender: TObject);
var i : integer;
begin
  {
    with statictree do
      for i := 0 to connections.Count-1 do
       with connections[ i ].border do
        if width > 1 then width := connections[ i ].border.width - 1;
 }
end;

procedure TMainForm.deleetepatternmarkingClick(Sender: TObject);
begin

 if fileexists( addbackslashs( projectpath ) + currentdataname + '.mrk' ) then
  deletefile( pwidechar( addbackslashs( projectpath ) + currentdataname + '.mrk' ));

end;

function TMainForm.DeleteFilteredFiles( ): boolean;
var i, j :integer;  x : tfilelistbox;
begin
result := false;
try

  {  x := tfilelistbox.Create(self);
    x.Directory := RandomDirName;
    with odImport do
    for i := 0 to files.Count - 1 do
    begin
      if not setrandomdir then exit;
      x.FileName := justnames( files[i] + '*' );
      for j := 0 to x.items - 1 do
       deletefileI( x.Items[ j ] );
    end;
    freeandnil( x );  }


except
 exit
end;
result := true;
end;

function TMainForm.Import( flist : tstrings ): boolean;
var delim, s : string; i : integer; //errorfilenames : tstringlist;
begin
result := false;
(*
  try
   try

      screen.Cursor := crhourglass;

      if not ImportRawDataFiles( flist, delim ) then exit;

     // if GetListMaxStringLength( projecteventtypes, i ) <= 40 then
     // begin
      // if not UpdateCountstableFields( dm.etdiffpatstable,   'etdiffpatstable',   projecteventtypes ) then exit;
      // if not UpdateCountstableFields( dm.etpatoccstable,    'etpatoccstable',    projecteventtypes ) then exit;
     //  if not UpdateCountstableFields( dm.itemdiffpatstable, 'itemdiffpatstable', projectitems ) then exit;
     //  if not UpdateCountstableFields( dm.itempatoccstable,  'itempatoccstable',  projectitems ) then exit;
     // end;

      if not EtProjectChartAndMemo then exit;

      if not UpProjectCommonEventTypes then exit;

      //if not IndepvarsToBase then exit;

      search1.Enabled := true;

    { with dm.BaseTable do
     begin

       first;

       fshowprogress.Init;

       if not isempty then
       begin
        currentdataname := dm.BaseTable.fieldbyname('dataname').AsString;
        fshowprogress.label1.Caption := currentdataname + ' - reading data';
        InRawAndPatternDat( currentdataname );
       end;

     end; }

    if not SearchParamTable2Arr( currsearchparam ) then exit;

    if not frsetsearchparam1.SearchParam2Interface( currsearchparam ) then exit;

    finally

     {fshowprogress.hide;

     ShowTopPageControl( FileParameterSheet );

     fileparameterpagecontrol.activepage := DataParametersSheet;

     DisOrEnableTopMenuItems;

      With dm.basetable do
       if controlsdisabled then
        enablecontrols;

     datasetcontrol.show;

     with dm.BaseTable do
      while controlsdisabled do
      EnableControls;

     if fileexists( syspath +  'L_samplenames.txt' )
      then sysutils.deletefile( syspath +  'L_samplenames.txt' );

     screen.Cursor := crdefault; }
   end;

  except
   exit
  end;
*)
result := true;
end;

function CheckDataNames( list : Tstrings ): boolean;
var i, j, nn :integer; s : string;
begin
result := false;
try

    nn := 0;

    if list.count > 0 then
      for i := 0 to list.count-1 do
      if list[ i ] <> '' then
      begin

         s    := lowercase( justnameS( lowercase( list[i] )));

         if length( s ) > maxdatanamelength  then
         begin
           inc( nn );
         end;

         if s <> '' then
         begin
           if not ( s[ 1 ] in [ 'a'..'z' ] ) then
           begin
             showmessage('Error. All datanames must begin with a letter:' + s);
             exit;
           end;

           for j := 1 to length( s ) do
             if not ( s[ j ] in [ 'a'..'z', '0'..'9', '_' ] ) then
             begin
              showmessage('Error: All datanames must be alphanumerical or underscore only:' + s );
              exit;
             end;

         end;

      end;

      if nn > 0 then
      begin
        showmessage('Error.' + inttostr( nn ) + ' data names too long ; max=64 chars');
        exit;
      end;

except
 exit
end;
result := true;
end;

function ToUserInterface( ): boolean;
var i, perdur, nmppvals, etnets, nclasses, nitems : integer;
etsmean, etsstd, etsmedian, etsmode : extended;
begin
result := false;
try

 with dm.basetable do
 begin
   close;
   Connection := dm.FDConnection1;
   tablename    := 'base';

  if not ConnectionTableExists(Connection, tablename) then
     createbase;
   if not active then
     open;

   disablecontrols;

   for I := 0 to ssldatanames.Count-1 do
   begin

     perdur   := fGetSampleDuration( i+1 );
     nmppvals := NmppValues( allsamples[ i ], 0 );

     if not  NClassesandItemsofETlist( SamplesETs[ i ], nclasses, nitems ) then exit;

     if not GetMppCountStats( allsamples[ i ], etnets, etsmean, etsstd, etsmedian, etsmode ) then exit;

     dm.basetable.appendrecord( [ ssldatanames[ i ], '', '', '',
            nclasses, nitems, etnets, etsmean, etsstd, etsmedian, etsmode,
            {length( mpsegs[ i ] )} 1, perdur, nmppvals, nmppvals / perdur,
            cminimumab, cOFFminsamples, csignlevel,
            cOFFmaxlevels, cOFFLumpfactor, cDensEstimType, cOFFfarr, cFastSlowLimit,
            cOFFExclFreqET, cOFFsimfilter, cOFFmindistance, cOFFmaxdistance, cOFFburstdetection,
            cOFFpacketsigncrit, cOFFRandomRuns, cOFFRandomType,
            cOFFstatminoccs, coffpercentofet,
            coffPacketbasetype, coffAssociatetype, coffPacketminoccs, coffPacketbasemaxoccs,
            coffUnivariate, coffBurstMinOccs, coffHasBurstComponent, coffpacer ] );

         // if not DefaultSearchParam2Table then exit;
   end;
   close;
   open;
   while controlsdisabled do
    enablecontrols;
 end;

except
 exit
end;
result := true;
end;

function TMainForm.RawDataImport( ): boolean;
var i, j :integer;
begin
result := false;
try
 try

   //   errorfilenames := tstringlist.Create;

  //    datasetcontrol.hide;

   odimport.title := 'Import Raw Data Files';
   odimport.InitialDir := projectpath;
   with odImport do
   begin
     if not odImport.Execute then exit;
     if not CheckDataNames( files ) then exit;
   end;

      //select variables:

   fselectclasses := Tfselectclasses.create(self);
   fselectclasses.showmodal;

   screen.Cursor := crhourglass;

  // Import and then export all .txt to allsamples:

    if not Files2DataandFilenames( odImport.files ) then exit;

    if not TxtFiles2AllSamples then
         showmessage('TxtFiles2Alldata failed');

    dm.BaseTable.First;
    currentdataname := ssldatanames[0];

    if not ToUserInterface then exit;

    if not Outalldata then exit;  // store all in the final fast form

//Data check:
    if not Inalldata then exit;  // read back all the fast format data

 //=====================================================

    if not frsetsearchparam1.SearchParam2Interface( currsearchparam ) then exit;

 finally

   fshowprogress.hide;

    ShowTopPageControl( FileParameterSheet );

    fileparameterpagecontrol.activepage := DataParametersSheet;

    DisOrEnableTopMenuItems;

    datanamegrid.DataSource    := dm.BaseTableSource;
    dataparamgrid.DataSource   := dm.BaseTableSource;
    searchparamgrid.DataSource := dm.BaseTableSource;

    With dm.basetable do
      if controlsdisabled then
        enablecontrols;

    datasetcontrol.show;

    screen.Cursor := crdefault;
 end;

except
 exit
end;
result := true;
end;

procedure TMainForm.DataImport1Click(Sender: TObject);
var delim, s : string; i, k : integer;
begin
   if not RawDataImport then exit;
end;


procedure TMainForm.datanamegridCellClick(Column: TColumn);
var i, j : integer; s : string;
begin
try
 try

  screen.cursor := crhourglass;

  currentdataname := dm.basetable.fieldbyname('dataname').asstring;

  if not PrepSingleSampleForDetection( ssldatanames.IndexOf( currentdataname )) then exit;

//  if not GetData( 255, true ) then exit;

  setcurrentdir( syspath );
  if fileexists( currentdataname + '.bpf' ) and
     fileexists( currentdataname + '.ser' ) then
       if not inGenData( currentdataname ) then exit;

  if patternsfound then
      if not Openinterface then exit;

  sbEventTimePlot.Show;
  if tdatachart.Visible then
    sbEventTimePlot.Click;

  sbEventOccurrence.Show;
  if frfreqchart2.Visible then
     sbEventOccurrence.Click;

  fmusic2021.muschart := tdatachart;

  DisOrEnableSpinEdit( true );

  Disorenabletopmenuitems;

  dm.rawdatatable.indexfieldnames := 'dataname;time;eventtype';

  if frnetwork1.visible then
    with frnetwork1 do
    begin
     spinedit1.MaxValue := getmaxselectionlevel;
     spinedit1.value    := spinedit1.MaxValue;
     if visible
      then networkclick(self);
    end;

  if frstatechart1.visible then
    DurationChart1Click( self);

(*  if frmarkers20141.visible then
     with frmarkers20141 do
     begin
      if markers then
      begin
         //i := MarkerRecsValueIndex( 'dname', currentdataname );
         if i > -1 then
         begin

          dm.markertable.filtered := false;
         // if not FilterTable( dm.markertable, markerrecs[ i ].markerfilter ) then exit;
         // if not getfilemarkers then exit;

          {
          with markerrecs[ i ] do
          begin
            percentspin.value  := mpercent;
            poscombo.itemindex := markerpos;
            selectedmarkeredit.Text := markername;
            j := markersallcombo.Items.IndexOf( markername );
            j := markercombo.Items.IndexOf( markername );
          end;
          }

          {
          if not dm.markertable.isempty then
          begin

            xlabel.Caption := 'n='+ inttostr( dm.markertable.RecordCount );
            if not GetFileMarkers then exit;

            if not SelectBpAndMHSfromMarkertable then exit;
            if not BPselection2SortedArr( 1, nnodes ) then exit;

            dm.markertable.last;
            if not dm.markertable.IsEmpty then
               ShowPatternDiagram( dm.markertable.FieldByName('pattern_id').asinteger );

          end;
          }
         end;

         dm.markertable.enablecontrols;
      end
      else bthide.click;
     end;
     *)

  if patternsfound then
      MainSpinEditChange(self);

 finally
  screen.cursor := crdefault;
 end;

except
  exit;
end;
end;

procedure TMainForm.datanamegridDblClick(Sender: TObject);
begin
try

  if not GetData( 255, true ) then exit;

  DisOrEnableSpinEdit( true );

  Disorenabletopmenuitems;

except
  exit;
end;

end;

procedure TMainForm.DeleteProjectaddmhsFiles;
var i : integer;
begin
 with FileListBox1 do
 begin
   Directory := syspath;
   update;
   if items.count < 1 then exit;
   for i := 0 to items.count-1 do
    deletefile( pchar( items[i] ));
   update;
 end;

 if fileexists( 'EventTypeTable.dat' ) then deletefile( 'EventTypeTable.dat' );
end;


procedure TMainForm.DeleteRandomizationResults1Click(Sender: TObject);
begin
 if MessageDlg('Do you want to delete all results of analysis of randomized data in this project?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

Try

 screen.cursor := crhourglass;

 if not dm.mhsrandomtable.Active then dm.mhsrandomtable.Open;
 dm.mhsrandomtable.EmptyDataSet;
 if not dm.randomdoubleseriestable.Active then dm.randomdoubleseriestable.Open;
 dm.randomdoubleseriestable.EmptyDataSet;

Finally

 screen.cursor := crdefault;

End;
end;

procedure ApplyIndepvarSelection( list : tstringlist );
var i, j : integer; ok : boolean;
begin
if not assigned( findependvardialog ) then exit;
with dm.IndepVarsTable do
begin
  if not active then open;
  if list.count <= 0 then exit;
  i := -1;
  while i < list.count-1 do
  begin
   inc( i );
   ok := true;
   if Locate( 'dataname', list[i], [locaseinsensitive]) then
   with findependvardialog do
   for j := 0 to sg2.rowcount-1 do
    if ( trim( sg2.Cells[ 0, j ] ) <> '' ) and ( trim( sg2.Cells[ 1, j ] ) <> '' )then
     if not ( fieldbyname( sg2.cells[ 0, j ] ).asstring = sg2.cells[ 1, j ] ) then ok := false;
   if not ok then
   begin
    list.Delete(i);
    dec( i );
   end;
  end;
 end;
end;

procedure TMainForm.DependentPattern( indeponly : boolean );
var s : string;
begin
try

  if not dm.mhsrandomtable.isempty then
  begin
    showmessage('NOTE: Any selections will be applied to random run results also.');
  end;

  if dm.basetable.recordcount > 1 then
  begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
  end;

  s := dm.BaseTable.FieldByName('dataname').AsString;
  if fsetscope.ScopeGr.ItemIndex = 1 then s := '';

  if not SelectAllMHSpats( s, indeponly ) then exit;

  if not SelectAllBPpats( indeponly ) then exit;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  if not BPselection2SortedArr( nprim+1, nnodes ) then
   showmessage('Selection Failed');

  DisOrEnableSpinEdit( true );

 { with frmarkers20141 do
      if visible then
       if markers
        then sbmarkers.Click
        else bthide.click;   }

  currentonly   := true;
  // redrawdiagram := true;

  if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

 { if zzpanel.Visible then
   frdiavic1.frameresize(self);}

finally

  DisOrEnableSpinEdit( true );

  MainSpinEditChange(self);

end;
end;

procedure TMainForm.Descease1Click(Sender: TObject);
begin
 with zzchart do
  with series2.Pointer do
  begin
   if Size > 1 then
    Size := Size - 1;
  end;
end;

procedure TMainForm.Exclude1Click(Sender: TObject);
begin
try

   screen.Cursor := crhourglass;

   DependentPattern( true );

finally
   screen.Cursor := crdefault;
end;
end;

(*
  function Tmainform.ExecuteRealAndRandomRuns : boolean;
  begin
  result := false;

   fshowprogress.ProgressBar1.Position := 0;
   fshowprogress.ProgressBar2.Position := 0;

  // fshowprogress.Edit3.Text := currentdataname;

   if not SearchInList( selecteddatanameslist ) then exit;

   getdata( 255, true );

   result := true;

  end;

*)
{
function TMainForm.TreatRandomCase : boolean;
begin
result := false;
try

 BaseSearchParam2Larr;

 if fileexists( addbackslashs( projectdirectorypath ) + SelectedVarsFileName )
  then fcheckVVTlist.restorechecklist;

 if CompileRdtLarr( true, 'none', '' ) then
 begin
   //fpromeminifile.InsertTpf( 2, 'normal data' );
   fpromeminifile.SetYesNoRandomized( 'no' );
   SetMainCaption( 'Theme - ' + projectname + '.tpf' );
   LarrSearchParam2Base;
   Enablenormalsearch
 end
 else
 begin
   showmessage('Error in Data Compilation.');
   exit;
 end;
except
 exit
end;
result := true;
end;
}


(*
  function TMainForm.SearchInAll( fromcurrentdname : boolean ) : boolean;
  var list : Tstringlist;
  savecursor : Tcursor;
  saveplace : tbookmark;
  begin
  result := false;
  hideall;
  //----------------

  DeletePatternFilters;

  saveplace := dm.BaseTable.GetBookmark;  //??

  list := Tstringlist.Create;

  hideframes;
  DisOrEnableTopMenuItems;
  savecursor := Screen.cursor;

  try

     screen.Cursor := crHourglass;

     if selecteddatanameslist.count < 1 //then
      //if not SelectedCells2ListB( datanamegrid, selecteddatanameslist )
       then exit;

     list.Assign( selecteddatanameslist ); //12.04.06

     if assigned( findependvardialog ) then ApplyIndepvarSelection( list ); // ??

     frsetsearchparam1.sbstop.Enabled := true;

     if not SearchInList( list  ) then exit;

   finally

      fshowprogress.hide;
      freeandnil( list );
      ClearAllStatusPanels;
      statusline.Panels[1].Text := 'Finished';
      if stopprocessing then
        statusline.Panels[1].Text := 'Stopped by User';
      statusline.Refresh;
      screen.cursor := crdefault;
      frsetsearchparam1.sbStop.Enabled := false;

      getdata( 255, true );

  //    ShowTopPageControl( patternstatisticssheet );
      datanamegrid.Update;

      fshowprogress.Hide;
      application.processmessages;

  end;
  result := true;
  end;

*)

procedure TMainForm.SaveLastaddmhsFile( dname : string );
begin
{
if not dm.BaseTable.active then exit;
  if ( dname <> '' ) and assigned( vtsp ) then
  if dm.BaseTable.Locate('DATANAME',( dname ), [loCaseInsensitive] ) then vtsp.outtsp( dname );
}
end;

function SaveBPmarkedlist: boolean;
var i :integer; qlist : tstringlist;
begin
result := false;
try

 qlist := tstringlist.Create;
 for I := nprim + 1 to nnodes do
   if ismarked( i ) then
    qlist.add( inttostr( i ));

 qlist.SaveToFile( addbackslashs( projectpath ) + currentdataname + '.mrk' );
 freeandnil( qlist );

except
 exit
end;
result := true;
end;

procedure TMainForm.savepatternmarkeingClick(Sender: TObject);
begin

  SaveBPmarkedlist;

end;

procedure TMainForm.FormShow(Sender: TObject);
var licresult : integer;
 filnam : string; err : integer;
begin

 toppagecontrol.Align := alclient;

 ReferencePageControl.Align   := alclient;

 fileparameterpagecontrol.Align   := alclient;

 randomize;

// showmessage( 'application name=' + extractfilename(ParamStr(0)));

 datalimit := maxint;

 ThemeExecutableName := extractfilename(ParamStr(0));
 if Pos('.', ThemeExecutableName) > 0 then
   ThemeVersionName := Copy(ThemeExecutableName, 1, Pos('.', ThemeExecutableName) - 1)
 else
   ThemeVersionName := ThemeExecutableName;

 if Assigned(faboutbox) and Assigned(faboutbox.ProductName) then
   faboutbox.ProductName.Caption := ThemeVersionName;
 mainform.Caption               := ThemeVersionName;

 if ThemeExecutableName = 'Theme6EDU.exe' then
 begin
   mainform.Caption := ThemeVersionName + ' ( Max total number of events per project = 10000 )';
   datalimit := 10 * 10 * 10 * 10;
 end;


//=====================================================
//Check license status:
(*
if extractfilename( ParamStr( 0 )) = 'Theme6.exe' then
Try

  case LicChk.TLicChk.CheckLicense of
       0: begin
           // showmessage(  'Licensed version' );
          end;
       1: begin
             showmessage( 'Not registered' );
          end;
       2: begin
            showmessage(  'License key not received' );
          end;
       3: begin
            showmessage(  'Invalid license' );
          end;
     else
       begin
        showmessage('Unknown error');
        halt;
       end;
   end;

   if inrange( LicChk.TLicChk.CheckLicense, 1,3 ) then  // not registered or not licensed
   begin

      // run registration exe:
      filnam := addbackslashs( extractfilepath( paramstr( 0 ))) + 'PVSoftReg.exe';
      err := ShellExecute(handle,'open',PChar(filnam), '','',SW_SHOWNORMAL);

      application.ProcessMessages;

      if inrange( err, 2, 3 ) then
      begin
       showmessage('Path or file not found');
       halt;
      end ;

   end;

   application.ProcessMessages;

   if LicChk.TLicChk.CheckLicense > 0 then
   begin
      Showmessage('This copy of Theme6 has not yet been licensed');
      Showmessage('After entering license code, please restart to activate');
    halt
   end;
  // else Showmessage('This copy of Theme6 has been licensed');

except

 showmessage('LicChk exception');
 halt;

End;
*)

 //=====================================================

 showmessage( mainform.caption + '. 2021 version pre BETA');

 {if foptions.AlwaysLoadLastProjectCheck.checked then
 begin
   if OvcmenuMRU1.Items.count > 0 then
   with OvcmenuMRU1 do
   begin
    if assigned( vproject ) then freeandnil( vproject );
    vproject := Tproject.Create( extractfilepath( Items[0] ), justnameS( Items[0]), false );
    if vproject.isopen then
    begin
     EnableProjectActions;
     Getdata( 255, true );
     SetSearchAnalyzeState;

    end;
   end;
  end;
  //SetSearchAnalyzeState;}

  datanamegrid.align := alclient;
 // if datanamegrid.Visible then datanamegrid.SetFocus;

   fsplash1 := Tfsplash1.create( self );
   fsplash1.ShowModal;
   fsplash1.Release;

   mainspinedit.value := 0;

   DisOrEnableTopMenuItems;
end;

procedure TMainForm.dattable1Click(Sender: TObject);
var xTempTable : TFDTable;
begin
(*

  if odexportadv.execute then
   with odexportadv do
   begin

      xTempTable := TFDTable.Create(nil);

      with xTempTable do
      begin
       TableName := filename;
       Open;
      end;

       setcurrentdir( projectpath );
       with xTempTable do
        if (not Active ) or IsEmpty then
        begin
         showmessage('Table export failed. Table is closed or empty.');
         exit;
        end;

    if not Dat2DelimFile( dm.basetable, tab, true, 'basetable' + '.txt' )
    then showmessage('Export failed')
    else showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( dm.basetable.tablename, '.txt' ) + ' has been created');


  //     showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( xTempTable.tablename, '.txt' ) + ' has been created');

       showmessage('Table exported to ' + changefileext( xTempTable.tablename, '.txt' ) );

      end;

      xTempTable.Close;
      freeandnil( xTempTable );

*)
end;


procedure TMainForm.EventTimePlot1Click(Sender: TObject);
var i, j, v : integer; w : tintegerdynarray;
begin
try

hideall;

tdatachart.Align := alclient;

if not upDatachart( tdatachart, ssldatanames.indexof( currentdataname ) + 1,
                                ssldatanames.indexof( currentdataname ) + 1 ) then exit;

fmusic2021.muschart := tdatachart;

tdatachart.Show;

 screen.cursor := crhourglass;

exit;// !!!!!!!!!!!!!!!!!

// if not frpointplot1.visible then hideall;
// frpointplot1.align := alclient;

{ if assigned( vETvisits ) then freeandnil( vETvisits );
 vETvisits := TETvisits.create;

 if patternsfound then
  if not vETvisits.CreateEToccDir then exit;

 if not patternsfound then
  if not vETvisits.UpPrimEToccDir then exit;

{ with frpointplot1 do
 begin
  ChartBook1.Hide;
  Memo1.Hide;
  if not UpEtSortTable( -1 ) then exit;
  with chartbook1 do
  begin
   tabindex := 0;
   chart1.Title.Show;
   chart2.Title.Show;
   chart3.Title.Show;
   chart4.Title.Show;
   chart1.subTitle.Show;
   chart2.subTitle.Show;
   chart3.subTitle.Show;
   chart4.subTitle.Show;
   frameresize(self);
  end;
 end;
 }
 {if not frpointplot1.visible then
 with frpointplot1 do
   begin
    ChartBook1.show;
   end; }

 DisOrEnableCopy( true );
 DisOrEnableSave( false );

finally

{  frpointplot1.show;
  frpointplot1.ChartBook1.show; }
  screen.Cursor := crdefault;

end;
end;

procedure TMainForm.DBcolorgridClickCell(Sender: TObject; ARow, ACol: Integer);
var i, xid : integer;
begin
  // showmessage('arow=' + inttostr( arow ) + '  acol=' +  inttostr( acol ));

   xid := intcolorarr[ ( (arow-1) * 80 ) + (acol -1) ];

   select( xid );
   idedit.Text := inttostr( xid );

   ftstringmenu.showmodal;

   if ispattern( xid ) then
   begin
    edcolorgrid.Text := 'N=' + inttostr(nofnode( xid )) + ' len='+ inttostr(lengthofnode( xid )) +
                        '  ' + PatEleStringFunc( true, xid, false, false );
    edcolorgrid.Show;
    application.ProcessMessages;
   end;

   if inrange( xid, 1, nnodes ) then
   if ColorDialog1.execute then
   begin

     bp[ xid ]^.color := ColorDialog1.Color;

   end;

   edcolorgrid.Hide;

   dm.TstringTable.Refresh;
//   showmessage('now refresh');

end;

procedure TMainForm.DBcolorgridGetCellColor(Sender: TObject; ARow, ACol: Integer;
  AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  ABrush.Color := clWhite;
  AFont.Color := clBlack;

end;

procedure TMainForm.DBcolorgridResize(Sender: TObject);
begin
  // TDBGrid auto-sizes via columns; legacy TStringGrid sizing removed.
end;

procedure TMainForm.DBcolorgridRightClickCell(Sender: TObject; ARow, ACol: Integer);
var i, xid : integer;
begin


  // showmessage('arow=' + inttostr( arow ) + '  acol=' +  inttostr( acol ));

 (*  xid := intcolorarr[ ( (arow-1) * 80 ) + (acol -1) ];

   if ispattern( xid ) then
   begin
    edcolorgrid.Text := 'N=' + inttostr(nofnode( xid )) + ' len='+ inttostr(lengthofnode( xid )) +
                        '  ' + PatEleStringFunc( true, xid, false, false );
    edcolorgrid.Show;
    application.ProcessMessages;
   end;

   if inrange( xid, 1, nnodes ) then
   if ColorDialog1.execute then
   begin

     bp[ xid ]^.color := ColorDialog1.Color;

   end;

   edcolorgrid.Hide;

   dm.TstringTable.Refresh;
//   showmessage('now refresh');

*)

end;

procedure TMainForm.DbaseTable1Click(Sender: TObject);
begin
try

 screen.Cursor := crhourglass;

 setcurrentdir( projectpath );
 with dm.basetable do
  if (not Active ) or IsEmpty then
  begin
   showmessage('OverViewTable export failed. Table is closed or empty.');
   exit;
  end;

 if not Export_Table( dm.basetable, tffDBase, '-', false ) then exit;
// showmessage( 'The Dbase file ' + addbackslashS( projectpath ) + changefileext( dm.basetable.tablename, '.dbf' ) + ' has been created');

finally
 screen.Cursor := crdefault;
end;

end;

procedure TMainForm.DBChart1Click(Sender: TObject);
begin
 TopPagecontrol.Show;
end;

function TMainForm.UpEventOccChart : boolean;
begin
try

 result := false;

  with frfreqchart2 do
    if not visible then
    begin
     hideall;
     Color := clwhite;
     listbox1.Hide;
     dbchart1.Hide;
    end;

  with frfreqchart2 do
  begin

   if not EtFreq2SortedTable( etchartarr ) then exit;

    SetEventFrequencyChart( dbchart1, listbox1 );

  end;

  if not frfreqchart2.visible
    then frfreqchart2.show;

  frfreqchart2.frameresize( self );

except
  exit
end;
result := true;
end;

procedure TMainForm.EventOccurrenceClick(Sender: TObject);
begin
try
  screen.cursor := crhourglass;
  //speedbutton5.hide;

  if not UpEventOccChart then exit;


finally
  disorenablecopy( true );
  disorenablesave( false );
  screen.cursor := crdefault;
end;
end;


procedure TMainForm.Copy1Click(Sender: TObject);
begin
//with frcirclegraph1 do if visible then ImageToclipboard;

if diapanel.visible then
begin
  CopyFormImagetoClipboard1Click(self);
  exit;
end;


with frstatechart1 do
if visible then
 DuraChart.CopyToClipboardBitmap;

{with chartframeA1, frfreqchart1 do
begin
 if dbchart1.visible then dbchart1.CopyToClipboardBitmap;
// if dbchart2.visible then dbchart2.CopyToClipboardBitmap;
// if dbchart3.visible then dbchart3.CopyToClipboardBitmap;
end; }

(*
  with ReferencePageControl do
   if Visible then frpointplot1.chart1.CopyToClipboardBitmap;

  with frpointplot1 do if visible then getcurrentchart.CopyToClipboardBitmap;

*)
//with frfreqchart1 do if visible then dbchart1.CopyToClipboardBitmap;
with frfreqchart2 do if visible then dbchart1.CopyToClipboardBitmap;

with frstatechart1 do if visible then DuraChart.CopyToClipboardBitmap;

//with chartframeA1.dbchart4 do if visible then CopyToClipboardBitmap;
//with chartframeA1.dbchart5 do if visible then CopyToClipboardBitmap;

//if frandnorm1.visible then frandnorm1.dbchart1.CopyToClipboardBitmap;

(* VIC
if frdiavic1.Visible then
   frdiavic1.Copy2ClipBoard;
*)

if frpaths2010.visible then
with frpaths2010 do
begin
// if image1.visible then ImageToclipboard;
 if chart1.Visible then chart1.CopyToClipboardBitmap
end;

with frnewmultiruns1 do
if visible then
with chartbook1.activepage do
case pageindex of
 0 : chart1.CopyToClipboardBitmap;
 1 : chart2.CopyToClipboardBitmap;
 2 : chart3.CopyToClipboardBitmap;
 3 : chart4.CopyToClipboardBitmap;
end;

with fpatsinsampleschart1 do
if visible then
begin
 if chart1.Visible then  chart1.CopyToClipboardBitmap;
end ;

with frnetwork1 do
if visible then
begin
 if chartx1.visible then chartx1.CopyToClipboardBitmap;
 if chartx2.visible then chartx2.CopyToClipboardBitmap;
end;

end;


procedure TMainForm.CopyFormImagetoClipboard1Click(Sender: TObject);
var mycanvas : TCanvas;
    DC : HDC;
begin
(*
     clipBoard.Clear;

  //   zzbottompanel.Hide;
     application.ProcessMessages;

     DC := GetDC(zzPanel.Handle);
     mycanvas := Tcanvas.create;
     myCanvas.Handle := DC;
    // image1.Stretch := true;

     image1.Height := zzPanel.Height;
     image1.Width  := zzPanel.Width;

     image1.Canvas.CopyRect(Rect(0,0,zzPanel.Width,zzpanel.Height),myCanvas,Rect(0,0,zzPanel.Width,zzpanel.Height));

  //   image1.Canvas.CopyRect(Rect(0,0,zzPanel.Width,zzpanel.Height),myCanvas,Rect(0,0,zzPanel.Width,zzpanel.Height));

     mycanvas.Free;
     ReleaseDC(zzPanel.Handle,DC);

 //    zzbottompanel.Show;

     clipboard.Assign(image1.Picture);
 *)
end;

function TMainForm.SampleCounts( indx : integer ): boolean;
var i, j :integer; x : tmpp; f : tfunconeint; w : tstringlist; s : string;
begin
result := false;
f := nil;
try

 case indx of
    0 : f := lengthofnode;
    1 : f := levelofnode;
    2 : f := actorsofnode;
    3 : f := switchesofnode;
 end;

 if not CountPatParamPerSample( x, f ) then exit;

 w := tstringlist.create;

 if not IntDynTable2List( x, w ) then exit;

 if w.Count <> l_samplenames.count then exit;

 if not AddLineNamesToStringlist( L_samplenames, w ) then exit;

 //add var names:
 if not AddVarNamesToTableList( x, 'v', w ) then exit;
(*

   with LMDFileSaveDialog1 do
    if execute then
    begin
      w.savetofile( addbackslashs( extractfilepath( filename ) ) + changefileext(  filename, '.txt ' ));

      if not ListToTable2014( w, dm.worktable, addbackslashs( extractfilepath( filename ) ), changefileext(  filename, '' ) ) then exit;
    end;


*)except
 exit
end;
freeandnil( w );
result := true;
end;


procedure TMainForm.CountsPerSamaple1Click(Sender: TObject);
begin

 fcountpatparam.showmodal;

 if fcountpatparam.ModalResult <> mrok then exit;

  with fcountpatparam.RadioGroup1 do
   if not SampleCounts( itemindex ) then exit;


end;

procedure TMainForm.CountTables1Click(Sender: TObject);
begin
 hideall;
 frcounttables1.align := alclient;
 frcounttables1.show;
 disorenablesave( true );
end;


procedure TMainForm.SetColorofCurrentPattern1Click(Sender: TObject);
begin
if ColorDialog1.execute then
begin

 try

   bp[ currentid ]^.color := ColorDialog1.Color;

   bp[ currentid ]^.nodefr.nodecolor := ColorDialog1.color;
   setnodecolor( bp[ currentid ], bp[ currentid ]^.nodefr.nodecolor, true );

  if not setCurridmhsparameter('nodecolor', ColorDialog1.Color )  then
   begin
     showmessage('setmhsparameter failed');
     exit;
   end;


 except
  exit
 end;

end;

if pltextview.Visible
 then spShowTstring.Click
 else btpatterndiagram1.click;


end;

procedure TMainForm.SetConnectionSizes1Click(Sender: TObject);
begin
ToggleConnectionsSize( false );
end;

procedure TMainForm.SetDefaultPatternSorting1Click(Sender: TObject);
begin
if length( selectiondynintbuf ) > 1 then
begin
 FsortIntBuf.showmodal;
 BPselection2SortedArr( nprim+1, nnodes );

 mainspineditclick( self );
end;
end;

  procedure TMainForm.SetDuration1Click(Sender: TObject);
begin
 fmusic2021.ShowModal;
end;

function TMainForm.Setnodefont( font : tfont; terminalsonly : boolean ) : boolean;
  var i : integer;
  begin
  result := false;
  try
   (* with statictree do
    begin
      for I := 0 to shapes.Count-1 do
      begin
        if terminalsonly and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) > -1 ) then
          begin
           shapes[ i ].Font.Size  := Font.Size;
           shapes[ i ].Font.style := Font.style;
           shapes[ i ].Font.name  := Font.name;
           shapes[ i ].Font.color := Font.color;
          end;

        if ( not terminalsonly ) and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) = -1 ) then
          begin
           shapes[ i ].Font.Size  := Font.Size;
           shapes[ i ].Font.style := Font.style;
           shapes[ i ].Font.name  := Font.name;
           shapes[ i ].Font.color := Font.color;
          end;
      end;
    end;
    *)
  except
   exit
  end;
  result := true;
  end;


function TMainForm.SetTreeNodeColor( xcolor : integer; terminalsonly : boolean ) : boolean;
var i : integer;
begin
result := false;
try
 (*
  with statictree do
  begin
    for I := 0 to shapes.Count-1 do
    begin
      if terminalsonly and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) > -1 ) then
         shapes[ i ].color := xcolor;

      if ( not terminalsonly ) and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) = -1 ) then
         shapes[ i ].color := xcolor;
    end;
  end;
  *)
except
 exit
end;
result := true;
end;


function TMainForm.ToggleNodesVisible( terminalsonly : boolean ) : boolean;
var i : integer;
begin
result := false;
try
 (*
  with statictree do
  begin

    for I := 0 to shapes.Count-1 do
    begin
      if terminalsonly and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) > -1 ) then
         shapes[ i ].visible := not shapes[ i ].visible;

      if ( not terminalsonly ) and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) = -1 ) then
         shapes[ i ].visible := not shapes[ i ].visible;
    end;
  end;
  *)
except
 exit
end;
result := true;
end;

function TMainForm.ToggleConnectionsSize( terminalsonly : boolean ) : boolean;
var i : integer;
begin
result := false;
try
 (*
  with statictree do
  begin

    for I := 0 to connections.Count-1 do
    begin

      if terminalsonly and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) > -1 ) then
         connections[ i ].SimpleText := 'hallo';

      if ( not terminalsonly ) and ( eventtypelist.indexof( lowercase( shapes[ i ].SimpleText )) = -1 ) then
         connections[ i ].simpletext := 'hallo';

    end;
  end;
  *)
except
 exit
end;
result := true;
end;


function TMainForm.ToggleNodeCase  : boolean;
var i : integer;
begin
result := false;
try
(*  with statictree do
    for I := 0 to shapes.Count-1 do
    with shapes[ i ] do
      if ( eventtypelist.indexof( ansilowercase( SimpleText )) > -1 ) then
        begin
          if SimpleText[1] in [ 'A'..'Z' ]  then
            SimpleText := ansilowercase( SimpleText )
           else
            SimpleText := ansiuppercase( SimpleText );
        end;
     *)
except
 exit
end;
result := true;
end;

procedure TMainForm.SetFont1Click(Sender: TObject);
begin
with fontdialog1 do
 if execute then
  if not Setnodefont( font, true ) then exit;
end;


procedure TMainForm.SetFontClick(Sender: TObject);
begin
fontdialog2.font := fontdialog2.Font;
if fontdialog2.execute then
 dbcolorgrid.Font := fontdialog2.Font;

 dbcolorgrid.DataSource.DataSet.Refresh;
end;

procedure TMainForm.PatternLengthsandLevels1Click(Sender: TObject);
begin
//fpatterntables.showmodal;
end;

procedure TMainForm.Showpvalues1Click(Sender: TObject);
var id : integer;
begin
if not frpattables1.visible then hideframes;
id := selectiondynintbuf[ spinvalue ];
if frpattables1.visible then
with frpattables1 do
begin
 NonTermParam2SG( id, 'p', frabsinttabs3.stringgrid1, 1 );
end;
showfrpattables;
end;

procedure TMainForm.ShowRawDataParametersTable1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 showtoppagecontrol( FileParameterSheet );
 FileParameterPageControl.activepage := DataParametersSheet;
end;

procedure TMainForm.ShowRawTdata1Click(Sender: TObject);
begin
fshowrawdata.showmodal;
end;

procedure TMainForm.ShowSamplesList1Click(Sender: TObject);
var
  i, k : integer;
begin
{fsamplenamelist := tfsamplenamelist.create(self);
fsamplenamelist.ListBox1.clear;
if L_samplenames.Count > 0 then
 fsamplenamelist.ListBox1.Items.Assign(L_samplenames);

with fsamplenamelist.ListBox1 do
begin
 k := 1;
 if count > 9   then inc( k );
 if count > 99  then inc( k );
 if count > 999 then inc( k );

 for i := 0 to count-1 do
  items[ i ] := leftpadded( inttostr( i + 1 ), k ) + '  ' + items[ i ];
end;

fsamplenamelist.ShowModal;
freeandnil( fsamplenamelist ); }
end;

procedure TMainForm.ShowSearchParametersTable1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 showtoppagecontrol( FileParameterSheet );
 FileParameterPageControl.activepage := SearchParameterSheet;
end;

procedure TMainForm.ChangeParameters1Click(Sender: TObject);
begin
{fserpack := Tfserpack.Create( self );
 fserpack.showmodal;
freeandnil(fserpack);  }
end;

procedure TMainForm.ChangetoOrdinalTime1Click(Sender: TObject);
var dlist : tstringlist;  i : integer;
begin
try

  screen.cursor := crhourglass;

  dlist := tstringlist.create;

  if not StringColumn2ListMixedTools( dm.rawdatatable, 'dataname', dlist, false ) then exit;

  if not SetAsOrdinalTime( dlist ) then exit;

  for I := 0 to dList.Count - 1 do
    if not AfterRawDataAdditionOrChange( dlist[ i ] ) then exit;

 finally
  freeandnil( dlist );
  screen.cursor := crdefault;
  datanamegridCellClick( datanamegrid.columns[0]);
end;

end;

procedure TMainForm.CheckDataFiles1Click(Sender: TObject);
//var xlist, outlist : tstringlist; found : boolean; xpath : string;
// I: Integer;
begin
{try
 try

   xlist   := tstringlist.create;
   outlist := tstringlist.create;

   odimport.InitialDir := projectpath;
   odimport.title      := 'Select Files';
   with odImport do
    if not odImport.Execute
    then exit
    else xpath := extractfilepath( files[0] );

   found := false;
   with odimport do
     for i := 0 to files.Count - 1 do
     begin
       xlist.loadfromfile( files[ i ] );
       if not IsListThemeAlphaNumerical( justfilenames( filename ), xlist, outlist ) then found := true;
       if found then outlist.add( justfilenames( files[ i ] ) );
     end;

   if outlist.count > 0 then
   begin
      outlist.savetofile( addbackslashs( xpath ) + 'nonalphanumerical.txt' );
      showmessage('Error: ' + inttostr( outlist.count ) + ' files with illegal characters.');
      showmessage('See list in ' + addbackslashs( xpath ) + 'nonalphanumerical.txt');
      exit;
    end;

  finally

   fshowprogress.hide;

   freeandnil( xlist );
   freeandnil( outlist );

   screen.Cursor := crdefault;
 end;

except
 exit;
end; }
end;



procedure TMainForm.CheckvvtvvtSyntax1Click(Sender: TObject);
//var xlist, outlist : tstringlist; found : boolean; xpath, olddir : string;
begin
{
try

    olddir := getcurrentdir;
    setprojectdir;
    if not fileexists( 'vvt.vvt' ) then
    begin
     showmessage('Note: The VVT.VVT file must be stored in the project directory.');
     exit;
    end;

   xlist   := tstringlist.create;
   outlist := tstringlist.create;

   xlist.loadfromfile( 'vvt.vvt' );

   outlist.clear;
   if not CheckVVT_VVT( xlist, outlist ) then
   begin
    outlist.savetofile( addbackslashs( xpath ) + 'illegalcharsinvvtvvt.txt' );
    showmessage('File nonalphanumerical.txt stored in file ' + addbackslashs( xpath ) + 'nonalphanumerical.txt');
   end
   else showmessage('No Illegal Characters Found in'+ odvvtvvt.filename);

finally
  freeandnil( xlist );
  freeandnil( outlist );
  setcurrentdir( olddir );
end;
}
end;

procedure TMainForm.SelectNestPatternsOnly1Click(Sender: TObject);
begin
{fserpack := Tfserpack.Create( self );
13.11.01
 with fserpack do
 begin
  GetHostPatterns( GETcurrpat, 0, 0,
                spinedit1.value, strtofloat( fserpack.edit1.text ));
  SelectHostList;
 end;
 frpattables( true );

freeandnil(fserpack); }
end;

procedure TMainForm.SelectCurrentPatternanditsNestedAssociatesOnly1Click(
  Sender: TObject);
begin
{Unselectallbutthecurrentpattern1.click;
SpeedButton5.Click; }
end;

procedure TMainForm.GetAllNestedPatternsofCurrentSelection1Click(
  Sender: TObject);
  var i : integer;
begin
{fserpack := Tfserpack.Create( self );
 13.11.01
first;
 with fserpack do
 for i := 1 to high( dynintbuf ) do
 begin
  GetNestedIDs( GETcurrpat, 0, 0,
                spinedit1.value, strtofloat( fserpack.edit1.text ));
  edit3.text := inttostr( fserpack.nnested );
  SelectNested;
  forwards;
 end;
frpattables( true );
freeandnil(fserpack); }
end;

function TMainForm.Disablepatternitems: boolean;
begin
result := false;
try

 currentpattern1.Enabled   := false;
 patterns1.enabled         := false;
 derived1.enabled          := false;
 preferences1.Enabled      := false;
 allsets.Enabled           := false;
 selection1.enabled        := false;
 analyze1.Enabled          := false;
// tools1.enabled            := false;

// pattern analysis buttons:
 btpattables.Enabled             := false;
 btpatterndiagram1.Enabled       := false;
 ShowAllMenuItem1.enabled        := false;
 sbshowallpatterns.enabled       := false;
 //sbBackTrack.Enabled             := false;
 btshowvideo.enabled             := false;

 with dm do
 begin
  sbshowpath.enabled             := false ;
  pathgraph.Enabled := sbshowpath.enabled;
 end;

 colbtn.Enabled                  := false;
 sb_markpattern.enabled          := false;
 sbshowallpatterns.Enabled       := false;
 sbmarkers.Enabled               := false;
 sbpreretro.Enabled              := false;

 sbcomposition.Enabled           := false;
 sbRandNorm.Enabled              := false;
 btlengthdistribution.Enabled    := false;

// pattern selection buttons:
 sbquantitativeselection.Enabled := false;
 sbcontentselection.Enabled      := false;
 sbstructuralselection.Enabled   := false;
 sbselectall.Enabled             := false;

except
 exit
end;
result := true;
end;


function TMainForm.MySpinEditEventHandler : boolean;
var oldlen : integer;
begin
result := false;
try
 try

   with MainSpinEdit do
   begin

      maxvalue := length( selectiondynintbuf );

      if value >  maxvalue then
       value := maxvalue;

   end;

   sblast.Caption := inttostr( length( selectiondynintbuf ));


   if patternsfound and ( length( selectiondynintbuf ) <= 0 ) then
   begin
    result := true;
    Disablepatternitems;
    hideall;
    sbselectall.enabled := true;
    exit;
   end
   else if ( btpatterndiagram1.enabled = false ) and patternsfound then Enablepatternitems;

   spinvalue := MainSpinEdit.Value-1;

   if ( length( selectiondynintbuf ) < 1 ) or
    ( spinvalue < 0 ) or  ( not inrange( selectiondynintbuf[ spinvalue ], {nprim+}1, nnodes )) then
   begin
    result := true;
    exit;
   end;

   currentid := selectiondynintbuf[ spinvalue ];

   if bp <> nil then
    if inrange( currentid, nprim+1, nnodes ) then
      begin

       if not MarkedSetHintsEtc then
        showmessage('MarkedSetHintsEtc failed');

      end;

  //--------------------------------------------------------

   if inrange( currentid, 1, nprim ) then
   begin
    Disablepatternitems;
    colbtn.Enabled            := true;
    sbpreretro.Enabled        := true;
    sbselectall.Enabled       := true;
    sbETsOrPatterns.enabled   := true;
    btpatterndiagram1.enabled := true;

   end
   else
   begin
    EnablePatternItems;
   end;

{    if ( not zzpanel.Visible ) and ( currentid <= nprim ) then
   // with frdiavic1 do
    begin
     hideall;
     candrawstatictree  := true;
     candrawconnections := true;

      align := alclient;
     //controlpanel.hide;
     zzpanel.show;
    end;}

 if pltextview.visible then
  begin
    spShowTstringClick(self);
  end;


  if diapanel.Visible then
    if inrange( currentid, 1, nnodes ) then
    begin
      currentonly   := true;
//      frexongraph1.Visible := ispacket( currentid ) and packetcheck.Checked ;
      btpatterndiagram1.click;
    end;

    if currentid <= nprim then
    begin
     result := true;
     exit;
    end;

    if frpattables1.visible then
     frpattables1.updatetables;

    if frgridbook1.visible then
     frgridbook1.updatetables09( currentid );

    with frpaths2010 do
    if visible then
    if inrange( currentid, nprim+1, nnodes ) then
    begin
     currentonly := true;
     frameresize(self);
    end;

finally

 idedit.Text := inttostr( currentid );

 {if currentid > 0 then
 begin

   if not track then
    if (  length( lastshownids ) = 0 ) or
       (( length( lastshownids ) > 0 ) and ( lastshownids[ high(lastshownids) ] <> currentid ))
          then addint( lastshownids, currentid );
 end;

 if length( lastshownids ) = 1
    then lsind := 0; }

// track := false;

 //sbback.enabled    := ( length( lastshownids ) > 0 );

// sbforward.enabled := ( length( lastshownids ) > 1 );

end;
except
  exit
end;
result := true;
end;

procedure TMainForm.MainSpinEditChange(Sender: TObject);
begin
 if not MySpinEditEventHandler then exit;
end;

procedure TMainForm.MainSpinEditClick(Sender: TObject);
begin
 if not MySpinEditEventHandler then exit;
end;

procedure TMainForm.MarkerDiagramFormat1Click(Sender: TObject);
begin
fmarkerformat.showmodal;
if diapanel.visible then diagrams.Click;
end;

procedure TMainForm.uncheckMarkPreretro;
begin

  cbmarkers.Checked      := false;
  cbpredictors.Checked   := true;
  cbretrodictors.Checked := false;

end;

procedure TMainForm.Markers2Click(Sender: TObject);
var i : integer; x : tintegerdynarray;
begin
InitFocpredtarg;
for i := 1 to High( markersinpatsdir ) do
  if length( markersinpatsdir[ i ] ) > 0 then
    addintifnew( x, i );

 Uncheckmarkpreretro;

 SelectAndShowNew( x, false, true );

 finalize( x );
end;

function SelectStartOrStopHeads( x : T2sideDir; startstop : byte; var y : tdyndouble_series ): boolean;
var i, j, k, maxlen :integer;
begin
result := false;
try
  for i := nprim+1 to high( x[ startstop ] ) do
  begin
   maxlen := -1;
   k := -1;
   if bp[ i ]^.selected and (length( x[ startstop, i ] ) > 0) then
    for j := 0 to high( x[ startstop, i ] ) do
    if x[ startstop, i, j ] > nprim then
    begin
     bp[ x[ startstop, i, j ] ]^.selected := false;
     if lengthofnode( x[ startstop, i, j ] ) > maxlen  then
     begin
      maxlen := lengthofnode( x[ startstop, i, j ] );
      k := x[ startstop, i, j ];
      y[ startstop, i ] := k;
     end;
    end;
    if k > nprim then
    begin
     bp[ k ]^.selected := true;
    end;
  end;
except
 exit
end;
result := true;
end;

procedure TMainForm.MaxLengthSet1Click(Sender: TObject);
var bm : tbookmark;
begin
try

    if not dm.MHSRandomTable.IsEmpty then
     begin
       showmessage('NOTE: Any selections will be applied to random run results also.');
     end;

    if dm.basetable.recordcount > 1 then
     begin
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then exit;
     end;

    screen.Cursor := crhourglass;

    bm := dm.BaseTable.GetBookmark;

    StartStopHandler( sender, fsetscope.ScopeGr.ItemIndex = 0 );

    if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

    dm.basetable.gotobookmark( bm );

     BPselection2SortedArr( nprim+1, nnodes );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

  finally

    DisOrEnableSpinEdit( true );
    application.ProcessMessages;
    screen.cursor := crdefault;

 end;
end;

procedure TMainForm.SelectMaxLengthSet1Click(Sender: TObject);
begin
 MaxLengthSet1Click(Sender);
end;

procedure TMainForm.SelectMinimalPatternComponentSet1Click(Sender: TObject);
begin
 SelectTopPatternsOnly1Click(Sender);
end;

procedure TMainForm.Cursor2Hourglass;
begin
 Screen.Cursor := crHourglass;
end;

procedure TMainForm.Clear1Click(Sender: TObject);
begin
 ClearMarkingClick(Sender);
end;

procedure TMainForm.MergeAllDataSets1Click(Sender: TObject);
var xsum, xmean, xstd, xminimum, xmaximum : extended;
begin
try

 GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

 if xsum > 0 then
 if MessageDlg('All Previous Results Will Be Deleted. Continue?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

 screen.cursor := crhourglass;

 if  MergeRawDataNames then
 begin

  if not AfterRawDataAdditionOrChange( projectname ) then
  begin
   showmessage('Merging failed');
   exit;
  end;

 end;

finally
  screen.cursor := crdefault;
  datanamegridCellClick( datanamegrid.columns[0]);
end;
end;

procedure TMainForm.miPlayasTmusicClick(Sender: TObject);
begin

 //entTimePlot1Click(self);

with fmusic2021 do
begin

 muschart := tdatachart;

 if Rawdata2Musicarr
  then playmusicarr;

end;
end;

procedure TMainForm.ModifyTextFiles1Click(Sender: TObject);
begin
try

 fEdittextfiles := tfEdittextfiles.create(self);
 with fEdittextfiles do
 begin
   showmodal;
 end;

finally
  freeandnil( fEdittextfiles );
end;
end;

procedure TMainForm.MultiSampleFiles1Click(Sender: TObject);
begin
ShowSamplesList1.Enabled := L_samplenames.Count > 0
end;

function CheckRawAndBaseDatanameLists( ): boolean;
var i :integer; lista, listb : tstringlist;
begin
result := false;
i := 0;
try

  lista := tstringlist.create;
  listb := tstringlist.create;

  if not StringColumn2ListMixedTools( dm.rawdatatable, 'dataname', lista, false ) then exit;

  if not StringColumn2ListMixedTools( dm.basetable, 'dataname', listb, false ) then exit;

  if lista.count <> listb.count  then
  begin
   showmessage('Number Data names in Rawdatatable and in the Overviewtable (Base) not equal');
   showmessage('Data corrupted, please reimport data');
   exit;
  end;

  if not IdenticalLists( lista, listb ) then
      begin
         showmessage('Sample alphabetical order (sorting) error: ' + lista[ i ] + ' <> ' + listb[ i ] );
         showmessage('Fatal Error: Reimporting data, even recreating the projectmay be necessary' );
         exit;
      end;

except
 exit
end;
result := true;
end;

function DeleteBaseRows( list : tstringlist ): boolean;
begin
result := false;
try

 with dm.BaseTable do
 begin
  try

   disablecontrols;

   first;
   while not eof do
   begin

     edit;
     if list.IndexOf( fieldbyname( 'dataname' ).asstring ) > -1
      then delete
      else next;

   end;

  finally
    enablecontrols;
  end;
 end;

except
 exit
end;
result := true;
end;


procedure TMainForm.ConcatenateClick(Sender: TObject);
var //xsum, xmean, xstd, xminimum, xmaximum : extended;// list : tstringlist;
  I, nclasses, nitems, etnets, perdur, nmppvals : integer;  etsmean, etsstd, etsmedian, etsmode : extended;
begin
try

 if length( allsamples ) > 0 then
 begin

 //  if not Samplesets2Matets then exit;

   if not AllSamples2MultisampleMPP then exit;

   perdur   := fGetObsTime;
   nmppvals := NmppValues( MPsample, 0 );

   if not  NClassesandItemsofETlist( matets, nclasses, nitems ) then exit;

   if not GetMppCountStats( Mpsample, etnets, etsmean, etsstd, etsmedian, etsmode ) then exit;

   with dm.BaseTable do
   begin

      close;

      createbase;

      if not active then open;

      appendrecord( [ projectname, '', '', '',
              nclasses, nitems, etnets, etsmean, etsstd, etsmedian, etsmode,
              {length( mpsegs[ i ] )} 1, perdur, nmppvals, nmppvals / perdur,
              cminimumab, cOFFminsamples, csignlevel,
              cOFFmaxlevels, cOFFLumpfactor, cDensEstimType, cOFFfarr, cFastSlowLimit,
              cOFFExclFreqET, cOFFsimfilter, cOFFmindistance, cOFFmaxdistance, cOFFburstdetection,
              cOFFpacketsigncrit, cOFFRandomRuns, cOFFRandomType,
              cOFFstatminoccs, coffpercentofet,
              coffPacketbasetype, coffAssociatetype, coffPacketminoccs, coffPacketbasemaxoccs,
              coffUnivariate, coffBurstMinOccs, coffHasBurstComponent, coffpacer ] );

      close;
      open;

      dm.BaseTable.First;
      currentdataname := dm.BaseTable.Fieldbyname( 'dataname').asstring;

      while controlsdisabled do
       enablecontrols;

   end;

end;


(*   GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

   if xsum > 0 then
   if MessageDlg('All Previous Results Will Be Deleted. Continue?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

   screen.cursor := crhourglass;

   if not CheckRawAndBaseDatanameLists then exit;

   list := tstringlist.Create;
   if not StringColumn2ListMixedTools( dm.basetable, 'dataname', list, false ) then exit;

   list.Sorted := true;

   for I := 0 to list.Count-1 do
      if not DeleteDerivedPatData( list[ i ] ) then exit;

   if not DeleteBaseRows( list ) then exit;

   if  ConcatenateSelectedRawDataNames( list ) then
   begin

      if not AfterRawDataAdditionOrChange( projectname )then
      begin
        showmessage('Concatenation failed');
        exit;
      end;

   end;
*)


finally
  screen.cursor := crdefault;
 // datanamegridCellClick( datanamegrid.columns[0]);
//  freeandnil( list );
  sbeventtimeplot.Click;
 end;
end;

procedure TMainForm.ConnectionDiagram1Click(Sender: TObject);
begin
// fconnectionformat.showmodal;  // DISABLED: ufconnectionformat has corrupted DFM
if diapanel.visible then diagrams.Click;
end;

(*
function TMainForm.ColorBranch( id : integer; colo : Tcolor ) : boolean;
var i, j :integer; s : string;
begin
result := false;
try

 with statictree do
  for i := 0 to shapes.Count-1 do
  begin
   s := trim( shape[i].SimpleText );
   if IsPosInteger( s ) then
    if strtoint( s ) = id  then
    begin

     for j := 0 to shape[i].Connections.Count-1 do
      shape[i].connections[ j ].border.Color := colo;

     result := true;
    end;
  end;

except
 exit
end;

end;
*)

procedure TMainForm.Connections1Click(Sender: TObject);
var i, j : integer; s : string;
begin
with colordialog1 do
 if execute then
 { with statictree do
  for i := 0 to shapes.Count-1 do
  begin
   s := trim( shape[i].SimpleText );
   if IsPosInteger( s ) then
    if strtoint( s ) = focalid  then
     for j := 0 to shape[i].Connections.Count-1 do
      shape[i].connections[ j ].border.Color := colordialog1.color;
  end; }
end;

procedure TMainForm.GroupByIndependentVariable(Sender: TObject);
var i : integer; groupingvariable : string;  groupnames : tstringlist;
 xsum, xmean, xstd, xminimum, xmaximum : extended;
begin
try

  GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

  if xsum > 0 then
    if MessageDlg('All Previous Results Will Be Deleted. Continue?',
     mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

  ClearFDTableRows(dm.BaseTable);

  fselectstring := tfselectstring.create(self);
  with fselectstring do
  begin
    dm.indepvarstable.getfieldnames( combobox1.items );
    combobox1.items.delete(0);
  end;
  fselectstring.showmodal;
  if not ( fselectstring.modalresult = mrok ) then exit;

  screen.cursor := crhourglass;

  groupnames:= tstringlist.create;

  groupingvariable := fselectstring.combobox1.text;
  dm.indepvarstable.filtered := false;

//  if not StringColumn2List( dm.indepvarstable, groupingvariable, groupnames, false ) then exit;

// if not LetSamplesStartAtZero then exit;

  if NewGroupByVariable( groupingvariable, groupnames ) then
  begin
   for I := 0 to groupnames.Count-1 do
     if AfterRawDataAdditionOrChange( groupnames[ i ] ) then
  end;

finally
  freeandnil( fselectstring );
  freeandnil( groupnames );
  dm.RawDataTable.IndexFieldNames := 'dataname;time;eventtype';
  datanamegridCellClick( datanamegrid.columns[0]);
end;
end;


procedure TMainForm.StartAllSelectedSearches1Click(Sender: TObject);
var i : integer;
begin
hideall;
frsetsearchparam1.align := alclient;
frsetsearchparam1.sbstartsearchclick(self);
end;

procedure TMainForm.Startfbintree1Click(Sender: TObject);
begin
 fbintree22.showmodal;
end;

procedure TMainForm.StatisticalClick(Sender: TObject);
begin
try
 fstatisticalsamapleselection := tfstatisticalsamapleselection.create(self);
 with fstatisticalsamapleselection do
 begin

  showmodal;

  if modalresult <> mrok then exit;

  BPselection2SortedArr( nprim+1, nnodes );
  DisOrEnableSpinEdit( true );

  if frnewmultiruns1.Visible
      then sbrandnorm.click
      else btpatterndiagram1.click;
 end;

  finally

    freeandnil( fstatisticalsamapleselection );

    mainspineditclick(self);

    screen.cursor := crdefault;

  end;
end;

procedure TMainForm.Stop1Click(Sender: TObject);
begin
  fmusic2021.stopplay := true;
end;

procedure TMainForm.Stop2Click(Sender: TObject);
begin
  fmusic2021.stopplay := true;
end;

procedure TMainForm.StopPlaying1Click(Sender: TObject);
begin
  fmusic2021.stopplay := true;
end;

procedure TMainForm.StopPlayingClick(Sender: TObject);
begin
  fmusic2021.stopplay := true;
end;

procedure TMainForm.StoreReadPatternTree1Click(Sender: TObject);
var arr : tintegerdynarray; i, j, maxlev, knonterms : integer;
 q : tstringlist; p1 : branch;
begin

 //  fxxx.showmodal;

 // first store eventtypeslist

     eventtypelist.SaveToFile( projectpath + 'etlist.txt');

     q := tstringlist.Create;

     p1 := nil;

     copybptree( bp[ {1245} currentid ], p1 ); // disambiguate

     if not Pattreetostringlist( p1, knonterms ) then exit;

     z.SaveToFile( projectpath + 'pattree.txt');

     q.Assign(z);

     z.LoadfromFile( projectpath + 'pattree.txt');

 //     if not Pattreefromstringlist( z, p1, knonterms ) then exit;

      if q.Count <> z.count then
       showmessage('q.Count <> w.count error');

  { for I := 0 to q.Count-1 do
     if q[i] <> w[i] then
       showmessage('q[i] <> w[i] error'); }

end;



procedure TMainForm.sbFirstClick(Sender: TObject);
begin
 MainSpinEdit.Value := 1;
 MainSpinEditchange(self);
//MainSpinEditclick(self);
end;

procedure TMainForm.sblastClick(Sender: TObject);
begin
if length( selectiondynintbuf ) < 1 then exit;

MainSpinEdit.Value := length( selectiondynintbuf );
MainSpinEditchange(self);
end;

procedure TMainForm.sbnewdiaClick(Sender: TObject);
var
  I, maxlev, maxn : integer; x : tdoublempp; w : double;
begin
//  fnextincosts.showmodal;
hideall;
plwork3dchart.align := alclient;

maxlev := -1;
maxn   := -1;
for I := nprim+1to nnodes do
   with bp[ i ]^ do
   begin
    if level > maxlev then maxlev := level;
    if n > maxn then maxn := n;
   end;

finalize( x );
setlength( x, maxlev+1 );
for I := 0 to high( x ) do
  finalize( x[i] );

with workchart do
begin

 leftaxis.Title.Text := 'p';
 bottomaxis.Title.Text := 'Level';

 with series[0] do
 begin

  leftaxis.Title.Text := 'p';

  clear;

  for I := nprim+1 to nnodes do
   with bp[ i ]^ do
   begin
     AddXY( level, node_p );
     adddouble( x[ level ], node_p );
   end;

 end;
end;

workchart.Align := alclient;
workchart.Show;
//plwork3dchart.show;

showmessage('Show next');

with workchart do
begin
 leftaxis.Title.Text := 'Mean p';
 bottomaxis.Title.Text := 'Level';

 with series[ 0 ] do
 begin

   clear;

   for I := 1 to High( x ) do
     AddXY( i, mean( x[ i ] ));

 end;
end;

showmessage('Show next');

with workchart do
begin

 leftaxis.Title.Text := 'p';
 bottomaxis.Title.Text := 'N';

 with series[ 0 ] do
 begin

  clear;

  for I := nprim+1 to nnodes do
   with bp[ i ]^ do
   begin
     AddXY( n, node_p );
   end;

 end;
end;

showmessage('Show next');

hideall;
workchart.Hide;
work3dchart.Align := alclient;
work3dchart.Hide;
trackbar1.min := 0;

with work3dchart do
begin

   series7.clear;

   bottomaxis.AutomaticMaximum := false;
   bottomaxis.Maximum          := maxn;
   trackbar1.Max               := maxn;
   trackbar1.Position          := maxn;

   for I := nprim+1 to nnodes do
   with bp[ i ]^ do
   begin
     w := double( node_p );
    series7.AddXY( n, w );
   end;

end;

work3dchart.Show;
//plwork3dchart.Show;
end;

procedure TMainForm.SelectClasses1Click(Sender: TObject);
var savecursor : Tcursor; s : string;
begin
{
 if not fcheckVVTlist.SetSelectVariables then exit;

 with fpromeminifile do
 begin
  s := GetTimeScaleType;
  TimeScale := s;
  if s <> 'Original' then
   if MessageDlg('Time Scale now is: ' + s + '.  Restore Original Time Scale?', mtConfirmation, [mbYes, mbNo], 0) =
               mrYes then TimeScale := InitialTimeScale;
 end;

 savecursor := screen.cursor;

 try

   hideframes;
   //ShowTopPageControl( dataparameters );
   toppagecontrol.Show;

  finally
   screen.cursor := savecursor;

   GetData( 255, true );

   with frcateg1 do AdvDBAdjustColWidths( vvtgrid, 25, 16 );

   DisOrEnableTopMenuItems;

  end;
  //SetSearchAnalyzeState;
}
end;

procedure TMainForm.SelectClasses2Click(Sender: TObject);
var dlist : tstringlist; i : integer;
 xsum, xmean, xstd, xminimum, xmaximum : extended;
begin
try

 dlist := tstringlist.create;

 fselectclasses := Tfselectclasses.create(self);

 fselectclasses.showmodal;

 if fselectclasses.modalresult <> mrok then exit;

 GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

 if xsum > 0 then
 if MessageDlg('All Previous Results Will Be Deleted. Continue?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

 screen.cursor := crhourglass;

 ClearFDTableRows(dm.EventTypeTable);
 projecteventtypes.Clear;

 ClearFDTableRows(dm.ETcountsTable);

 if not dm.DeleteCountTables then exit;

 if not EmptyDerivedPatTables then exit;

 if getnperiods < 1 then
 begin
   showmessage('N samples < 1');
   exit;
 end;

 try

   dlist := tstringlist.Create;
   if not ApplyVarSel( dlist ) then exit;

   for i  := 0 to dlist.count-1 do
      begin
       if not CheckDoubleOccs(          dlist[ i ] ) then exit;
       if not RDTSampleETlistAndCounts( dlist[ i ] ) then exit;
       if not UpEtCountsTable(          dlist[ i ] ) then exit; //!!! Fundamental table
      end;

 finally
   dlist.clear;
 end;

 if not FileETcountsTable2ProjecArrays then exit; // from FileETcountstable

 if not OldUpDateEventTypeTable then exit;    // back to old 17.11.2016
 if not EventTypeTable2Etcountarr then exit;

finally
  datanamegridCellClick( datanamegrid.columns[0]);
  freeandnil( fselectclasses);
  freeandnil( dlist );
  ShowSearchParametersTable1Click(self);
  screen.cursor := crdefault;
end;
end;

procedure TMainForm.SpeedButton5Click(Sender: TObject);
begin
if get_b_e_index > -1 then
if not TogglelEventtypetableBorE( 2 ) then
begin
  showmessage('SelEventtypetableBorE: failed');
end;

{ with frnetwork1 do
 begin
  Run;
  inc( ivisible );
 end; }
{
if ffilnam.ObjectName = '' then showmessage('No video file specified');
if not OpenvideoFile.execute then exit;

with OpenvideoFile, ffilnam do
begin
 dm1.basetable.edit;
 dm1.basetable.FieldByName('objectpath').asstring := extractfilepath( filename );
 dm1.basetable.FieldByName('object').asstring := extractfilename( filename );
end;

 WritePatOccTable;

 fpatternviewer.showmodal;
}
end;

procedure TMainForm.SplitMultisampleTxtFile1Click(Sender: TObject);
var nn : integer; olddir : string;
begin
try
 olddir := getcurrentdir;
 with odimport do
  if execute then
   if  SplitMultiSampleTxt( filename, nn )
    then showmessage( inttostr( nn ) + ' files output to ' + extractfilepath( filename ))
    else showmessage('Processing Failed');
finally
  setcurrentdir( olddir );
end;
end;

procedure TMainForm.ReadDiagramReferenceFile1Click(Sender: TObject);
var i : integer;
begin

{//ODx.Filter := '*.txt';

with ODx do
begin
 if execute then
 begin

   for I := 0 to files.count-1 do
   begin

    if not HumMitoCrs2Refdiaarr( files[i], refdiaarr ) then
       showmessage('Reading Reference Diagramfile failed');

    if not HumMitoCrs2Tdata( files[i] ) then
       showmessage('Reading Reference Diagramfile failed');

   end;

 end;
end
}
end;

procedure TMainForm.ReduceObservationPeriods1Click(Sender: TObject);
var startmint, startmaxt, stopmint, stopmaxt : integer;
 xsum, xmean, xstd, xminimum, xmaximum : extended;
begin
try

  screen.Cursor := crhourglass;

  if not LetSamplesStartAtZero then exit;

  fshowprogress.Show;

  if not GetColumnMinMax( dm.rawdatatable, 'eventtype = ' + quotedstr( '  :'), startmint, startmaxt ) then exit;

  if not GetColumnMinMax( dm.rawdatatable, 'eventtype = ' + quotedstr( '&'),   stopmint, stopmaxt ) then exit;

  fgetnewintpair := Tfgetnewintpair.create(self);

  with fgetnewintpair do
  begin
    edit1.text := inttostr( startmaxt );
    edit2.text := inttostr( stopmint );
    xmin := startmaxt;
    xmax := stopmint;
  end;

  fgetnewintpair.showmodal;
  with fgetnewintpair do
   if modalresult <> mrok
    then exit
    else
    begin
     if not ReduceObservationPeriods( strtoint( edit1.text ), strtoint( edit2.text ) ) then exit;
     if not LetSamplesStartAtZero then exit;
    end;

finally
 fshowprogress.hide;
 datanamegridCellClick( datanamegrid.columns[0]);
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.RedundancyReduction1Click(Sender: TObject);
var i,j : integer;
begin
screen.cursor := crHourglass;

try

  if not redundElim2019 then exit;


 //felimin.showmodal;
 {frpattables( true );}

finally

 screen.cursor := crDefault;

 end;
end;

procedure TMainForm.reeEditor1Click(Sender: TObject);
begin
  // TeeTree editor removed.
end;

procedure TMainForm.reeRelationsSelection1Click(Sender: TObject);
//var k : byte;
begin
{try

   if frnewmultiruns1.Visible then
   begin
     showmessage('NOTE: Any selections will be applied to random run results also.');
   end;

   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
   if fsetscope.ScopeGr.ItemIndex = 1 then s := '';


   ftreerelationsselection := Tftreerelationsselection.create(self);

   ftreerelationsselection.ShowModal;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   if not UpdateBpSelection( dm.MHStable, currentdataname ) then exit;
   Truetab2intbuf( true, nprim+1, nnodes );
   mainspineditclick(self);

finally
    DisOrEnableSpinEdit( true );
    screen.cursor := crdefault;
    freeandnil( ftreerelationsselection );
end;}
end;

procedure TMainForm.tcomposition1Click(Sender: TObject);
begin
try

  if not patternsfound then exit;
  if length( selectiondynintbuf ) < 1 then exit;

  fgroups.showmodal;

   if not UpdateMHSselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').AsString, true ) then exit;

  if not StatsUpdateAfterSelection( 0, false ) then exit;

   getdata( 255, true );

   DisOrEnableSpinEdit( true );

  BPselection2SortedArr( nprim+1, nnodes );
  if ( length( selectiondynintbuf ) < 1 )
   then ShowTopPageControl( patternstatisticssheet )
   else DiagramsClick(self);

except
  exit
end;
end;

procedure TMainForm.TeffectorClick(Sender: TObject);
var effectorstr : string;
begin
try

   fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

   fteffector := Tfteffector.create(self);
   with fteffector, fsetscope.ScopeGr do
    case itemindex of
      0 : combobox1.items.assign( eventtypelist );
      1 : begin
           if not UpProjectCommonEventTypes then exit;
           combobox1.items.assign( ETsFoundInAllFiles );
          end;
    end;

   fteffector.showmodal;
   if fteffector.modalresult <> mrok then exit;

   with fteffector do
   case radiogroup1.itemindex of
    0 : effectorstr := '!'  + edit3.text;
    1 : effectorstr := '%'  + edit3.text;
    2 : effectorstr := combobox1.text;
   end;

   screen.cursor := crhourglass;

   if not TeffectorMHSDetection( dm.mhstable, effectorstr, fsetscope.scopegr.itemindex,
                                 strtofloat( fteffector.edit2.text )) then exit;

   if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

   BPselection2SortedArr( nprim+1, nnodes );
   DisOrEnableSpinEdit( true );
   currentonly   := true;
   //redrawdiagram := true;

   if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

finally
   freeandnil( fteffector );
   screen.cursor := crdefault;
end;
end;

procedure TMainForm.TFrames1Click(Sender: TObject);
begin
try

 fsetscope.ShowModal;
 if fsetscope.ModalResult <> mrok then exit;

 currentonly := false;

 fselframeframed := tfselframeframed.create(self);
 fselframeframed.caption := 'T-Frames and T-Framed';
 fselframeframed.showmodal;

 screen.cursor := crhourglass;

 if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

 if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

 BPselection2SortedArr( nprim+1, nnodes );
 DisOrEnableSpinEdit( true );

 currentonly   := true;
 //redrawdiagram := true;;
 if not MySpinEditEventHandler then exit;

finally
  freeandnil( fselframeframed );
  screen.cursor := crdefault;
end;
end;


procedure TMainForm.ShowTopPageControl( sheet : ttabsheet );
begin

  hideframes;

 { if not (( sheet = ReferenceTableSheet ) or ( sheet = FileParameterSheet )) then
  begin
    showmessage('page control sheet name error');
    exit;
  end; }

  toppagecontrol.activepage := sheet;
  toppagecontrol.onchange(self);

  fileparameterpagecontrol.activepage := patternstatisticssheet;
 // referencepagecontrol.onchange(self);
  toppagecontrol.show;
end;

procedure TMainForm.Tools1Click(Sender: TObject);
begin
{  if not FileExists( 'vvt.vvt' ) then
  begin
    showmessage('User provided category file vvt.vvt not found.');
    exit;
  end; }

 //devidetimesby1.enabled      := nprim > 0;
 //LetDataStartatZero1.Enabled := nprim > 0;
end;

procedure TMainForm.TopPageControlChange(Sender: TObject);
var i, k : integer;
begin

hideall;

with TopPageControl do
begin

  if activepage = referencetablesheet then
  with ReferencePageControl do
  begin
     FileParameterPageControl.Hide;
    // ReferencePageControlChange(self);
     Show;
  end;

  if activepage = FileParameterSheet then
  with FileParameterPageControl do
  begin
     ReferencePageControl.Hide;
     FileParameterPageControlChange( self );
     Show;
  end;

 { if activepage = referencetablesheet then
  begin
    datasetcontrol.hide;
    with ReferencePageControl do
    if visible then
    begin
     k := 0;
     for i := 0 to PageCount-1 do
      if pages[i].tabVisible then k := i;

      activepage := pages[ k ];
    end;
  end;  }

  if activepage = FileParameterSheet then
  begin
    datasetcontrol.Show;
    with FileParameterPageControl do
    if visible then
    begin
     k := 0;
     for i := 0 to PageCount-1 do
      if pages[i].tabVisible then k := i;

      activepage := pages[ k ];
    end;
  end;

end;

toppagecontrol.show;
end;

procedure TMainForm.TopPageControlResize(Sender: TObject);
begin
 dbpatstatgrid.Align := alclient;
 overviewgrid.Align := alclient;
 searchparamgrid.Align := alclient;

end;

procedure TMainForm.TrackBar1Change(Sender: TObject);
begin
 work3dchart.BottomAxis.Maximum := trackbar1.Position;
end;

procedure TMainForm.TranslateDatawithNewVVT1Click(Sender: TObject);
var i : integer;
begin
try

 setprojectdir;

 fvvttxttranslate := tfvvttxttranslate.create(self);


 fvvttxttranslate.ShowModal;

finally
  freeandnil( fvvttxttranslate );
end;
end;

procedure TMainForm.FileExitItemClick(Sender: TObject);
begin
 close;
end;

procedure TMainForm.FileMenuClick(Sender: TObject);
begin

  export1.Enabled := dm.BaseTable.Active;

  with dm.rawdatatable do
   ExportRawDataasTXTFiles1.enabled := active and (not isempty );

  with dm.BaseTable do
   RemoveSelectedDataname1.Enabled := Active and (not IsEmpty);

  RemoveDerivedFiles1.enabled      := RemoveSelectedDataname1.Enabled;

  //ClearProject1.Enabled           := dm.BaseTable.Active and (not dm.BaseTable.IsEmpty);

end;

(*
procedure TMainForm.EditCreate1Click(Sender: TObject);
var val : boolean;
begin
  hideall;
  with frcateg1 do
  begin
   AllowEditCategories;
   canreplace := false;
   align      := alclient;
   AdvDBAdjustColWidths( vvtgrid, 25, 16 );
   vvtgrid.EditMode := true;
   //vvtgrid.ReadOnly := false;
   vvtgrid.ShowHint := true;
   bottompanel.show;
   show;
  end;
end;
*)
procedure TMainForm.PreandRetrodiction1Click(Sender: TObject);
var found, includedep : boolean; i, k : integer;
begin

(*
try

 hideframes;

 includedep := true;

 screen.Cursor := crhourglass;

 if not CreatePreRetroTable then exit;

 if length( prddir ) > 0 then
   for I := 0 to High( prddir ) do
    finalize( prddir[ i ] );

 finalize( prddir );
 setlength( prddir, length( bp ) + 1 );

 for I := 1 to High( bp ) do
      GetAllIdsInPat( i, prddir[ i ] );

// finalize( preretdyntable );

 if not GetPreretrodictorsofID( currentid, true, includedep, true, found ) then
 begin
   showmessage('Search failed');
   exit;
 end;

// if not WritePreRetro2Table( preretdyntable ) then exit;

 if not updatemhsselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').asstring, true ) then exit;

 if not StatsUpdateAfterSelection( 0, false ) then exit;

 hideall;

 if not found then
 begin
   showmessage('No pre-/retrodictors found.');
   exit;
 end;

 preretro_on := true;

 {with frpreretro20141 do
 begin

  //  k := 0;
    show;

 end; }

// frmarkers20141.width := k + frmarkers20141.DBadvRetroPreGrid.scrollwidth + 5;

 BPselection2SortedArr( nprim+1, nnodes );

 Disorenablesave( true );

{ with frpreretro20141, DBadvRetroPreGrid do
  if rowcount > 1 then
   begin
    label5.Caption := dm.BaseTable.Fields[0].AsString;
    datasource.DataSet.First;
    DBadvRetroPreGridClickCell( self, 1, 2 );
    DBadvRetroPreGrid.Show;
    FrameResize(self);
   end; }

finally
 DisOrEnableSpinEdit( true );
 screen.Cursor :=crdefault;
end;
 *)
end;

procedure TMainForm.Prediction1Click(Sender: TObject);
var found, includedep : boolean; i, k : integer;
begin
  if length( predictionpatslist ) = 0
    then showmessage( 'No patterns found')
    else
    begin
       Uncheckmarkpreretro;
       SelectAndShowNew( predictionpatslist, false, true );
       cbpredictors.Checked   := true;
    end;
end;

procedure TMainForm.Prediction2Click(Sender: TObject);
var found, includedep : boolean; i, j : integer;  bm : tbookmark;
begin
(*
try

{ if dm.basetable.recordcount > 1 then
  begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
  end
  else exit; }

 hideframes;

 screen.Cursor := crhourglass;

 includedep := true;

 if not CreatePreRetroTable then exit;

 with dm.BaseTable do
 begin

    bm := getbookmark;

   // if fsetscope.ScopeGr.ItemIndex = 0 then
   // begin

       if not AllPreRetro2DynTable( fieldbyname('dataname').AsString, dm.MHStable, true, includedep ) then
       begin
         showmessage('Search failed');
         exit;
       end;

   { end
    else
    begin

       first;
       while not eof do
       begin

         getdata( 255, true );
         if not AllPreRetro2DynTable( fieldbyname('dataname').AsString, dm.MHStable, true, includedep ) then exit;

        next;
       end;

    end;}

    gotobookmark( bm );

 //   if not WritePreRetro2Table( preretdyntable ) then exit;

  end;

  if not getdata( 255, true ) then exit;

  {with frpreretro20141 do
  begin

    frpreretro20141.width := DBadvRetroPreGrid.columns[0].Width;

    for I := 1 to DBadvRetroPreGrid.columns.Count-1 do
     frpreretro20141.width := frpreretro20141.width + DBadvRetroPreGrid.columns[ i ].Width;

    frpreretro20141.width := frpreretro20141.width + DBadvRetroPreGrid.ScrollWidth + 5;

  end;}

//  if not frpreretro20141.SetForwBackwMinSpins then exit;

//  if not frpreretro20141.NewSelectAllIdsInTable  then exit;

  if not updatemhsselection( dm.MHStable, dm.BaseTable.Fields[0].AsString, true ) then exit;

  BPselection2SortedArr( 1, nnodes );
  DisOrEnableSpinEdit( true );

  currentonly   := true;
  //redrawdiagram := true;

 // VIC frdiavic1.bParamcheck.Checked := true;

  finally

    DisOrEnableSpinEdit( true );
    MainSpinEditChange(self);

    btpatterndiagram1.Click;

//  frpreretro20141.DBadvRetroPreGrid.RowCount := dm.preretrotable.recordcount + 2;

  dm.preretrotable.Last;
  dm.preretrotable.first;

 // frpreretro20141.align := alright;
//  frpreretro20141.show;


  freeandnil( ffilter );
  screen.cursor := crdefault;

 end;
*)
end;

procedure TMainForm.PredictionTreeFormat1Click(Sender: TObject);
begin
 fpredictionformat.showmodal;

 if diapanel.visible then diagrams.Click;
end;

procedure TMainForm.Print1Click(Sender: TObject);
begin
{with frpointplot1 do
 if Visible then
  with chartbook1, charteditor1 do
  begin
   case tabindex of
    0 : Chart := chart1;
    1 : Chart := chart2;
    2 : Chart := chart3;
    3 : Chart := chart4;
   end;
   chart.Print;
  end;}
end;

procedure TMainForm.SpeedButton12Click(Sender: TObject);
begin
hideframes;
 DisOrEnableTopMenuItems;

 {if patternsfound then ShowTopPageControl( patternstatisticssheet )
 else if nprim > 0 then ShowTopPageControl( DataParameters )
 else if dm.VVT.active and ( not dm.vvt.isempty ) then ShowTopPageControl( tabsheet2 )
 else toppagecontrol.hide; }
end;

procedure TMainForm.SpeedButton13Click(Sender: TObject);
begin
hideframes;
toppagecontrol.Hide;
showfrpattables;
end;

procedure TMainForm.SpeedButton1Click(Sender: TObject);
begin
plpatsinrawdata.Visible := not plpatsinrawdata.Visible;
end;

procedure TMainForm.sbTogglePatsinRawdataClick(Sender: TObject);
var i, j, k : integer; x : tmpp; s : string; bm : tbookmark;
begin

 with dm.BaseTable do
 begin
  close;
  open;

  if controlsdisabled then
   enablecontrols;

   if datanamegrid.enabled  then
    open;

 end;

 exit;//!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

 if not UpDynAbsTab22( currentid, x ) then exit;

 GetTerminalStringList( currentid );

 with dbGrid3 do
 begin

  Options := Options + [dgMultiSelect, dgrowselect];
  SelectedRows.Clear;

  with DataSource.DataSet do
  begin

    disablecontrols;

    if not active
     then open;

    columns.Clear;

    columns.Add;
    columns.Add;

    columns[0].FieldName := 'time';
    columns[1].fieldname := 'eventtype';
    columns[1].width     := 512;

    //    columns[1].color     := clblue;
//    columns[1].Font.color := clblue;
//    columns[1].Font.style := [fsbold];

    Filtered := false;
    filter   := 'dataname = ' + quotedstr( currentdataname );
    filtered := true;

    First;
    if recordcount > 0 then
    while not eof do
    begin
        s := trim( lowercase( Fields[1].asstring ));
        j := terminalstringlist.IndexOf( s );
        if ( j > -1 ) then
        begin
         k := indexinlist( x[ j ], fields[ 2 ].asinteger );
         if k > -1 then
          begin
      //      SelectedRows.CurrentRowSelected := True;
     //       showmessage( inttostr( bdAdvGrid1.SelectedRowCount ));
          end;
        end;
       next;
    end;

    first;
    patsinrawoccno := 0;
    enablecontrols;

  end;
 end;
end;

procedure TMainForm.sbshowterminalsClick(Sender: TObject);
begin
showterminals := not showterminals;
StaticTreeDraw;
showstatictree := true;
//statictree.Width := zzpanel.Width div 4;
//statictree.Show;
end;

procedure TMainForm.sbzztreeOnoffClick(Sender: TObject);
begin
try

 zzleftsplitter.Visible := not zztreepanel.visible;

 zztreepanel.visible    := zzleftsplitter.Visible;

 zzchartresize( self );

 application.ProcessMessages;

 myttree11resize( self );

except
  exit
end;
end;

procedure TMainForm.testbuttonClick(Sender: TObject);
begin
{fshowoccsections := tfshowoccsections.create(self);
fshowoccsections.ShowModal;
freeandnil( fshowoccsections );}
end;

procedure TMainForm.sbbackClick(Sender: TObject);
var i : integer;
begin
try

  if ( length( latestids ) > 0 ) then
    if strtoint( idedit.Text ) <> latestids[ high( latestids ) ]
     then setlength( latestids, length( latestids )-1 );

  if ( length( latestids ) > 0 ) then
  begin

    if InIntegerDynList( selectiondynintbuf, latestids[ high( latestids ) ] ) > -1 then
    begin
     if strtoint( idedit.Text ) <> latestids[ high( latestids ) ] then
     begin
       idedit.Text := inttostr( latestids[ high( latestids ) ] );
       IdEditDblClick(self);
     end;
    end;

    setlength( latestids, length( latestids )-1 );

    sbback.Enabled := ( length( latestids ) > 0 );

  end;

except
  exit
end;
end;

procedure TMainForm.sbshuffleallClick(Sender: TObject);
begin
 InitColumn( dm.EventTypeTable, 'canRandomize', 'y' );
end;

procedure TMainForm.sbshufflenoneClick(Sender: TObject);
begin
 InitColumn( dm.EventTypeTable, 'canRandomize', 'n' );
end;

procedure TMainForm.SinglePatStatisticsClick(Sender: TObject);
begin
try

  if not patternsfound then exit;
  if length( selectiondynintbuf ) < 1 then exit;

  hideall;

 if not frgridbook1.UpdateTables09( selectiondynintbuf[ spinvalue ] ) then exit;
 frgridbook1.Align := alclient;
 frgridbook1.show;

 DisorenableSave( true );

except
  exit
end;
end;

procedure TMainForm.DisOrEnableSpinEdit( value : boolean );
begin
if {value and }( length( selectiondynintbuf ) > 0 ) then
begin
  sbfirst.enabled       := true;
  sblast.enabled        := true;
  MainSpinEdit.enabled  := true;
  MainSpinEdit.Value    := 1;
  MainSpinEdit.MaxValue := length( selectiondynintbuf );
  sbLast.Caption := inttostr( MainSpinEdit.MaxValue );
  //edit1.Enabled := true;
 end
 else
 begin
  sbfirst.enabled    := false;
  sblast.enabled     := false;
  {MainSpinEdit.enabled  := false;
  with MainSpinEdit do
  begin
   minvalue := 0;
   maxvalue := minvalue + 1;
   if length( selectiondynintbuf ) > minvalue  then
   begin
     MaxValue := length( selectiondynintbuf );
   end;
  end; }
  disablepatternitems;
  sbselectall.enabled := patternsfound;
  sbLast.Caption := '';
  //edit1.Enabled := false;
 end;
end;

procedure TMainForm.RawDataTable1Click(Sender: TObject);
begin
 setcurrentdir( projectpath );
 with dm.rawdatatable do
  if (not Active ) or IsEmpty then
  begin
   showmessage('Raw Data Table export failed. Table is closed or empty.');
   exit;
  end;

 if not Export_Table( dm.rawdatatable, tffDBase, '-', false ) then exit;
// showmessage( 'The Dbase file ' + addbackslashS( projectpath ) + changefileext( dm.RDT.tablename, '.dbf' ) + ' has been created');


 if not Export_Table( dm.rawdatatable, tffsdf, TAB, true ) then exit;;
// showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( dm.RDT.tablename, '.txt' ) + ' has been created');

end;

procedure TMainForm.RawDataTAble3Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 //showtoppagecontrol( referencetablesheet );
 //referencePageControl.activepage := rdtsheet;
end;

procedure TMainForm.DataNameGridEnter(Sender: TObject);
begin
 showmessage('asfasdf');
end;


procedure TMainForm.DeletePatternFilters;
begin
if fileexists( qualfiltername )  then deletefile( qualfiltername );
end;


procedure TMainForm.LeftAxisToggle1Click(Sender: TObject);
begin
 zzoccchart.LeftAxis.Visible := not zzoccchart.LeftAxis.Visible;
end;

procedure TMainForm.LengthDistribution1Click(Sender: TObject);
begin
try

   if not patternsfound then exit;
   if length( selectiondynintbuf ) < 1 then exit;

   screen.cursor := crhourglass;

{    if not chartframe1.visible
     then HideAll;  }

    LenLevFreq2Larr( 'len' );

    {with chartframe1 do
    begin
     panel1.show;

     frfreqchart2.listbox1.Hide;
     frfreqchart2.checkbox2.hide;
     frfreqchart2.checkbox2.checked := false;

     //LengthDistri( frfreqchart1.dbchart1 );
    end;}

   // disorenablesave( true );
    disorenablecopy( true );

  finally

   ShowChartFrame;

   screen.cursor := crdefault;

  end;
end;

procedure TMainForm.sbETunselectallClick(Sender: TObject);
begin
 InitColumn( dm.EventTypeTable, 'selected', 'N' );
end;

(*

  procedure TMainForm.SelectActorReflections1Click(Sender: TObject);
  var i, j : integer; c : tintegerdynarray; icol1, irow1, icol2, irow2 : integer;
  begin
  try

    fselectitems := Tfselectitems.create(self);

    fselectitems.caption := 'Select Item Pair';

    with fselectitems do
    begin
      srclist.items.assign( varvaldir[ 0 ] );
      dstlist.clear;
      showmodal;

      if ( modalresult <> mrok ) or ( dstlist.count < 2 ) then exit;

      screen.cursor := crhourglass;

      if not UpItemsIdsDir then exit;

      i := vvtitemslist.indexof( dstlist.items[ 0 ] );

      j := vvtitemslist.indexof( dstlist.items[ 1 ] );

      if not CopyList2List( itemsidsdir[ i ], c ) then exit;

      if not AddIntList( c, itemsidsdir[ j ], true ) then exit;

      //Now only and all ids containing either item should be in c
      //only ids > nprim are of interest at first

      with dm.basetable do
       if not SelectListedIdsExclusively( dm.mhstable, fieldbyname('dataname').asstring, c ) then exit;

      if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

      //Next compare all pairs of these ids (> nprim) to each other
      //to see if any pairs are identical for this reflection pair

      if not GetVarVal( dstlist.items[ 0 ],  icol1, irow1 ) then exit;
      if not GetVarVal( dstlist.items[ 1 ],  icol2, irow2 ) then exit;

      if icol1 <> icol2 then exit;

      if not GetItemPairReflections( icol1, irow1, irow2, c ) then exit;

      with dm.basetable do
       if not SelectListedIdsExclusively( dm.MHStable, fieldbyname('dataname').asstring, c ) then exit;

      if not StatsUpdateAfterSelection( 0 {fsetscope.ScopeGr.ItemIndex}, false ) then exit;

      if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
      BPselection2SortedArr( nprim+1, nnodes );
      DisOrEnableSpinEdit( true );

      if frnewmultiruns1.Visible
        then sbrandnorm.click
        else MainSpinEditChange(self);

    end;

  finally
    freeandnil( fselectitems );
    screen.cursor := crdefault;
  end;
  end;

*)
procedure TMainForm.SelectAll( inall : boolean );
var i, count, nfiles, nx : longint; s : string;
saveplace : Tbookmark;
begin
if not dm.basetable.active then exit;
if  dm.basetable.isempty then exit;

saveplace := nil;

with dm.BaseTable do
 if active and ( not isempty ) then
 try

    saveplace := getbookmark;
    disablecontrols;
    if inall then first;

    if inall then nfiles := get_n_of( 2 ) else nfiles := 1;

    nx := 0;

   repeat

        if fileexists( fieldbyname('dataname').AsString + '.ssm' ) then
          deletefile( pchar( fieldbyname('dataname').AsString + '.ssm' ) );

        //if fieldbyname('FullSet').asstring = 'N' then

        if inall then getdata( 2, true );

        {if nnodes > nprim
         then clearpermexclude(nprim+1, nnodes );}

        for i := 1 to nnodes do bp[ i ]^.ninselectedsamples := -1;

        if nnodes > nprim then
         if not resetallokpatterns then exit;

        //outtsp( currentdataname );
        inc( nx );
        //statusline.Panels[0].Text := ProCentProgressBar( nx, nfiles );
        statusline.SimpleText := inttostr( round( ( nx / nfiles ) *100 )) + '%';
        edit;

        fieldbyname('FullSet').asstring  := 'Y';
        fieldbyname('samples').asinteger := getnperiods;

      if inall then next;

    until eof or ( not inall );

   finally
    if state in [dsedit ] then
    begin
     post;
     edit;
    end;
    enablecontrols;

    if not isempty then
     gotobookmark( saveplace );

    DataNameGrid.Update;

    GetData( 255, true );

    BPselection2SortedArr( nprim+1, nnodes );

     if ( length( selectiondynintbuf ) > 0 ) then
      if diapanel.visible then diagrams.click else
      if frpaths2010.visible then frpaths2010.Visible := true
        else ShowTopPageControl( FileParameterSheet );

   end;
end;

procedure TMainForm.SelectAllPatterns1Click(Sender: TObject);
var s : string; I: Integer;
begin
try

 // showmessage('getnmarked=' + inttostr( GetBpNmarked ));

  if not dm.mhsrandomtable.isempty then
  begin
    showmessage('NOTE: Any selections will be applied to random run results also.');
  end;

  if dm.basetable.recordcount > 1 then
  begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
  end;

  try

     screen.Cursor := crhourglass;

     for I := 1 to nprim do
       bp[ i ]^.selected := true;

     finalize( sampleinstanceselarr );

     s := dm.basetable.fieldbyname('dataname').asstring;
     if fsetscope.ScopeGr.ItemIndex = 1 then s := '';

     if not SelectAllMHSPats( s, true ) then exit;

 //    showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     if not UpdateBpSelection( dm.MHStable, currentdataname, true ) then exit;
     BPselection2SortedArr( nprim+1, nnodes );

 //    showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     if not MHSMarkedToBp then exit;

 //    showmessage('getnmarked=' + inttostr( GetBpNmarked ));

   {  with dm.markertable do
      if active and ( not isempty ) then EmptyTable; }
    { with dm.preretrotable do
      if active and ( not isempty ) then EmptyTable;  }

 //    if frmarkers20141.Visible then frpreretro20141.Hide;
 //    if frpreretro20141.Visible then frpreretro20141.Hide;

     getdata( 255, true );

 //    showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     if not resetallokpatterns then exit;

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

  finally

    DisOrEnableSpinEdit( true );
    application.ProcessMessages;
    screen.cursor := crdefault;

  end;
except
 exit
end;

end;

procedure TMainForm.SelectAllPatterns;
begin
  SelectAllPatterns1Click(Self);
end;

procedure TMainForm.SelectAllReflectedPatterns1Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;

  if SelectAllReflections then
   begin

     if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

     if not StatsUpdateAfterSelection( 0 {fsetscope.ScopeGr.ItemIndex}, false ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);
   end;

finally
 screen.Cursor := crdefault;
end;
end;

function TMainForm.SelBranchesInCurrDNSelection( readdata : boolean ): boolean;
var i :integer;
begin
result := false;
try

  if readdata then getdata( 255, false );

  for I := nprim+1 to nnodes do
   if bp[ i ]^.selected then     
    SelectPatAndAllItsBranches( bp[ i ] );

except
 exit
end;
result := true;
end;

procedure TMainForm.SelectAllSubPatterns1Click(Sender: TObject);
var
  I: Integer; bm : tbookmark;
begin
try

  if not dm.MHSRandomTable.IsEmpty then
       showmessage('NOTE: Any selections will be applied to random run results also.');

  if dm.basetable.recordcount > 1 then
  begin
    fsetscope.ShowModal;
    if fsetscope.ModalResult <> mrok then exit;
  end;

  screen.Cursor := crhourglass;

  with dm.BaseTable do
  begin

     bm := getbookmark;
     disablecontrols;

     if fsetscope.ScopeGr.ItemIndex = 1 then first;

     while not eof do
     begin

       SelBranchesInCurrDNSelection( fsetscope.ScopeGr.ItemIndex = 1 );

       if not BPselectionToIntbuf( selectiondynintbuf, nprim+1, nnodes ) then exit;
       if not SelectListedIdsExclusively( dm.MHStable, dm.BaseTable.Fields[0].asstring, selectiondynintbuf ) then exit;       

       if fsetscope.ScopeGr.ItemIndex = 0 then break;

      next;

     end;

     if fsetscope.ScopeGr.ItemIndex = 1 then
      gotobookmark( bm );

     enablecontrols;

  end;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  DisOrEnableSpinEdit( true );

  if fsetscope.ScopeGr.ItemIndex = 1 then
   with datanamegrid do
    datanamegridCellClick( columns[0] );

  if not BPselection2SortedArr( nprim+1, nnodes ) then exit;

finally
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectandShowAllEventTypesinPatterns1Click(Sender: TObject);
begin
try

  screen.Cursor := crhourglass;

  if nnodes <= nprim then exit;

  if not SearchParamTable2Arr( currsearchparam ) then exit;

  if not SelectPatETsExclusively then
  begin
    showmessage( 'Selection failed' ) ;
    exit
  end ;


finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectandShowTarget1Click(Sender: TObject);
begin
if focalid > 0 then
  SelectAndShowExclusively( focalid );
end;

procedure TMainForm.SelectaSet1Click(Sender: TObject);
begin
  hideall;
  frstartstop1.show;
end;

procedure TMainForm.SelectAssociates1Click(Sender: TObject);
begin
EventTypes2.enabled := true;

SelectPatternswithSatellites1.enabled :=
   SatellitesFound( dm.basetable.fieldbyname('dataname').asstring );

Taboos1.enabled :=
   TaboosFound( dm.basetable.fieldbyname('dataname').asstring );

end;

procedure TMainForm.SelectaStopSet1Click(Sender: TObject);
begin
  hideall;
  frstartstop1.show;
end;

procedure TMainForm.PQClick(Sender: TObject);
begin
// fpq.showmodal;
end;

procedure TMainForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var s : string;
begin
 if key = 112 then
 begin
   s := extractfilepath( paramstr( 0 ) ) ;
   s := addbackslashS( s ) + 'ThemeHelp.chm';
   ExecuteFile( s ,'','.',SW_SHOWNORMAL);
 end;
end;

procedure TMainForm.RunDataExchangeProgram1Click(Sender: TObject);
var filename : string; err : integer;
begin
filename := addbackslashs( extractfilepath( paramstr( 0 ))) + 'DEP\' + 'PatternVision DEP.exe';
err := ShellExecute(handle,'open',PChar(filename), '','',SW_SHOWNORMAL);
if inrange( err, 2, 3 ) then
 showmessage('Path or file not found');
end;

function TMainForm.RunQualitativeFilter( initialstring : string ) : boolean;
var saveplace : Tbookmark;
begin
result := false;

saveplace := nil;

if not assigned( vmhs ) then exit;
if not dm.basetable.active then exit;
if  dm.basetable.isempty then exit;


try

 saveplace := dm.BaseTable.GetBookmark;

{ ffilter := tffilter.create(self);

 ffilter.templateedit.text := initialstring;
 PatternFilter := true;
 ffilter.showmodal; }

 if ffilter.mychangemade then
 begin
  fpromeminifile.SetPatternFilterState( 'On' );

  screen.cursor := crhourglass;

  with dm.BaseTable do
    if not isempty then
     GotoBookmark( saveplace );

  datanamegrid.Update;
  getdata( 255, true );
  screen.Cursor := crdefault;                         //12.06.04
 end;

finally

 if ( length( selectiondynintbuf ) < 1 )
  then ShowTopPageControl( patternstatisticssheet );

  dm.BaseTable.freebookmark( saveplace );

  ffilter.Templateedit.Clear;

 end;


result := true;

end;


procedure TMainForm.RunTubroDBViewer1Click(Sender: TObject);
// see documentation at:
//   http://tekreaders.com/blog/2011/08/03/shellexecute-in-delphi-launch-external-applications/
var filename : string; err : integer;
begin
filename := extractfilepath( paramstr( 0 )) + 'DBViewer.exe';
err := ShellExecute(handle,'open',PChar(filename), '','',SW_SHOWNORMAL);
if inrange( err, 2, 3 ) then
 showmessage('Path or file not found');
end;

procedure TMainForm.ContentAndOrderSelection1Click(Sender: TObject);
var datnam : string;  bm : tbookmark;
  I: Integer;
begin
try
  try

    // showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     if not dm.MHSRandomTable.IsEmpty then
     begin
       showmessage('NOTE: Any selections will be applied to random run results also.');
     end;

     if dm.basetable.recordcount > 1 then
     begin
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then exit;
     end;

     datnam := dm.basetable.fieldbyname('dataname').asstring;
     if fsetscope.ScopeGr.ItemIndex = 1 then datnam := '';

     if assigned( ffilter )
      then freeandnil( ffilter );
     ffilter := tffilter.Create(self);

     PatternFilter := true;

     if selectiontemplate <> '' then
       ffilter.templateedit.text := selectiontemplate;

     //showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     ffilter.showmodal;

     screen.Cursor := crhourglass;

     if ffilter.ModalResult <> mrok then exit;

     bm := dm.BaseTable.GetBookmark;

     if not UpMatchTermTable( ffilter.templateedit.text, projecteventtypes, MatchTermTable ) then exit;

     if not FilterPatternTable( dm.MHStable, datnam, projecteventtypes, MatchTermTable,
                                orandorderindex, keepdropindex ) then exit;

     if not dm.MHSRandomTable.IsEmpty then
       if not FilterPatternTable( dm.MHSRandomTable, datnam, projecteventtypes, MatchTermTable,
                                  orandorderindex, keepdropindex ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

//     if not updateBPselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring ) then exit;

    // showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     dm.BaseTable.GotoBookmark(bm);
     getdata( 255, true );

    // showmessage('getnmarked=' + inttostr( GetBpNmarked ));

     BPselection2SortedArr( nprim+1, nnodes );

     if not MHSMarkedToBp then exit;

     DisOrEnableSpinEdit( true );

 {    with frmarkers20141 do
      if visible then
       if markers
        then sbmarkers.Click
        else bthide.click;
  }

     currentonly   := true;
     //redrawdiagram := true;

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

  finally

    DisOrEnableSpinEdit( true );
    freeandnil( ffilter );
    screen.cursor := crdefault;

  end;

except
 exit
end;
end;

procedure TMainForm.CooccurrenceClick(Sender: TObject);
begin
try
 fcolorgrid := Tfcolorgrid.create(self);

 fcolorgrid.showmodal;

finally
 freeandnil( fcolorgrid );
end;
end;

procedure TMainForm.QuantitativeSelection1Click(Sender: TObject);
var s : string; bm : Tbookmark;
begin
try
  try

     if not dm.MHSRandomTable.IsEmpty then
     begin
       showmessage('NOTE: Any selections will be applied to random run results also.');
     end;

     if dm.basetable.recordcount > 1 then
     begin
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then exit;
     end;

     bm := dm.BaseTable.GetBookmark;

     if assigned( fquantfilter ) then freeandnil( fquantfilter );
     fquantfilter := Tfquantfilter.create(self);
     fquantfilter.showmodal;
     if fquantfilter.modalresult <> mrok then exit;
     fquantfilter.Form2MinMaxFilter;
     if NoChange then exit;

     finalize( sampleinstanceselarr );

     s := dm.basetable.fieldbyname('dataname').asstring;
     if fsetscope.ScopeGr.ItemIndex = 1 then s := '';

     screen.cursor := crhourglass;

     if not ExecMHSQuantSelection( dm.MHStable, s ) then exit;

     if not dm.MHSRandomTable.IsEmpty then
      if not ExecMHSQuantSelection( dm.MHSrandomtable, s ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

//     if not updateBPselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring ) then exit;

     dm.BaseTable.GotoBookmark(bm);
     getdata( 255, true );

     if not MHSMarkedToBp then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

  {   with frmarkers20141 do
      if visible then
       if markers
        then sbmarkers.Click
        else bthide.click;  }

     currentonly   := true;
     //redrawdiagram := true;

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

  finally

    DisOrEnableSpinEdit( true );
    screen.cursor := crdefault;

  end;
except
 exit
end;

end;

procedure TMainForm.DatanamegridOLDCellClick(Column: TColumn);
begin
if searchongoing then exit;
 try
  if not GetData( 255, true ) then exit
 except
  exit;
 end;

 try
  //SetSearchAnalyzeState;
 except
  exit;
 end;

end;

procedure TMainForm.DbEditExitHandler( Sender: TObject );
var edx : tdbedit;
begin
with sender as tdbedit do
with sender do
with datasource.DataSet do
begin

 if not active then exit;

 edx := tdbedit( sender );
 //showmessage( edx.Text );
 if edx.Text = '' then exit;
 edx.Update;

 if State <> dsedit then edit;

with frsetsearchparam1 do
begin

 if sender = dbedit1 then
 begin
   if strtoint( edx.text ) < 2 then
   begin
    Field.value := cminimumab;
    showmessage('Minimum Occurrences: must be >1 ; set to default =' + Field.value );
   end;
  end;

 if sender = dbedit2 then
 begin
   if Field.value <= 0 then
   begin
    Field.value := csignlevel;
    showmessage('Significance Level must be >0.0 ; Set to default value= ' + floattostr( csignlevel ) );
   end;
  end;

end;

  edx.Update;
  if state in [ dsedit, dsinsert ] then
  begin
   post;
   edit;
  end;

 end
end;


procedure TMainForm.btStopProcessingMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin

 application.ProcessMessages;

 cursorold := screen.Cursor;

 screen.cursor := crdefault;

 application.ProcessMessages;

end;

procedure TMainForm.Burst1Click(Sender: TObject);
begin
fburstformat.showmodal;
if diapanel.visible then diagrams.Click;
end;

procedure TMainForm.BurstIntervals1Click(Sender: TObject);
var a, b, L1, L2 : TIntegerDynArray;
begin
 with bp[ currentid ]^ do
 begin
  if not  SerId2DynIntarr( bp[ idleft ].e_ser, a ) then exit;
  if not  SerId2DynIntarr( bp[ idright ].b_ser, b ) then exit;
 end;

 if not GetABdistances( a, b, 0, DoubleSeriesOfId( currentid), L1, L2 ) then exit;
end;

procedure TMainForm.BurstsAndPacketssheetShow(Sender: TObject);
begin
screen.Cursor:= crhourglass;
  if not DBAdjustColWidths( burstandpacketgrid, 50, 50 ) then exit;
screen.Cursor:= crdefault;
end;

procedure TMainForm.btPlayCurrentPatternClick(Sender: TObject);
var i : integer; dt, dt9, dtk, dtw : double;
begin
with fmusic2021 do
begin

  muschart := zzchart;

  fmusic2021.PlaySinglePattern( currentid );

end;
end;

procedure TMainForm.SearchPanel2MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
 if searchongoing then
  screen.cursor := crhourglass else screen.Cursor := crdefault;

 if stopprocessing then
 begin
  screen.cursor := crdefault;
 end;
end;

procedure TMainForm.SaveSelection1Click(Sender: TObject);
var selectionlist : tstringlist; i : integer;
begin
sdsaveselection.initialdir := projectpath;
if assigned( vmhs ) then
if sdsaveselection.execute then
with sdsaveselection do
begin
  selectionlist := Tstringlist.create;
  for i := nprim+1 to nnodes do
   if IsSelected( i ) then selectionlist.add( inttostr( i ));

  selectionlist.insert(0, lowercase(currentdataname) );
  selectionlist.SaveToFile( filename );
  freeandnil( selectionlist );
end;
end;

procedure TMainForm.ResetMarkerPercent1Click(Sender: TObject);
var integerstring : string;
begin
screen.Cursor := crhourglass;
if nnodes <= nprim then exit;

try
 try

  integerstring := inttostr( markerpercentcrit );
  if not InputQuery('Set New Marker %', 'Enter the Integer % Value', integerstring ) then exit;


 if trim( integerstring ) = inttostr( markerpercentcrit ) then exit;


  if not IsPosInteger( trim( integerstring )) or
   ( not inrange( strtoint( trim( integerstring )), 1, 100 ))  then
  begin
    showmessage('the specified % value must be a integer between 1 and 100');
    exit;
  end;

  markerpercentcrit := strtoint( trim( integerstring ));

  if not IdsInPats2MarkersinPatsDir( markerpercentcrit ) then exit;
  if not UpDictorsDir then exit;

 except
   showmessage('Error creating directories');
 end;

finally
 screen.Cursor := crdefault;
end;

end;

procedure TMainForm.ResetRandomPatternColors1Click(Sender: TObject);
var i : integer;
begin

  if DrawAllSelectedPatterns1.Checked  then
  begin
   Copyintegerdynarr( selectiondynintbuf, drawOccsidsarr );
   finalize( vlinecolors );
   for i := 0  to high( drawOccsidsarr ) do
     AddColor( vlinecolors, rgb( random( 255 ), random( 255 ), random( 255 ) ));
  end;

  diagramsclick( self);
end;

procedure TMainForm.ResetTarget1Click(Sender: TObject);
begin
focalid := -1;
ptarget  := nil;
sbselectall.Click;
end;

procedure TMainForm.restorecolorsClick(Sender: TObject);
begin
if not BpColorsFromlist then
 showmessage( 'BpColorsFromlist failed');
end;

function RestoreBPmarkings : boolean;
var i :integer; qlist : tstringlist;
begin
result := false;
try

 if not fileexists( addbackslashs( projectpath ) + currentdataname + '.mrk' ) then
 begin
   result := true;
   exit;
 end;

 qlist := tstringlist.Create;

 qlist.LoadFromFile( addbackslashs( projectpath ) + currentdataname + '.mrk'  );

 with qlist do
  for I := 0 to count-1 do
    mark( strtoint( qlist[ i ] ) );

 freeandnil( qlist );

except
 exit
end;
result := true;
end;

procedure TMainForm.RestoreMarkedClick(Sender: TObject);
begin

 if not RestoreBPmarkings then
  showmessage('restoremarkedlist failed');

 if not SaveBp2MHSmarking( dm.mhstable, currentdataname ) then
  showmessage('SaveMHSmarking failed');

end;

procedure TMainForm.RestoreOriginalData1Click(Sender: TObject);
var i : integer; list : tstringlist;
 xsum, xmean, xstd, xminimum, xmaximum : extended;
begin
 GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

 if xsum > 0 then
  if MessageDlg('All Previous Results Will Be Deleted. Continue?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

try

  screen.cursor := crhourglass;
  list := tstringlist.create;

  if RestoreBackUpRawData then
   begin

     if not StringColumn2ListMixedTools( dm.rawdatatable, 'dataname', list, false ) then exit;

    ClearFDTableRows(dm.BaseTable);

    ClearFDTableRows(dm.MHSRandomTable);

     for I := 0 to list.Count-1 do
      if not AfterRawDataAdditionOrChange( list[ i ] ) then exit;

   //  if not SetClassSelectionTable then exit;  //new here 17.03.2017

   end;

finally
  freeandnil( list );
  screen.Cursor := crdefault;
  datanamegridCellClick( datanamegrid.columns[0]);
  sbeventtimeplot.Click;
 end;
end;

procedure TMainForm.RestoreSavedSelection1Click(Sender: TObject);
var selectionlist : tstringlist; i : integer;
begin
odloadselection.initialdir := projectpath;
if assigned( vmhs ) then
if odloadselection.execute then
with odloadselection do
begin
  selectionlist := Tstringlist.create;
  selectionlist.LoadFromFile( filename );

  with selectionlist do
  begin
   if selectionlist[0] <> lowercase(currentdataname) then
   begin
    if not dm.BaseTable.Locate( 'DATANAME', selectionlist[0], [locaseinsensitive ] ) then
    begin
     showmessage('Selection data-set name ' + selectionlist[0] + ' is not in project');
     freeandnil( selectionlist );
     exit;
    end
    else
    begin
     getdata( 255, true );
     //SetSearchAnalyzeState;
    end;
   end;

   SelUnselBpIds( nprim+1, nnodes, true );
   for i := 1 to count-1 do
    if (selectionlist[ i ] <> '') and IsStrNumeric(selectionlist[ i ], '0123456789') then
      select( strtoint( selectionlist[ i ] ));
  end;

  freeandnil( selectionlist );

  BPselection2SortedArr( nprim+1, nnodes );

  if ( length( selectiondynintbuf ) < 1 )
  then
  begin
   showmessage('No patterns correspond to the specified criteria.');
   ShowTopPageControl( PatternStatisticsSheet )
  end
  else
  begin
    //tpatterndiagrams.Down := true;
    showtree_frame;
  end;
end;
end;

procedure TMainForm.Retroandprediction1Click(Sender: TObject);
var i : integer; x : tintegerdynarray;
begin
(*
try

  showmessage('has a known bug; being repaired');
  exit;

     fretropreparams := Tfretropreparams.create(self);
     fretropreparams.showmodal;
     if fretropreparams.modalresult <> mrok then exit;

     screen.cursor := crhourglass;

     with fretropreparams, spinedit1, rg do
      if not GetRetroPre( dm.mhstable, currentdataname, currentid, value, itemindex = 0 ) then exit;

     if not StatsUpdateAfterSelection( 0, false ) then exit;

     if not UpdateBpSelection( dm.MHStable, currentdataname ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );

     MainSpinEdit.Value := 1;

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

  finally

    DisOrEnableSpinEdit( true );
    freeandnil( fretropreparams );
    screen.cursor := crdefault;

  end;
  *)
end;

procedure TMainForm.Retrodiction1Click(Sender: TObject);
begin
 if length( retrodictionpatslist ) = 0
    then showmessage( 'No patterns found')
    else
    begin
       Uncheckmarkpreretro;
       SelectAndShowNew( retrodictionpatslist, false, true );
       cbretrodictors.Checked := true;
    end;
end;

procedure TMainForm.ReverseCurrentSelection1Click(Sender: TObject);
var s : string;
begin
try

  if not dm.MHSRandomTable.IsEmpty then
   showmessage('NOTE: Any selections will be applied to random run results also.');

  if dm.basetable.recordcount > 1 then
     begin
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then exit;
     end;

  screen.Cursor := crhourglass;

  if fsetscope.ScopeGr.ItemIndex = 0
   then s := dm.basetable.fieldbyname('dataname').asstring
   else s := '';

  if not ReverseSelection( dm.mhstable, s ) then exit;

  if not dm.mhsrandomtable.isempty then
   if not ReverseSelection( dm.mhsrandomtable, s ) then exit;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
  BPselection2SortedArr( nprim+1, nnodes );
  DisOrEnableSpinEdit( true );

  if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.btPatterndiagram3Click(Sender: TObject);
begin
(*
if not assigned( vmhs ) then exit;
if not patternsfound then exit;
if length( dynintbuf ) < 1 then exit;

  {finalize( frdiagrams1.drawidsarr );
  addint( frdiagrams1.drawidsarr, GETcurrpat ); }

  HideAll;
  toppagecontrol.Hide;

  frdiagrams1.align := alclient;
  frdiagrams1.Show;
  if not frdiagrams1.SetGraphElements( 3 ) then exit;
  if not frdiagrams1.drawit( false ) then exit;

  copy1.Enabled  := true;
  sbCopy.Enabled := true;
*)
end;

procedure TMainForm.btPauseProcessingMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 application.ProcessMessages;

 cursorold := screen.Cursor;

 screen.cursor := crdefault;

 application.ProcessMessages;
end;

procedure TMainForm.btResetClick(Sender: TObject);
begin
with dm.AttractorstatesTable do
begin
 Filtered := false;
 first;
end;

if not GetMinMaxAttractors( minattractors, maxattractors ) then exit;

edminattractors.Text := inttostr( minattractors );
edmaxattractors.Text := inttostr( maxattractors );

SelectByWindowsSeries1Click(self);
end;

procedure TMainForm.sbNonCanBelumpedClick(Sender: TObject);
begin
 InitColumn( dm.EventTypeTable, 'canlump', 'N' );
end;

procedure TMainForm.sbpagecontrol2Click(Sender: TObject);
begin
hideall;
if not dm.BaseTable.isempty
  then showtoppagecontrol( fileparametersheet )
  else showtoppagecontrol( referencetablesheet );
end;

procedure TMainForm.btPatternDiagram2Click(Sender: TObject);
begin
(*
if not assigned( vmhs ) then exit;
if not patternsfound then exit;
if length( dynintbuf ) < 1 then exit;

  {finalize( frdiagrams1.drawidsarr );
  addint( frdiagrams1.drawidsarr, GETcurrpat ); }

  HideAll;
  toppagecontrol.hide;

  frdiagrams1.align := alclient;
  frdiagrams1.Show;
  if not frdiagrams1.SetGraphElements( 2 ) then exit;
  if not frdiagrams1.drawit( false ) then exit;

  disorenablecopy( true );
*)
end;

procedure TMainForm.N4Click(Sender: TObject);
var i : integer;
begin

 if fileexists( 'CurrentFiles.txt' ) then
 begin

  sslFilenames.loadfromfile('CurrentFiles.txt');

  combobox1.clear;
  combobox1.Text := ('N files = ' + inttostr( sslFilenames.count ));
  for I := 0 to sslFilenames.Count-1 do
   combobox1.Items.add( ExtractFileName( sslFilenames[ i ] ) );

   projectpath := extractfilepath( sslFilenames[ 0 ] );

  //label27.Caption := 'Dir= ' + projectpath;

 end
 else
  if sslFilenames.Count < 1 then
    New21.Click;

 // if not TxtFiles2Alldata then

  if not TxtFiles2Mpsample then
    showmessage('TxtFiles2Mpsample failed');

//   tdivider := strtoint( divider.text );

{$MESSAGE WARN 'fparallelspeedtests form undefined - code block commented out'}
(*
  with fparallelspeedtests do
  begin

   tdbtable1.Close;

 {  if tdivider > 1 then
    if not IntegerDivideMpp( mpsample, tdivider ) then exit; }

   label18.Caption  := '# periods = ' + inttostr( length( MPsegs[0] )-1 );

 //  label9.Caption   := '# points = ' + inttostr( countmpppoints( mpsample ) );

   label14.Caption  := '# series = ' + inttostr( length( mpsample ));

   lbmaxserlength.Caption := 'Max ser length = ' + inttostr( GetMaxSerLengthMpp( mpsample, length( mpsample ) ));

   show;

   Detection( comboparaornorm.ItemIndex, 0 );
end;
*)
end;

procedure TMainForm.NetworkClick(Sender: TObject);
begin
try
 screen.cursor := crhourglass;

 with frnetwork1.SpinEdit1 do
 begin

  maxvalue := getmaxlevel;
  minvalue := 1;

  value := maxvalue;

 end;

 with frnetwork1 do
 begin

      if not visible then hideall;

      //advsgsaveas1.Hide;

      align :=  alclient;
      chartbook1.hide;

     // lmdpagecontrol1.show;
     // show;

      ivisible := 0;
      finalize( mat );
    //  spinedit1.Value := getmaxlevel;


      run;

      NetworkPageControl.TabIndex := 0;

      NetworkPageControlChange(self);

   end;

 finally

  frnetwork1.NetworkPageControl.show;
   frnetwork1.show;

   screen.Cursor := crdefault;

 end;

end;

procedure TMainForm.New21Click(Sender: TObject);
var i : integer;
begin

//tdivider := strtoint( divider.text );

with opendialog1 do
 if execute then
 begin

  files.SaveToFile('CurrentFiles.txt');
  sslFilenames.loadfromfile('CurrentFiles.txt');

  combobox1.clear;
  combobox1.Text := ('N files = ' + inttostr( sslFilenames.count ));
  for I := 0 to sslFilenames.Count-1 do
   combobox1.Items.add( ExtractFileName( sslFilenames[ i ] ) );

  projectpath     := extractfilepath( sslFilenames[ 0 ] );
  //label27.Caption := projectpath;

 // if not TxtFiles2Alldata then

 // Cetegory selection ===============================

{$MESSAGE WARN 'fvarselection form undefined - code block commented out'}
(*
  if fileexists( projectpath + 'vvt.vvt' ) then
   fvarselection.ShowModal;

   if fvarselection.ModalResult <> mrok then exit;
*)
// end category selection ============================

  if not TxtFiles2Mpsample then // in parallelthemesourcetemp
    showmessage('TxtFiles2Mpsample failed');

 //  tdivider := strtoint( divider.text );
   //tdivider := 0; // !!!!!

{$MESSAGE WARN 'fparallelspeedtests form undefined - TdbTable1.Close call commented out'}
// fparallelspeedtests.TdbTable1.Close;

  { if tdivider > 1 then
    if not IntegerDivideMpp( mpsample, tdivider ) then exit;}

{$MESSAGE WARN 'fparallelspeedtests form undefined - code block commented out'}
(*
  with fparallelspeedtests do
  begin
   label18.Caption  := '# periods = ' + inttostr( length( MPsegs[0] )-1 );

 //  label9.Caption   := '# points = ' + inttostr( countmpppoints( mpsample ) );

   label14.Caption  := '# series = ' + inttostr( length( mpsample ));

   lbmaxserlength.Caption := 'Max ser length = ' + inttostr( GetMaxSerLengthMpp( mpsample, length( mpsample ) ));

  end;
 //open 2.Enabled := true;
 // btreanalyse.Enabled := open2.Enabled;

 fparallelspeedtests.Exec1.Enabled := true;
*)
 end;


end;

procedure TMainForm.NoldusInformationTechnologyWebSite1Click(
  Sender: TObject);
begin
//ShellExecute(self.WindowHandle,'open','www.noldus.com',nil,nil, SW_SHOWNORMAL);
end;

procedure TMainForm.NormSearch1Click(Sender: TObject);
begin
try

Detection( 0, 0  );

if not Openinterface then
  showmessage('Openinterface failed');

 if patternsfound then
    with mainform do
    begin
      if not Openinterface then exit;

       if not DisOrEnableTopMenuItems then exit;

   // if not OpenProject2014( filename ) then exit;

       if not openbase then exit;

       datanamegrid.DataSource    := dm.BaseTableSource;
       dataparamgrid.DataSource   := dm.BaseTableSource;
       searchparamgrid.DataSource := dm.BaseTableSource;

      with dm.BaseTable do
       if ControlsDisabled  then
        EnableControls;

      Project1.Enabled    := true;
      Concatenate.Enabled := true;

      hideall;

      ShowTopPageControl( FileParameterSheet );

      fileparameterpagecontrol.activepage := DataParametersSheet;

      DisOrEnableTopMenuItems;

      if length( mpsample[ 0 ] ) < 1 then exit;  ///??????

     end;

finally
     screen.Cursor := crdefault;
end;

end;

procedure TMainForm.OccurrenceDiagram1Click(Sender: TObject);
begin
foccsformat.showmodal;
if diapanel.visible then diagrams.Click;
end;

procedure TMainForm.PatternVisionWebSite1Click(Sender: TObject);
begin
ShellExecute(self.WindowHandle,'open','www.patternvision.com',nil,nil, SW_SHOWNORMAL);
end;

procedure TMainForm.DatanamegridOLDKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 //showmessage(inttostr( key ));
 if ( key = 38 ) or (key = 40) then
 begin
  GetData( 255, true );
  //SetSearchAnalyzeState;
 end;
end;

procedure TMainForm.FileParameterPageControlChange(Sender: TObject);
var i, ix : integer; fieldnameslist : tstringlist; x : string; bm : tbookmark;
begin
with FileParameterPageControl do
begin

 //TpatternSearchClick(Self);  26.10.2010

 bm := dm.BaseTable.GetBookmark;

 with dm.basetable, dataparameterssheet do
 begin
   tabvisible :=  active and (not isempty);
 end;

 with dm.basetable, searchparametersheet do
 begin
   tabvisible :=  active and (not isempty);
 end;

 with dm.basetable, patternstatisticssheet do
 begin
   tabvisible :=  active and ( not isempty ) and  PatternsInProject;
 end;

 with dm.basetable, LoopsBlocksCyclessheet do
 begin
   tabvisible :=  active and ( not isempty ) and PatternsInProject;
 end;

 with dm.basetable, BurstsAndPacketssheet do
 begin
   tabvisible :=  active and ( not isempty ) and PatternsInProject;
 end;

 with dm.pathtable, pathsheet do
 begin
   tabvisible := active and ( not isempty );
 end;

 with dm.basetable, overviewtablesheet do
 begin
   tabvisible :=  active and ( not isempty );
 end;

 dm.BaseTable.GotoBookmark( bm );

end;
end;


procedure TMainForm.FileParameterPageControlMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin

if FileParameterPageControl.ActivePage = overviewtablesheet then
begin
try

 screen.cursor := crhourglass;

 overviewgrid.Hide;
 overviewgrid.DataSource := DM.BaseTableSource;
 overviewgrid.show;

finally
 screen.Cursor := crdefault;
end;
end;

end;

procedure TMainForm.FileParameterPageControlResize(Sender: TObject);
begin
 LoopsBlocksandCylesGrid.Align  := alclient;
 BurstAndPacketGrid.Align       := alclient;
 DBPathGrid.Align               := alclient;
 FileParameterPageControlChange(self);
end;

procedure TMainForm.heThemeTheme1Click(Sender: TObject);
begin
//OvcURL1.Transparent := true;
//OvcURL1.URL := addbackslashs(extractfilepath( paramstr(0))) +  'themetheme.mp3';
//if fileexists( OvcURL1.URL ) then OvcUrl1.Click;
end;

function GetStatMinSelection( dummy : integer ) : integer;
begin
 result := statminselect;
end;

procedure TMainForm.DrawAllSelectedPatterns1Click(Sender: TObject);
var i : integer;
begin
 DrawAllSelectedPatterns1.Checked := not DrawAllSelectedPatterns1.Checked;

 currentonly := not DrawAllSelectedPatterns1.Checked;

 if diapanel.visible and zzoccchart.visible then
 begin

   { if DrawAllSelectedPatterns1.Checked  then
    begin
     Copyintegerdynarr( selectiondynintbuf, drawOccsidsarr );
     finalize( vlinecolors );
     for i := 0  to high( drawOccsidsarr ) do
       AddColor( vlinecolors, rgb( random( 255 ), random( 255 ), random( 255 ) ));
    end
    else setlength( drawOccsidsarr, 1 );  }

    DiagramsClick(self);
 end;

 if frpaths2010.visible then
 with frpaths2010 do
 begin
 //  visible := true;
   frameresize( self );
 end;



end;

procedure TMainForm.DropEndEventsClick(Sender: TObject);
begin
 //DropEndEvents.Enabled := vvtclassnames.IndexOf( 'b_e' ) > -1;
end;

procedure TMainForm.DurationChart1Click(Sender: TObject);
begin
  if Get_b_e_index < 0 then
  begin
    showmessage('No b_e (begin - end) variable in category table vvt.vvt');
    exit;
  end;

  HideAll;
  with frstatechart1 do
    begin

      // durationmemo.Show;
       if not DurationsChart2010( DuraChart, durationmemo.lines ) then exit;

       DuraChart.align := alclient;

    end;

    disorenablecopy( true );

 frstatechart1.align := alclient;
 frstatechart1.show;
end;

procedure TMainForm.FastaFilestoThemeRawDatatxt1Click(Sender: TObject);
var i, startpos, stoppos : integer; vvt : tstringlist;
begin

ffastaparam.showmodal;
if ffastaparam.modalresult <> mrok then exit;

with ffastaparam do
begin
 startpos := strtoint( edit1.Text );
 stoppos  := strtoint( edit2.Text );
end;

vvt := tstringlist.Create;
vvt.Add( 'codes' );

with openfasta do
 if execute then
 begin
   for I := 0 to files.count-1 do
    if not Fasta2ThemeTxt( files[i], startpos, stoppos, vvt ) then
     showmessage('Fasta to Theme Raw Data (.txt) failed');

   vvt.SaveToFile( addbackslashs( extractfilepath( files[0] ) ) + 'vvt.vvt' );
 end;
end;

procedure TMainForm.FastatoSDF1Click(Sender: TObject);
begin
 if OpenFasta.Execute then
 with OpenFasta do
 begin
  Fasta2SDF( filename );

  //listbox1.Items.LoadFromFile( changefileext( opendialog1.filename, '.sdf' ));
 end;
end;



procedure TMainForm.FastInput21Click(Sender: TObject);
var i : integer;
begin
for i := 0 to sslFilenames.count-1 do
   if sslFilenames[ i ] <> '' then
   begin

     if not RemoveDataNameFromProject( sslDatanames[ i ] ) then
           begin
             showmessage('RemoveDataNameFromProject: Operation failed');
             exit;
           end;

     {dm.basetable.appendrecord( [ sslDatanames[ i ] ] );

     if not DefaultSearchParam2Table then exit; }

     //if not Checksyntaxandperiods( sslFilenames[ i ], outlist ) then exit;
   end;

 { if not TxtFiles2Mat then exit;

  if not MatData2Files then exit;

  if not Mat2RDT then exit;

  if not mat2arrays then exit; }

end;

procedure TMainForm.fcharttest1Click(Sender: TObject);
begin
// fcharttest.showmodal;
end;

procedure TMainForm.CrossTabs1Click(Sender: TObject);
begin
 fcrosstab := Tfcrosstab.create(self);
 fcrosstab.showmodal;
 fcrosstab.release;
end;

procedure TMainForm.ShowPatsInSampleschart;
begin
with fpatsinsampleschart1 do
begin
 //editx.Enabled  := true;
 sbCopy.Enabled := true;
 copy1.Enabled  := true;
 Align := alclient;
 chart1.Align := alclient;
 chart1.Hide;
 PatPlot( selectiondynintbuf[ spinvalue ] );
 chart1.Show;
 show;
end;
end;

procedure TMainForm.ShowPatternDetectionResultsTable1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 showtoppagecontrol( FileParameterSheet );
 FileParameterPageControl.activepage := PatternStatisticsSheet;
end;

procedure TMainForm.ShowPatternDetectionTables1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 if not dm.BaseTable.isempty then
   showtoppagecontrol( fileparametersheet );
{
  then showtoppagecontrol( fileparametersheet )
  else showtoppagecontrol( referencetablesheet )}

end;

procedure TMainForm.ShowPacketgraph;
begin
with fpatsinsampleschart1 do
begin
 FrameResize(self);
 sbCopy.Enabled := true;
 copy1.Enabled  := true;
 Align := alclient;
 chart1.Hide;
 h_gridindex := 0;
 //graphindex  := 0;
 //backindex   := 0;
 chart1.Align := alclient;
 chart1.Show;
 if not ResetChartColors( chart1 ) then showmessage('Error');
 if not ShowGraph then exit;
 SpeedButton1.Show;
 //SpeedButton2.Show;
 show;
end;
end;


procedure TMainForm.ShowPatInstanceChart;
begin
with fpatsinsampleschart1 do
begin
 //editx.Enabled  := true;
 FrameResize(self);
 sbCopy.Enabled := true;
 copy1.Enabled  := true;
 Align := alclient;
 chart1.Align := alclient;
 chart1.Hide;
 if not PatInstancePlot( selectiondynintbuf[ spinvalue ] ) then exit;
 chart1.Show;
 show;
end;
end;    

procedure TMainForm.PatternsinSamplesChart1Click(Sender: TObject);
begin
if not patternsfound then exit;
if length( selectiondynintbuf ) < 1 then exit;

hideall;

ShowPatsInSampleschart;

end;

procedure TMainForm.EventsFreqSeriesPlot1Click(Sender: TObject);
//var v : Ttimefreq;
begin
try

 hideall;

  copy1.Enabled  := true;
  sbCopy.Enabled := true;

  {with chartframeA1 do
  begin
   EventTimeFreqSeriesPlot( frfreqchart1.dbchart1 );

  end;

  showchartframe; }

finally

end;

end;

procedure TMainForm.OverviewtableexportClick(Sender: TObject);
var xindex, olddir : string;
begin
try

 screen.Cursor := crhourglass;

 olddir := getcurrentdir;
 setcurrentdir( projectpath );

 with dm.basetable do
  if ( not Active ) or IsEmpty then
  begin
   showmessage('OverViewTable export failed. Table is closed or empty.');
   exit;
  end;

  if not Dat2DelimFile( dm.basetable, tab, true, 'basetable' + '.txt' )
  then showmessage('Export failed')
  else showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( dm.basetable.tablename, '.txt' ) + ' has been created');

finally

 screen.Cursor := crdefault;
 setcurrentdir( olddir );

end;
end;

procedure TMainForm.able1Click(Sender: TObject);
begin
 dm.eventtypetable.close;
 dm.eventtypetable.open;

 if not toppagecontrol.Visible then hideall;
 {showtoppagecontrol( referencetablesheet );
 referencePageControl.activepage := ProjectEventTypeSheet; }
end;

procedure TMainForm.Addproperties1Click(Sender: TObject);
var vAddprop : Taddprop;
begin
 vAddprop := Taddprop.create;
 vAddProp.GetPropList( changefileext( currentdataname, '.prt' ) );
end;

procedure TMainForm.Analyze1Click(Sender: TObject);
begin
 MultiSampleFiles1.Enabled := getnperiods > 1;
end;

procedure TMainForm.SDF2DynArr1Click(Sender: TObject);
//var vdynrdt : Tdynrdt;
begin
 {vdynrdt := Tdynrdt.create;

 vdynrdt.DelimFile2DynArr( 'rdt.sdf', ';', false );

// vdynrdt.Dynarr2list( listbox1.Items );

 freeandnil( vdynrdt );}
end;

procedure TMainForm.SelectEventTypes1Click(Sender: TObject);
var i : integer;
begin
fselecteventtypes.showmodal;

{fchecklist := Tfchecklist.create( self );

fchecklist.CheckListBox1.clear;

if assigned( vtsp ) then
with fchecklist.CheckListBox1 do
begin

fchecklist.CheckListBox1.items.Assign( EventTypeList );

//vtsp.AddPermExclude( 1, vtsp.nprim );

for i := 0 to vtsp.nprim-1 do checked[i] := et_selectionarr[ i ];

fchecklist.showmodal;
if fchecklist.modalresult <> mrOk then exit;

for i := 0 to vtsp.nprim-1 do
 et_selectionarr[ i ] := checked[i] ;

EventTypeList.assign( fchecklist.CheckListBox1.Items );

vtsp.outtsp( currentdataname );

//vtsp.AddEt_selection;

end;
freeandnil( fchecklist );}
end;

procedure TMainForm.UseTurboRDT1Click(Sender: TObject);
begin
 UseTurboRDT1.Checked := not UseTurboRDT1.Checked;
end;

procedure TMainForm.SerialTime1Click(Sender: TObject);
begin

if MessageDlg('Already detected patterns in this project will be lost. Continue?',
   mtConfirmation, [mbYes, mbNo], 0) = mrNo
    then exit
    else
    begin
     showmessage('Now serial time will be used');
    end;

  SelectClasses1Click( self );
end;

procedure TMainForm.SetBackgroundColor1Click(Sender: TObject);
begin
with colordialog1 do
 if execute then
  if not SetTreeNodeColor( color, true ) then exit;
end;

procedure TMainForm.SetBackgroundColor2Click(Sender: TObject);
begin
with colordialog1 do
 if execute then
  if not SetTreeNodeColor( color, false ) then exit;
end;

procedure TMainForm.CategoriesShow(Sender: TObject);
begin
 //frcateg1.align := alclient;
 //frcateg1.show;
end;

procedure TMainForm.PathGraphClick(Sender: TObject);
var i : integer;
begin
try
 try

  screen.Cursor := crhourglass;

  if not patternsfound then exit;
  if length( selectiondynintbuf ) < 1 then exit;

  sbshowallpatterns.Enabled := true;

  if not frpaths2010.Visible then hideall;

   Disorenablecopy( true );

   //Preppathgraphs;

   with frpaths2010 do
   begin
     align := alclient;
     //--
     { if DrawAllSelectedPatterns1.Checked  then
      begin
       currentonly := false;
       Copyintegerdynarr( selectiondynintbuf, drawOccsidsarr );
       finalize( vlinecolors );
       for i := 0  to high( drawOccsidsarr ) do
         AddColor( vlinecolors, rgb( random( 255 ), random( 255 ), random( 255 ) ));
      end;   }
     //---
     if not visible
      then show
      else frameresize(self);
   end;

 finally
   application.ProcessMessages;
   screen.Cursor := crdefault;
 end;

except
  exit
end;
end;

procedure TMainForm.PathNetworkGraphClick(Sender: TObject);
begin
// if  not ( assigned( frpaths ) and assigned( vtsp )) then exit;

try
 screen.cursor := crhourglass;

 copy1.Enabled  := true;
 sbCopy.Enabled := true;

with frpaths2010 do
begin
   PrepPathgraphs;
   sbshowpath.Down := false;
   currentonly := false;
   chart1.Hide;
   currentonly := false;
  chart1.Show;
   frameresize(self);
   show;
  end;
 finally
    screen.cursor := crdefault;
 end;

end;

procedure TMainForm.EtVisitstest1Click(Sender: TObject);
var i : integer;
begin
if assigned( vetvisits )
 then freeandnil( vetvisits );
vETvisits := Tetvisits.create;
if not vETvisits.CreateEToccDir then
begin
  Showmessage( 'Error creating ETvisits' );
  exit;
end;

with  vetvisits do
 for i := 0 to nprim-1 do
 with ETVisitsRecArr[ i ] do
  showmessage(  EventTypeList[i] +
                '  N =' + inttostr( nofnode( i+1 ) ) +
                '  visitratio=' + floattostr( rAsNode ) +
                '  FirstRatio=' + floattostr( rAsFirst ) +
                '  InnerRatio=' + floattostr( rAsInner ) +
                '  LastRatio='  + floattostr( rAsLast ));
end;

procedure TMainForm.BackgroundIntervals1Click(Sender: TObject);
begin
 fkfile := tfkfile.Create(self);

 fkfile.ShowModal;
end;

procedure TMainForm.Base2DelimFiletest1Click(Sender: TObject);
begin
if not Base2DelimFile( Tab, false, 'base.txt' ) then
begin
 showmessage('Error exporting Overviewtable to delimited file');
end;
end;

procedure TMainForm.BaseLineProbcomboChange(Sender: TObject);
begin
with sender as tcombobox do
 with dm.BaseTable do
 begin
   edit;
   fieldbyname('PBestimate').AsInteger := itemindex;
 end;
end;

procedure TMainForm.BinomicalCalculator1Click(Sender: TObject);
begin
  fbinomcalc := Tfbinomcalc.create(self);

  fbinomcalc.ShowModal;
end;

function SetRandomNodeColors : boolean;
var i :integer;
begin
result := false;
try

randomize;
for i := 1 to nnodes do
begin
  bp[ i ]^.color := rgb( 10 + random( 245 ), 10 + random( 245 ),
                         10 + random( 245 ));

  if ( bp[ i ]^.color = clblack )
    then bp[ i ]^.color := clgray;

  if ( bp[ i ]^.color = clwhite )
    then bp[ i ]^.color := clyellow;

end;
except
 exit
end;
result := true;
end;

procedure TMainForm.BitBtn2Click(Sender: TObject);
begin
ftstringviewsettings.showmodal;
//if not copybytedynarr( bytedataarrcopy, bytedataarr ) then exit;
end;

procedure TMainForm.btnForAllEventtypeB_EClick(Sender: TObject);
begin
if nnodes <= nprim then
begin
  showmessage( 'No patterns selected or found' );
  exit;
end;

 if not GetSersInStates then exit;

 selectiongrid.Hide;

 grattractors.Show;

 with dm do
 begin

   Attractorstatessource.DataSet := Attractorstatestable;

   grattractors.DataSource       := Attractorstatessource;

   grattractors.Align            := alclient;

   with AttractorstatesTable do
   begin
      first;
      if active and (not isempty) then
      begin
        idedit.Text := inttostr( Fieldbyname('id').asinteger );
        ideditdblclick(self);
      end;
   end;
 end;

 grattractors.Show;

end;

procedure TMainForm.SetNodeSizeClick(Sender: TObject);
begin
 fnodeaspectdlg.showmodal;
 PathNetworkGraphClick(Self);
end;

procedure TMainForm.SetNonTerminalFont1Click(Sender: TObject);
begin
{with fontdialog1 do
 if execute then
  if not Setnodefont( font, false ) then exit; }
end;

{procedure Tmainform.PacketBaseTypeComboChange(Sender: TObject);
begin
    with dm.BaseTable do
    with frsetsearchparam1 do
    begin
      with packetbasetypecombo do
      if itemindex < packetbasetypecombo.Items.Count-1 then
         begin
           edit;
           currsearchparam[ ipacketbasetype ]    := itemindex;
           if not SearchParamArr2table( currsearchparam ) then exit;
           if currsearchparam[ ipacketsigncrit ] = -1 then
           begin
             currsearchparam[ ipacketsigncrit ]    := csignlevel;
             currsearchparam[ iassociatetype ]     := 0;
             currsearchparam[ ipacketminoccs ]     := fieldbyname('MinOccs').AsInteger;
             currsearchparam[ ipacketbasemaxoccs ] := packetbasemaxoccurrences;
            // PacketBaseTypeCombo.itemindex := 1;
           end;
           edit;
           AssociateTypeCombo.itemindex  := 0;
           if not SearchParamArr2table(  currsearchparam ) then exit;
           post;
           edit;
         end
         else
         begin
           edit;
           currsearchparam[ ipacketsigncrit]     := -1;
           currsearchparam[ ipacketbasetype ]    := itemindex;
           currsearchparam[ iassociatetype ]     := -1;
           currsearchparam[ ipacketminoccs ]     := -1;
           currsearchparam[ ipacketbasemaxoccs ] := -1;
          // PacketBaseTypeCombo.itemindex := -1;
           AssociateTypeCombo.itemindex := -1;
           if not SearchParamArr2table(  currsearchparam ) then exit;
           post;
           edit;
         end;


  if not searchparam2interface( currsearchparam ) then exit;

end; }

procedure TMainForm.SetpacketParameters1Click(Sender: TObject);
begin
hideall;
frsetsearchparam1.align := alclient;
frsetsearchparam1.FrameResize(self);
frsetsearchparam1.show;
end;

procedure TMainForm.SetPatternColorClick(Sender: TObject);
begin
 with dbcolorgrid do
 begin

 end;
end;

procedure TMainForm.SetPatternSelectionDefaults1Click(Sender: TObject);
begin
fsetseldefaults.showmodal;
end;

Function TMainForm.SaveFile( nameoffile : string ) : boolean;
var s : string; filnam : string;
begin

result := false;

filnam := '';

s := extractfilename( nameoffile );
if pos( '.' , s ) > 0 then s := copy( s, 1, pos( '.', s )-1 );

if nameoffile <> '' then
begin
 filnam := extractfilename( nameoffile );
 if pos( '.' , filnam ) > 0 then filnam := copy( filnam, 1, pos( '.', filnam )-1 );
 filnam := filnam + '.txt';
end;


if assigned( vmhs ) and dm.BaseTable.active and ( not dm.BaseTable.IsEmpty ) then
begin

  if s = '' then s := trim( dm.basetable.fieldbyname('DATANAME').AsString );

  with frpattables1 do
  if visible then
  begin
    s := s + '_' + inttostr( selectiondynintbuf[ spinvalue ] );
    if s <> '' then
     if  frpattables1.SaveAsTextFiles( s , tab  ) then
     begin
      s := getcurrentdir + '/' + s;
      showmessage('Tables saved as ' + s + '*' + '.txt' )
     end
     else showmessage('Error saving tables to files');
  end;

  with frpaths2010 do
  if Visible then
  begin
    if filnam = '' then filnam := 'PathGraph.bmp';
    chart1.SaveToBitmapFile(filnam);
    showmessage('Graph saved in ' + filnam );
  end;

 { with frcateg1 do
  if visible then
  begin
   if filnam = '' then filnam := 'CategoryTable.txt';
   if Dat2DelimFile( dm.vvt, tab, true, filnam )
   then
   begin
    showmessage('Table saved in ' + filnam )
   end
   else showmessage('File could not be saved');
  end;}

  if frvisitsaveas.Visible then
  begin
   SGremovestring( frvisitsaveas.SGsaveas, '*' );
   SgColLowerCase( frvisitsaveas.SGsaveas, 0 );
   if filnam = '' then filnam := 'EventTypesInPatterns.txt';
   if frvisitsaveas.SaveSgToFile(filnam, tab)
    then showmessage('Table saved in ' + filnam )
    else showmessage('Error saving ' +  'EventTypesInPatterns.txt');;
  end;

 with toppagecontrol do
 if Visible then
  case ActivePageIndex of
   0 : begin
        if filnam = '' then filnam := 'Dataparam.txt';
        if BaseTableSection2DelimFileWindep( 'ObsTime', 'Items', tab, true, filnam, true)
         then showmessage('Table saved in ' + filnam )
         else showmessage('Error saving file');
       end;
   1 : begin
         if filnam = '' then filnam := 'SearchParam.txt';
         if BaseTableSection2DelimFileWindep( 'MinOccs', 'StatMinOccs', tab, true, filnam, true )
          then showmessage('Table saved in ' + filnam)
          else showmessage('Error saving file');
       end;
   2 : begin
        if filnam = '' then filnam := 'PatternStats.txt';
        if BaseTableSection2DelimFileWindep( 'PatDiff', 'p_max', tab, true, filnam, true )
           then showmessage('Table saved in ' + filnam )
           else showmessage('Error saving file');
       end;
   3 :    if dm.IndepVarsTable.active then
          begin
           if filnam = '' then filnam := indepvartablename + '.txt';
           if dat2delimfile( dm.IndepVarsTable, tab, true,  filnam )
            then showmessage('Table saved in ' + filnam )
            else showmessage('Error saving file');
          end;
  end;


{  if frtdbrdt1.Visible then
  begin
  // if frrawdata.SaveSgToFile('RawDataTable.txt', tab)
   if filnam = '' then filnam := 'RawDataTable.txt';
   if Dat2DelimFile( dm.RDT, tab, true, filnam )
    then showmessage('Table saved in ' + filnam )
    else showmessage('Error saving file');
  end; }

  if overviewgrid.Visible then
  begin
   if filnam = '' then filnam := 'Overviewtable.txt';
   if Base2DelimFile( tab, true, filnam )
    then showmessage('Table saved in ' + filnam)
    else showmessage('Error saving file');
  end;

  {if indepvarsgrid.Visible then
   if dm.IndepVarsTable.active then
   begin
    dat2delimfile( dm.IndepVarsTable, tab, true,  indepvartablename + '.txt' );
    showmessage('Table saved in ' +  indepvartablename + '.txt')
   end;}

  with frnetwork1 do
    with NetworkPageControl do
   if Visible then
   begin
    showmessage('Network table export is not available in this build.');
   end;

result := true;
end;

end;

Function GetChartJPEG(AChart:TCustomChart):TJPEGImage;
var tmpBitmap:TBitmap;
begin
  result:=TJPEGImage.Create;   { <-- create a TJPEGImage }
  tmpBitmap:=TBitmap.Create;   { <-- create a temporary TBitmap }
  try
    tmpBitmap.Width :=AChart.Width;   { <-- set the bitmap dimensions }
    tmpBitmap.Height:=AChart.Height;
    { draw the Chart on the temporary Bitmap... }
    AChart.Draw(tmpBitmap.Canvas,Rect(0,0,tmpBitmap.Width,tmpBitmap.Height));
    { set the desired JPEG options... }
    With result do
    begin
      GrayScale            :=False;
      ProgressiveEncoding  :=True;
      CompressionQuality   :=100;  // % 0 - 100
      PixelFormat          :=jf24bit;  // or jf8bit
      ProgressiveDisplay   :=True;
      Performance          :=jpBestQuality;  // or jpBestSpeed
      Scale                :=jsFullSize;  // or jsHalf, jsQuarter, jsEighth
      Smoothing            :=True;
      { Copy the temporary Bitmap onto the JPEG image... }
      Assign(tmpBitmap);
    end;
  finally
    tmpBitmap.Free;  { <-- free the temporary Bitmap }
  end;
end;


procedure TMainForm.Save1Click(Sender: TObject);
var s : string; olddir : string; gr : tstringgrid; list : tstringlist;
begin
{with frpredict1 do
 if visible then btExportTable.click;}

 with frcounttables1 do
if visible then
begin
try

  olddir := getcurrentdir;

  PageControl2Change(Self);
  PageControl3Change(Self);

  if Dat2DelimFile( xxtable, tab, true,
    addbackslashs( projectpath )+ changefileext( xxtable.tablename, '.txt' ))
     then showmessage('Table Save As ' + addbackslashs( projectpath )+ changefileext( xxtable.tablename, '.txt' ));

finally
  setcurrentdir( olddir );
end;
end;

with frgridbook1 do
if visible then
try

  screen.Cursor := crhourglass;
  olddir := getcurrentdir;

 // gr := TStringGrid.Create(self);

  list := tstringlist.Create;

  if not SetGenTablesDir then exit;

  gr := nil;
  if TabSheet1.Visible then gr := adv1;
  if TabSheet2.Visible then gr := adv2;
  if TabSheet3.Visible then gr := adv3;
  if TabSheet4.Visible then gr := adv4;

  if not SaveAdvStringGrid2DelimList( gr, tab, list ) then exit;

  s := currentdataname + '_' + inttostr( currentid ) +'.txt' ;

  list.SaveToFile( s );

  showmessage('Table saved to: ' + addbackslashs(getcurrentdir) + s );

finally
 // freeandnil( gr );
  freeandnil( list );
  setcurrentdir( olddir );
  screen.Cursor:= crdefault;
end;
end;

procedure TMainForm.DisOrEnableSave( value : boolean );
begin
 save1.Enabled  := value;
 sbsave.Enabled := value;
end;

procedure TMainForm.DisOrEnableCopy( value : boolean );
begin
 copy1.Enabled  := value;
 sbCopy.Enabled := value;
end;

(*Procedure TMainForm.ShowCategories;
begin

hideall;

with frcateg1 do
begin

  align := alclient;
  vvtgrid.Align := alclient;

  with dm.EventTypeTable do
  begin
   if not active then open;
  end;

  frameresize(self);

  show;

 end;
end;
*)

procedure TMainForm.EventTypePositionsClick(Sender: TObject);
begin
try

  screen.cursor := crhourglass;

  hideall;

  //ShowVisits( frvisitsaveas.SGsaveas );

 // ShowVisits( frETpositions1.DBAdvGrid1 );

  //frvisitsaveas.AdvAdjustStringGrid( 50, 8 );
//  frETpositions1.align := alclient;

  disorenablesave( true );

  //frETpositions1.Show;
 // frETpositions1.frameresize(self);
(*  with frETpositions1 do
  begin
  // DBAdvGrid1.ColWidths[0] := advgetmaxstringwidth( DBAdvGrid1, 0 ) + 20;
   DBAdvGrid2.ColWidths[1] := advgetmaxstringwidth( DBAdvGrid2, 1 ) + 20;
  // DBAdvGrid3.ColWidths[1] := advgetmaxstringwidth( DBAdvGrid3, 1 ) + 20;
  // DBAdvGrid4.ColWidths[1] := advgetmaxstringwidth( DBAdvGrid4, 1 ) + 20;
   {DBAdvGrid2.DataSource.DataSet.First;
   DBAdvGrid2.DataSource.DataSet.fieldbyname('eventtype').DisplayLabel := uppercase( DBAdvGrid2.DataSource.DataSet.Fields[0].asstring);}
  // NetworkPageControlChange( self);
  end; *)

finally
 screen.cursor := crdefault;
end;
end;

procedure TMainForm.Genallsamples1Click(Sender: TObject);
var s: string;
begin
 if not UpRandomData(  5, 1000, 100 ) then
   showmessage('UpRandomData failed')
   else showmessage( 'UpRandomData finished');

s := getcurrentdir;

setcurrentdir( projectpath );

 if not WriteAllSamplesFile then
     showmessage( 'WriteTypedFile failed')
     else showmessage( 'WriteTypedFile finished');

 if not ReadAllSamplesFile then
     showmessage( 'WriteTypedFile failed')
     else showmessage( 'WriteTypedFile finished');
end;

procedure TMainForm.General1Click(Sender: TObject);
var i : Integer;
begin
fstatictreeformat.showmodal;

if diapanel.visible then diagrams.Click;
end;

procedure TMainForm.GeneralClick(Sender: TObject);
begin
with frsetsearchparam1 do
begin
 ComparewithRandomizedData1.enabled := randomtypecombo.itemindex > 0;
end;
end;

procedure TMainForm.GenerateRawDataCountTables1Click(Sender: TObject);
begin
 fcounttables := tfcounttables.create( self);
 fcounttables.showmodal;
 freeandnil( fcounttables );
end;

procedure TMainForm.GenerateStatisticalTables1Click(Sender: TObject);
begin
try

   fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

   fselecttabletypes := Tfselecttabletypes.create( nil );
   fselecttabletypes.ShowModal;
   if fselecttabletypes.ModalResult = mrcancel then exit;

   screen.cursor := crhourglass;

   if not GenerateTables then exit;

finally
  freeandnil( fselecttabletypes );
end;
end;

procedure TMainForm.GenRandRealTableClick(Sender: TObject);
begin
 if dm.MHSRandomTable.IsEmpty  then
 begin
   showmessage('No Random vs. Real Data Information is Available.');
   exit;
 end;

try

   fmergebaseandrandreal := Tfmergebaseandrandreal.create(self);

   fmergebaseandrandreal.ShowModal;

   if not fmergebaseandrandreal.ModalResult = mrok then exit;

finally

  freeandnil( fmergebaseandrandreal );
  screen.Cursor := crdefault;

end;
end;

procedure TMainForm.RemoveSelectedDataname1Click(Sender: TObject);
begin

 with dm.BaseTable.fields[ 0 ] do
  if MessageDlg('Data set ' + asstring + ' and derived files will be removed from this project. Continue?',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then exit;

try

   screen.Cursor := crhourglass;

   if not RemoveDataNameFromProject( dm.BaseTable.Fields[0].AsString ) then
   begin
     showmessage('Operation failed');
     exit;
   end;

   currentdataname := '';

   with dm.BaseTable do
    if (not active) or isempty then hideall;

   with dm.BaseTable do
   try
    if active and (not isempty) then
    begin
      if not OLDUpdateEventTypeTable then exit;
      //currentdataname := fieldbyname('dataname').asstring;
      //getdata( 255, true );
    // if not EtProjectChartAndMemo then exit;
    end;
   finally
      while ControlsDisabled do
       enablecontrols;
   end;

finally
 with datanamegrid do
   OnCellClick( columns[0] );
 fshowprogress.Hide;
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.CategoryTableExportClick(Sender: TObject);
var xindex, olddir : string;
begin
try

 screen.Cursor := crhourglass;

 olddir := getcurrentdir;
 setcurrentdir( projectpath );

{ with dm.vvt do
 if (not active ) or isempty then
 begin
  showmessage('Table is closed or empty');
  exit;
 end;

  if not Dat2DelimFile( dm.vvt, tab, true, 'vvt' + '.txt' )
  then showmessage('Export failed')
  else showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( dm.vvt.tablename, '.txt' ) + ' has been created');
 }

finally
  setcurrentdir( olddir ) ;
  screen.Cursor := crdefault;
end;


end;


function TMainForm.SetMinOccsPercentofET : boolean ;
var i, pro, nn : integer;  x : tbookmark;
begin
result := false;
x := nil;
if not assigned( vmhs ) then exit;
with dm.BaseTable do
begin
 if not active then exit;
 try
   screen.Cursor := crhourglass;
   x := getbookmark;
   disablecontrols;
   first;
   edit;
   while not eof do
   begin
    if ( fieldbyname( 'pacer').asstring <> '' ) and ( fieldbyname('PercentOfET').AsInteger > 0 ) then
    begin
     if assigned( vmhs ) then freeandnil( vmhs );
     vmhs := tmhs.create;
  //   InRawAndPatternDat( fieldbyname( 'dataname').asstring );
     i := EventTypeList.IndexOf(fieldbyname( 'pacer').asstring);
     edit;
     if i > -1 then
     begin
      nn := NofNode( i +1 );
      pro := fieldbyname('PercentOfET').AsInteger;
      fieldbyname('minoccs').asinteger :=  round( nn * ( pro / 100 ));
      if fieldbyname('minoccs').asinteger < 2  then
       fieldbyname('minoccs').asinteger := 9999999;
     end
     else fieldbyname('minoccs').asinteger := 9999999;
    end;
    next;
   end;
 finally
   //datanamegrid.ClearSelectedCells;
   screen.Cursor := crdefault;
   if x <> nil then
    if not isempty then
     gotobookmark( x );
   enablecontrols;
 end;
 end;
result := true;
end;


procedure TMainForm.sbAllCanBelumpedClick(Sender: TObject);
begin
 InitColumn( dm.EventTypeTable, 'canlump', 'Y' );
end;

Procedure TMainForm.SetVideoAvailability;
begin
 { video.enabled := false;
  btshowvideo.enabled := false;
  if not patternsfound then exit;
  video.enabled := true;
  btshowvideo.enabled       := true; }
end;

procedure TMainForm.DBEdit2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
showmessage('On key up');
end;

procedure TMainForm.DBEdit6Change(Sender: TObject);
begin
//showmessage('dbedit6change');
end;

procedure TMainForm.EditCreateGridFile1Click(Sender: TObject);
begin
// here show a new frame using frsave_as..
// if gridfile.nxy does not exist propose to create one with the first column containing all the event-times of the project
// the user can then fill in the cooridnate values
// a syntax chack should then be performed 
end;

procedure TMainForm.edminattractorsExit(Sender: TObject);
begin
 minattractors := strtoint( edminattractors.Text );
 maxattractors := strtoint( edmaxattractors.Text );
end;

procedure TMainForm.Include1Click(Sender: TObject);
begin
try

   screen.Cursor := crhourglass;

   DependentPattern( false );

finally
   screen.Cursor := crdefault;
end;
end;

procedure TMainForm.Increase1Click(Sender: TObject);
begin
with zzchart do
begin
  series1.LinePen.Width := series1.LinePen.Width + 1;
end;
end;

procedure TMainForm.Increase2Click(Sender: TObject);
begin
  with zzchart do
    series2.Pointer.Size := series2.Pointer.Size + 1;
end;

procedure TMainForm.Increase3Click(Sender: TObject);
begin
with frcurrent do
begin

 inc( occurrencelinewith );

  with zzoccchart do
  begin
    invalidate;
    update;
    refresh;
    //series1.LinePen.Width := occurrencelinewith;
    //series1.LinePen.Width + 1;
  end;

end;
end;

procedure TMainForm.Increase4Click(Sender: TObject);
var i : integer;
begin
{with statictree do
begin
  for I := 0 to shapes.Count-1 do
   shapes[ i ].Font.Size := shapes[ i ].Font.Size + 1;
end;}

end;

procedure TMainForm.Increase5Click(Sender: TObject);
var i : integer;
begin
 { with statictree do
   for i := 0 to connections.Count-1 do
    connections[ i ].border.width := connections[ i ].border.width + 1; }
end;

procedure TMainForm.IndependentVariablesTable3Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 {showtoppagecontrol( referencetablesheet );
 referencePageControl.activepage := IndependentVarsSheet; }
end;

function MakeGridFile : boolean;
var list : tstringlist;
begin
result := false;
randomize;
try
//if not assigned( vmhs ) then exit;
list := tstringlist.Create;
with dm.EventTypeTable do
begin
 if not active then
 begin
  Connection := dm.FDConnection1;
  tablename   := 'eventtypetable';
  if not ConnectionTableExists(Connection, tablename) then exit;
  open;
  if isempty then exit;
 end;

 first;
 while not eof do
 begin
  list.Add( fieldbyname( 'eventtype' ).AsString +
                        tab + inttostr( random( recordcount-1 )) + tab + inttostr( random( recordcount-1 )) +
                        tab + inttostr( random( recordcount-1 )) + tab + inttostr( random( recordcount-1 )));
  next;
 end;
end;
list.SaveToFile( 'gridfile.nxy' );
freeandnil( list );
except
 exit;
end;
result := true;
end;



procedure TMainForm.CreateandImportCopies1Click(Sender: TObject);
var q : string;
begin
q := getcurrentdir;

setcurrentdir( projectpath );

if fileexists( currentdataname + '.txt' ) then
  IOUtils.TFile.Copy(currentdataname + '.txt',
                     currentdataname + 'Copy1' + '.txt');

setcurrentdir( q );
end;

procedure TMainForm.Createavvtvvtfromavvtdat1Click(Sender: TObject);
var olddir : string;
begin
try

   olddir := getcurrentdir;

   if not fileexists( 'vvt.dat' ) then
   begin
     showmessage( 'File vvt.dat not found in project directory.' );
     exit;
   end;

   if not VVTdat2vvtvvt( 'vvt.dat' )
    then showmessage( 'Creation of file vvt.vvt from vvt.dat failed')
    else showmessage( 'File vvt.vvt has been created.' );

finally
   setcurrentdir ( olddir );
end;
end;

procedure TMainForm.CreateDataSetOf1Click(Sender: TObject);
var e : tstringlist; s : string; fl : tstringlist;
begin

    e := tstringlist.Create;

    if not GetEventTypesOfId( currentid, E ) then exit;

    with dm.BaseTable, Fields[0] do
    begin
     s := 'zz_' + asstring + '_' + inttostr( recordcount + 1 ); // the new data name for this event-type subset
     if not RawDataOfSectedPatternsOnly2Txt( e, s ) then exit;  //xxx should identify the initial data set and the pattern id(s)
    end;
    e.Clear;
//    fl := tstringlist.Create;
    e.Add( projectpath + s + '.txt'  );

    if MessageDlg('Do you want to import this data set to the project?',
      mtConfirmation, [mbYes, mbNo], 0) <> mrYes then exit;

    if not Import( e ) then exit;
    freeandnil( e );

    etshow := true;
    dm.BaseTable.Last;
    if not SearchParamArr2Table( currsearchparam ) then exit;
    datanamegridCellClick( datanamegrid.columns[0] );
    EventTimePlot1Click(self);

end;

procedure TMainForm.CreateIndependentVariablesModel1Click(Sender: TObject);
begin
  findepvarstable := Tfindepvarstable.create( self );

  findepvarstable.ShowModal;

  freeandnil( findepvarstable );
end;

procedure TMainForm.CreateRandomGridFile1Click(Sender: TObject);
begin
try

 screen.Cursor := crhourglass;

 sbshowpath.Enabled := false;
 if MakeGridFile and dm.ReadPathTable then
 begin
  showmessage('A GridFile.nxy model with random coordinates has been created and read.');
  sbshowpath.Enabled := true
 end
 else showmessage('File creation failed' );

  {hideall;
  frpaths20101.align := alclient;
  frpaths20101.Show;
  with frpaths20101 do
  begin
   ShowPathGrid( 1, chart1 );
   ShowPatternPath( currentid, chart1, 1 )
  end;
 end }

finally
  screen.Cursor := crdefault;
end;

end;

function RawSerStats2Table : boolean;
var
  i, idpro : Integer; xser : tintegerdynarray; yser : tdoubledynarray; ave, std : extended;
begin
result := false;
try

 with dm.RawSeriesStatsTable do
 if active then
 begin

   if not deletefilteredrecords( dm.RawSeriesStatsTable, 'dataname', currentdataname ) then exit;

   append;

   fieldbyname('dataname').AsString := currentdataname;

   for i := 1 to nprim do
    begin

     if not SerId2DynIntArr( bp[ i ]^.b_ser, xser ) then exit;

     if not GetAAdistances( xser, yser ) then exit;

     if length( yser ) > 1 then
     begin

       MyMeanAndStdDev( yser, ave, std );

       idpro := projecteventtypes.IndexOf( eventtypelist[ i-1 ] ) + 1 ;

       fieldbyname( 'id' + inttostr( idpro ) + '_' + 'mean').AsFloat   := ave;

       fieldbyname( 'id' + inttostr( idpro ) + '_' + 'std').AsFloat    := std;

//       fieldbyname( 'id' + inttostr( idpro ) + '_' + 'median').AsFloat := median( yser );

//       fieldbyname( 'id' + inttostr( idpro ) + '_' + 'mode').AsFloat   := mode( yser );

//       fieldbyname( 'id' + inttostr( idpro ) + '_' + 'min').AsFloat    := minvalue( yser );

//       fieldbyname( 'id' + inttostr( idpro ) + '_' + 'min').AsFloat    := maxvalue( yser );

      end;
    end;

    if state in [ dsedit, dsinsert ] then
    begin
      post;
    end;

 end;

except
 exit
end;
result := true;
end;

procedure TMainForm.CreateRawSeriesStatsTable1Click(Sender: TObject);
begin
try

 screen.cursor := crhourglass;

 if dm.basetable.recordcount > 1 then
 begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
 end;

 with dm.RawSeriesStatsTable do
 begin
   Connection := dm.FDConnection1;
   if TableName = '' then
     TableName := 'rawseriesstatstable';
  if not ConnectionTableExists(Connection, TableName) then
     if not CreateRawSeriesStatsTable then exit;
   if not Active then
     Open;
 end;

 if fsetscope.ScopeGr.ItemIndex = 0 then
 begin
  if not RawSerStats2Table then exit;
 end
 else
 begin
  if not ForAllRawBool( RawSerStats2Table, false ) then exit;
 end;

 dm.RawSeriesStatsTable.Close;


  if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

finally

  DisOrEnableSpinEdit( true );
  application.ProcessMessages;
  screen.cursor := crdefault;

end;


end;

procedure TMainForm.CritIntTypeComboChange(Sender: TObject);
begin
 with dm.BaseTable do
 begin
   if not active then
     exit;
   edit;
   Connection := dm.FDConnection1;
   tablename := 'base';
   if not ConnectionTableExists(Connection, tablename) then
     createbase;
 end;
 oldcursor := screen.cursor;
 screen.cursor := crhourglass;
end;


procedure TMainForm.FrequencyChart1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 {showtoppagecontrol( referencetablesheet );
 referencePageControl.activepage := ProjectETchartSheet;
 //frfreqchart1.show;}
end;

procedure TMainForm.frgridbook1CopyToClipboard1Click(Sender: TObject);
begin
  frgridbook1.CopyToClipboard1Click(Sender);

end;

procedure TMainForm.frgridbook1SaveToFile1Click(Sender: TObject);
begin
  frgridbook1.SaveToFile1Click(Sender);

end;

procedure TMainForm.frsetsearchparam1e_burstsignlevelChange(Sender: TObject);
begin
  frsetsearchparam1.e_burstsignlevelChange(Sender);

end;

procedure TMainForm.frsetsearchparam1randomtypecomboChange(Sender: TObject);
begin
  frsetsearchparam1.randomtypecomboChange(Sender);

end;

procedure TMainForm.frsetsearchparam1randomtypecomboClick(Sender: TObject);
begin
  frsetsearchparam1.randomtypecomboClick(Sender);

end;

procedure TMainForm.frsetsearchparam1Resize(Sender: TObject);
begin
//  frsetsearchparam1.FrameResize(Sender);
end;

procedure TMainForm.frsetsearchparam1SpeedButton2Click(Sender: TObject);
begin
  frsetsearchparam1.SbstartsearchClick(Sender);

  fshowprogress.hide;

end;

procedure TMainForm.frstatechart1Resize(Sender: TObject);
begin
  frstatechart1.FrameResize(Sender);

end;

(*
  function TMainForm.MainSearch2011( sender : tobject ) : boolean;
  var bm : tbookmark;
  begin
  result := false;

  try
   try

     screen.cursor := crhourglass;

     // bursttable:
      if not TableExists( dm.BurstTable, syspath, 'bursttable' ) then
       if not CreateBurstTable then exit;

      if not opentable( dm.BurstTable, syspath, 'bursttable' ) then exit;

      if not DeleteFilteredRecords( dm.BurstTable, 'dataname', currentdataname ) then exit;
     //-- end bursttable

     DisEnableSearch( false );

     on_random := false;

     finalize( sampleinstanceselarr );  // ??

     fshowprogress.init;
     fshowprogress.hide;

  //   if not EventTypeTable2Etcountarr then exit;  // ??

  //   if not FileETcountsTable2Etcountarr then exit;

     fshowprogress.Init;
     fshowprogress.show;

     fshowprogress.hide; //debugging only

     datanamegrid.enabled := false;
     frsetsearchparam1.sbstop.enabled       := true;
     application.processmessages;

     bm := dm.BaseTable.getbookmark;

     if not ExecAllSearches2011( frsetsearchparam1.dataselectiongroup.ItemIndex ) then exit;

    finally

       datanamegrid.enabled := true;
       frsetsearchparam1.sbstop.enabled       := false;

       fshowprogress.Hide;
       DisEnableSearch( true );

   //    dm.BaseTable.GotoBookmark( bm );

       getdata( 255, true );

       SelectAllMHSPats( dm.BaseTable.fieldbyname('dataname').asstring, true );

       //if not StatsUpdateAfterSelection( 0, false ) then exit;

       UpdateBpSelection( dm.MHStable, currentdataname, true );
       BPselection2SortedArr( nprim+1, nnodes );

       DisOrEnableSpinEdit( true );

       MainSpinEditChange(self);

       datanamegrid.update;
       datanamegrid.refresh;

     {  if SumOfIntegerField( dm.basetable, 'patdiff' ) < 1
        then ShowTopPageControl( ReferenceTableSheet )
        else
        begin
         ShowTopPageControl( FileParameterSheet );
       end;  }

       application.processmessages;

       screen.cursor := crdefault;

    end;

  except
   exit
  end;
  result := true;
  end;

*)

procedure TMainForm.EventTypeTable1Click(Sender: TObject);
begin
 with dm.ETcountsTable do
  EventTypeFileCountTable1.Enabled := active and ( not isempty );
end;

procedure TMainForm.eventtypes1Click(Sender: TObject);
begin
 eventtimeplot1.enabled := nprim > 0;
end;

procedure TMainForm.GraphicDisplays1Click(Sender: TObject);
begin
try

  copy1.Enabled  := true;
  sbCopy.Enabled := true;

finally

end;
end;


procedure TMainForm.grattractorsCellClick(Column: TColumn);
var w : tintegerdynarray;
begin
if lowercase( column.FieldName ) = 'id' then
begin
 idedit.Text := inttostr( column.Field.Value );

 ideditdblclick(self);
end;

{finalize( w );
with dm.AttractorstatesTable do
begin
  first;
  while not eof do
  begin

    addint( w, fieldbyname( column.FieldName ).AsInteger );

   next
  end;
end;
Showmessage( inttostr( length( w ))); }
end;

procedure TMainForm.grattractorsTitleClick(Column: TColumn);
var iddummy : integer; xidslist, eventarr : tintegerdynarray; q, s, newstring : string; clickedok : boolean;
begin
finalize( xidslist );

idattractor := -1;

s := '';
if lowercase( column.FieldName ) <> 'attractors' then
begin

  if IsPosInteger( column.FieldName ) then
   idattractor := strtoint( column.FieldName )
  else
  begin

    q := column.FieldName;
    replacechar( q, '_', ',' );
    if EventType2DynArr( q, eventarr ) then
    begin

      eventarr[ 2 ] := 1;

      Idattractor := eventtypelist.IndexOf( dynarr2eventtype( eventarr ) ) + 1;

    end;
  end;

s := column.FieldName + ' > 0 and ';
end;

finalize( xidslist );
with dm.AttractorstatesTable do
begin
  filtered := false;
  filter := s + ' Attractors >= ' + inttostr( minattractors )
              + ' and Attractors <= ' + inttostr( maxattractors );

  filtered := true;
  if recordcount = 0 then
  begin
    showmessage('No attracted patterns');
    exit;
  end;

  first;
  while not eof do
  begin

     if inrange( fieldbyname( 'Attractors' ).AsInteger, minattractors, maxattractors ) then
        addint( xidslist, fieldbyname( 'id' ).AsInteger );

   next
  end;
  first;
end;

 if length( xidslist ) > 0 then
 begin
   with dm do
    if not SelectListedIdsExclusively( mhstable, BaseTable.fieldbyname('dataname').asstring, xidslist ) then exit;

    if not MHSselection2Bp then exit;

//    if not updatemhsselection( dm.mhstable, dm.BaseTable.fieldbyname('dataname').asstring, true ) then exit;

    if not BPselection2SortedArr( nprim+1, nnodes ) then exit;
       if length( selectiondynintbuf ) > 0 then
       begin

        DisOrEnableSpinEdit( true );
        //Truetab2intbuf( true );

        DisOrEnableTopMenuItems;
        MainSpinEdit.enabled := true;
        activecontrol     := MainSpinEdit;

        iddummy := selectiondynintbuf[ spinvalue ];

       end;

    idedit.Text := inttostr( dm.AttractorstatesTable.fieldbyname( 'id' ).AsInteger );
    ideditdblclick(self);

 end;
//Showmessage( inttostr( length( w )));
end;

procedure TMainForm.GridNodeVisits1Click(Sender: TObject);
begin
//frpaths1.sbgridvisitsClick(self);
end;

procedure TMainForm.ComparewithRandomizedData1Click(Sender: TObject);
var nn : integer; s : string;
begin
try
 try

   screen.Cursor := crhourglass;

   hideall;

  { if not ExecuteBoolFilter then exit;
   if not vtsp.outtsp( dm.GetCurrentDataName ) then exit ; }

   frnewmultiruns1.hide;
   frnewmultiruns1.align := alclient;

   frnewmultiruns1.chartbook1.tabindex := 0;

   frnewmultiruns1.btlengths.click;

  // if not frnewmultiruns1.ProcessAndChart( 'n' ) then exit;

   Copy1.Enabled  := true;
   sbCopy.Enabled := true;
   frnewmultiruns1.show;

 finally
   finalize( randrealcountarr );
   screen.Cursor := crdefault;
 end;
except
 exit
end;
end;

procedure TMainForm.ComplexityMeasures1Click(Sender: TObject);
var i : integer; x : Tintegerdynarray;
begin
Hideall;
if dm.basetable.recordcount > 1 then
begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
 end;

try
 screen.Cursor := crhourglass;

frcomplexity1.show;

with frcomplexity1, fsetscope do
begin

 if not GetLengthFreqTable( dm.mhstable, scopegr.itemindex, x ) then exit;

 with dbchart1, series[0] do
 begin
  clear;
  for i := 2 to high( x ) do
    addxy( lnxp1( i ), lnxp1( x[ i ] ) );
 end;

end;

frcomplexity1.dbchart1.align := alclient;

frcomplexity1.align := alclient;


finally
//  frcomplexity1.show;
  screen.cursor := crdefault;
end;
end;


function TMainForm.MarkedSetHintsEtc : boolean;
var i, j :integer;
begin
result := false;
try

 if ismarked( currentid ) then
 begin
  sb_markpattern.Hint := 'Unmark Current Pattern';
  PatternMarking1.Checked := true
 end
 else
 begin
  sb_markpattern.Hint := 'Mark Current Pattern';
  PatternMarking1.Checked := false
 end;

except
 exit
end;
result := true;
end;

{function TMainForm.BpMarked2MHS: boolean;
var i, j :integer; bm : tbookmark;
begin
result := false;
try

  with dm.mhstable do
  begin
   disablecontrols;
   bm := getbookmark;
   if locate( 'id', currentid, [] ) then
   begin

      edit;
      fieldbyname('marked').asboolean := bp[ currentid ]^.marked;

      if state in [ dsedit ]
       then post;

      gotobookmark( bm );
      edit;
   end;
    enablecontrols;
   end;
except
 exit
end;
result := true;
end;}

procedure TMainForm.PatternMarking1Click(Sender: TObject);
var I: Integer;
begin
try
 try

 screen.Cursor := crhourglass;

 PatternMarking1.Checked := not PatternMarking1.Checked;

  bp[ currentid ]^.marked := PatternMarking1.Checked;

  if not setCurridmhsparameter( 'marked', bp[ currentid ]^.marked ) then
   showmessage('Marked2MHS failed');

  if not MarkedSetHintsEtc then
    showmessage('MarkedSetHintsEtc ' + 'failed' );

 SaveBPmarkedlist;

// DisOrEnableSpinEdit( true );

 currentonly   := true;
 //redrawdiagram := true;;
// if not MySpinEditEventHandler then exit;
 finally
  screen.Cursor := crdefault;
 end;
except
 exit
end;
end;

procedure TMainForm.ShowAllMenuItem1Click(Sender: TObject);
begin
 if not patternsfound then exit;
 if length( selectiondynintbuf ) < 1 then exit;

try

 screen.Cursor := crhourglass;

 if ( not frpaths2010.visible ) and
    ( not diapanel.visible) then
    begin
     hideall;
     diapanel.Visible := true
    end;

DrawAllSelectedPatterns1.Checked := not DrawAllSelectedPatterns1.Checked;

currentonly := not DrawAllSelectedPatterns1.Checked;

 if diapanel.Visible then
        DiagramsClick(self);

 if frpaths2010.visible then
        frpaths2010.frameresize( self );

 copy1.Enabled  := true;
 sbCopy.Enabled := true;

finally
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.ShowBottomAxis1Click(Sender: TObject);
begin
  zzchart.BottomAxis.Visible := not zzchart.BottomAxis.Visible;
end;

procedure TMainForm.ShowBurstsandPacketsDetectionTable1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 showtoppagecontrol( FileParameterSheet );
 FileParameterPageControl.activepage := BurstsAndPacketssheet;
end;

procedure TMainForm.UnselectCurrentPattern1Click(Sender: TObject);
begin
 UnSelect( selectiondynintbuf[ spinvalue ] );

 if not updatemhsselection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, true ) then exit;

 if not StatsUpdateAfterSelection( 0, false ) then exit;

 BPselection2SortedArr( nprim+1, nnodes );

 DisOrEnableSpinEdit( true );
 mainspineditclick( self );

end;

(*
procedure TMainForm.SelectItsEventTypesExclusively1Click(Sender: TObject);
var list : tstringlist;
begin
  list := tstringlist.create;
  GetTerminalETsList( dynintbuf[ spinvalue ], list );
  frDBcheck1.SelectExclusively( list );
  if not EventTypeTable2Etcountarr then exit;
  freeandnil( list ); // 14.02.08
  //eventtypes1.Click;
end;
*)

procedure TMainForm.VideoClick(Sender: TObject);
begin
 //playvideosegments1.Enabled := nnodes > nprim;
end;

procedure TMainForm.VideoParameters1Click(Sender: TObject);
begin
{fVideoDialog := tfVideoDialog.create(self);
fVideoDialog.showmodal;
fVideoDialog.release;  }
end;

procedure TMainForm.View1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 {showtoppagecontrol( referencetablesheet );
 referencePageControl.activepage := categorytablesheet; }
// if not DBAdjustColWidths( categorygrid, 10, 24 ) then

end;

procedure TMainForm.View2Click(Sender: TObject);
begin
 with dm.IndepVarsTable do
  IndependentVariablesTable3.Enabled := active and ( not isempty );
end;

procedure TMainForm.ViewGridable1Click(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
 {showtoppagecontrol( referencetablesheet );
 referencePageControl.activepage := pathsheet; }
end;

procedure TMainForm.ViewBasetableClick(Sender: TObject);
begin
 if not toppagecontrol.Visible then hideall;
{ showtoppagecontrol( referencetablesheet );
 referencePageControl.activepage := IndependentVarsSheet;  }
end;

procedure TMainForm.IdEditChange(Sender: TObject);
begin
if not IsPosInteger( idedit.text ) then exit;

if not inlist( latestids, strtoint( idedit.text )) then
 addintifnew( latestids, strtoint( idedit.text ) );

 sbback.Enabled := length( latestids ) > 0;
end;

procedure TMainForm.IdEditDblClick(Sender: TObject);
var i, k : integer; s : string;
begin
with idedit do
begin

 if length( text ) = 0 then
 begin
  text := oldstring;
  exit;
 end;

 s := text;

 for i := 1 to length( s ) do
   if not ( text[i] in ['0'..'9'] ) then
   begin
     showmessage('only integer values are valid');
     exit;
   end;

 k := indexinlist( selectiondynintbuf, strtoint( trim( s )));
 if k = -1 then
 begin
  text := oldstring;
  showmessage('Not in current selection');
 end;

 if k > -1 then
  mainspinedit.value := k+1;

end;


end;

procedure TMainForm.IdEditMouseEnter(Sender: TObject);
begin
 oldstring := idedit.Text;
end;

procedure TMainForm.Import1Click(Sender: TObject);
begin
 //IndependentVariablesTable1.Enabled := dm.basetable.Active and (not dm.BaseTable.isempty);

 //CategorytableImport.Enabled := true;
// CategorytableExport.Enabled := dm.vvt.Active;

// DataImport1.Enabled     := dm.vvt.Active and (not dm.VVT.IsEmpty);

end;

procedure TMainForm.SelectVideoFile1Click(Sender: TObject);
begin
//playvideosegments1click(self);
end;

procedure TMainForm.SelfSymmtery1Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;

  if SelectAllRotationalPatterns then
   begin

     if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);
   end;

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.OutputcurrenpatterntableClick(Sender: TObject);
var w : tstringlist; s : string;
  I, j : Integer;
begin
// here output the table for the current pattern:
// the parenthesis string and the occurrence times rows

try

  screen.Cursor := crhourglass;

  PatupTabs22( currentid );
  w := tstringlist.Create;
  PatEleString( true, currentid, false, false, s );
  w.Add( s );
  w.Add( inttostr( nofnode( currentid )) + tab + inttostr(lengthofnode(currentid)) );
  for i := 0 to nofnode( currentid )-1  do
  begin
    s := '';
    for j := 0 to high( dynterms[ i ] ) do
    begin
      s := s + inttostr( dynterms[ i, j ] );
      if j < high( dynterms[ i ] )
        then s := s + tab;
    end;
    w.add( s );
  end;

  w.SaveToFile( addbackslashs( projectpath ) + currentdataname + '_pat#' + inttostr( currentid ) + '.txt');

 // showmessage( 'Terminal String and Occurrence Times saved in: ' + addbackslashs( projectpath ) + currentdataname + '_pat#' + inttostr( currentid ) + '.txt');

  if not RawDataSegmentsToStringlist( currentid, currentdataname, w ) then exit;

  w.SaveToFile( addbackslashs( projectpath ) + currentdataname + '_patsegments#' + inttostr( currentid ) + '.txt');

  showmessage( 'Data Segments saved as: ' + addbackslashs( projectpath ) + currentdataname + '_patsegments#' + inttostr( currentid ) + '.txt')

finally
  screen.Cursor := crdefault;
end;

{try

 hideall;
 frpatternviewer1.start( currentid );

except
  exit
end;}
end;

procedure TMainForm.Paths1Click(Sender: TObject);
begin
if not assigned( vthegridclass ) then
begin
 showmessage('Gridfile.nxy not found');
 Paths1.Enabled := false;
end;
end;

procedure TMainForm.Onchangehandler(Sender: TObject);
begin
with sender as Tdbedit do
begin
 showmessage(text );
end;
end;

procedure TMainForm.Options1Click(Sender: TObject);
begin
 //foptions.showmodal;
end;

(*
  Function TMainForm.ORlabel( x : Tintegerdynarray ) : string;
  var i : integer;
  begin
  result := '';

    for I := 0 to High( x ) do
     if math.inrange( x[i], 0, EventTypeList.Count-1 ) then
     begin
      if result = ''
       then result := EventTypeList[ x[ i ]]
       else result := result + '|' + EventTypeList[ x[ i ]]
     end
     else // x[ i ] is a pattern number
     begin
      if result = ''
       then result := inttostr( x[ i ] )
       else result := result + '|' + inttostr( x[ i ] )
     end;

  end;

*)
procedure TMainForm.Orlabels1Click(Sender: TObject);
var s : string; y : tintegerdynarray;
begin

 setlength( y, 4 );
 y[ 0 ] := 3;
 y[ 1 ] := 20;
 y[ 2 ] := 65;
 y[ 3 ] := eventtypelist.count;

 s := ORlabel( y, ' ' );

end;

procedure TMainForm.CategoryTableSheetShow(Sender: TObject);
begin
try
screen.Cursor:= crhourglass;

vvt2012grid.Align := alclient;

//if not VVT2Grid( vvt2012grid ) then exit;

ThemeGrid1.align := alclient;

if fileexists( 'vvt.vvt' )
 then ThemeGrid1.LoadContentFromFile('vvt.vvt', True)
 else showmessage('vvt.vvt' + ' not found');


{with referencepagecontrol.ActivePage do
  if not DBAdjustColWidths( vvt2012grid, 50, 50 ) then exit;}

screen.Cursor:= crdefault;

except
 exit;
end;
end;

procedure TMainForm.RDTsheetResize(Sender: TObject);
begin
rawdatagrid.Align := alclient;
end;

procedure TMainForm.RDTsheetShow(Sender: TObject);
begin
try

  screen.Cursor:= crhourglass;

  with dm.RawDataTable do
  if active then
  begin

    indexfieldnames := 'dataname;time;eventtype';

   RawDataGrid.Align := alclient;

   RawDataGrid.DataSource:= dm.RawDataSource;

   with dm.RawDataTable do
    while controlsdisabled do
     enablecontrols;

   if not DBAdjustColWidths( RawDataGrid, 50, 50 ) then exit;

   //if not AdvDBAdjustColPixels( RawDataGrid, 0, 10, 10 ) then exit;

  end;
finally
screen.Cursor:= crdefault;
end;
end;

procedure TMainForm.IndependentVarsSheetShow(Sender: TObject);
begin
 indepvarsgrid.Align := alclient;

screen.Cursor:= crhourglass;

  if not DBAdjustColWidths( indepvarsgrid, 50, 50 ) then exit;

screen.Cursor:= crdefault;

end;

procedure TMainForm.ProjectETchartSheetResize(Sender: TObject);
begin
 //frfreqchart1.Width := projectetchartsheet.Width div 6;
// frfreqchart1.Align := alclient;
 //frfreqchart1.show;
 disorenablecopy( true );
end;

procedure TMainForm.ProjectETchartSheetShow(Sender: TObject);
begin
 //frfreqchart1.Align := alclient;
end;

procedure TMainForm.ProjectEventTypeSheetShow(Sender: TObject);
begin
try

  screen.Cursor:= crhourglass;

  etgrid.Align := alclient;
  etgrid.DataSource := dm.EventTypeTableSource;

  with dm.eventtypetable do
  begin

   close;

    Connection := dm.FDConnection1;
    tablename    := 'eventtypetable';

   disablecontrols;

   //indexfieldnames := 'eventtype';

  // etgrid.ColWidths[1] := 128;

   while controlsdisabled do
     enablecontrols;

  if ConnectionTableExists(Connection, tablename) then
     open;

 //  if not DBAdjustColWidths( etgrid, 20, 50 ) then exit;

  end;
finally
screen.Cursor:= crdefault;
end;
end;

procedure TMainForm.CurrentPattern1Click(Sender: TObject);
begin

 PatternMarking1.Checked := bp[ currentid ]^.marked;

 with dm do
 begin
  sbshowpath.enabled := patternsfound and PathTable.Active and ( not PathTable.isempty );
 end;
 pathgraph.Enabled  := sbshowpath.enabled;

 BurstIntervals1.enabled := bp[ currentid ]^.burst;

 if inrange( currentid, 1, nnodes ) then
  if not MarkedSetHintsEtc then
   showmessage('MarkedSetHintsEtc failed');

end;


procedure TMainForm.CurrentPatternIntervals1Click(Sender: TObject);
var i, k : integer; pocc : extended; x : Tdyndouble_series;
begin

(*
   if dm.basetable.recordcount > 1 then
   begin
    fsetscope.ShowModal;
    if fsetscope.ModalResult <> mrok then exit;
   end;

  fselectstateseries := Tfselectstateseries.create(self);

  if not fselectstateseries.ModalResult = mrok then exit;

  pocc := patduration( currentid ) / fgetobstime ;  // prob of occ per time unit
  x    := DoubleSeriesOfId( currentid );

  if not SelectIdsByStateInclusion( 0, x, pocc, 0.05 ) then exit;

  if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  BPselection2SortedArr( nprim+1, nnodes );
  DisOrEnableSpinEdit( true );

  *)
end;

(*
function IsStateData : boolean;
var list : tstringlist;
begin
result := false;
try
 try

   list := tstringlist.create;

   with dm.VVT do
    if active then
    begin

       getfieldnames( list );
       LowercaseList( list );

       if ( list.IndexOf( 'b_e' ) > -1 ) then
       begin
        result := true;
        exit;
       end;

    end;

 finally
   freeandnil( list );
 end;
except
 showmessage('IsStateData failed');
 exit
end;
end;
*)

procedure TMainForm.Project1Click(Sender: TObject);
var list : tstringlist;
begin

{ with dm.vvt do
  categories1.Enabled := active and ( not isempty ); }


 DurationChart1.Enabled := ( nprim > 0 ) {and isb_edata};

// CreateIndependentVariablesModelFile1.Enabled := not dm.BaseTable.IsEmpty;

 with dm.BaseTable do
  RawDataSummary1.Enabled := active and ( not IsEmpty );

 with dm.BaseTable do
  Overviewcharts1.enabled := active and ( not IsEmpty );

 with dm.eventtypetable do
  CreateRandomGridFile1.Enabled := active and ( not isempty );

 with dm.pathtable do
  ViewGridable1.Enabled := active and ( not isempty );

 DurationChart1.Enabled := vvtclassnames.IndexOf( 'b_e' ) > -1;

end;


procedure TMainForm.SelectShuffleSet1Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;

  if AddShuffles( currentid, true ) then
   begin

     if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);
   end;

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectSimilarPatterns1Click(Sender: TObject);
var s : string;
begin
try
  PatEleString( true, selectiondynintbuf[ spinvalue ], false, false, s );
  while pos( '(', s ) > 0 do delete( s, pos( '(', s  ), 1 );
  while pos( ')', s ) > 0 do delete( s, pos( ')', s  ), 1 );
  if s = '' then exit;

  selectiontemplate := s;

  ContentAndOrderSelection1Click(self);

finally

  selectiontemplate := '' ;

end;

end;

procedure TMainForm.SelectSuffleSets1Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;

  if SelectAllShuffleSets then
   begin

     if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);
   end;

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectTFramedofCurrentPattern1Click(Sender: TObject);
begin
try

 currentonly := true;
 fselframeframed := tfselframeframed.create(self);

 fselframeframed.caption := 'Select T-Frame Of and T-Framed By';
 fselframeframed.showmodal;

 if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

 if not StatsUpdateAfterSelection( 0, false ) then exit;

 BPselection2SortedArr( nprim+1, nnodes );
 DisOrEnableSpinEdit( true );

 currentonly   := true;
 //redrawdiagram := true;;
 if not MySpinEditEventHandler then exit;

finally
 freeandnil( fselframeframed );
 screen.cursor := crdefault;
end;
end;

procedure TMainForm.SelectTopPatternsOnly1Click(Sender: TObject);
begin
  if not dm.MHSRandomTable.IsEmpty then
   begin
     showmessage('NOTE: Any selections will be applied to random run results also.');
   end;

  xxqqww( false, false );
end;

procedure TMainForm.SelectTzonePatterns1Click(Sender: TObject);
begin
try

   fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

   ftzones := Tftzones.create(self);
   ftzones.showmodal;

   if ftzones.radiogroup1.itemindex <> 1 then exit;      

   screen.cursor := crhourglass;

   if not TzonesMHSDetection( dm.mhstable, fsetscope.scopegr.itemindex, strtofloat( ftzones.edit1.text )) then exit;

   if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

   BPselection2SortedArr( nprim+1, nnodes );
   DisOrEnableSpinEdit( true );
   currentonly   := true;
   //redrawdiagram := true;

   if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

finally
   freeandnil( feventintervalselection );
   screen.cursor := crdefault;
end;
end;

function IdIsInPattern(p : branch; idx : integer ) : boolean;
var found : boolean;
procedure traverse( p : branch );
begin
 if p <> nil then
 with p^ do
 begin

  traverse( left );

   if id = idx then
   begin
    found := true;
    exit;
   end;

  traverse( right );

 end;
end;
begin

found := false;

traverse( p );

result := found;

end;


function TMainForm.SelectcurrentExclusively( withextensions : byte ) : boolean;
var currid : integer; i, j, nn : integer;
begin
result := false;
try

  currid := selectiondynintbuf[ spinvalue ];

  SelUnselBpIds( nprim+1, nnodes, false );

  Select( currid );

  // select all parent-patterns
  case withextensions of
    1 : begin
         for i := nprim+1 to nnodes do
          if bp[i]^.indep then
             {if ( bp[ i ]^.idleft  = currid ) or
                ( bp[ i ]^.idright = currid ) then select( i );}
           if IsParentNode( i, currid ) then select( i );
    end;
    2 : begin
         for i := nprim+1 to nnodes do
          if bp[i]^.indep then
           SelectChildNodes( bp[ currid ] );
    end;
  end;

  if not updatemhsselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').AsString, true ) then exit;

  BPselection2SortedArr( nprim+1, nnodes );

  DisOrEnableSpinEdit( true );
  if frnetwork1.Visible then frnetwork1.Run;
  if FrPatTables1.Visible then SinglePatStatisticsClick(self);

except
 exit;
end;
result := true;
end;

procedure TMainForm.SelectExclusively1Click(Sender: TObject);
begin

 if not MHSMarkedToBp then exit;

 showmessage( inttostr( GetBpMarked ) );

 if not SelUnselMarkedOnly( dm.MHStable, true ) then exit;

 if not MHSselection2Bp then exit;

 showmessage( inttostr( GetBpMarked ) );

 BPselection2SortedArr( nprim+1, nnodes );
 DisOrEnableSpinEdit( true );
 mainspineditclick( self );

end;

procedure TMainForm.SelectExclusivelywithExtensions1Click(Sender: TObject);
var currid : integer;
begin
 if not SelectcurrentExclusively( 1 ) then
   if not updatemhsselection( dm.mhstable, currentdataname, true ) then exit;

  if not StatsUpdateAfterSelection( 0, false ) then exit;

  BPselection2SortedArr( nprim+1, nnodes );
  DisOrEnableSpinEdit( true );
  mainspineditclick( self );
end;

procedure TMainForm.SelectExclusivelywithSubPatterns1Click(
  Sender: TObject);
begin
 if not SelectcurrentExclusively( 2 ) then
   if not updatemhsselection( dm.mhstable, currentdataname, true ) then exit;

  if not StatsUpdateAfterSelection( 0, false ) then exit;

  BPselection2SortedArr( nprim+1, nnodes );
  DisOrEnableSpinEdit( true );
  mainspineditclick( self );
end;

procedure TMainForm.SelectIDRefections1Click(Sender: TObject);
var i : integer; a, b : tintegerdynarray;
begin
try
  screen.Cursor := crhourglass;

  if GetIdReflections( dm.basetable.fieldbyname('dataname').asstring, a, b ) and
   ( length( b ) > 0 ) then
   begin

      for I := 1 to nprim do
        bp[i]^.selected := inlist( a, i );

      if not SelectListedIdsExclusively( dm.MHStable, dm.basetable.fieldbyname('dataname').asstring, b ) then exit;

      if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

      if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

      BPselection2SortedArr( nprim+1, nnodes );
      DisOrEnableSpinEdit( true );

      MainSpinEditChange(self);

   end;

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.Selection1Click(Sender: TObject);
begin
try

  screen.cursor := crhourglass;
  logical.enabled := getnperiods > 1;
  statistical.enabled := getnperiods > 1;

  SelectAssociates1.enabled:= false;
  with dm, packettable do
  if active then
   if ( not isempty ) then
    if FilterTable( packettable, 'dataname = ' +  quotedstr( basetable.fieldbyname('dataname').asstring ) ) then
     if recordcount > 0 then SelectAssociates1.enabled:= true;
finally
  screen.cursor := crdefault;
end;
end;

procedure TMainForm.isPatternOnly1Click(Sender: TObject);
begin
  if not SelectcurrentExclusively( 0 ) then exit;

  if not updatemhsselection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, true ) then exit;

  if not StatsUpdateAfterSelection( 0, false ) then exit;

  BPselection2SortedArr( nprim+1, nnodes );

  DisOrEnableSpinEdit( true );
  mainspineditclick( self );
end;


procedure TMainForm.lbtargetMouseEnter(Sender: TObject);
var s : string;
begin
with lbtarget do
  s := trim( copy( Caption, pos( '=', Caption ) +1, 1000 ));
  if ( s <> '' ) and ( IsPosInteger( s )) then
  begin
    hint     := PatEleStringFunc( true, strtoint( trim( s ) ), false, false );
    showhint := true;

    application.ProcessMessages;

 //   if MessageDlg('Reset Target?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

  end;
end;

procedure TMainForm.lbtargetMouseLeave(Sender: TObject);
begin
 showhint := false;
end;

procedure TMainForm.LoadSearchParametersFromFile1Click(Sender: TObject);
begin
try
 screen.Cursor := crhourglass;

 with frsetsearchparam1 do
  begin
    btloadparamsfromfileClick( self );
    btSetForallFilesClick( self );
  end;

finally
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.LoadTuples1Click(Sender: TObject);
begin
 setlength( tupleslist, MaxIds2017, cmaxtuplelen );
 if not LoadTuples( currentdataname + '.tup') then exit;
end;

procedure TMainForm.LocationsinSequence1Click(Sender: TObject);
begin
{ffastaplot := Tffastaplot.create(self);

 ffastaplot.showmodal;

ffastaplot.Release;
end;

procedure TMainForm.LoopsBlocksCyclessheetShow(Sender: TObject);
begin
screen.Cursor:= crhourglass;
  if not DBAdjustColWidths( LoopsBlocksandCylesGrid, 50, 50 ) then exit;
screen.Cursor:= crdefault;   }
end;

procedure TMainForm.UnselectTimeInternals1Click(Sender: TObject);
begin
showmessage('Unselected=' + inttostr( UnselectTimeInternals ) );
BPselection2SortedArr( nprim+1, nnodes );
end;

procedure TMainForm.UpdatePatternStatistics1Click(Sender: TObject);
begin
try

  if dm.basetable.recordcount < 1 then exit;

  fsetscope.ShowModal;
  if fsetscope.ModalResult <> mrok then exit;

  screen.Cursor := crhourglass;

  if fsetscope.ScopeGr.ItemIndex = 0 then
  begin
      if not CalcStoreBaseStats( 0, false ) then exit
  end
  else if not CalcStoreBaseStats( 2, false ) then exit;

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.UnselectSegmentCrossingPatterns1Click(Sender: TObject);
begin
showmessage('Unselected=' + inttostr( UnselectSegmentCrossingPats ) );
BPselection2SortedArr( nprim+1, nnodes );
end;

procedure TMainForm.UnSelectShuffleSetCompement1Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;

  if AddShuffles( currentid, false ) then
   begin

     if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);
   end;

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.GetTemplate1Click(Sender: TObject);
begin
//if not GetTemplate( selectiondynintbuf[ spinvalue ] ) then showmessage('error getting template');
end;

procedure TMainForm.GetTuples1Click(Sender: TObject);
var i, wmin, wmax : integer; x : Tdynintpairs;
begin

   hideall;

   chartandor.Align := altop;

   if not searchalltuples( chartandor ) then exit;

   showmessage('Primtuples=' + inttostr( GetNtuples( wmin, wmax )));

  chartandor.Hide;
end;

procedure TMainForm.OutputAllTemplates1Click(Sender: TObject);
var list : tstringlist; filnam : string;
begin
{if (not dm.BaseTable.active) or ( dm.basetable.IsEmpty ) then exit;
filnam := dm.basetable.fieldbyname('DATANAME').asstring;
filnam := changefileext( filnam, '.tpl' );
list := tstringlist.create;
if AllTemplates2List( list ) then
 list.SaveToFile( filnam );  }
end;


procedure TMainForm.Search1Click(Sender: TObject);
begin
  tcomposition1.Enabled              := patternsfound;
  MarkersandPrediction1.Enabled      := patternsfound;
  derived1.Enabled                   := patternsfound;
  preferences1.Enabled               := patternsfound;

  with dm.BaseTable.FieldByName('dataname') do
   if not FilterTable( dm.MHSRandomTable, 'dataname = ' + quotedstr( asstring )) then exit;

  ComparewithRandomizedData1.Enabled := patternsfound and ( dm.MHSRandomTable.RecordCount > 0 );

  dm.MHSRandomTable.filtered := false;
end;

procedure TMainForm.SearchFromCurrentDataSet1Click(Sender: TObject);
begin

end;

{
procedure TMainForm.SearchbyIndependentVariable1Click(Sender: TObject);
begin
if not assigned( vmhs ) then exit;
findependvardialog := Tfindependvardialog.create(self);
findependvardialog.showmodal;



findependvardialog.Release;
end;
}

function GetTimeDevider( dummy : integer ) : integer;
begin
 result := timedevider;
end;

function DevideAllTimes( f : Tfunconeint ) : integer;
begin
 //if Devide_times_by( timedevider ) then result := 0 else result := 1;
end;

{
function DivideTimes : boolean;
var i, j :integer;
begin
result := false;
try

   if not DevideRawDataTimes(  currentdataname, timedevider ) then exit;

   if not GetDnameElistAndEcounts( currentdataname ) then exit;

   if not Dname2ETcountstable( currentdataname ) then exit; //NB: uses info from GetDnameElistAndEcounts

   if not RawUpDateCounts(     currentdataname ) then exit; //NB: uses info from GetDnameElistAndEcounts

   if not DivideObsPeriods(    currentdataname, timedevider ) then exit;

except
 exit
end;
result := true;
end;
}
procedure TMainForm.DevideTimesby1Click(Sender: TObject);
var IntegerString : string; i, divval : integer; dlist : tstringlist;
begin
try

  dlist := tstringlist.create;

  IntegerString := '10';
  if not InputQuery('Devide All Raw Data By an Integer > 1', 'Enter the Integer Value', IntegerString ) then exit;

  if not IsPosInteger( IntegerString ) then
  begin
   showmessage( IntegerString + ' is not a valide integer value' );
   exit;
  end;

  divval := strtoint( IntegerString );
  if divval <= 0 then
  begin
   showmessage( IntegerString + ' must be greater than 1' );
   exit;
  end;

  screen.Cursor := crhourglass;
  fshowprogress.Show;

  if  DevideTimes2011( divval ) then
   begin
     if not StringColumn2ListMixedTools( dm.basetable, 'dataname', dlist, false ) then exit;

     for I := 0 to dlist.Count-1 do
      if not AfterRawDataAdditionOrChange( dlist[ i ] ) then exit;
   end;

finally
 fshowprogress.hide;
 freeandnil( dlist );
 screen.Cursor := crdefault;
 datanamegridCellClick( datanamegrid.columns[0]);
end;
end;

procedure TMainForm.sbETselectallClick(Sender: TObject);
begin
 InitColumn( dm.EventTypeTable, 'selected', 'Y' );
end;

procedure TMainForm.btToggleDatanamegridClick(Sender: TObject);
var i, nn : integer;
begin
 datasetcontrol.Visible := not datasetcontrol.Visible;
end;

procedure TMainForm.SpeedButton23Click(Sender: TObject);
begin
// ftestmultiplex.showmodal;
end;

procedure TMainForm.SpeedButton3Click(Sender: TObject);
begin
 sidepanel.Visible := not sidepanel.Visible;
end;



procedure TMainForm.SpeedButton4Click(Sender: TObject);
begin

if get_b_e_index > -1 then
if not TogglelEventtypetableBorE( 1 ) then
begin
  showmessage('SelEventtypetableBorE: failed');
end;

end;

procedure TMainForm.spShowTstringClick(Sender: TObject);
var i, j, k : integer; xcolor : Tcolor; w : tstringlist;
begin

if tstringcombo.ItemIndex = -1
 then tstringcombo.ItemIndex := 1;

if chsetrandomnodecolors.Checked
 then setrandomnodecolors;

if not Pats2Tstring( tstringcombo.ItemIndex, ftstringviewsettings.rgOverwrite.ItemIndex ) then exit;

//xcolor := pltextview.Color;
pltextview.Color   := clwhite;
if not pltextview.visible then hideall;
textviewbox.align  := alclient;
pltextview.align   := alclient;
pltextview.Visible := true;

{textviewbox;
dbadvgrid1.Hide;
w := tstringlist.Create;
if not drawcharstringplot( 'list', w, dbadvgrid1 ) then exit;
textviewbox.Items.Assign(w);
textviewbox.Show;
showmessage(' ');
}

textviewbox.Hide;
DBcolorgrid.align := alclient;
DBcolorgrid.show;

if not DataString2Colorgrid( dm.TstringTable ) then exit;

//if not drawcharstringplot( 'grid', w, dbadvgrid1 ) then exit;
//dbadvgrid1.Show;

end;

procedure TMainForm.btclearselClick(Sender: TObject);
begin
selectedcombo.Clear;
DiagramsClick(self);
selectedcombo.Enabled := false;
end;

procedure TMainForm.btOkClick(Sender: TObject);
var i, k, id1, id2, T : integer; q : Tdyndouble_series; a, b : tintegerdynarray;
begin
try

 T := fgetobstime;

 with rgstatetypes do
  case itemindex of
    0 : begin // current pattern as state series

         if dm.basetable.recordcount > 1 then
         begin
          fsetscope.ShowModal;
          if fsetscope.ModalResult <> mrok then exit;
         end;

         pocc := patduration( currentid ) / T ;  // prob of occ per time unit

         stateseries := DoubleSeriesOfId( currentid );
        end;

    1 : begin // selected B_E evnttype as state series

             with dm.selectbystates do
             begin

               first;

               while not eof do
               begin
                if fields[ 0 ].asboolean then
                begin

                  {if not EventTypeStateName2ids( fields[ 1 ].asstring, id1, id2 ) then exit;

                  if not SerId2DynIntarr( bp[ id1 ]^.b_ser, a ) then exit;
                  if not SerId2DynIntarr( bp[ id2 ]^.b_ser, b ) then exit;

                  if not SairPair2Durser( a, b, stateseries  ) then exit; }

                 if not GetDoubleSerofEtname( fields[ 1 ].asstring, stateseries ) then exit;

                  {if exclusive( q, x )
                  then addqtox( q, x )
                  else showmessage(fields[ 1 ].asstring + ' overlaps and cannot be included' );}

               end;
               next;
              end;
             end;

    end;

    2 : begin

    end;
    3 : begin

    end;

  end;

  pocc := SumDoubleSeries( stateseries ) / T;
  if grinsideoutside.ItemIndex = 1 then
  begin
   pocc := 1 - pocc;
  end;

  if not SelectIdsByStateInclusion( rgstatetypes.ItemIndex, grinsideoutside.ItemIndex,
                                                stateseries, pocc, strtofloat( edattractorsign.Text ) ) then exit;

  if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  BPselection2SortedArr( nprim+1, nnodes );
  mainform.DisOrEnableSpinEdit( true );

except
  exit;
end;

end;

procedure TMainForm.sbOccsOnOffClick(Sender: TObject);
begin
try
 if pdisambiguated.ID <= nprim then exit;

 zztoppanel.height       := diapanel.Height div 8;
 zztoppanel.align        := altop;

 zztopsplitter.Visible   := not zztopsplitter.Visible;

 zztoppanel.visible      := zztopsplitter.Visible;

 zzchartresize( self );

 application.ProcessMessages;

 myttree11resize(self );


except
  exit
end;

end;

procedure TMainForm.sbforwardClick(Sender: TObject);
var i : integer;
begin
try
 {

  if ( length( lastshownids ) > 0 ) then
  begin

    if InIntegerDynList( selectiondynintbuf, lastshownids[ lsind + 1 ] ) > -1 then
    begin
     idedit.Text := inttostr( lastshownids[ lsind + 1 ] );
     IdEditDblClick(self);
    end;

    inc( lsind );

    sbforward.Enabled := inrange( lsind, 0, high( lastshownids )-1 );

  end;  }


except
  exit
end;
end;

procedure TMainForm.sbStopClick(Sender: TObject);
begin
 if MessageDlg('Program Paused. Do You Want To Halt the Program?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then halt;
end;

procedure TMainForm.sbETsOrPatternsClick(Sender: TObject);
begin
try

 screen.cursor := crhourglass;

 if etshow then
 begin
     sbETsOrPatterns.hint     := 'Show Selected Patterns Only';
     BPselection2SortedArr( 1, nprim )
    (* VIC
     if frdiavic1.Visible then
       frdiavic1.bParamcheck.Checked := true
     *)
 end
 else
 begin
    sbETsOrPatterns.hint    := 'Show Selected Event-Types Only';
    BPselection2SortedArr( nprim+1, nnodes )
 end;

 if length( selectiondynintbuf ) = 0 then
 begin
   sbETsOrPatterns.hint := '';
   showmessage('Selection Empty')
 end
 else
 begin
   currentid := selectiondynintbuf[ high( selectiondynintbuf ) ]
 end;

 etshow := not etshow;

finally

 DisOrEnableSpinEdit( true );

 mainspineditclick(self);

 screen.cursor := crdefault;

end;
end;

procedure TMainForm.RawDataOfCurrentPatternsToFile1Click(Sender: TObject);
var e : tstringlist; s : string; fl : tstringlist;
begin

    e := tstringlist.Create;

    if not GetEventTypesInSelectedPats( e ) then exit;
//    if not StringList2OrAndString( e, 'or', s ) then exit;

    with dm.BaseTable, Fields[0] do
    begin
     s := 'zz_' + asstring + '_' + inttostr( recordcount + 1 ); // the new data name for this event-type subset
     if not RawDataOfSectedPatternsOnly2Txt( e, s ) then exit;  //xxx should identify the initial data set and the pattern id(s)
    end;
    e.Clear;
//    fl := tstringlist.Create;
    e.Add( projectpath + s + '.txt'  );

    if MessageDlg('Do you want to import this data set to the project?',
      mtConfirmation, [mbYes, mbNo], 0) <> mrYes then exit;

    if not Import( e ) then exit;
    freeandnil( e );

    etshow := true;
    dm.BaseTable.Last;
    if not SearchParamArr2Table( currsearchparam ) then exit;
    datanamegridCellClick( datanamegrid.columns[0] );
    EventTimePlot1Click(self);

end;

procedure TMainForm.RawDataSummary1Click(Sender: TObject);
begin
try
 screen.cursor := crhourglass;
 application.ProcessMessages;

 frawdatasummary := Tfrawdatasummary.create(self);
 frawdatasummary.showmodal;
 freeandnil( frawdatasummary );

finally
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.CrossCountPatTypesClick(Sender: TObject);
var A : tmpp;
begin
if not assigned( vmhs ) then exit;
 if not MyCrossCountPatTypes( A ) then exit;
end;

procedure TMainForm.SetRandomColorsforAllPatterns1Click(Sender: TObject);
var i : integer; xcolor : Tcolor;
begin
{for i := 1 to nnodes do
begin
  xcolor := rgb( 200 + random( 55 ), 200 + random( 55 ), 200 + random( 55 ));
  if ( xcolor <> clblack ) and  ( xcolor <> clwhite )
   then bp[ i ]^.color := xcolor
   else bp[ i ]^.color := clyellow;
end;}
end;

procedure TMainForm.SetRandomizationType1Click(Sender: TObject);
begin
frandomizationtype := Tfrandomizationtype.create(self);
frandomizationtype.showmodal;
freeandnil( frandomizationtype );  
end;

procedure TMainForm.RandomizeMPP1Click(Sender: TObject);
begin
if not assigned( vmhs ) then exit;

hideall;
showmessage('Randomized MPP view is not available in current layout.');

end;

procedure TMainForm.ShowGridPoints1Click(Sender: TObject);
begin
fworkchart := Tfworkchart.create( self );

fworkchart.ShowModal;

freeandnil( fworkchart );
end;

procedure TMainForm.PatternsToFile1Click(Sender: TObject);
var id : integer; s : string;
begin
fpatstofile := Tfpatstofile.create(self);
with fpatstofile do
 if Patstofile( 'Patsfile.txt' ) then showmessage('Patterns stored in patsfile.txt')
 else showmessage('Patstofile failed');

fpatstofile.showmodal;
freeandnil( fpatstofile ); 
end;

procedure TMainForm.PatternswithMarkers1Click(Sender: TObject);
var i, j : integer; x : tintegerdynarray;
begin
 for i := 1 to High( markersinpatsdir ) do
   if length( markersinpatsdir[ i ] ) > 0 then
    for j := 0 to High( markersinpatsdir[ i ] ) do

 addintifnew( x, markersinpatsdir[ i, j ] );

 Uncheckmarkpreretro;

 cbMarkers.Checked := true;

 SelectAndShowNew( x, false, true );

 finalize( x );
end;

procedure TMainForm.EventsinDataSetsTable1Click(Sender: TObject);
var vetdatasetcounts : Tetdatasetcounts;
begin
 PerSamplecounts( countet );

 getdata( 255, true );

end;

procedure TMainForm.Saveas1Click(Sender: TObject);
begin
(* with frpointplot1 do
  if Visible then
   With savechartasdialog do
    if Execute then
    case filterindex of
      1 : getcurrentchart.SaveToBitmapFile(savechartasdialog.FileName);
      2 : With GetChartJPEG(getcurrentchart) do
          SaveToFile( savechartasdialog.FileName );    { <-- save the JPEG to disk }
    end;
    *)
end;

procedure TMainForm.SaveColorsClick(Sender: TObject);
begin
if not BpColorsTolist then
 showmessage( 'BpColorsTolist failed');
end;

procedure TMainForm.PerSamplecounts( fx : tfunconeint );
var vetdatasetcounts : Tetdatasetcounts;
begin
 vetdatasetcounts := Tetdatasetcounts.create;
 with vetdatasetcounts do
 begin
  ExecuteCount( CountPatOccsPerSample );
  Table2StringGrid( sg1 );
  if SaveStringGridToDelimited( sg1, 'etcounts.txt', tab ) then
  begin
   sg1.Align := alclient;
   sg1.Show;
   showmessage('Table saved in etcounts.txt');
   sg1.Hide;
  end;
  showmessage( 'Table will be rotated and stored in rotatedcounts.txt' );
  RotateTable;
  Table2StringGrid( sg1 );
  if SaveStringGridToDelimited( sg1, 'rotatedcounts.txt', tab ) then
  begin
   sg1.Align := alclient;
   sg1.Show;
   showmessage('Table saved in rotatedcounts.txt');
   sg1.Hide;
  end;
 end;
end;


procedure TMainForm.plAttractorsResize(Sender: TObject);
begin
grattractors.Align := alclient;
end;

procedure TMainForm.Play1Click(Sender: TObject);
begin

//diagramsclick(self);

with fmusic2021 do
begin

 muschart := zzchart;

 if Pattern2Musicarr( currentid )
  then playmusicarr;

end;
end;

procedure TMainForm.Play2Click(Sender: TObject);
begin

 EventTimePlot1Click(self);

with fmusic2021 do
begin

 muschart := tdatachart;

 if Rawdata2Musicarr
  then playmusicarr;

end;
end;

procedure TMainForm.PlayPattern1Click(Sender: TObject);
begin
    Play1Click(self);
end;

procedure TMainForm.PlayPatternAsTMusic2Click(Sender: TObject);
begin
with fmusic2021 do
begin

 muschart := zzchart;

 if Pattern2Musicarr( currentid )
  then playmusicarr;

end;
end;

procedure TMainForm.plPatsinRawDataResize(Sender: TObject);
begin

 dbgrid3.Align := alclient;

end;

procedure TMainForm.PointColorClick(Sender: TObject);
var i: Integer;
begin

  if colordialog1.execute then
     with series2.Pointer do
       color := colordialog1.Color;

end;

procedure TMainForm.PatternOccurrencesPerSample1Click(Sender: TObject);
begin
 PerSamplecounts( CountPatOccsPerSample );
 getdata( 255, true );
end;

procedure TMainForm.DifferentPatternsPerSample1Click(Sender: TObject);
begin
 PerSamplecounts( CountDifPatsPerSample ); 
 getdata( 255, true );
end;

procedure TMainForm.UnselectBurriedPatterns1Click(Sender: TObject);
begin
try

    if not redundElim2019 then exit;

{     if not dm.MHSRandomTable.IsEmpty then
     begin
       showmessage('NB: This selection will -- NOT -- be applied to random run results also.');
     end;}

(*
    with fsetscope do
       if dm.basetable.recordcount > 1 then
       begin
        ShowModal;
        if ModalResult <> mrok then exit;
       end
       else ScopeGr.itemindex := 0;

     screen.cursor := crhourglass;

     if fsetscope.ScopeGr.itemindex > 0
      then dm.basetable.first;
     if not ForAllBaseBool( UnselectBurriedPatterns, fsetscope.ScopeGr.itemindex, true, 3 ) then exit;

     *)

  //   if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname('dataname').asstring, false ) then exit;

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     currentonly   := true;
     //redrawdiagram := true;

     if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

     //if not MySpinEditEventHandler then exit;

  finally

    MHSMarkedToBp;

    DisOrEnableSpinEdit( true );
    screen.cursor := crdefault;

  end;

end;

procedure TMainForm.UnSelectChildren1Click(Sender: TObject);
begin
// if not MatchAndSelect( 3 ) then showmessage('Error in selection');
//Truetab2intbuf( true );
end;

procedure TMainForm.GetallExtensioinSetsoflevel11Click(Sender: TObject);
var  alldiffextensions, gen : tintegerdynarray;
i : integer;
begin
if not GetAllExtensionSetsOflevel( 1, true ) then showmessage( 'Error getting extensionsets');

finalize( alldiffextensions );
if not GetAllDiffElements( extensionsets, alldiffextensions )then showmessage('Error getting joint set');

with vmhs do
 showmessage( 'Npats=' + inttostr( nnodes-nprim ) + '   DiffExtensions=' + inttostr( length( alldiffextensions )));

with vmhs do
 showmessage('Minmal seed-set length=' +  inttostr( GetMinimalExtensionGeneratorSet( gen )));

 // that is, all patterns in the t-set can be seen as extensions of the patterns in this set of first level patterns

// Select min length generator set

with vmhs do
begin
 for i := nprim +1 to nnodes do unselect( i );
 for i := 0 to high( gen ) do select( gen[ i ] + nprim +1 );
end;

BPselection2SortedArr( nprim+1, nnodes );

end;

procedure TMainForm.SegmentClasses1Click(Sender: TObject);
begin
  (*
   if not GetAllSegmentClasses then
     showmessage(' Error getting GetAllSegmentClasses')else
     showmessage( inttostr( length( segmentclasses )));

    fquickchart := Tfquickchart.create( self );
    FreqChart( fquickchart.Chart1 );
    fquickchart.ShowModal;
    fquickchart.release;

    fquickpaint := Tfquickpaint.create( self );
    fquickpaint.ShowModal;
    fquickpaint.release;

 *)
end;

procedure TMainForm.LengthvsPQ1Click(Sender: TObject);
var x : tdoubledyndynarr;
begin
if not assigned( vmhs ) then exit;
if not patternsfound then exit;

fquickchart := Tfquickchart.create( self );
 ChartOfTemplate_P_vs_Length( fquickchart.Chart1, Newpoftemplate, 'Template Single Occurrence' );
 fquickchart.ShowModal;
 ChartOfTemplate_P_vs_Length( fquickchart.Chart1, pofq, 'Template Total Occurrence' );
 fquickchart.ShowModal;

 MeanProbabilityChart1( fquickchart.Chart1, newpoftemplate, 'Mean Template Single Occurrence' );
 fquickchart.ShowModal;
 MeanProbabilityChart1( fquickchart.Chart1, pofq, 'Mean Template Total Occurrence' );
 fquickchart.ShowModal;
fquickchart.release;

end;

procedure TMainForm.LetDataStartatZero1Click(Sender: TObject);
begin
(*
  if assigned( vmhs ) then
   with vmhs do
   begin
    if getnperiods = 1 then
     if Data2Origin then outtsp( currentdataname );
   end;
*)
end;

procedure TMainForm.LetSamplesStartAtZeroTime1Click(Sender: TObject);
begin
try

  screen.Cursor := crhourglass;
  fshowprogress.Show;

  if not LetSamplesStartAtZero then
   showmessage('Operation Failed')
  else
  begin
   getdata( 255, false );
  end;


finally
 fshowprogress.hide;
 screen.Cursor := crdefault;
end;
end;

procedure TMainForm.LineColorClick(Sender: TObject);
begin
 if colordialog1.execute then
   with zzchart do
    begin
      series[0].Color := colordialog1.Color;
      refresh;
    end;
end;

procedure TMainForm.LineColorOccsClick(Sender: TObject);
begin
if colordialog1.Execute then
begin
 frcurrent.occurrencelinecolor := colordialog1.Color;
 zzoccchart.series[0].color := frcurrent.occurrencelinecolor;//colordialog1.Color;
end;
end;

procedure TMainForm.MainSpinEditLimitChange(Sender: TObject);
begin
 if MainSpinEdit.value > 15
  then MainSpinEdit.value := 15;
end;

procedure TMainForm.MainPropertiesStorageLoadData(Sender: TObject;
  var Stream: TMemoryStream);
begin
 if history1.Count > 0
  then mainform.History1Change(self);
end;

procedure TMainForm.HasCyclicalPrimitives1Click(Sender: TObject);
begin
(*if IsIdGhostCycleBool( selectiondynintbuf[ spinvalue ] ) then
 showmessage('is a ghost cycle') else
 begin
  unselect( selectiondynintbuf[ spinvalue ] );
 BPselection2SortedArr( nprim+1, nnodes );
 end;
*)
end;

procedure TMainForm.d1andd2distributions1Click(Sender: TObject);
var w : tintegerdynarray ; fre : T2Dintegerdynarr;
begin
{ if Getd1d2Distribution( w, 0, fre ) then
  showmessage('d1 finished');

 if Getd1d2Distribution( w, 1, fre ) then
  showmessage('d2 finished');}
end;



procedure TMainForm.AdaptRawDataFilesClick(Sender: TObject);
begin
try

screen.Cursor := crhourglass;

fAdaptVVTandDataFiles := tfAdaptVVTandDataFiles.create(self);

if fAdaptVVTandDataFiles.AdaptVVTandTXT
 then showmessage('Finished')
 else showmessage('Processing Failed');

finally
  freeandnil( fAdaptVVTandDataFiles );
  screen.Cursor := crdefault;
end;

end;

procedure TMainForm.TerminalMarkerColorBoxSelect(Sender: TObject);
begin
if not MySpinEditEventHandler then exit;
end;

procedure TMainForm.CombineTables1Click(Sender: TObject);
var s, w : string;
i : integer;
begin
 showmessage('Empty option -- to be removed');
{with filelistbox3 do
begin
 directory := getcurrentdir;
 mask := '*_mhs.dat';

  for i := 0 to items.count-1 do
  begin
   s := s + copy( Items[i], 1, pos('.', items[i] )-1 );
   if i < items.count-1 then s := s + ', ';
  end;
end;
//showmessage(s);}

(*
with dm.WorkQuery do
begin
 close;
 sql.Clear;
 s := 'gcs1_mhs, gcs2_mhs, gcs3_mhs, gcs4_mhs, gcs8_mhs';
 w := 'select id from ' + s {'gcs1_mhs, gcs2_mhs'} + ' ;';
 sql.Add( w );
 prepare;
 open;

end;
*)

end;

function TMainForm.ClearTupleSeries: boolean;
var i, j :integer;
begin
result := false;
try

  if nqq > 0  then
  begin
   with zzchart do
    for I := 0 to nqq-1 do
    begin
     tupleseries[ i ].Clear;
     tupleseries[ i ].DisposeOf;
    end;
    nqq := 0;
  end;

except
 exit
end;
result := true;
end;

function TMainForm.PublicSeries2zzChart(serid, y: integer): boolean;
begin
  Result := Series2zzChart(serid, y);
end;

function TMainForm.PublicAllTupleSeries2zzchart(id: integer): boolean;
begin
  Result := AllTupleSeries2zzchart(id);
end;

function TMainForm.PublicClearTupleSeries: boolean;
begin
  Result := ClearTupleSeries;
end;

procedure TMainForm.TupleSelComboSelect(Sender: TObject);
var i, id : integer;
begin

{with ftuplecombo.TupleSelCombo do
 case ItemIndex of
   0 :  AllTupleSeries2zzchart( currselid );
   1 :  begin // Clear
         if nqq > 0  then
         begin
         with zzchart do
           for I := 0 to nqq-1 do
            begin
              tupleseries[ i ].Clear;
              tupleseries[ i ].DisposeOf;
            end;
            nqq := 0;
         end;
   end;
   2: begin
        hide;
        clear;
        if not ClearTupleSeries then exit;
   end;
   else
   begin

      if isinteger( items[ itemindex ] )
        then id := strtoint( items[ itemindex ] )
        else id := eventtypelist.IndexOf( items[ itemindex ] ) + 1;

      if id <= nprim then
       if not Series2zzChart( bp[ id ]^.b_ser, currterminal ) then
            showmessage('Series2xChart failed');

   end;
 end;}
end;

procedure TMainForm.QuantitiveSelection1Click(Sender: TObject);
begin
{fquantselector := tfquantselector.create(self);
with fquantselector do
begin
 showmodal;

end;
fquantselector.Release;}
end;

procedure TMainForm.RemoveDerivedFiles1Click(Sender: TObject);
var s : string;  list : tstringlist;
var i, k : integer; here : tbookmark;
begin
try

 if not DeleteDerivedPatData( currentdataname ) then exit;

 if not ClearBaseFieldsFrom( 'StatsUpDated' ) then exit;

 with dm.BaseTable do
 begin
  fieldbyname( 'StatsUpDated' ).clear;
  fieldbyname( 'FullSet' ).clear;
 end;

 if not getdata( 1, false ) then exit;

// if not SearchParamArr2Table( defaultsearchparamarr ) then exit;

 except
  showmessage('Removing Patterns Failed');
  exit;
 end;
end;




procedure TMainForm.RemoveFirstColumnFromTXTFiles1Click(Sender: TObject);
var i : integer; list : tstringlist; olddir: string;
begin
{try

  list := tstringlist.Create;

  olddir := getcurrentdir;

  if not setprojectdir then exit;

  directorylistbox1.Directory := getcurrentdir;

  with directorylistbox1.filelist do
  begin

   mask := '*.txt';

   if count > 0 then
   begin
     fshowprogress.Show;
     fshowprogress.ProgressBar1.min := 0;
     if count > 1
      then fshowprogress.ProgressBar1.max := count - 1
      else fshowprogress.ProgressBar1.max := count;

     for i := 0 to Count - 1 do
     begin

       fshowprogress.ProgressBar1.position := i;

       list.loadfromfile( items[ i ] );

       if not TXT_RemoveDataNameColumn( list ) then exit;

       list.savetofile( items[ i ] );

     end;
   end;
  end;

finally
  freeandnil( list );
  setcurrentdir( olddir );
  filelistbox1.mask := '*.tpf';
  fshowprogress.hide;
end;
}
end;

procedure TMainForm.endisablestatminoccs( v : boolean );
begin
with frsetsearchparam1, Fsetprojectminoccs do
 with dm.BaseTable do
 begin
  edit;
  if v then
  begin
     fieldbyname('statminoccs').value      := cstatminoccs;
//     if not statminselcheck.checked
  //    then statminselcheck.checked         := true;
     statcombobox.Enabled                  := true;
  end
  else
  begin
     fieldbyname('statminoccs').value      := coffstatminoccs;
    // if statminselcheck.checked
      //then statminselcheck.checked         := false;
     statcombobox.Enabled                  := false;
  end;
 end;
end;


procedure TMainForm.BtStopProcessingMouseLeave(Sender: TObject);
begin
 application.ProcessMessages;
 screen.Cursor := cursorold;
 application.ProcessMessages;
end;

procedure TMainForm.SelectByTimeWindow1Click(Sender: TObject);
var ind : integer;
begin
try

     fsetscope.ShowModal;
     if fsetscope.ModalResult <> mrok then exit;

     fgettimewindow := Tfgettimewindow.Create(self);
     fgettimewindow.showmodal;

     if not fgettimewindow.modalresult = mrok then exit;

     if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

     if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     currentonly   := true;
     //redrawdiagram := true;

     if length( selectiondynintbuf ) = 0 then
      if not MySpinEditEventHandler then exit;

     if length( selectiondynintbuf ) > 0 then
     begin
       btpatterndiagram1.click;
       {with frdiavic1 do
       begin
         // VIC btclearselection.click;
         ind := combobox1.items.indexof( fgettimewindow.eventcombo.text );
         if ind > -1 then
              combobox1.itemindex := ind;
         // VIC ComboBox1Select(self);
       end;}
     end;

  finally

    DisOrEnableSpinEdit( true );
    fgettimewindow.Free;
    fgettimewindow := nil;
    screen.cursor := crdefault;

 end;
end;

procedure TMainForm.SelectByTTurningPoint1Click(Sender: TObject);
begin
try

   fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

   ftturningpoint := Tftturningpoint.create( self );
   ftturningpoint.showmodal;
   if ftturningpoint.modalresult <> mrok then exit;   

   screen.cursor := crhourglass;

   if not TturningpointMHSDetection( dm.mhstable, fsetscope.scopegr.itemindex,
                                 strtofloat( ftturningpoint.edit1.text )) then exit;

   if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

   BPselection2SortedArr( nprim+1, nnodes );
   DisOrEnableSpinEdit( true );
   currentonly   := true;
   //redrawdiagram := true;

   if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

finally
   freeandnil( fteffector );
   screen.cursor := crdefault;
end;

end;

procedure TMainForm.rgStateTypesClick(Sender: TObject);
var i : integer;
begin
case rgstatetypes.itemindex of
  { 0 : begin         // in dbgrid1, show state intervals of current pattern
          with dm.selectbystates do
          begin
            disablecontrols;
            if not active
             then open;

            with bp[ currentid ]^ do
             for I := 1 to n do
             begin
               appendrecord( [ true, sert( b_ser, i ), sert( e_ser, i ), inttostr( currentid )] );
             end;
             enablecontrols;
             btok.Enabled := true;
          end;
       end; }

   1 : begin        // show checklist of all b_e eventtypes ,
                      // then show in dbgrid1 all their state intervals
            with dm.selectbystates do
            begin
              close;
              open;
              ClearFDTableRows(dm.selectbystates);
              disablecontrols;
            end;

            with dm.EventTypeTable do
             if active and ( not isempty ) then
             begin
               first;
               while not eof do
               begin
                 dm.selectbystates.AppendRecord( [ false, fields[ 0 ].AsString ]  );
                 next;
               end;
              // showmessage( inttostr( dm.selectbystates.recordcount ) );
            end;

            with dm.selectbystates do
             while Controlsdisabled do
              enablecontrols;

       end;

   2 : begin        // show ckecklist for all current patterns,
                      // then in dbgrid1 show their state intervals
       end;

   3 : begin          // show in dbgrid1 all T-Background intervals

       end;
end;
btok.Enabled := rgstatetypes.itemindex > -1;
end;


procedure TMainForm.SelectByWindowsSeries1Click(Sender: TObject);
begin

  pleventtypetable.Align        := alclient;
  SelectionGrid.Align := alclient;
  btok.Enabled        := false;
  rgstatetypes.ItemIndex := -1;
  with dm.selectbystates do
  begin
    if active then ClearFDTableRows(dm.selectbystates);
  end;

 hideall;
 plattractorleft.align := alclient;
 plattractorleft.Show;
 plattractors.align := alclient;
 plattractors.Show;

 with dm.AttractorstatesTable do
   if active and (not isempty) then
   begin
     idedit.Text := inttostr( Fieldbyname('id').asinteger );
     ideditdblclick(self);
   end;

// freeandnil( fselectstates );
end;

procedure TMainForm.Music1Click(Sender: TObject);
begin
 {fdata2music := tfdata2music.create(self);
 fdata2music.ShowModal;
 freeandnil( fdata2music ); }
end;


procedure TMainForm.music2Click(Sender: TObject);
var i, j, k, fmin, fmax, totcount : integer; musicarr : tmpp; ids, eventarr : tintegerdynarray;
begin
//fmusic2021 := Tfmusic2021.Create(self);

fmusic2021.ShowModal;

//fmusic2021.Close;
end;

procedure TMainForm.SidePanelResize(Sender: TObject);
var i : integer;
begin

stringgrid1.hide;

chart1.Align := alclient;
chart1.show;

sidepanel.Visible := not sidepanel.Visible;

if sidepanel.visible then
  if not UpSummaryChart( chart1 ) then
   showmessage( 'Summary chart failed');

 showmessage('return');

 chart1.Hide;

 stringgrid1.align := alclient;
 stringgrid1.Show;

 with stringgrid1 do
 begin

   rowcount := length( left2rightmat );

   cells[ 0, 0 ] := 'Left';
   cells[ 1, 0 ] := 'Right';

   for i := 0 to High( left2rightmat ) do
   begin
     cells[ 0, i +1] := inttostr( left2rightmat[ i, 0 ] );
     cells[ 1, i +1] := inttostr( left2rightmat[ i, 1 ] );
   end;

 end;

end;

procedure TMainForm.SimFilterComboChange(Sender: TObject);
begin
with sender as tcombobox do
 with dm.BaseTable do
 begin
   edit;
   fieldbyname('simfilter').AsInteger := itemindex;
 end;
end;

procedure TMainForm.SingleEventEffects1Click(Sender: TObject);
begin
if not assigned( vmhs ) then exit;

finterrupt := tfinterrupt.create(self);

finterrupt.showmodal;

BPselection2SortedArr( nprim+1, nnodes );
if ( length( selectiondynintbuf ) < 1 ) then
 begin
   // showmessage('No patterns correspond to the specified criteria.');
    ShowTopPageControl( patternstatisticssheet );
 end;

freeandnil( finterrupt );
end;

procedure TMainForm.SelectBeforeAfterTimePoint1Click(Sender: TObject);
begin
try

    screen.cursor := crhourglass;

    fsetscope.ShowModal;
    if fsetscope.ModalResult <> mrok then exit;

    fselectbytimepoints := tfselectbytimepoints.Create(self);

    with fselectbytimepoints, fsetscope.ScopeGr do
    case itemindex of
      0 : eventcombo.items.assign( eventtypelist );
      1 : begin
           if not UpProjectCommonEventTypes then exit;
           eventcombo.items.assign( ETsFoundInAllFiles );
          end;
    end;

    fselectbytimepoints.showmodal;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

 finally

  BPselection2SortedArr( nprim+1, nnodes );

  freeandnil( fselectbytimepoints );

  screen.Cursor := crdefault;

 end;
end;

procedure TMainForm.SelectVariables2Click(Sender: TObject);
begin
 fselectsortbyvars:= tfselectsortbyvars.Create(self);
// if ( dm.vvt.active = false ) or dm.vvt.isempty then exit;
 with fselectsortbyvars do
 begin

  orglist.Assign( vvtclassnames );

 end;

 fselectsortbyvars.showmodal;

 freeandnil( fselectsortbyvars );
end;

procedure TMainForm.Cliques1Click(Sender: TObject);
var A : T2Dbooleandynarr; B : Tintegerdynarray; DirCliques, UndirCliques : tmpp;
maxsize : integer;
begin
if not assigned( vmhs ) then exit;

if PrimitivesInMhsSelection( B, 1, 1 ) < 1 then exit;

if not UpBooleanMatrix( B, A ) then showmessage('UpBooleanMatrix failed');
if FindCliques( A, DirCliques, maxsize, true ) then
begin
 showmessage('Directed cliques found=' + inttostr( length( DirCliques )) + '  Max size=' + inttostr( maxsize));
 if not CliquesToIdList( B, DirCliques ) then showmessage('failed');
end;
if FindCliques( A, UndirCliques, maxsize, false ) then
begin
 showmessage('Undirected cliques found=' + inttostr( length( UndirCliques )) + '  Max size=' + inttostr( maxsize));
 if CliquesToIdList( B, unDirCliques ) then
  showmessage('ok');
end;
end;


procedure TMainForm.Clusters1Click(Sender: TObject);
var i : integer;  linkclust : tmpp;
begin
  if GetLinkClusterForEachNode( linkclust )then
  begin
   showmessage('Clusters found = ' + inttostr( length( linkclust )));
   if length( linkclust ) > 0 then
   begin

     i := FindLongest( linkclust );

     if i > 0 then
      SelectIds( linkclust[ i ] );

     if not UpdateMHSselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').AsString, true) then exit;

     if not StatsUpdateAfterSelection( 0, false ) then exit;

     getdata( 255, true );

     DisOrEnableSpinEdit( true );

     BPselection2SortedArr( nprim+1, nnodes );
     if ( length( selectiondynintbuf ) < 1 )
      then ShowTopPageControl( patternstatisticssheet )
      else DiagramsClick(self);

   end;

  end
   else showmessage( 'Failed');
end;


procedure TMainForm.OverviewCharts1Click(Sender: TObject);
var filename : string; err : integer;
begin
try

{ copy1.Enabled  := true;
 sbCopy.Enabled := true;

 fbasecharts := tfbasecharts.create(self);

 fbasecharts.ShowModal;  }

filename := extractfilepath( paramstr( 0 )) + 'QuickStats.exe';
err := ShellExecute(handle,'open',PChar(filename), '','',SW_SHOWNORMAL);
if inrange( err, 2, 3 ) then
 showmessage('Path or file not found');

finally

 freeandnil( fbasecharts );

end;
end;


procedure TMainForm.IndepVarsGridTitleClick(Column: TColumn);
var w : tstringlist;  s : string;
begin

 if not columnsort( dm.BaseTable, Column.field.fieldname ) then
  showmessage('Sorting failed');

end;

procedure TMainForm.MyNewDBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
begin

if button = nbnext then
begin
 // showmessage( 'goto next occurrence' );

  with bp[ currentid ]^ do
  begin
   if patsinrawoccno < N
    then inc( patsinrawoccno );

  { if patsinrawoccno = n
    then MyNewDBNavigator1.SetEnabled( nbnext, false )
    else MyNewDBNavigator1.SetEnabled( nbprior, true ); }

   dbgrid3.DataSource.DataSet.Locate( 'time', sert( b_ser, patsinrawoccno ), []);

  end;
end;

if button = nbprior then
begin
 // showmessage( 'goto previous occurrence' );
  with bp[ currentid ]^ do
  begin
  if patsinrawoccno > 1
   then dec( patsinrawoccno );

  { if patsinrawoccno = 1
    then MyNewDBNavigator1.SetEnabled( nbprior, false )
    else MyNewDBNavigator1.SetEnabled( nbnext, true ); }

   dbgrid3.DataSource.DataSet.Locate( 'time', sert( b_ser, patsinrawoccno ), []);
  end;end;
end;

procedure TMainForm.DBPatStatGridTitleClick(Column: TColumn);
begin
 if not columnsort( dm.BaseTable, Column.field.fieldname ) then
  showmessage('Sorting failed');
end;

procedure TMainForm.SearchParamGridRowChanging(Sender: TObject; OldRow,
  NewRow: Integer; var Allow: Boolean);
begin

// if not SearchParamTable2Arr( currentsearchparameters ) then exit;

// if not SearchParam2Interface( currentsearchparameters ) then exit;

// if not CheckSearchParamValues then exit;
end;

procedure TMainForm.SearchParamGridTitleClick(Column: TColumn);
begin
 if not columnsort( dm.BaseTable, Column.field.fieldname ) then
   showmessage('Sorting failed');
end;

procedure TMainForm.SearchParameterSheetShow(Sender: TObject);
begin
 searchparamgrid.Align := alclient;
// if not CheckSearchParamValues then exit;
end;

procedure TMainForm.DataParametersSheetShow(Sender: TObject);
begin
 dataparamgrid.Align := alclient;
screen.Cursor:= crhourglass;
  if not DBAdjustColWidths( dataparamgrid, 50, 50 ) then exit;
screen.Cursor:= crdefault;
end;

procedure TMainForm.DataParamGridTitleClick(Column: TColumn);
begin
  if not columnsort( dm.BaseTable, Column.field.fieldname ) then
   showmessage('Sorting failed');
end;

procedure TMainForm.DataSet1Click(Sender: TObject);
begin
durationchart1.enabled := false;
if assigned( vvtclassnames ) then
 durationchart1.enabled := vvtclassnames.IndexOf( 'b_e') > -1;
end;

{procedure TMainForm.DataSetControlEnter(Sender: TObject);
begin
showmessage( 'DataSetControlEnter');
end; }

procedure TMainForm.DataTransformation1Click(Sender: TObject);
begin
 TranslateDatawithNewVVT1.Enabled := fileexists( 'vvt.vvt' );

 AdaptRawDataFiles.Enabled        := fileexists( 'vvt.vvt' );
end;

procedure TMainForm.OverviewgridTitleClick(Column: TColumn);
begin
 if not columnsort( dm.BaseTable, Column.field.fieldname ) then
  showmessage('Sorting failed');
end;

procedure TMainForm.Exonpat1Click(Sender: TObject);
begin
 findepsasexons.showmodal;
end;

procedure TMainForm.FloatDataViewer1Click(Sender: TObject);
begin
{ffloatdataviewer := tffloatdataviewer.create(self);
ffloatdataviewer.ShowModal;
freeandnil( ffloatdataviewer ); }
end;

procedure TMainForm.OverviewTableGridTitleClick(Column: TColumn);
begin
  if not columnsort( dm.BaseTable, Column.field.fieldname ) then
   showmessage('Sorting failed');
end;

procedure TMainForm.OverviewTableSheetShow(Sender: TObject);
begin
screen.Cursor:= crhourglass;
  if not DBAdjustColWidths( overviewgrid, 50, 50 ) then exit;
screen.Cursor:= crdefault;
end;

(*
procedure TMainForm.PacketBaseTypeComboClick(Sender: TObject);
begin
with sender as tcombobox do
 with dm.BaseTable do
 begin
   edit;
   fieldbyname('packetbasetype').AsInteger := itemindex;
 end;
end;
*)
procedure TMainForm.LogicalClick(Sender: TObject);
var saveplace : Tbookmark;
begin
try

   screen.cursor := crhourglass;
   saveplace := dm.BaseTable.GetBookmark;

   fsampleselection := Tfsampleselection.create(self);

   fsampleselection.showmodal;

  finally

     BPselection2SortedArr( nprim+1, nnodes );
     DisOrEnableSpinEdit( true );

     mainspineditclick(self);

    freeandnil( fsampleselection );

    screen.cursor := crdefault;

   end;

end;

function GetClusters( c : integer ) : boolean;
var k :integer;
begin
result := false;
try
 try

  if not GetAllSingleLinkClusteres( clinkclusters ) then
  begin
   exit;
  end;

   case c of

     0 : begin
          k := FindLongest( clinkclusters );
          if k > -1 then
           if not Selectids( clinkclusters[ k ] ) then exit;
         end;

     1 : begin
            if not SelectLongestIds( clinkclusters ) then exit;
         end;
   end;

  if not UpdateMHSselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').AsString, true ) then exit;

 finally

 end;
except
 exit
end;
result := true;
end;

function Tmainform.ForProject( f : TfuncOneIntBool; v : integer; all : boolean ): boolean;
var i, j :integer; bm : tbookmark;
begin
result := false;
try

   with dm.basetable do
   begin

    if not active then exit;
    if isempty    then exit;

    try

        if all then
        begin
         bm := getbookmark;
         first;
        end;

        while not eof do
        begin

           if all then
            getdata( 255, true );

           if not f( v ) then exit;

           if not UpdateMHSselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

           if not all then
           begin
             result := true;
             exit;
           end;

         next;
        end;

    finally

       if all then
       begin
         gotobookmark( bm );
         getdata( 255, true );
       end;

    end;


   end;

except
 exit
end;
result := true;
end;

procedure TMainForm.fparallelspeedtest1Click(Sender: TObject);
begin
{$MESSAGE WARN 'fparallelspeedtests form undefined - showmodal call commented out'}
// fparallelspeedtests.showmodal;
end;

procedure TMainForm.LongestCluster1Click(Sender: TObject);
begin
try

  if dm.basetable.recordcount > 1 then
  begin
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then exit;
  end;

  screen.cursor := crhourglass;

  //if not GetClusters(0) then exit;
  if fsetscope.ScopeGr.ItemIndex = 0
   then ForProject( GetClusters, 0, false )
   else ForProject( GetClusters, 0, true );

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  getdata( 255, true );

  DisOrEnableSpinEdit( true );

//  if frmarkers1.Visible then frmarkers1.Hide;

  BPselection2SortedArr( nprim+1, nnodes );
  if ( length( selectiondynintbuf ) < 1 )
   then ShowTopPageControl( patternstatisticssheet )
   else DiagramsClick(self);

finally
  screen.cursor := crdefault;
  finalize( clinkclusters );
end;
end;

procedure TMainForm.LongestfromEachCluster1Click(Sender: TObject);
begin
try

  if dm.basetable.recordcount > 1 then
  begin
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then exit;
  end;

  screen.cursor := crhourglass;

  //if not GetClusters(0) then exit;
  if fsetscope.ScopeGr.ItemIndex = 0
   then ForProject( GetClusters, 1, false )
   else ForProject( GetClusters, 1, true );

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  getdata( 255, true );

  DisOrEnableSpinEdit( true );

//  if frmarkers1.Visible then frmarkers1.Hide;

  BPselection2SortedArr( nprim+1, nnodes );
  if ( length( selectiondynintbuf ) < 1 )
   then ShowTopPageControl( patternstatisticssheet )
   else DiagramsClick(self);

finally
  screen.cursor := crdefault;
  finalize( clinkclusters );
end;
end;

procedure TMainForm.LoopFormats1Click(Sender: TObject);
begin
 floopsformat.showmodal;

 if diapanel.visible then diagrams.Click;
end;

procedure TMainForm.Instances1Click(Sender: TObject);
var ok : boolean;
begin

  finstancesampleselection := Tfinstancesampleselection.create(self);

  finstancesampleselection.showmodal;

  ok := finstancesampleselection.ModalResult = mrok;

  freeandnil( finstancesampleselection );

  if ok then getdata( 255, true );

end;

procedure TMainForm.DiagramsClick(Sender: TObject);
var i, qq, qqq : integer; longeststr : string; xx, loopslist : tintegerdynarray;
begin
try

if length( mpsample ) < 1 then exit;


  ftuplecombo.Hide;
  repatstring.hide;

//  showmessage('Primtuples=' + inttostr( GetNtuples( 1, nprim ) ));
//  showmessage('Pattuples=' + inttostr( GetNtuples( nprim+1, high( bp ) ) ));

  if length( selectiondynintbuf ) < 1 then exit;

  currentid := selectiondynintbuf[ spinvalue ];

  currentonly := true;//not DrawAllSelectedPatterns1.Checked;

  InitPatternFocMarkPred( bp[ currentid ] );

  pdisambiguated := nil;

 {  for I := nprim+1 to High( bp ) do
     if NilBranchinPat( CopyBPtreeF( bp[ i ] ) ) then exit; }

  copybptree( bp[ currentid ], pdisambiguated );
  SetPatternFormat( pdisambiguated, frcurrent );
  InitPatternFocMarkPred( pdisambiguated );

 { for I := nprim+1 to High( bp ) do
     if NilBranchinPat( CopyBPtreeF( bp[ i ] ) ) then exit; }

  for I := 1 to nprim do
   bp[ i ]^.level := 0;

{ if not testSetNonTerm_Y( CopyBPtreeF( bp[ i ] ), 0 ) then exit;  }

   // SetMarkers( pdisambiguated, pdisambiguated^.n, percentspinvalue );

 (* if  focalid > 0 then
  begin

    cbtarget.Checked := true;

    ptarget := GetIdPointerInTree( pdisambiguated, focalid, true ); //note that this node could be a loop!!
    if ptarget <> nil
     then ptarget^.target := true

  end
  else
  begin

   // cbpredictors.checked   := false;
   // cbretrodictors.Checked := false;

  end;

  if focalmarkerid > 0 then
  begin
    pfocalmarker := GetIdPointerInTree( pdisambiguated, focalmarkerid, true ); //note that this node could be a loop!!
    if pfocalmarker <> nil
     then pfocalmarker^.focalmarker := true;
  end;

  SetAllLoopIdsInPat( pdisambiguated, loopslist );

  SetNodeMarkerDictorParameters( pdisambiguated, pdisambiguated, loopslist, xx );

  //redrawdiagram := true;
   *)
  preretro_on := false;

  candrawconnections := true;
  candrawstatictree  := false;
  candrawoccurrences := false;

  if not diapanel.visible then hideall;
  diapanel.Align := alclient;
  diapanel.Show;

//  if not zzpanel.visible then hideall;

  zzchartpanel.Align := alclient;
  zzchartpanel.show;

  zztreesplitter.Align := alleft;
  zztreesplitter.Show;
//  statictree.Show;

//  zztoppanel.Show;

  zzchart.Align := alclient;
//  zzchart.Show;

  showstatictree := true;
  showterminals  := true;

// set static tree width:

  qmaxtermwidth := 0;
 {  if not GetLongestTerminal( currentid, longeststr ) then exit;
   if showterminals then
   qmaxtermwidth := mainform.statictree.Canvas.TextWidth( uppercase( longeststr + 'aa' ) );

   xstaticwidth  := mainform.statictree.width - qmaxtermwidth - statictreeleftmargin - statictreerightmargin;
   if pdisambiguated^.level > 0
    then x_staticscaler := xstaticwidth / pdisambiguated^.level
    else x_staticscaler := xstaticwidth;

  statictree.Width := (zzpanel.Width div 40 ) * pdisambiguated^.level + qmaxtermwidth;

// end

//  statictree.Show;
}

 // myttree11.OnResize(self);

  zzchart.show;

  if not Periods2Dyndoubleseries( qqints  ) then exit;

  if not zzDrawConnectionsChart( zzchart, markerpercentcrit ) then exit;

 // statictree.Show;
  candrawconnections := true;
  candrawstatictree  := true;
  candrawoccurrences := pdisambiguated^.id > nprim;
 // zztoppanel.visible := pdisambiguated^.id > nprim;

  application.ProcessMessages;

if candrawstatictree then //StaticTreeDraw;
begin

  if fileexists( projectpath + '\' + 'vvt.vvt' )
    then ThemeGrid1.LoadContentFromFile(projectpath + '\' + 'vvt.vvt', True)
    else showmessage( projectpath + '\' + 'vvt.vvt' + ' not found');

  with myttree11 do
  begin

    ThemeGrid := themegrid1;

   //  myTTree11.hide;

     zztreepanel.Width     := diapanel.Width div 3;

   //  SetNodexy( bp[ currentid ] );
     Copy2Disamb( bp[ currentid ] );

    myTTree11.Height := zzchart.Height;

    myTTree11Resize(self);

 ///    qqq := length( bp[ currentid ].left.ridstuple );
 //    qq  := length( branch( roots[ currentid-1 ].data ).left.ridstuple );

   //  show;
  end;
end;


//if targetid > 0 then ColorBranch( targetid, clred );
//Occchart and zzrefdiachart

//zztopsplitter.Visible := zzcoppanel.visible;

if candrawoccurrences then
 if zztoppanel.visible then
  begin

   zzRefdiachart.Align  := albottom;
   zzRefdiachart.Height := zzRefdiachart.SeriesCount * 20;

   zzRefdiachart.Color := clwhite;

  //----
   if DrawAllSelectedPatterns1.Checked  then
   begin
     currentonly := false;
     Copyintegerdynarr( selectiondynintbuf, drawOccsidsarr );
     finalize( vlinecolors );
     for i := 0  to high( drawOccsidsarr ) do
       AddColor( vlinecolors, rgb( random( 255 ), random( 255 ), random( 255 ) ));
    end;
   OccurrenceChartdraw;


 // zzrefdiachart:

  with zzrefdiachart do
  begin

    title.Clear;

{    leftaxis.Minimum   := -1;
    leftaxis.Maximum   := 1;
    leftaxis.Minimum   := 1;
 }
    bottomaxis.Automatic := false;
    bottomaxis.Minimum := -1;
    bottomaxis.Maximum := zzoccchart.BottomAxis.Maximum;

    bottomaxis.Minimum := zzoccchart.BottomAxis.Minimum;

    with series[0] do
    begin
      clear;

      if assigned( refdiaarr ) then
      for I := 0 to High( refdiaarr ) do
       with refdiaarr[ i ] do
        begin
         addxy( a, 1, '', color );
         addxy( b, 1, '', color );
         addnullxy( b, 1 );
        end;
    end;

    with series[1] do
    begin

      clear;

    if idattractor > 0 then
    begin

      if not GetIdDoubleSer( idattractor, stateseries ) then exit;           //

      for i := 0 to high( stateseries[ 0 ] ) do
      begin
       addxy( stateseries[ 0, i ], 2, '', clblack );
       addxy( stateseries[ 1, i ], 2, '', clblack );
       addnullxy( stateseries[ 1, i ], 2 );
      end;

    end;

    end;
  end;
 end;
// zzrefdiachart.Show;

etcombo.items.Assign(eventtypelist);
etcombo.Sorted := true;

//  zzchart.onresize(self);  // draws StaticTree and Occschart

{  ExecuteTreeDraw;
  statictree.Show; }

  disorenablecopy( true );


 // statictree.Hide;

except
  exit
end;

(*try

  if length( selectiondynintbuf ) < 1 then exit;

  currentid := selectiondynintbuf[ spinvalue ];

  pdisambiguated := nil;
  copybptree( bp[ currentid ], pdisambiguated );

  if not frdiavic1.visible then hideall;
  frdiavic1.align := alclient;
  frdiavic1.Color := clwhite;
  application.ProcessMessages; // important??

 // frdiavic1.ComboBox1.Items.Assign( eventtypelist );

  currentonly   := true;
  //redrawdiagram := true;

  preretro_on := false;

  candrawstatictree  := true;
  candrawconnections := true;
  candrawoccurrences := false;

  {if frdiavic1.visible
   then frdiavic1.frameresize(self)
   else
   begin
    if not Periods2Dyndoubleseries( qqints  ) then exit;
    frdiavic1.Show;
    frdiavic1.frameresize(self)
   end;
   }

  if not zzpanel.visible then hideall;

  zzpanel.Align := alclient;
  zzpanel.show;

  zztree.Align := alleft;
  zztree.Show;

  zzsplitter.Align := alleft;
  zzsplitter.Show;

  zzchart.Align := alclient;
  zzchart.Show;

{  zzchart.Align := alclient;
  for i := 0 to 100 do
     zzchart.Series[0].AddXY( random(100), random(100));}

  if not Periods2Dyndoubleseries( qqints  ) then exit;

  if not zzDrawConnectionsChart( pdisambiguated, zzchart ) then exit;

  zzchart.Show;

  disorenablecopy( true );

except
  exit
end;
*)
end;

procedure TMainForm.DiaPanelResize(Sender: TObject);
begin
//statictree.Hide;
end;

procedure TMainForm.SelectPacketsOnly1Click(Sender: TObject);
begin
 { if not SelectPosNegPacketsOnly then exit;

  vidselection.Truetab2intbuf( true );  }
end;

procedure TMainForm.ransformTextToTData1Click(Sender: TObject);
begin
{$MESSAGE WARN 'ftext2tdata form undefined - showmodal call commented out'}
// ftext2tdata.showmodal;
end;

procedure TMainForm.ransformtoMusic1Click(Sender: TObject);
begin
ftmusic.showmodal;
end;

procedure TMainForm.ransitionMatrix1Click(Sender: TObject);
var A : tmpp;
begin
if not assigned( vmhs ) then exit;

 if not Tsp2TransMat( A ) then
 begin
  showmessage('Error creating transitonn matrix');
 end;


end;

procedure TMainForm.oExcel1Click(Sender: TObject);
begin
{ setcurrentdir( projectpath );
 with dm.rdt do
  if (not Active ) or IsEmpty then
  begin
   showmessage('Raw Data Table export failed. Table is closed or empty.');
   exit;
  end;

 if not assigned( vmhs ) then exit;
 if not Rdt2Excel then exit;}
end;



procedure TMainForm.oggleLeftAxis1Click(Sender: TObject);
begin
  zzchart.LeftAxis.Visible    := not zzchart.LeftAxis.Visible;
  zzoccchart.LeftAxis.Visible := zzchart.LeftAxis.Visible ;
end;

procedure TMainForm.oggleNodesVisible1Click(Sender: TObject);
begin

ToggleNodesVisible( true );

end;

procedure TMainForm.StructuralSelection1Click(Sender: TObject);
begin
try

  if not dm.MHSRandomTable.IsEmpty then
     begin
       showmessage('NOTE: Any selections will be applied to random run results also.');
     end;

  if dm.basetable.recordcount > 1 then
  begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
  end;

  Fgeneralpatselector := TFgeneralpatselector.create(self);
  with Fgeneralpatselector do
  begin
   allfiles := fsetscope.ScopeGr.ItemIndex = 1;
   ShowModal;
   if modalresult <> mrok then exit;
  end;

 try

  screen.Cursor := crhourglass;

//  if not CalcStoreBaseStats( Fgeneralpatselector.allfiles ) then exit;

  if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

  if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
  BPselection2SortedArr( nprim+1, nnodes );
  DisOrEnableSpinEdit( true );

{  with frpredict1 do
      if visible then sbmarkers.Click;}

  currentonly   := true;
  //redrawdiagram := true;

  if frnewmultiruns1.Visible
      then sbrandnorm.click
      else MainSpinEditChange(self);

 finally
  freeandnil( Fgeneralpatselector );
  MHSMarkedToBp;
  screen.cursor := crdefault;
 end;
except
 exit
end;
end;

procedure TMainForm.SwitchNodeVisible1Click(Sender: TObject);
begin

ToggleNodesVisible( false );

end;

procedure TMainForm.SwitchTerminalCase1Click(Sender: TObject);
begin
  if not ToggleNodeCase then exit;
end;

procedure TMainForm.SyntaxCheckForTXTRawData1Click(Sender: TObject);
var
  I, iz, errn : integer; xlist, outlist : tstringlist;
begin
try

 xlist   := tstringlist.Create;
 outlist := tstringlist.Create;

 odimport.InitialDir := projectpath;
 odimport.Filter     := 'TXT |*.txt';

 errn := 0;
 with odImport do
  if odImport.Execute then
   for I := 0 to files.count-1 do
   begin
    for Iz := 0 to xlist.count-1 do
      xlist[ iz ] := trim( xlist[ iz ] );

      if not IsListThemeAlphaNumerical( justfilenames( filename ), xlist, outlist ) then
      begin
          inc( errn );
          outlist.savetofile( changefileext( filename, '.err' ));
          showmessage('Data format error: Illegal characters in data file ' + justfilenames( filename ));
          showmessage('See err log in: ' + changefileext( filename, '.err' ) + '. File skipped');
       end;
  end;
  if errn = 0 then showmessage('No syntax errors found');

finally
 freeandnil( xlist );
 freeandnil( outlist );
end;
end;

procedure TMainForm.Taboos1Click(Sender: TObject);
var idsarr, tabooIDs : tintegerdynarray; sl : tstrings;
begin
try
 screen.Cursor := crhourglass;
 sl := tstringlist.create;
 fassociatesel := Tfassociatesel.create(self);
 with dm.basetable, fassociatesel do
 begin
   if GetTaboos( fieldbyname('dataname').asstring, idsarr, tabooIDs, sl ) and
      ( length( idsarr ) > 0 ) then
    begin

      listbox1.items.assign( sl );
      showmodal;

      if not SelectListedIdsExclusively( dm.MHStable, fieldbyname('dataname').asstring, idsarr ) then exit;

      if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

      if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
      BPselection2SortedArr( nprim+1, nnodes );
      DisOrEnableSpinEdit( true );
    end;
end;
finally
  finalize( idsarr );
  finalize( tabooIDs );
  freeandnil( sl );
  MHSMarkedToBp;
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectbyEventTypeIntervals1Click(Sender: TObject);
var bm : tbookmark;
begin
try

   bm := dm.basetable.getbookmark;

   fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

   feventintervalselection := tfeventintervalselection.create( self );

   feventintervalselection.ShowModal;

   if feventintervalselection.modalresult <> mrok then exit;

   screen.cursor := crhourglass;

   if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   dm.basetable.gotobookmark( bm );

   if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

   BPselection2SortedArr( nprim+1, nnodes );
   DisOrEnableSpinEdit( true );
   currentonly   := true;
   //redrawdiagram := true;;

   if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditclick(self);

finally
   freeandnil( feventintervalselection );
   screen.cursor := crdefault;
end;
end;

function SelectListedIdsExclusively( table : TFDTable; dname : string; idsarr : tintegerdynarray ): boolean;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;

        while not eof do
        begin

          if fieldbyname('selected').asboolean then
          begin
            edit;
            fieldbyname('selected').asboolean :=
              inlist( idsarr, fieldbyname('id').asinteger );
          end;

           next;

        end;

     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;


function SelectMHSexclusive( table : TFDTable; dname : string; idsarr : tintegerdynarray; indeponly, selectedonly : boolean ): boolean;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;

        while not eof do
        begin

            edit;
            if selectedonly and indeponly then
            begin
              fieldbyname('selected').asboolean :=
              fieldbyname('selected').asboolean and fieldbyname('indep').asboolean and
              inlist( idsarr, fieldbyname('id').asinteger );
            end;

            if selectedonly and ( not indeponly ) then
            begin
              fieldbyname('selected').asboolean :=
               fieldbyname('selected').asboolean and
                 inlist( idsarr, fieldbyname('id').asinteger );
            end;

            if ( not selectedonly ) and ( not indeponly ) then
            begin
              fieldbyname('selected').asboolean :=
                inlist( idsarr, fieldbyname('id').asinteger );
            end;


           next;

        end;

     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;


procedure TMainForm.EventTypes2Click(Sender: TObject);
var i, idsel : integer; idsarr : tintegerdynarray; s : string;
begin
try
fassociatesel := Tfassociatesel.create(self);
with dm.basetable, fassociatesel do
begin


   if not Associates2List( fieldbyname('dataname').asstring, listbox1.items, listbox2.items ) then exit;

   if not CommonList( listbox1.items, listbox2.items, listbox3.items ) then exit;

   with listbox3, items do
    for i := 0 to Count - 1 do
    begin
     deletelistitem( listbox1.items, items[ i ] );
     deletelistitem( listbox2.items, items[ i ] );
    end;

   fassociatesel.showmodal;

   if fassociatesel.s = '' then exit;

   //s := items[ itemindex ];

   idsel := eventtypelist.indexof( s ) +1 ;

   if idsel > 0 then
     if GetPacketIdsOfAssociateID( fieldbyname('dataname').asstring, idsel, idsarr ) and
        ( length( idsarr ) > 0 ) then
        begin
         if not SelectListedIdsExclusively( dm.MHStable, fieldbyname('dataname').asstring, idsarr ) then exit;

         if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

         if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
         if not MHSMarkedToBp then exit;
         BPselection2SortedArr( nprim+1, nnodes );
         DisOrEnableSpinEdit( true );
        end;
end;

finally
  freeandnil( fassociatesel );
end;
end;

function ETsInPats( dname : string; var outlist : tstringlist ): boolean;
begin
result := false;
{try

 x := Tstringlist.Create;

 with dm.etdiffpatstable do
 begin

    if locate('dataname', dname, [ locaseinsensitive ] ) then
    begin

      getfieldnames( x );

      for i := 1 to fieldcount - 1 do
      begin

        if fields[ i ].asinteger > 0  then
        begin
          outlist.add( x[ i ] );
        end;

      end;

    end;

   freeandnil( x );
  end;


except
 exit
end;
}
result := true;
end;


function GetETsinSelectedPats( scope : integer ): boolean;
var i, j, nn :integer; x : tstringlist; w : tbookmark; s : string;  ww : tmpp;
a, b : tstringlist;
begin
result := false;
try
 try

  x := tstringlist.Create;
  a := tstringlist.Create;
  b := tstringlist.Create;


  finalize( ww );
  if not StringColumn2ListMixedTools( dm.eventtypetable, 'eventtype', projecteventtypes, false ) then exit;
  setlength( ww, projecteventtypes.count );

  with fshowprogress do
  begin
   hide; //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
   ProgressBar1.Max := maxint;
   ProgressBar1.Min := 0;
   ProgressBar1.Max := dm.BaseTable.recordcount;
  end;

  nn := 0;
  with dm.basetable do
  begin

     if not active then exit;

     fshowprogress.ProgressBar1.Position := recno;

     w := getbookmark;

     try

        if scope = 1 then
         first;

        while not eof do
        begin

            x.Clear;
            if not ETsInPats( fieldbyname('dataname').asstring, x ) then exit;

            if x.Count > 0 then
            begin

               inc( nn );

               if a.Count = 0
                then a.Assign( x )
                else if not AppendBtoA( a, x, true ) then exit;

               if not CommonList( a, x, b ) then exit;

               for I := 0 to x.Count - 1 do
               begin
                 s := x[ i ];
                 replacechar( s, '_', ',' );
                 j := projecteventtypes.IndexOf( s );
                 if j = -1 then exit;
                 if not AddToIntegerDynLists( ww, j, recno, true ) then exit;
               end;

            end;

           if scope = 0 then break;
           next;
        end;

     finally
       gotobookmark( w );
     end;
  end;

  with dm.worktable do
  begin
    close;
    Connection := dm.FDConnection1;
    tablename    := 'etsinpats';
    if ConnectionTableExists(Connection, tablename) then
      Connection.ExecSQL('DROP TABLE ' + tablename);

    FieldDefs.Clear;
    IndexDefs.Clear;
    FieldDefs.Add( 'EventType', ftString, 128, true );
    FieldDefs.Add( 'PercentFiles', ftInteger, 0, true );

    CreateTable;
    open;

   // fshowprogress.show;
    fshowprogress.ProgressBar1.Min := 0;
    fshowprogress.ProgressBar1.Max := high( ww );

    for i := 0 to high( ww ) do
    begin

     fshowprogress.ProgressBar1.Position := i;

     if length( ww[ i ] ) > 0 then
      appendrecord( [  projecteventtypes[ i ], round( ( length( ww[ i ] ) / nn ) * 100. )]);

    end;

    IndexFieldNames := 'PercentFiles';

    first;

  end;

 finally
  freeandnil( a );
  freeandnil( b );
  fshowprogress.hide;
 end;
except
 exit
end;
result := true;
end;


procedure TMainForm.EventTypesinPatterns1Click(Sender: TObject);
begin

 fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

try

 hideall;
 screen.Cursor := crhourglass;

 with frlistsandcharts do
  if not GetETsinSelectedPats( fsetscope.ScopeGr.ItemIndex ) then exit;

 frlistsandcharts.Align := alclient;
 frlistsandcharts.Show;
 frlistsandcharts.frameresize(self);

finally
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.PatternsbyPositionandClsss1Click(Sender: TObject);
var i : integer; firstpos, inner, lastpos, totfirst, totinner, totlast : tintegerdynarray; olddir : string;
begin
try

  if dm.basetable.recordcount > 1 then
  begin
   fsetscope.ShowModal;
   if fsetscope.ModalResult <> mrok then exit;
  end;

 hideall;

 fsellist := tfsellist.create(self);

 olddir := getcurrentdir;

 if not setsysdir then exit;

 with fsellist, listbox1 do
 begin

     items.Clear;

     listbox1.Items.assign( vvtclassnames );

     showmodal;

     if modalresult <> mrok then exit;

     setlength( totfirst, varvaldir[ itemindex ].count );
     setlength( totinner, varvaldir[ itemindex ].count );
     setlength( totlast,  varvaldir[ itemindex ].count );

 end;

 screen.Cursor := crhourglass;

 with dm.worktable do
 begin
     close;
     Connection := dm.FDConnection1;
     tablename    := 'classandpositiontable';
    if ConnectionTableExists(Connection, tablename) then
       Connection.ExecSQL('DROP TABLE ' + tablename);

     FieldDefs.Clear;
     IndexDefs.Clear;
     FieldDefs.Add( 'dataname',  ftString, maxdatanamelength, true );
     FieldDefs.Add( 'classname', ftString, maxitemlength, true );
     FieldDefs.Add( 'itemname',  ftString, maxitemlength, true );
     FieldDefs.Add( 'first', ftInteger, 0, true );
     FieldDefs.Add( 'inner', ftInteger, 0, true );
     FieldDefs.Add( 'last',  ftInteger, 0, true );

     CreateTable;
     open;

    with dm.basetable do
    begin

     if not active then exit;
     if isempty then exit;

     if fsetscope.scopegr.itemindex > 0 then first;

     while not eof do
     begin

       currentdataname := dm.basetable.fieldbyname('dataname').asstring;

       getdata( 255, true );

       if not PatsOfPosAndClass( 0, fsellist.listbox1.itemindex, firstpos ) then exit;

       if not PatsOfPosAndClass( 1, fsellist.listbox1.itemindex, inner ) then exit;

       if not PatsOfPosAndClass( 1, fsellist.listbox1.itemindex, lastpos ) then exit;

       for i := 0 to high( firstpos ) do
       begin

         inc( totfirst[ i ], firstpos[ i ] );
         inc( totinner[ i ], inner[    i ] );
         inc( totlast[  i ], lastpos[  i ] );

         with dm.worktable, fsellist.listbox1 do
             appendrecord( [ currentdataname, items[ itemindex ], varvaldir[ itemindex ][i], firstpos[ i ], inner[ i ], lastpos[ i ] ] );

       end;

       if fsetscope.scopegr.itemindex > 0
        then next
        else break;

     end;
   end;

   for i := 0 to high( firstpos ) do
         with dm.worktable, fsellist.listbox1 do
             appendrecord( [ 'Total', items[ itemindex ], varvaldir[ itemindex ][i], totfirst[ i ], totinner[ i ], totlast[ i ] ] );

end;

if not setprojectdir then exit;
if not dat2delimfile( dm.worktable, tab, true, 'classandpositiontable.txt' ) then exit;
showmessage('File stored as: ' + addbackslashs( getcurrentdir ) + 'classandpositiontable.txt' );

frshowtable1.align := alclient;
if not DBAdjustColWidths( frshowtable1.DBgrid1, 50, 64 ) then exit ;

frshowtable1.show;

finally
  freeandnil( fsellist );

  finalize( firstpos );
  finalize( inner );
  finalize( lastpos );

  setcurrentdir( olddir );

  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.AssociateTypeComboClick(Sender: TObject);
begin
with sender as tcombobox do
 with dm.BaseTable do
 begin
   edit;
   fieldbyname('associatetype').AsInteger := itemindex;
 end;
end;

procedure TMainForm.SelectPatternEventTypesO1Click(Sender: TObject);
var i : integer; nd : string;
begin
try

 screen.cursor := crhourglass;

 if not SelectETsOfPatternExclusively( currentid ) then exit;

finally
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectPatternswithSatellites1Click(Sender: TObject);
var i : integer; idsarr, satelliteids : tintegerdynarray; sl : tstrings;
begin
//always and only there..
try
 screen.Cursor := crhourglass;
 sl := tstringlist.create;
 fassociatesel := Tfassociatesel.create(self);
 with dm.basetable, fassociatesel, listbox1 do
 begin
   if GetSatellites( fieldbyname('dataname').asstring, idsarr, satelliteids, sl ) and
      ( length( idsarr ) > 0 ) then
    begin

      listbox1.items.assign( sl );
      showmodal;

      if not SelectListedIdsExclusively( dm.MHStable, fieldbyname('dataname').asstring, idsarr ) then exit;

      if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

      if not UpdateBpSelection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
      BPselection2SortedArr( nprim+1, nnodes );
      DisOrEnableSpinEdit( true );

    end;
end;
finally
  finalize( idsarr );
  finalize( satelliteids );
  freeandnil( sl );
  MHSMarkedToBp;
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.SelectPredictors1Click(Sender: TObject);
begin
 if length( predictorslist ) = 0
    then showmessage( 'No patterns found')
    else
    begin
       Uncheckmarkpreretro;
       SelectAndShowNew( predictorslist, false, true );
    end;
end;

procedure TMainForm.SelectRetrodictors1Click(Sender: TObject);
begin
 if length( retrodictorslist ) = 0
    then showmessage( 'No patterns found')
    else
    begin
       Uncheckmarkpreretro;
       SelectAndShowNew( retrodictorslist, false, true );
    end;
end;

procedure TMainForm.Export1Click(Sender: TObject);
begin
with dm do
begin
   CategoryTableExport.Enabled := vvtclassnames.count > 0;
   Eventtypexport.Enabled := dm.eventtypetable.active and (not eventtypetable.isempty);
   EventTypeFileCountTable1.Enabled := dm.ETcountsTable.active and (not ETcountsTable.isempty);
   rawdatatableexport.Enabled := dm.rawdatatable.active and (not rawdatatable.isempty);
   Overviewtableexport.Enabled := basetable.active and (not basetable.isempty);
end;
end;

procedure TMainForm.ExportChart1Click(Sender: TObject);
begin

{with frpointplot1 do
 if Visible then
  with chartbook1, charteditor1 do
  begin
   case tabindex of
    0 : Chart := chart1;
    1 : Chart := chart2;
    2 : Chart := chart3;
    3 : Chart := chart4;
   end;
   execute;
  end; }
end;

procedure TMainForm.ExportDataFilesClick(Sender: TObject);
begin
{ if not NoParamForAllTsps( tsp2txt, false, false ) then
 begin
  showmessage('Export Failed');
 end; }
end;



procedure TMainForm.ExportRawDataasTXTFiles1Click(Sender: TObject);
begin
try
  screen.cursor := crhourglass;

  if not RawDataTable2TXTfiles
   then showmessage('Export Failed')
   else showmessage('Finished');

finally
  fshowprogress.hide;
  screen.cursor := crdefault;
end;
end;

procedure TMainForm.Patterns1Click(Sender: TObject);
begin
showallmenuitem1.Enabled :=  patternsfound and ( length( selectiondynintbuf ) > 0 );

markedpatterns1.Enabled  := GetBpNmarked   > 0;
coloredpatterns1.Enabled := getncolored  > 0;

SelectMarkedPatternsOnly1.Enabled  := markedpatterns1.Enabled;
SelectColoredPatternsOnly1.Enabled := coloredpatterns1.Enabled;

ClearMarking.Enabled := SelectMarkedPatternsOnly1.Enabled;
ClearAllcoloring.Enabled    := SelectColoredPatternsOnly1.Enabled;

MultiSampleFiles1.enabled := getnperiods > 1;

Statistical.enabled := getnperiods > 1;
end;

procedure TMainForm.ClearMarkingClick(Sender: TObject);
var i : integer;
begin
 for i := 1 to high( bp ) do
 begin
   bp[ i ]^.marked    := false;
   bp[ i ]^.marker    := false;
   bp[ i ]^.markerval := -1;
 end;

 if not SaveBp2MHSmarking( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring ) then exit;

 if not MarkedSetHintsEtc then
   showmessage('MarkedSetHintsEtc failed');

 if diapanel.Visible then
   DiagramsClick(self);
end;

procedure TMainForm.SelectColoredPatternsOnly1Click(Sender: TObject);
var i : integer; colored : boolean;
begin
 for i := nprim + 1 to nnodes do
 begin
   with bp[ i ]^.nodefr do
     colored := (nodecolor <> 0) or (nodelinecolor <> 0) or (nodefont.Color <> 0) or (nodestyles <> []) or (upper_case <> 0);

   bp[ i ]^.selected := colored;
 end;

 if not UpdateMHSselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

 BPselection2SortedArr( nprim + 1, nnodes );
 DisOrEnableSpinEdit( true );

 currentonly := true;
 if not MySpinEditEventHandler then exit;
end;

procedure TMainForm.SelectMarkedPatternsOnly1Click(Sender: TObject);
begin
 if not SelectMarkedOnly( nprim + 1, nnodes ) then exit;
 if not SaveBp2MHSmarking( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring ) then exit;
 if not UpdateMHSselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;

 BPselection2SortedArr( nprim + 1, nnodes );
 DisOrEnableSpinEdit( true );

 currentonly   := true;
 //redrawdiagram := true;;
 if not MySpinEditEventHandler then exit;
end;

procedure TMainForm.StartStopHandler(Sender: TObject; currentonly : boolean);
var q : byte;
begin
try

 with sender as Tmenuitem do
 if sender = SelectMaxLengthSet1
  then q := 0
  else q := 1;

try
    if currentonly then
    begin
      if not StartStopSelect( q ) then exit;
    end
    else
    begin
      with dm.BaseTable do
      begin
        first;
        while not eof do
        begin
          if not StartStopSelect( q ) then exit;
          next
        end;
      end;
    end;

finally

end;
except
 exit;
end;
end;

procedure TMainForm.statictreeClickConnection(Sender: TObject);
begin
  // TeeTree connections removed.
end;

procedure TMainForm.statictreeDblClick(Sender: TObject);
begin
  // Static tree rendering removed.
end;

function StringToId( s : string ) : integer;
begin
  if IsPosInteger( trim( s ))
   then result := strtoint( trim( s ))
   else result := eventtypelist.IndexOf( trim( s ) ) +1;
end;

procedure TMainForm.SelectAndShow( showarr : tintegerdynarray; indeponly : boolean );
begin
   if not SelectListedIdsExclusively( dm.MHStable, dm.BaseTable.FieldByName('dataname').asstring,
                                      showarr ) then exit;

   if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   UpdateBpSelection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, indeponly );

   BPselection2SortedArr( nprim+1, nnodes );

   if not MySpinEditEventHandler then exit;

 //  btpatterndiagram1.Click;

   currentonly   := true;
end;

procedure TMainForm.SelectAndShowNew( showarr : tintegerdynarray; indeponly, selectedonly : boolean );
begin
   if not SelectMHSexclusive( dm.MHStable, dm.BaseTable.FieldByName('dataname').asstring,
                                      showarr, indeponly, selectedonly) then exit;

   if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

   UpdateBpSelection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, indeponly );

   BPselection2SortedArr( nprim+1, nnodes );

   if not MySpinEditEventHandler then exit;

 //  btpatterndiagram1.Click;

   currentonly   := true;
end;

function SelectMarkedbyID( idx, markcrit : integer; var buf : tintegerdynarray ) : boolean;
var i, v : integer; x : tintegerdynarray;
begin
result := false;
try
  //Keep the nodes that are marked by IDx and set them as marked

  // clear marked and marker unselect all:
  for I := 1 to high( bp ) do
  begin
    bp[ i ].marked   := false;
    bp[ i ].marker   := false;
    bp[ i ].markerval   := -1;
    bp[ i ].selected := false;
  end;

  bp[ idx ].marker := true;

  finalize( x );

  i := 0;
  while ( length( buf ) > 0 ) and ( i <= high( buf )) do
  begin

    v := round((( bp[ buf[ i ]].n / nofnode( idx )) * 100 ));

    if v >= markcrit then
    begin
     addint( x, buf[ i ] );
     with bp[ buf[ i ] ]^ do
     begin
       selected := true;
       marked   := true;
     end;
    end ;

    inc( i );
  end;

  CopyList2List( x, buf );
except
  exit;
end;
result := true;
end;

function RemoveNotMutuallyExclusive( ida : integer; var buf : tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
  //Remove the nodes that are not marked by ID

  i := 0;
  while ( length( buf ) > 0 ) and ( i <= high( buf )) do
  begin

    if not MutuallyExclusiveNodes( ida, buf[ i ] )
     then DeleteAtIndex( buf, i );

    inc( i );

  end;
end;

(*
function Preretro( idx : integer ): boolean;
var i, j, k :integer; alist, temps : tintegerdynarray;
begin
result := false;
try

   targetid := idx;

   for I := 0 to High( bp ) do
    if bp[ i ] <> nil then
    begin
     bp[ i ]^.marker      := false;

     bp[ i ]^.focalmarker := false;
     bp[ i ]^.target      := false;

     bp[ i ]^.predictor   := false;
     bp[ i ]^.retrodictor := false;
    end;
    focalmarkerid := -1;
    pfocalmarker  := nil;

    if not Markers2PredictorsDir( idx ) then exit;

    if not Markers2RetrodictorsDir( idx ) then exit;

except
 exit
end;
result := true;
end;

*)

function TMainForm.SelectAndShowExclusively( id : integer ): boolean;
var i, j :integer;  selbuf : tintegerdynarray;
begin
result := false;
try

   finalize( selbuf );
   setlength( selbuf, 1 );
   selbuf[0] := id;

   if not isselected( id ) then
   begin

      focalid := -1;
      lbtarget.Caption := 'Target=' + 'none';

      select( id );

      if not SelectMHSexclusive( dm.MHStable, dm.BaseTable.FieldByName('dataname').asstring, selbuf, false, false  ) then exit;

      if not StatsUpdateAfterSelection( fsetscope.ScopeGr.ItemIndex, false ) then exit;

      UpdateBpSelection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, false );

      BPselection2SortedArr( nprim+1, nnodes );

   end;

   selectandshowNew( selbuf, false, false );
   Diagrams.Click;

except
 exit
end;
result := true;
end;

function setnodetext( p : branch ) : string;
var s : string;
begin
with p^ do
begin

  s := ' ID=' + inttostr( id ) + '  N=' + inttostr( n );

  if id > nprim then
   s := s + '  [' + inttostr( bd1 ) + ', ' + inttostr( bd2 ) + ']' +
   '  p=' + floattostrF( node_p, ffFixed, 5, 8 );

  if marker      then s := s + ' Marker ';
  if burst       then s := s + ' Burst ';
  if predictor   then s := s + ' Predictor ';
  if retrodictor then s := s + ' Retrodictor ';
  if target      then s := s + ' Target ';
  if loop        then s := s + ' Loop ';

end;
result := s;
end;

procedure TMainForm.statictreeMouseEnterShape(Sender: TObject);
begin
  // Static tree rendering removed.
end;

procedure TMainForm.statictreeMouseLeaveShape(Sender: TObject);
begin
  // Static tree rendering removed.
end;

procedure TMainForm.statictreeSelectShape(Sender: TObject);
begin
  // Static tree interaction removed.
end;

procedure TMainForm.ClearAllcoloringClick(Sender: TObject);
var i : integer;
begin

 // if not ForAllSelectedIds( ResetColoredIDs ) = 0 then exit;

 for I := 1 to high( bp ) do
 with bp[ i ]^.nodefr do
 begin
   nodecolor      := 0;
   nodelinecolor  := 0;
   nodefont.Color := 0;
   nodestyles     := [];
   upper_case     := 0;
 end;

 if not SaveBp2MHScolors( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring ) then exit;
// BPselection2SortedArr( nprim+1, nnodes );

// ClearAllcoloring.Enabled           := false;
// selectcoloredpatternsonly1.Enabled := false;

// fdiagramparameters.sbConnLineColor.font.color := 0;

//  patterntopcolor := 0;

 if diapanel.Visible then
   DiagramsClick(self);

end;

procedure TMainForm.Instance1Click(Sender: TObject);
begin
{if not assigned( vtsp ) then exit;
if not patternsfound then exit;
if length( dynintbuf ) < 1 then exit;

 hideall;

 ShowPatInstanceChart;   }


end;

procedure TMainForm.PacketGraph2Click(Sender: TObject);
begin
{try

 if not patternsfound then exit;
 if length( dynintbuf ) < 1 then exit;

 try

   if not fpatsinsampleschart1.visible then hideall;

 finally

  ShowPacketgraph;

 end;

except
  exit
end;  }
end;

procedure TMainForm.ParallelAllDataInput1Click(Sender: TObject);
  var
   strFiles: TStringDynArray;
   i: integer;
 begin
   if projectpath = '' then exit;
  
   strFiles := TDirectory.GetFiles(projectpath);
   for I := 0 to High( strFiles ) do
     sslFilenames.Add( strFiles[i] );
    {if extractfileext( strFiles[ i ] ) = '.txt' then
    begin
      dm.BaseTable.AppendRecord( [ ChangeFileExt(ExtractFileName( strFiles[ i ] ), '') ] );

      if not DefaultSearchParam2Table then exit;      end;

   dm.BaseTable.open;
   dm.BaseTable.enablecontrols; }

  {  with dm.BaseTable do
   if active then
   begin
     first;
     while not eof do
     begin
         sslFilenames.add( fields[ 0 ].AsString + '.txt' );
       next;
     end;

   end; }

   setcurrentdir( projectpath );

   if not OpenVVT then exit;
 //  if fvarselection.ModalResult <> mrok then exit;
   fselectclasses.showmodal;

 
 {  fparallelspeedtests.show;

   fparallelspeedtests.Detection( 1 ); }

end;


procedure TMainForm.ParallelPrimesSpeedTest1Click(Sender: TObject);
var i : integer; sw : tstopwatch; npara, nnorm, normdur, ptdur : integer;
begin

 showmessage('cpucount=' + inttostr( cpucount ));

 // normal for:

 sw := tstopwatch.Create;
 sw.Start;

 nnorm := 0;
{ for I := 1 to maxspeedtest do
        if isprime( i ) then inc( nnorm ); }

 sw.Stop;
 normdur := sw.ElapsedMilliseconds;


 //parallel.for:
{while 7 > 1 do
begin

 sw := tstopwatch.Create;
 sw.Start;
 npara := 0;
 tparallel.For( 1, maxspeedtest, procedure( i : integer )
 var x : boolean;
 begin

  if isprime( i ) then
   tinterlocked.Increment( npara );

  //x := isprime( i );

 end);
 application.ProcessMessages;

 sw.stop;
 ptdur := sw.ElapsedMilliseconds;

 if npara > 0 then
 if nnorm <> npara then
  showmessage('(nnorm <> npara)');

// showmessage('Accelleration=' + floattostr( normdur / ptdur ));
end;
*)

end;

procedure TMainForm.plEventTypeTableEnter(Sender: TObject);
begin
  showmessage('pleventtypetable enter');
end;

procedure TMainForm.plEventTypeTableResize(Sender: TObject);
var i, k : integer;
begin
{with ETdbadvGrid do
begin
 k := 0;
 for I := 0 to 1 do
   inc( k , columns[ i ].width );
 sbetselectall.left   := k;
 sbetunselectall.left := sbetselectall.left + sbetselectall.width + 3;

 k := 0;
 for I := 0 to 2 do
   inc( k , columns[ i ].width );
 sballcanbelumped.left   := k;
 sbnoncanbelumped.left := sballcanbelumped.left + sballcanbelumped.width + 3;

 k := 0;
 for I := 0 to 3 do
   inc( k , columns[ i ].width );
 sbshuffleall.left   := k;
 sbshufflenone.left := sbshuffleall.left + sbshuffleall.width + 3;

 end; }
end;

procedure TMainForm.ParallelSearch1Click(Sender: TObject);
begin
try

Detection( 1, 1  );

if not Openinterface then
  showmessage('Openinterface failed');

  if patternsfound then
    with mainform do
    begin
      if not Openinterface then exit;

       if not DisOrEnableTopMenuItems then exit;

   // if not OpenProject2014( filename ) then exit;

       if not openbase then exit;

       datanamegrid.DataSource    := dm.BaseTableSource;
       dataparamgrid.DataSource   := dm.BaseTableSource;
       searchparamgrid.DataSource := dm.BaseTableSource;

      with dm.BaseTable do
       if ControlsDisabled  then
        EnableControls;

      Project1.Enabled    := true;
      Concatenate.Enabled := true;

      hideall;

      ShowTopPageControl( FileParameterSheet );

      fileparameterpagecontrol.activepage := DataParametersSheet;

      DisOrEnableTopMenuItems;

      if length( mpsample[ 0 ] ) < 1 then exit;  ///??????

     end;

finally
     screen.Cursor := crdefault;
end;

end;

procedure TMainForm.EventtypexportClick(Sender: TObject);
var xindex, olddir : string;
begin
try

 screen.Cursor := crhourglass;

 olddir := getcurrentdir;
 setcurrentdir( projectpath );

 with dm.EventTypeTable do
 begin
  if (not active ) or isempty then
  begin
   showmessage('Table is Closed or Empty');
   exit;
  end;  
 end;

  if not Dat2DelimFile( dm.EventTypeTable, tab, true, 'EventTypeTable' + '.txt' )
  then showmessage('Export failed')
  else showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( dm.EventTypeTable.tablename, '.txt' ) + ' has been created');


finally

  setcurrentdir( olddir ) ;
  screen.Cursor := crdefault;
end;
end;

procedure TMainForm.EventTypeFileCountTable1Click(Sender: TObject);
var olddir : string;
begin
try

 screen.Cursor := crhourglass;

 olddir := getcurrentdir;
 setcurrentdir( projectpath );

 if not Dat2DelimFile( dm.ETcountsTable, tab, true, 'FileEventCountsTable' + '.txt' )
  then showmessage('Export failed')
  else showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) + changefileext( dm.ETcountsTable.tablename, '.txt' ) + ' has been created');


finally

  setcurrentdir( olddir );
  screen.Cursor := crdefault;

end;
end;

procedure TMainForm.rawdatatableexportClick(Sender: TObject);
var xindex, olddir : string;
begin
try

 screen.Cursor := crhourglass;

 olddir := getcurrentdir;
 setcurrentdir( projectpath );

 with dm.RawDataTable do
 begin
   xindex := indexname;
   indexname := 'rawshowindex';
 end;

 olddir := getcurrentdir;

  if not Dat2DelimFile( dm.RawDataTable, tab, true, 'RawDataTable' + '.txt' )
  then showmessage('Export failed')
  else showmessage( 'The TAB delimited file ' + addbackslashS( projectpath ) +
                    changefileext( dm.RawDataTable.tablename, '.txt' ) + ' has been created');

finally

  setcurrentdir( olddir );
  dm.RawDataTable.IndexName := xindex;

  screen.Cursor := crdefault;

end;
end;

procedure Tmainform.InitializeFR( fr : Tfr );
begin

  with fr do
  begin

    nodecolor      := clwhite;
    nodelinewidth  := 1;
    nodelinecolor  := clblack;
    nodepointsize  := 2;
    nodepointcolor := clblack;
    nodefont       := font;

  // Static Tree:==

    treeformat       := 1;

  //  treeconnectionstyle :=

    treebordercolor  := clblack;
    treeborderwidth  := 1;

    treeshapesize    := 3;

    treenodefont      := font;
    treeterminalfont  := font;
    treeterminalcolor := clblack;

    //-----

    loopscolor       := clgray;
    loopsborderstyle := pssolid;
    loopsfont        := font;

    loopsbordercolor := clblack;
    loopsborderstyle := psdot;
    loopsborderwidth := 1;

    //-----

    burstnodecolor   := clblack;
    burstborderwidth := 2;
    burstborderstyle := psdot;
    burstfont        := font;
    //-----

    markercolor       := clgreen;
    markerborderstyle := pssolid;
    //markerfont        := Font;
    markerbordercolor := clgreen;
    markerborderwidth := 1;

    markerfontcolor   := clwhite;
    markerfontsize    := 7;
    markerfontstyle   := [];


    upper_case        := 0;

    //-----


    predictcolor       := claqua;
    predictborderstyle := pssolid;
    predictbordercolor := claqua;
    predictborderwidth := 3;
    predictfont        := font;

    retrodictcolor       := clblue;
    retrodictborderstyle := pssolid;
    retrodictbordercolor := clblue;
    retrodictborderwidth := 3;
    retrodictfont        := font;

    targetcolor          := clred;
    targetborderstyle    := psdash;
    targetbordercolor    := clred;
    targetborderwidth    := 3;
    targetfont           := font;


  //-----
  // Connection Diagram:=

    connectionLinesWidth  := 1;
    connectionLinesColor  := clblack;
    connectionlinestyles  := pssolid;

    connectionspointsize  := 2;
    connectionspointcolor := clblack;
    connectionpointstyle  := psrectangle;

    showconnleftaxis          := true;
    showconnbottomaxis        := true;

   //

    sampleseplineswidth  := 1;
    sampleseplinescolor  := clblue;
    sampleseplinesstyle  := psdot;

  //-----

    occurrencelinecolor   := clblack;
    occurrencelinewith    := 1;
    showoccsbottomaxis    := true;
    showoccsleftaxis      := true;

  end;

end;

procedure Tmainform.xxx;
begin
 with zzchart do
 begin
  tpointseries(Series[0]).pointer.style := pscircle;
 end;
end;

procedure TMainForm.xxxxx1Click(Sender: TObject);
begin
end;

(*with mainform do
     Case 0 of
       // PtStyleComboBox is the combo that lists the available styles. Code does not compile.
        0: mainform.zzchart.Series1.pointer^.Style := psCircle;
        1: Pointer.Style := psCross;
        2: Pointer.Style := psDiagontalCross;
        3: Pointer.Style := psDiamond;
        4: Pointer.Style := psDownTriangle;
        5: Pointer.Style := psSmallDot;
        6: Pointer.Style := psSquare;
        7: Pointer.Style := psStar;
        8: Pointer.Style := psTriangle;
       else
        Pointer.Style :=psDiamond; // use as default
      end;   // case
   end;    // with
*)
//start zztree-------------------------------------------

initialization
  RegisterClass(TImage);
  RegisterClass(TToolBar);

finalization
  UnRegisterClass(TImage);

end.


