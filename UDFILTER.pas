unit udfilter;
// independent

interface

uses utypes, sysutils, windows, Classes, Graphics,
  Forms, Controls, Buttons, StdCtrls, ExtCtrls, ComCtrls, dialogs, types,
  udatamodule, DB, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, FireDAC.Phys;

type

  Tffilter = class(TForm)
    Label1: TLabel;
    KeepDropGroup: TRadioGroup;
    OrAndGroup: TRadioGroup;
    ETtemplatesCombo: TComboBox;
    Label2: TLabel;
    ProgressBar1: TProgressBar;
    TerminalPos: TGroupBox;
    FirstEtCheck: TCheckBox;
    InnerEtCheck: TCheckBox;
    LastEtCheck: TCheckBox;
    Templateedit: TEdit;
    ItemsCombo: TComboBox;
    Label3: TLabel;
    btselect: TBitBtn;
    btClose: TBitBtn;
    BitBtn1: TBitBtn;
    procedure sbSelectAll2Click(Sender: TObject);
    procedure ETtemplatesComboChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    function OrderPatternMatch(id, ntemplates: longint): boolean;
   // function KeepDrop(keep: longint): boolean;
    procedure FormShow(Sender: TObject);
    procedure btCloseClick(Sender: TObject);

    procedure ItemsComboChange(Sender: TObject);
    procedure btselectClick(Sender: TObject);
    procedure sbSelectAllClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);

  public

    mychangemade: boolean;

    // MatchArray : array[ 0..maxterminals ] of longint;

  end;

//function SelectMatchingIds: boolean;

function SelectMatchingIds2010( table : TFDTable; datnam : string ) : boolean;
function NewOrdermatching(x: tintegerdynarray): boolean;

var
  ffilter: Tffilter;

  orandorderindex, keepdropindex: integer;
  usefirst, useinner, uselast: boolean;

  QualitativeSelectionArray: tintegerdynarray;

  nselectedbefore, nselectedafter: integer;

implementation

uses math, ufsetscope, udynlists, udyntools, udataiotools, uselbuftools,
  ubpfunctions, udexclud, utruth, uvariables, urecordcounters, umhstools,
  uselectiontools,
  udstring, ustringlist, udmictoo, udlinkli,
  udsmall, ueventtools,   udinbuf, usetfunctions, uxbintree,  udintdir, urawdata,
  uforalltsps, utabletools,
  Main;

var

  updatemhs: boolean;

  templatestring: string;

  xwlist, wqlist, Alist, TemplateList: tstringlist;

  SelectedIds, WorkArr, termlist: tintegerdynarray;

  templatematchingIDS: array of tintegerdynarray;

  // icurrent : integer;

 { itemETdir, }ProitemETdir: tmpp;

{$R *.dfm}

procedure Tffilter.FormCreate(Sender: TObject);
var
  i, j: integer;
  list : tstringlist;
begin
  fintdir := tfintdir.create(self);

  list := tstringlist.Create;

  Templateedit.clear;

  ETtemplatesCombo.Items.Assign( projecteventtypes );

  ItemsCombo.clear;
  ItemsCombo.Text := 'Items';

 // if not UpProIdsDir then exit; //now ref to project eventtype list (EventTypeTable.dat) is ready

 // if not StringColum2List( dm.eventtypetable, 'eventtype', projecteventtypes, false ) then exit;
  for i := 0 to projecteventtypes.Count - 1 do
  begin
   // extracttokenss( projecteventtypes[ i ], ',', '"', false, list );
   string2list(  projecteventtypes[ i ], ',', list, false ); // Berlin
   for j := 0 to List.Count - 1 do
     if itemscombo.Items.indexof( list[ j ] ) = -1 then
      itemscombo.Items.Add( list[ j ] );
  end;
  ItemsCombo.Sorted := true;

  projectitems.Assign( itemscombo.items );

  if not ETlist2ListList( projecteventtypes, ProjectETlistlist ) then exit;

  if not UpItemETdir2010( ProjectETlistlist, ItemsCombo.Items, ProitemETdir ) then
  begin
    showmessage('UpItemETdir failed');
  end;

// should probably become:
 { if not UpItemProETdir( ItemsCombo.Items, itemProETdir ) then
    showmessage('UpItemProETdir failed');  }
end;

procedure Tffilter.FormDestroy(Sender: TObject);
begin
  freeandnil(fintdir);
  Templateedit.clear;
end;

