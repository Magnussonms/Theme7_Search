unit ufrsetsearchparam;

interface

uses
  utypes, types, udatamodule, Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls,
  ///LMDCustomExtSpinEdit,
  /// LMDSpinEdit,
  /// LMDDBSpinEdit,
  Mask,
  DBCtrls, dbgrids;

type
  Tfrsetsearchparam = class(TFrame)
    SearchPanel2: TPanel;
    Label1: TLabel;
    PacketGroupBox: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label13: TLabel;
    DBEdit16: TDBEdit;
    DBEdit14: TDBEdit;
    PacketBaseTypeCombo: TComboBox;
    SpeedCheck: TCheckBox;
    GroupBox1: TGroupBox;
    Label12: TLabel;
    Label6: TLabel;
    randomtypecombo: TComboBox;
    DBEdit11: TDBEdit;
    SearchPanel1: TPanel;
    GroupBox3: TGroupBox;
    Panel1: TPanel;
    sbStartSearch: TSpeedButton;
    sbPause: TBitBtn;
    sbStop: TBitBtn;
    GroupBox2: TGroupBox;
    BurstDetectionCheck: TCheckBox;
    e_burstsignlevel: TDBEdit;
    e_burstminoccs: TDBEdit;
    Label7: TLabel;
    GroupBox4: TGroupBox;
    Label5: TLabel;
    CritIntTypeCombo: TComboBox;
    BaseLineProbcombo: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    MaxSearchLevelsCheck: TCheckBox;
    DBEdit3: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit4: TDBEdit;
    FARRcheck: TCheckBox;
    LumpingFactorCheck: TCheckBox;
    MinDistanceCheck: TCheckBox;
    DBEdit9: TDBEdit;
    e_maximumd1: TDBEdit;
    MaxDistanceCheck: TCheckBox;
    GroupBox5: TGroupBox;
    ch_MinimumSamples: TCheckBox;
    e_minsamples: TDBEdit;
    DBEdit10: TDBEdit;
    ExcludeFreqETs: TCheckBox;
    ch_hasburstcomponent: TCheckBox;
    e_hasburstcomponent: TDBEdit;
    Label11: TLabel;
    AssociateTypeCombo: TComboBox;
    Label14: TLabel;
    e_univariate: TDBEdit;
    univariatecombo: TComboBox;
    DBEdit5: TDBEdit;
    Percentkeptlabel: TLabel;
    odparam: TOpenDialog;
    SDparams: TSaveDialog;
    DataSelectionGroup: TRadioGroup;
    Panel2: TPanel;
    btSetForallFiles: TBitBtn;
    sbAdaptMinNum: TBitBtn;
    btsavetofile: TBitBtn;
    btloadparamsfromfile: TBitBtn;
    ProcessingGroup: TRadioGroup;
    btParallelstart: TButton;
    btnorm: TButton;
    procedure checkboxeventhandler( sender : tobject; nameoffield : string; defaultval, offval : variant );
    procedure ExcludeFreqETsClick(Sender: TObject);
    procedure FrameResize(Sender: TObject);
    procedure exiteventhandler;
    procedure LumpingFactorCheckClick(Sender: TObject);
    procedure MaxSearchLevelsCheckClick(Sender: TObject);
    procedure MinDistanceCheckClick(Sender: TObject);

    procedure ch_MinimumSamplesClick(Sender: TObject);
   function SearchParam2Interface( x : Tvariantdynarray ) : boolean;
    procedure randomtypecomboClick(Sender: TObject);
    procedure BurstDetectionCheckClick(Sender: TObject);
   procedure PacketBaseTypeComboChange(Sender: TObject);
    procedure DBEdit4Change(Sender: TObject);
   procedure DBEdit3Change(Sender: TObject);
   procedure DBEdit10Change(Sender: TObject);
    procedure e_minsamplesChange(Sender: TObject);
    procedure DBEdit9Change(Sender: TObject);
    procedure e_burstsignlevelChange(Sender: TObject);
    procedure PercentOfEtcheckClick(Sender: TObject);