{
  Procedure Tffilter.AddUpperNodes( p : TpLLnode; x : longint );
  begin
  if ( p <> nil ) then
  with p^ do
  if value = x then
  begin

  GetDifLinkList( plink, templatematchinglists[ icurrent ] )

  end
  else
  begin

  if ( plow  <> nil ) then AddUpperNodes( plow, x );

  if ( phigh <> nil ) then AddUpperNodes( phigh, x );

  end
  end;
}
{
  Procedure Tffilter.ETmaches( p : TpLLnode );
  begin
  if (p <> nil) then
  with p^ do
  begin

  if plow <> nil then ETmaches( plow );

  if ( value <= nprim ) and MatchesEventType( value ) then
  if not addint( MatchingIdsList, value ) then exit
  else listbox1.items.add( idlabel( value ) );

  if phigh <> nil then ETmaches( phigh );

  end;
  end;
}

function TemplatePatternMatch(p: branch; var found: boolean): boolean;
begin
  result := false;
  if found then
  begin
    result := true;
    exit;
  end;

  if (p <> nil) then
    with p^ do
    begin

      if left <> nil then
        TemplatePatternMatch(left, found);

      if (id <= nprim) and islistAinlistB(Alist, eventtypelistlist[id - 1]) then
      begin
        found := true;
        result := true;
        exit;
      end;

      if right <> nil then
        TemplatePatternMatch(right, found);

    end;
end;

function TemplateNonTermNodeMatch(var arr: tintegerdynarray): boolean;
var
  i: integer;
begin
  result := false;
  for i := nprim to high(bp) do
  if IsSelected(i) then
    with bp[i]^ do
      begin
        if (idleft <= nprim) and islistAinlistB(Alist,
          eventtypelistlist[idleft - 1]) then
        begin
          addint(arr, i);
        end;

        if (idright <= nprim) and islistAinlistB(Alist,
          eventtypelistlist[idright - 1]) then
        begin
          addint(arr, i);
        end;

      end;

  result := true;
end;

function Tffilter.OrderPatternMatch(id, ntemplates: longint): boolean;
var
  itemplate, m, index: integer;
  function matcher: boolean;
  var
    j: longint;
  begin
    matcher := false;
    for j := index to m do
    begin
      if fintdir.insection(itemplate, termlist[j]) then
      begin
        index := j + 1;
        matcher := true;
        exit;
      end;
    end;
  end;

BEGIN

  OrderPatternMatch := false;

  if not GetDiffIdsInPatDyn(id, termlist) then exit;

  index := 1;

  for itemplate := 1 to ntemplates do
    if not matcher then
      exit;

  OrderPatternMatch := true;

END;

function NewOrdermatching( x: tintegerdynarray ): boolean;
var
  i, j, k, m: integer;
  y: tintegerdynarray;
  found: boolean;
begin
result := false;
try
  try

      CopyIntegerDynArr( x, y );

      // -----------------------------------
      if not usefirst then
        y[0] := -y[0];

      if ( length(x) > 2 ) and ( not useinner ) then
        for i := 1 to high( y ) - 1 do
          y[i] := -y[i];

      if not uselast then
        y[ high( y ) ] := -y[ high( y )];
      // ------------------------------------

      copynonnegdynarr( y, y );

      for i := 0 to high( templatematchingIDS ) do // for each template
      begin

        k := maxint;

        found := false;
        if length( y ) > 0 then
          for j := 0 to high( templatematchingIDS[ i ] ) do
          // for each template matching primitive
            if templatematchingIDS[i, j] <= nprim then
            begin

              m := IndexInList( y, templatematchingIDS[i, j] );

              if m > -1 then
              begin

                found := true;

                if orandorderindex = 0 then
                begin
                  result := true;
                  exit;
                end;

                if orandorderindex = 1 then
                  break;

                if orandorderindex = 2 then
                  k := min(k, m);

              end;
            end;

        if (orandorderindex >= 1) and (not found) then
          exit;

        if orandorderindex = 2 then
          CopyDynArrFrom(y, k + 1, y); // ordered

      end;

    finally
      finalize(y);
    end;
  except
    exit
  end;
  result := true;
end;

function ClearTemplatematchingIDs: boolean;
var i, j :integer;
begin
result := false;
try

    if length( templatematchingIDS ) > 0 then
      for i := 0 to high( templatematchingIDS ) do
        finalize( templatematchingIDS[ i ] );

    finalize( templatematchingIDS );


except
 exit
end;
result := true;
end;

{
function SelectMatchingIds : boolean;
var
  i, j, k, nn, m: longint;
  found, keep: boolean;
  idsarr: tintegerdynarray;
begin
  result := false;
  try

    nselectedbefore := CountSelectedIDs( nprim+1, nnodes );

    string2List( templatestring, ' ', TemplateList, false );
    if TemplateList.Count < 1 then
      exit;

    fintdir.InitIntDir;

    if not ClearTemplatematchinglist then exit;

    setlength( templatematchingIDS, TemplateList.Count );

    keep := keepdropindex = 0;

    for i := 0 to TemplateList.Count - 1 do
    begin

      string2List( TemplateList[ i ], ',', Alist, false );

      for j := 0 to Alist.Count - 1 do
        if j = 0 then
          CopyIntegerDynArr( itemETdir[ itemslist.IndexOf( Alist[ j ] ) ],
            templatematchingIDS[ i ] )
          else
          Section( templatematchingIDS[ i ],
            itemETdir[ itemslist.IndexOf( Alist[ j ] ) ], templatematchingIDS[ i ] );
    end;

    for I := 0 to high( templatematchingIDS ) do
      if not Ids2ProIds( templatematchingIDS[ i ] ) then exit;

    //now go through all patterns:
    if length( templatematchingIDS ) > 0 then
      for k := nprim + 1 to nnodes do
        if IsSelected( k ) then
        begin
          GetDiffPrimIdsInPatDyn( k, idsarr );
          if not Ids2ProIds( idsarr ) then exit;
          if keep and ( not NewOrdermatching( idsarr )) then
            unselect(k);
          if not keep and ( NewOrdermatching( idsarr )) then
            unselect(k);
        end;

    //-----------------------------------------------------------------------
    //if subsetting occurred and updatemhs then update the mhstable:
    nselectedafter := CountSelectedIDs( nprim+1, nnodes );
    if updatemhs or ( fsetscope.scoperadiogroup.ItemIndex > 0 ) then
      if nselectedbefore > nselectedafter then
      with dm.BaseTable do
      begin
        if not UpDateMHSselection( dm.mhstable, fieldbyname('dataname').asstring) then
          exit;
      end;

    showmessage( 'deselected patterns=' + inttostr
        ( nselectedbefore - nselectedafter ) + '     remaining patterns=' +
        inttostr(nselectedafter));

  except
    exit
  end;
  result := true;
end;
}

function SelectMatchingIds2010( table : TFDTable; datnam : string ) : boolean;
var
  i, j, k, nn, m: longint;
  found, keep: boolean;
  idsarr: tintegerdynarray;
begin
  result := false;
  try

    //nselectedbefore := CountSelectedIDs( nprim+1, nnodes );

    string2List( templatestring, ' ', TemplateList, false );
    if TemplateList.Count < 1 then
      exit;

    fintdir.InitIntDir;

    if not ClearTemplatematchingIDs then exit;

    setlength( templatematchingIDS, TemplateList.Count );

    keep := keepdropindex = 0;

    for i := 0 to TemplateList.Count - 1 do
    begin

     // extracttokenss( TemplateList[ i ], ',', '"', false, Alist );
      string2list( TemplateList[ i ], ',', Alist, false ); // Berlin

      for j := 0 to Alist.Count - 1 do
      begin

        if j = 0 then
          CopyIntegerDynArr( proitemETdir[ projectitems.IndexOf( Alist[ j ] ) ],
            templatematchingIDS[ i ] )
          else
          Section( templatematchingIDS[ i ],
            proitemETdir[ projectitems.IndexOf( Alist[ j ] ) ], templatematchingIDS[ i ] );

      end;
    end;

    if length( templatematchingIDS ) > 0 then
     with table do
      begin
       first;
       filtered := false;
       if datnam <> '' then
       begin
         filter := 'dataname = ' + quotedstr( datnam );
         filtered:= true;
       end;
       while not eof do
       begin
        if fieldbyname('selected').asboolean then
        begin
          //GetPrimIdsInPatDyn( k, idsarr );
          PatternString2Ids( projecteventtypes, fieldbyname('terminalstring').AsString, idsarr );
          //if not Ids2ProIds( idsarr ) then exit;
          edit;
          if keep and ( not NewOrdermatching( idsarr )) then
            fieldbyname('selected').asboolean := false;
          if not keep and ( NewOrdermatching( idsarr )) then
            fieldbyname('selected').asboolean := false;
        end;
        next;
       end;
      end;


    //-----------------------------------------------------------------------
    //if subsetting occurred and updatemhs then update the mhstable:
    {nselectedafter := CountSelectedIDs( nprim+1, nnodes );
    if updatemhs or ( fsetscope.scoperadiogroup.ItemIndex > 0 ) then
      if nselectedbefore > nselectedafter then
      with dm.BaseTable do
      begin
        if not UpDateMHSselection( dm.mhstable, fieldbyname('dataname').asstring ) then
          exit;
      end;

    showmessage( 'deselected patterns=' + inttostr
        ( nselectedbefore - nselectedafter ) + '     remaining patterns=' +
        inttostr(nselectedafter)); }

  except
    exit
  end;
  result := true;