//    procedure StatMinSelCheckClick(Sender: TObject);
    procedure MinOccsCheckClick(Sender: TObject);
    function  SetPacer : boolean;
    procedure DBpacerComboChange(Sender: TObject);
    procedure DBEdit13Change(Sender: TObject);
    procedure statcomboboxChange(Sender: TObject);
    procedure sbStartSearchClick(Sender: TObject);
    procedure CritIntTypeComboChange(Sender: TObject);
    procedure SpeedCheckClick(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SearchParamSpinEditChange(Sender: TObject);
    procedure DBEdit16Change(Sender: TObject);
    procedure sbStopClick(Sender: TObject);
    procedure sbPauseClick(Sender: TObject);
    procedure sbAdaptMinNumClick(Sender: TObject);
    procedure btSetForallFilesClick(Sender: TObject);
    procedure MaxDistanceCheckClick(Sender: TObject);
    procedure e_maximumd1Change(Sender: TObject);
    procedure ch_hasburstcomponentClick(Sender: TObject);
    procedure univariatecomboChange(Sender: TObject);
    procedure DBEdit5Exit(Sender: TObject);
    procedure btloadparamsfromfileClick(Sender: TObject);
    procedure btsavetofileClick(Sender: TObject);
    procedure randomtypecomboChange(Sender: TObject);
    procedure btParallelstartClick(Sender: TObject);
    procedure btnormClick(Sender: TObject);
    procedure hidefrsetsearchparam;

  private
    { Private declarations }
  public
  end;

implementation
uses uioalldata22, upara22, ioutils, usttools, u7fastarrays, utabletools, math, utspstats, utablestats, utspstatstools, ubasestats,main,
usearchparameters, uvariables, ubpfunctions,u7mpptools, uio24,
 ubase, DB, uselbuftools, uDiaStringSelection, urawdata, ustattools, upattools,
  uselecteventtype, ufmemorycheck, ushowprogress, ufsetprojectminoccs,
  uparalleltests, ufastroutines2020;

{$R *.dfm}

procedure Tfrsetsearchparam.hidefrsetsearchparam;
begin
  hide;
end;

function Tfrsetsearchparam.SearchParam2Interface( x : Tvariantdynarray ) : boolean;
var i : integer ;
begin
result := false;
try

 if ( length( x ) > 0 ) and ( x[ 0 ] <> null ) then
 begin

    BaseLineProbcombo.ItemIndex := x[ idensestimtype ];

    CritInttypecombo.ItemIndex := x[ icritinttype ];

    BurstDetectioncheck.Checked := x[ iburstsigncrit ] > 0;

    MaxSearchLevelsCheck.Checked := x[ imaxniveau ] <> cOFFmaxlevels;

//    LumpingFactorCheck.Checked   := x[ ilumpfactor ] <> cofflumpfactor;

    //SimFiltercombo.ItemIndex := x[ isimfilter ];

    ExcludeFreqETs.Checked   := x[ iExclFreqET ] <> coffexclfreqet;

    ch_MinimumSamples.Checked := x[ iminsamples ] <> cOFFminSamples;

    MinDistanceCheck.Checked    := x[ imindistance ] <> coffmindistance;

    MaxDistanceCheck.Checked    := x[ imaxdistance ] <> coffmaxdistance;

    {with Fsetprojectminoccs do
    begin
     statcombobox.ItemIndex := x[ istatminoccs ];
     if statcombobox.ItemIndex > -1 then MinOccsCheck.checked := true;
    end;}

    randomtypecombo.ItemIndex := x[ irandomtype ];
    dbedit11.Enabled := randomtypecombo.ItemIndex > 0;

    PacketBaseTypeCombo.ItemIndex  := x[ ipacketbasetype ];

    AssociateTypeCombo.ItemIndex  := x[ iassociatetype ];

    ch_hasburstcomponent.Checked     := x[ ihasburstcomponent ] <> coffhasburstcomponent;

 end;

except
 showmessage('SearchParam2Interface exception');
 exit
end;
result := true;
end;

(*procedure Tfrsetsearchparam.StatMinSelCheckClick(Sender: TObject);
begin
with Fsetprojectminoccs do
if statminselcheck.Checked then
begin

 minoccscheck.Checked     := false;
 dbedit1.Enabled          := false;

 PercentOfEtcheck.checked := false;
 dbedit13.Enabled         := false;
 dbpacer.Enabled          := false;

 statcombobox.Enabled     := true;

 if statcombobox.ItemIndex = 0
  then statcombobox.ItemIndex   := 1;

 with dm.basetable do
 if active then
 begin

   edit;

   fieldbyname('statminoccs').AsInteger := statcombobox.ItemIndex;

   fieldbyname('pacer').asstring := '';
   fieldbyname('percentofet').asinteger := coffpercentofet;

   statcomboboxChange(self);

   if state in [ dsedit, dsinsert ] then
   begin
     post;
     edit;
   end;

  end;
 end;
end;
*)

procedure Tfrsetsearchparam.univariatecomboChange(Sender: TObject);
begin
 with dm.BaseTable do
 begin

  if burstdetectioncheck.Checked then
   if univariatecombo.itemindex = 2 then
   begin
    if MessageDlg('Warning: Burst Detection will be switched off. Continue?',
     mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

    burstdetectioncheck.Checked := false;
   end;

   edit;
   fieldbyname('univariate').AsInteger := univariatecombo.itemindex;
 end;
end;

procedure Tfrsetsearchparam.randomtypecomboChange(Sender: TObject);
var s : string;
begin

s := dm.BaseTable.FieldByName('dataname').AsString;
if not DeleteWithFilterStr( dm.randomdoubleseriestable, 'dataname = ' + quotedstr( s ) ) then exit;
if not DeleteWithFilterStr( dm.MHSRandomTable, 'dataname = ' + quotedstr( s ) ) then exit;
mainform.ComparewithRandomizedData1.enabled := false;

end;

procedure Tfrsetsearchparam.randomtypecomboClick(Sender: TObject);
begin
with sender as tcombobox do
 with dm.BaseTable do
 begin
   edit;
   fieldbyname('randomtype').AsInteger := itemindex;
   if ( itemindex > 0 ) then
    if ( fieldbyname('randomruns').AsInteger = -1 )
     then fieldbyname('randomruns').AsInteger := 5;

   if ( itemindex = 0 )
    then fieldbyname('randomruns').AsInteger := -1;

   dbedit11.Enabled := itemindex > 0;
 end;
end;

procedure Tfrsetsearchparam.sbStopClick(Sender: TObject);
begin
 if MessageDlg('Program Paused. Do You Want To Halt the Program?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then halt;
end;

procedure Tfrsetsearchparam.sbPauseClick(Sender: TObject);
begin
 application.ProcessMessages;
 if MessageDlg('Program Paused. Click OK To Continue?',
    mtConfirmation, [mbOk], 0) = mrOk then exit;
end;

procedure Tfrsetsearchparam.sbAdaptMinNumClick(Sender: TObject);
begin
 Fsetprojectminoccs := TFsetprojectminoccs.create(self);
 Fsetprojectminoccs.adaptiongroup.itemindex := -1;
 Fsetprojectminoccs.showmodal;
end;

procedure Tfrsetsearchparam.btloadparamsfromfileClick(Sender: TObject);
begin
with odparam do
begin
  initialdir := projectpath;
  if execute then
   if not SearchParamsFromFile( filename ) then exit;
end;
end;

procedure Tfrsetsearchparam.btsavetofileClick(Sender: TObject);
begin
with SDparams do
begin
 initialdir := projectpath;
 if execute then
  if not SearchParamsToFile( filename ) then exit;
end;
end;

procedure Tfrsetsearchparam.btSetForallFilesClick(Sender: TObject);
var s : string;  i, nx, j : integer; x : tbookmark; tempparam : Tvariantdynarray;
 var xsum, xmean, xstd, xminimum, xmaximum : extended;
begin

if not dm.basetable.active then
begin
 OpenBase;
end;
if dm.basetable.isempty    then exit;

//exiteventhandler;

if not SearchParamTable2Arr( tempparam ) then exit;

GetColStats( dm.BaseTable, 'PatDiff', xsum, xmean, xstd, xminimum, xmaximum );

if xsum > 0 then
 if MessageDlg('Do you want to delete all t-patterns detected in this project?',
  mtConfirmation, [mbYes, mbNo], 0 ) = mrNo then
  begin
    exit;
  end;

 try

   screen.cursor := crhourglass;

  // dm.basetable.disablecontrols;
   x := dm.basetable.getbookmark;

   if not SearchParamTable2Arr( tempparam ) then exit;

   {dm.MHStable.emptytable;
   dm.DoubleSeriesTable.emptytable;
   dm.MHSRandomTable.EmptyTable; }

   if not SearchParamArr2AllRows( tempparam )    then exit;

   if not ClearAllBaseRowsFrom( 'StatsUpDated' ) then exit;

//   if not StatsUpdateAfterSelection( 1, false ) then exit;

 finally

   with dm.basetable do
   begin
    gotobookmark( x );
   // enablecontrols;
   end;

  // mainform.getdata( 255, true );

   show;

   freeandnil( Fsetprojectminoccs );

   screen.cursor := crdefault;

 end;
end;

procedure Tfrsetsearchparam.BurstDetectionCheckClick(Sender: TObject);
begin
  checkboxeventhandler( sender, e_burstsignlevel.DataField, cminburstdetection, cOFFburstdetection );
  e_burstsignlevel.enabled := basetablefieldnames.IndexOf( 'BurstDetection' ) > -1;

  if basetablefieldnames.IndexOf( 'BurstMinOccs' ) > -1 then
   checkboxeventhandler( sender, e_burstminoccs.DataField,   cburstminoccs, cOFFburstminoccs );

  e_burstminoccs.enabled   := basetablefieldnames.IndexOf( 'BurstMinOccs' ) > -1;

end;

procedure Tfrsetsearchparam.btnormClick(Sender: TObject);
var //strFiles: TStringDynArray;
   i, k : integer;
begin

   if projectpath = '' then exit;

 //with fparallelspeedtests do
 //begin

      //tdivider := strtoint( divider.text );
     // tdbtable1.Close;

     { if tdivider > 1 then
        if not IntegerDivideMpp( mpsample, tdivider ) then exit; }

    //   label27.Caption := projectpath;

   //    label18.Caption  := '# periods = ' + inttostr( length( MPsegs[0] )-1 );

   //    label9.Caption   := '# points = ' + inttostr( countmpppoints( mpsample ) );

       label14.Caption  := '# series = ' + inttostr( length( mpsample ));

  //     lbmaxserlength.Caption := 'Max ser length = ' + inttostr( GetMaxSerLengthMpp( mpsample, length( mpsample ) ));

     // open2.Enabled := true;
     // btreanalyse.Enabled := open2.Enabled;

  //    Exec1.Enabled := true;

    //  show;

 //end;

(*
  k := dataselectiongroup.ItemIndex;
  tmainform.Detection( 0, k  );

  if not Openinterface then
    showmessage('Openinterface failed');*)

end;


procedure Tfrsetsearchparam.btParallelstartClick(Sender: TObject);
var //strFiles: TStringDynArray;
   i, k : integer;
begin
(*
   if projectpath = '' then exit;

//   strFiles := TDirectory.GetFiles(projectpath);
 {  with dm.BaseTable do
   if active then
   begin
    first;
    while not eof do
     begin
       sslFilenames.Add( fieldbyname('dataname' ).AsString );
       next;
     end;
   end; }

setcurrentdir( projectpath );

if not InAllData then
     showmessage( 'InAllData failed');

{with fparallelspeedtests do
 begin }

      //tdivider := strtoint( divider.text );
     // tdbtable1.Close;

     { if tdivider > 1 then
        if not IntegerDivideMpp( m*psample, tdivider ) then exit; }

     //  label27.Caption := projectpath;

   //    label18.Caption  := '# periods = ' + inttostr( length( MPsegs[0] )-1 );

    //   label9.Caption   := '# points = ' + inttostr( countmpppoints( mpsample ) );

    //   label14.Caption  := '# series = ' + inttostr( length( mpsample ));

     //  lbmaxserlength.Caption := 'Max ser length = ' + inttostr( GetMaxSerLengthMpp( mpsample, length( mpsample ) ));

     // open2.Enabled := true;
     // btreanalyse.Enabled := open2.Enabled;

    //  Exec1.Enabled := true;

    //  show;


{k := dataselectiongroup.ItemIndex;
fparallelspeedtests.Detection( 1, k  );  }

{if not mainform.Openinterface then
  showmessage('Openinterface failed');  }


(*
  try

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
  //fparallelspeedtests.Close;
  end;
  *)
end;

procedure Tfrsetsearchparam.checkboxeventhandler( sender : tobject; nameoffield : string; defaultval, offval : variant );
begin
dm.BaseTable.Edit;
with sender as tcheckbox do
  with dm.BaseTable, FieldByName( nameoffield ) do
  begin

    edit;

    if checked and ( value = offval )
     then value := defaultval;

    if not checked
     then value := offval;

  end;
end;

procedure Tfrsetsearchparam.CritIntTypeComboChange(Sender: TObject);
begin
 if not SearchParamTable2Arr( currsearchparam ) then exit;
 currsearchparam[ icritinttype ] := critinttypecombo.itemindex;
 if not SearchParamArr2Table( currsearchparam ) then exit;
 if not SearchParam2interface( currsearchparam ) then exit;
end;

procedure Tfrsetsearchparam.DBEdit10Change(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
 ExcludeFreqETs.Checked := FieldByName('ExclFreqET').AsFloat <> cOFFExclFreqET;
end;

procedure Tfrsetsearchparam.exiteventhandler;
begin
  with dm.basetable do
   if active then
    if state in [ dsedit, dsinsert] then
    begin
     post;
     edit;
    end;
end;

procedure Tfrsetsearchparam.DBEdit13Change(Sender: TObject);
var i, nn, pro : integer;
begin
with dm.BaseTable do
if active and (not isempty) then
begin

 if FieldByName('PerCentOfET').asinteger < 0 then exit;
 if ( FieldByName('pacer').asstring = '' )   then exit;

 i := EventTypeList.IndexOf( FieldByName('pacer').asstring );
 if i > -1 then
 begin

    edit;

    fieldbyname('minoccs').asinteger :=
            PercentOf( NofNode( i +1 ), fieldbyname('PercentOfET').AsInteger );

    if state in [ dsedit, dsinsert] then
    begin
     post;
     edit;
    end;

  end;
 end;
end;

procedure Tfrsetsearchparam.DBEdit16Change(Sender: TObject);
begin
if not SearchParamTable2Arr( currsearchparam ) then exit;
end;

procedure Tfrsetsearchparam.DBEdit3Change(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
begin
 univariatecombo.Itemindex := FieldByName('univariate').Asinteger;
end;
end;

procedure Tfrsetsearchparam.DBEdit4Change(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
 lumpingfactorcheck.Checked := FieldByName('lumpfactor').AsFloat <> cofflumpfactor;
end;

procedure Tfrsetsearchparam.DBEdit5Exit(Sender: TObject);
var q : integer;
begin
 percentkept := 100;
 if dbedit5.EditText <> '' then
 begin
  q := strtoint( dbedit5.EditText );
  if inrange( q, 1, 100 ) then
  begin
    percentkept := q;
  end
  else
  begin
    showmessage( 'Value must be between 1 and 100; set to default = 100.');
    dbedit5.DataSource.DataSet.Edit;
    dbedit5.EditText := '100';
  end;
 end;

end;

procedure Tfrsetsearchparam.e_minsamplesChange(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
 ch_MinimumSamples.Checked := FieldByName('Minsamples').AsFloat <> cOFFMinsamples;
end;

procedure Tfrsetsearchparam.e_burstsignlevelChange(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
 burstdetectioncheck.Checked := FieldByName('burstdetection').AsFloat <> cOFFburstdetection;
end;

procedure Tfrsetsearchparam.e_maximumd1Change(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
 maxdistancecheck.Checked := FieldByName('Maxdistance').Asinteger <> cOFFMaxdistance;
end;

procedure Tfrsetsearchparam.DBEdit9Change(Sender: TObject);
begin
with dm.BaseTable do
if active and (not isempty ) then
 mindistancecheck.Checked := FieldByName('Mindistance').AsInteger <> cOFFMindistance;
end;

procedure Tfrsetsearchparam.DBpacerComboChange(Sender: TObject);
begin
with dm.BaseTable do
if state in [ dsedit, dsinsert ] then
begin
  post;
  edit;
end;
dbedit13change(self);
end;

procedure Tfrsetsearchparam.ExcludeFreqETsClick(Sender: TObject);
begin
  checkboxeventhandler( sender, dbedit10.DataField, cExclFreqET, cOFFExclFreqET );
end;

procedure Tfrsetsearchparam.FrameResize(Sender: TObject);
begin

{  with AssociateTypeCombo, Items do
  begin
    clear;
    add( 'Event-Types' );
    add( 'T-Patterns' );
    add( 'States' );
    itemindex := 0;
  end;}

if dm = nil then exit;

 with dm.BaseTable do
 if Active then
 begin

  if controlsdisabled then
   enablecontrols;
  

  maxdistancecheck.Enabled := basetablefieldnames.IndexOf( 'MaxDistance' ) > -1;

  e_maximumd1.Enabled      := basetablefieldnames.IndexOf( 'MaxDistance' ) > -1;

  sbAdaptMinNum.Enabled    := recordcount > 1;

  e_maximumd1.Enabled      := basetablefieldnames.IndexOf( 'MaxDistance' ) > -1;

  e_burstminoccs.enabled := basetablefieldnames.IndexOf( 'BurstMinOccs' ) > -1;
 end;

 searchpanel2.Width := searchpanel1.Width;

 dataselectiongroup.enabled := dm.BaseTable.RecordCount >1;

 //sbAdaptMinNum.enabled      := dm.BaseTable.RecordCount >1;

 btSetForallFiles.Enabled   := dm.BaseTable.RecordCount >1;

 sbPause.Enabled := false;
 sbStop.Enabled  := false;

 {with dm.BaseTable do
 if active and ( not isempty ) then
 with fieldbyname('source') do
  if asstring = '' then
  begin
    edit;
    asstring := '0';
  end; }

  if not openbase then exit;

 { with dm.BaseTable do
   while controlsdisabled do
    enablecontrols; }

 //dm.BaseTable.Edit;

 dbedit1.DataSource          := dm.BaseTableSource;
 dbedit2.DataSource          := dm.BaseTableSource;
 dbedit3.DataSource          := dm.BaseTableSource;
 dbedit4.DataSource          := dm.BaseTableSource;
 dbedit5.DataSource          := dm.BaseTableSource;
 dbedit7.DataSource          := dm.BaseTableSource;
 dbedit9.DataSource          := dm.BaseTableSource;
 dbedit10.DataSource         := dm.BaseTableSource;
 dbedit11.DataSource         := dm.BaseTableSource;
 dbedit14.DataSource         := dm.BaseTableSource;
 dbedit16.DataSource         := dm.BaseTableSource;
 e_maximumd1.DataSource      := dm.BaseTableSource;
 e_burstsignlevel.DataSource := dm.BaseTableSource;
 e_burstminoccs.DataSource   := dm.BaseTableSource;
 e_minsamples.DataSource        := dm.BaseTableSource;
 e_hasburstcomponent.DataSource := dm.BaseTableSource;

end;

procedure Tfrsetsearchparam.SearchParamSpinEditChange(Sender: TObject);
begin
with dm.basetable do
begin
  if state in [ dsedit ] then
  begin
   post;
   edit;
  end;
end;
end;

procedure Tfrsetsearchparam.LumpingFactorCheckClick(Sender: TObject);
begin
 checkboxeventhandler( sender, dbedit4.DataField, cLumpfactor, cOFFLumpfactor );
end;

procedure Tfrsetsearchparam.MaxDistanceCheckClick(Sender: TObject);
begin
 checkboxeventhandler( sender, e_maximumd1.DataField, cmaxdistance, coffmaxdistance );
end;

procedure Tfrsetsearchparam.MaxSearchLevelsCheckClick(Sender: TObject);
begin
{with dm.BaseTable do
begin
    edit;

    if MaxSearchLevelsCheck.checked
     then fieldbyname('Maxlevels' ).AsInteger := cmaxlevels
     else fieldbyname('Maxlevels' ).AsInteger := cOFFmaxlevels;
end; }

 checkboxeventhandler( sender, dbedit3.DataField, cmaxlevels, coffmaxlevels );
end;

procedure Tfrsetsearchparam.MinDistanceCheckClick(Sender: TObject);
begin
 checkboxeventhandler( sender, dbedit9.DataField, cmindistance, coffmindistance );
end;

procedure Tfrsetsearchparam.ch_hasburstcomponentClick(Sender: TObject);
begin
  checkboxeventhandler( sender, e_hasburstcomponent.DataField, chasburstcomponent, cOFFhasburstcomponent );
end;

procedure Tfrsetsearchparam.ch_MinimumSamplesClick(Sender: TObject);
begin
  checkboxeventhandler( sender, e_minsamples.DataField, cminsamples, cOFFminSamples );
end;

procedure Tfrsetsearchparam.MinOccsCheckClick(Sender: TObject);
begin
(*  if minoccscheck.Checked then
  with Fsetprojectminoccs do
  begin
   dbedit1.Enabled          := true;

   statminselcheck.Checked  := false;
   statcombobox.itemindex   := 0;
   statcombobox.enabled     := false;
   with dm.basetable do
   begin
     edit;
     fieldbyname('statminoccs').asinteger := coffstatminoccs;
     fieldbyname('PercentOfET').asinteger := coffpercentofet;
     post;
     edit;
   end;

   //PercentOfEtcheck.checked := false;
   dbedit13.Enabled         := false;
  end; *)
end;



procedure Tfrsetsearchparam.PacketBaseTypeComboChange(Sender: TObject);
begin
  with dm.BaseTable, packetbasetypecombo do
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

end;

function Tfrsetsearchparam.SetPacer : boolean;
var nn, pro : integer;
begin
result := false;

fdiastringselection := tfdiastringselection.create(self);
fdiastringselection.ListBox1.items.Assign( EventTypeList );
fdiastringselection.ShowModal;

try

 with fdiastringselection.ListBox1 do
 if ItemIndex > -1 then
 with dm.basetable do
 begin
  if not active then exit;
  if isempty then exit;
  fieldbyname('minoccs').asinteger := -1;
  fieldbyname('pacer').AsString := items[ itemindex ];
  result := true;
  nn :=  NofNode( ItemIndex +1 );
  if nn > 0 then
  begin
   pro := fieldbyname('PercentOfET').AsInteger;
   fieldbyname('minoccs').asinteger :=  round( nn * ( pro / 100 ));
  end;
 end;

finally
 fdiastringselection.free;
end;
end;

procedure Tfrsetsearchparam.sbStartSearchClick(Sender: TObject);
var bm : tbookmark;
begin
(*try

  (
   parallel := processinggroup.ItemIndex = 0;

    speedmem := speedcheck.checked;

    sbstartsearch.Enabled := false;
    sbstop.Enabled        := true;
    sbpause.Enabled       := true;

    exiteventhandler;

    //fmemorycheck.showmodal;

    fshowprogress.hide;

    bm := dm.BaseTable.GetBookmark;

    with mainform do
     MainSearch2011(self);

    fshowprogress.hide;

    dm.BaseTable.GotoBookmark( bm );
    mainform.getdata( 255, true );

    showmessage( 'Finished' );

   finally
    sbstartsearch.Enabled := true;
    sbstop.Enabled        := false;
    sbpause.Enabled       := false;
   end;
 *)
end;


procedure Tfrsetsearchparam.SpeedButton3Click(Sender: TObject);
begin
 Fsetprojectminoccs := TFsetprojectminoccs.create(self);
 Fsetprojectminoccs.showmodal;
 freeandnil( Fsetprojectminoccs );
end;

procedure Tfrsetsearchparam.SpeedCheckClick(Sender: TObject);
begin
 speedmem := speedcheck.checked;
end;

procedure Tfrsetsearchparam.statcomboboxChange(Sender: TObject);
begin
with dm.basetable do
with Fsetprojectminoccs do
 begin
   edit;
   fieldbyname('statminoccs').asinteger := statcombobox.itemindex;
   case fieldbyname('statminoccs').asinteger of

     1 : fieldbyname('minoccs').asinteger := round( fieldbyname('etmean').asfloat );
     2 : fieldbyname('minoccs').asinteger := round( fieldbyname('etmedian').asfloat );
     3 : fieldbyname('minoccs').asinteger := round( fieldbyname('etmode').asfloat );

   end;
   post;
   edit;
 end;
end;

procedure Tfrsetsearchparam.PercentOfEtcheckClick(Sender: TObject);
var nn, pro, ind : integer;
begin
(*with dm.BaseTable do
if active then
begin
   edit;
   if not PercentOfEtcheck.Checked then
   begin

     fieldbyname('PercentOfEt').asinteger := -1;
     fieldbyname('pacer').asstring        := '';

     dbedit13.enabled := false;
     dbpacer.Enabled  := false

   end
   else
   begin

     dbedit1.Enabled                   := false;
     Minoccscheck.checked              := false;

     fieldbyname('statminoccs').value  := -1;
     Fsetprojectminoccs.statminselcheck.checked           := false;
     Fsetprojectminoccs.statcombobox.Enabled              := false;

     dbedit13.enabled := true;
     dbpacer.Enabled := true;

     fieldbyname('PercentOfEt').value  := cpercentofet; // set the percentage
     if not UpProjectProcentCommonEventTypes( fieldbyname('percentofet').asinteger ) then exit;

     fselecteventtype := Tfselecteventtype.create(self);
     with fselecteventtype, listbox1 do
     begin
      Items.Assign( ETsFoundInAllFiles );
      showmodal;
      if modalresult = mrok then
      begin
        edit;
        fieldbyname('Pacer').asstring     := items[ itemindex ];
        ind := eventtypelist.indexof( items[ itemindex ] );
        fieldbyname('minoccs').asinteger  := nofnode( ind+1 );
        post;
        edit;
      end
      else
      begin
        fieldbyname('Pacer').value        := '';
        fieldbyname('PercentOfEt').value  := coffpercentofet;
        PercentOfEtcheck.checked          := false;
      end;
     end;

   end ;

   if state in [ dsedit, dsinsert ] then
   begin
    post;
    edit;
   end;

  end;
  *)
end;

end.