end;

function QualSyntaxCheck(str: string): boolean;
var
  i: integer;
  tokens: tstringlist;
  px: treepointer;
  found: boolean;
begin
  result := false;
  try
    try

      if trim(str) = '' then
      begin
        showmessage('Please specify template');
        exit;
      end;

      tokens := tstringlist.create;

      // ExtracttokensS(str, ' ,', '"', false, tokens);
      string2list(str, ',', tokens, false ); // Berlin !!!

      for i := 0 to tokens.Count - 1 do
      begin
        vbinVVT.TreeSearch( B_treeroot, tokens[ i ], px, found );
        if not found then
        begin
          showmessage('Error: Not found in category table: ' + tokens[i]);
          exit;
        end;
      end;

    finally
      freeandnil(tokens);
    end;
  except
    exit
  end;
  result := true;
end;

procedure Tffilter.FormShow(Sender: TObject);
var
  i, j: integer;
begin
   finalize(SelectedIds);
end;

procedure Tffilter.btselectClick(Sender: TObject);
begin

  if Templateedit.Text = '' then exit;

  templatestring  := lowercase(Templateedit.Text);

  orandorderindex := OrAndGroup.ItemIndex;
  keepdropindex   := KeepDropGroup.ItemIndex;

  usefirst := FirstEtCheck.checked;
  useinner := InnerEtCheck.checked;
  uselast  := LastEtCheck.checked;

  if not QualSyntaxCheck(Templateedit.Text) then exit;

end;

procedure Tffilter.BitBtn1Click(Sender: TObject);
begin
  Templateedit.clear;
end;

procedure Tffilter.btCloseClick(Sender: TObject);
begin
  Templateedit.clear;
end;

procedure Tffilter.ETtemplatesComboChange(Sender: TObject);
begin
  Templateedit.Text := Templateedit.Text + ' ' + ETtemplatesCombo.Text;
end;

procedure Tffilter.ItemsComboChange(Sender: TObject);
begin
  Templateedit.Text := Templateedit.Text + ' ' + ItemsCombo.Text;
end;

procedure Tffilter.sbSelectAll2Click(Sender: TObject);
begin
  // mainform.SelectAllPatterns.Click;
end;

procedure Tffilter.sbSelectAllClick(Sender: TObject);
var
  i: integer;
begin
  try
    try

      screen.Cursor := crhourglass;
      fsetscope.ShowModal;
      if fsetscope.ModalResult <> mrok then
        exit;

      finalize(sampleinstanceselarr); //????

      if fsetscope.ScopeGr.ItemIndex = 1 then
      begin
        for i := nprim + 1 to nnodes do
          select(i);
        if not UpdateMHSselection( dm.MHStable, dm.BaseTable.FieldByName('dataname').AsString, true ) then
          exit;
      end
      else
      begin
        if not InitColumn( dm.MHStable, 'selected', true ) then
          exit;
        if not UpdateBpSelection( dm.MHStable, dm.BaseTable.FieldByName('dataname').AsString, true ) then
          exit;
      end;

      finalize(SelectedIds);

    finally

      screen.Cursor := crdefault;

    end;
  except
    exit
  end;
end;

initialization

xwlist := tstringlist.create;
wqlist := tstringlist.create;
TemplateList := tstringlist.create;
Alist := tstringlist.create;

//itemslist := tstringlist.create;

finalize(templatematchingIDS);
finalize(SelectedIds);
finalize(WorkArr);
finalize(termlist);

finalization

finalize(templatematchingIDS);
finalize(SelectedIds);
finalize(WorkArr);
finalize(termlist);

//freeandnil(itemslist);

freeandnil(xwlist);
freeandnil(wqlist);
freeandnil(TemplateList);
freeandnil(Alist);

end.
