unit ufgettimewindow;

interface

uses types, Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, OKCANCL1, tdbdataset, FireDAC.Comp.Client;

type
  Tfgettimewindow = class(TOKBottomDlg)
    Selectionbox: TRadioGroup;
    Valuetypebox: TGroupBox;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Edit3: TEdit;
    Label4: TLabel;
    eventcombo: TComboBox;
    CheckBox1: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure SelectionboxClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure HelpBtnClick(Sender: TObject);
    function  ProcentTime2AbsoluteTime( procentstart, procentend : integer;
                                        var t1, t2 : integer ): boolean ;
    function  TimeLocationSelection( table : TFDTable; scope, t1, t2 : integer; etname : string; pre : boolean; aprioriprob : extended; isRandom: boolean ): boolean;
    procedure eventcomboChange(Sender: TObject);
    procedure Edit1Change(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

function GetPrePostWindowOf( et : string; pre : boolean; var t1, t2 : integer ): boolean;

var
  fgettimewindow: Tfgettimewindow;

implementation
uses usertools, udistandtest {ubintest2011}, uddura, uintervals, udyncounters, DB, uvarioustools, uobspertools, umpmtfunctions, ubpfunctions, utruth, uvariables, udaddmhs,
umathlog, dialogs, urawdata, udatamodule, uDiaStringSelection, math, umhs, umhstools,
udataiotools, ufsetscope, udynsertools, utypes, utframes, ueventtools, uio24, upattools,
ushowprogress;

var dslist : tdyndouble_series_list;

{$R *.dfm}

function Tfgettimewindow.ProcentTime2AbsoluteTime( procentstart, procentend : integer;
                                                   var t1, t2 : integer ): boolean ;
var xt1, xt2 : integer;
begin
result := false;

if not ( inrange( procentstart, 0, 100 ) and inrange( procentend, 0, 100 )) then
begin
 showmessage('Both procent values must be between 1 and 100');
 exit;
end;

try
// if not assigned( vtsp ) then exit;
 t1 := TimeProcentToAbs( procentstart );
 t2 := TimeProcentToAbs( procentend );

except
  exit;
end;

result := true;
end;

function CheckTimeWindow( table : TFDTable; filterstr : string; test : boolean; t1, t2 : integer; etname : string; pre : boolean;  maxp : extended ): boolean;
var id, nofnode, firstpatid, ninside, tinside : integer;
begin
result := false;
try

 with table do  //mhstable {or mhsrandomtable}
  if not isempty then
  begin

    filtered := false;
    filter   := filterstr;
    filtered := true;

    firstpatid := fieldbyname('id').asinteger;

    tinside  := (t2-t1)+1;

    first;
    if recordcount > 0 then
    while not eof do
    begin
      if fieldbyname('selected').asboolean then
      begin

         id      := fieldbyname('id').asinteger;
         nofnode := fieldbyname('n').asinteger;

         if not CountDoubleInInterval( dslist[ id - firstpatid ], t1, t2, ninside ) then exit;

         edit;

         if ninside <= 0 then fieldbyname('selected').asboolean := false;

         if test then
            if GeneralTestESBPCSDaniel( nofnode, ninside,  tinside / fGetObsTime ) > maxp
                      then fieldbyname('selected').asboolean := false;

         end;
       next; // next mhs(random)table
     end;
end;

except
 exit
end;
result := true;
end;

function Tfgettimewindow.TimeLocationSelection( table : TFDTable; scope, t1, t2 : integer; etname : string; pre : boolean; aprioriprob : extended; isRandom: boolean ): boolean;
var i, j, firstpatid, id, nofnode, noutside, ninside, kinds, loops, start : integer;  tinside, toutside : integer;
a : Tdyndouble_Series; dname : string; sub : string;
begin
result := false;
try
 try

 if not dm.basetable.active then exit;
 if not table.active then exit;

 fshowprogress.show;

 with dm.basetable do
 begin
   if scope > 0 then first;
   while not eof do
   begin

      dname := dm.basetable.fieldbyname('dataname').asstring;
      sub := 'dataname = ' + quotedstr( dname );

      if etname <> '' then
         if not GetPrePostWindowOf( etname, pre, t1, t2 ) then exit;

      with fshowprogress do
      begin
       label1.caption := dname;
       progressbar2.max := recordcount;
       progressbar2.position := 0;
       progressbar2.show;

       label1.show;
       label2.hide;
       label3.hide;
      end;

      kinds := 0;
      loops := 0;
      start := 0;
      if isRandom then
      with table do
      begin
        last;
        kinds := fieldbyname('kind').asinteger;
        loops := fieldbyname('loop').asinteger;
        start := 1;
      end;

      fshowprogress.progressbar1.min := 0;
      fshowprogress.progressbar1.max := kinds * loops;
      if start =  1 then
      with fshowprogress.label2 do
      begin
       caption := 'analyzing random data results';
       show;
      end;
      application.processmessages;

      for i := start to kinds do
       for j := start to loops do
       begin

          if start = 1 then
           fshowprogress.progressbar1.position := i * j;

          sub := 'dataname = ' + quotedstr( dname );

          if start = 1 then
          begin
           sub := sub + ' and kind = ' + quotedstr( inttostr( i ) );
           sub := sub + ' and loop = ' + quotedstr( inttostr( j ) );
          end;

          if start = 0 then
            if not UpTableDoubleSeriesList( dm.doubleseriestable,       sub, dslist ) then exit;

          if start = 1 then
            if not UpTableDoubleSeriesList( dm.randomdoubleseriestable, sub, dslist ) then exit;

          if not CheckTimeWindow( TFDTable(table), sub, checkbox1.checked,  t1, t2, etname, pre, aprioriprob ) then exit;

      end;
      if scope = 0 then
      begin
        result := true;
        exit;
      end;
    fshowprogress.progressbar2.position := recno;
    application.processmessages;
    next;
  end; // end basetable
 end;
 if table.state in [ dsedit ] then
 begin
  table.post;
  table.edit;
 end;
finally
  fshowprogress.hide;
end;
except
 exit;
end;
result := true;
end;

procedure Tfgettimewindow.HelpBtnClick(Sender: TObject);
begin
  Application.HelpContext(HelpContext);
end;

(*
function Tfgettimewindow.ForAllFilesTimeLocationSelection( higher : boolean; t1, t2 : integer ): boolean ;
var dname : string;
begin
 with dm.basetable do
 begin
   if not active then exit;
   if isempty then exit;
  try
   screen.Cursor := crhourglass;
   first;
   //disablecontrols;
   while not eof do
   begin
    dname := fieldbyname('dataname').AsString;
    if InRawAndPatternDat( dname ) then
    begin
      if not TimeLocationSelection( table, higher, t1, t2, strtofloat( edit3.Text ) )
       then showmessage( dname + ' Time Window Selection Failed')
       else outtsp( dname );
      next;
    end;
   end;
  finally
  enablecontrols;
  screen.Cursor := crdefault;
 end;
 end;
end;
*)

procedure Tfgettimewindow.OKBtnClick(Sender: TObject);
var i, j, t1, t2, k, obsdur : integer; s : string; p : extended;
var a, b, L : tintegerdynarray; dAB : tdoublempp;
begin

 // inherited;

//-
    t1 := strtoint( edit1.Text );
    t2 := strtoint( edit2.Text );

    if Selectionbox.itemindex = 1 then
     if not ProcentTime2AbsoluteTime( strtoint( edit1.Text ), strtoint( edit2.Text ), t1, t2 ) then exit;

    if Selectionbox.itemindex < 2 then
      eventcombo.text := '';

    if not TimeLocationSelection( dm.mhstable, fsetscope.ScopeGr.ItemIndex,  t1, t2, eventcombo.text, Selectionbox.itemindex = 2, strtofloat( edit3.Text ), false ) then exit;

    if not dm.mhsrandomtable.isempty then
     if not TimeLocationSelection( dm.mhsrandomtable, fsetscope.ScopeGr.ItemIndex,  t1, t2, eventcombo.text, Selectionbox.itemindex = 2, strtofloat( edit3.Text ), true ) then exit;

end;

procedure Tfgettimewindow.CheckBox1Click(Sender: TObject);
begin
  inherited;
 // if not checkbox1.Checked then edit3.text := '-1';
 // edit3.Enabled := checkbox1.Checked;
  if edit3.Enabled
   then edit3.Text := floattostr( 0.05 );
end;

procedure Tfgettimewindow.FormShow(Sender: TObject);
begin
  inherited;
  //edit3.text := '-1';
  edit3.Enabled := true;
  okbtn.enabled := false;
end;

procedure Tfgettimewindow.SelectionboxClick(Sender: TObject);
var i, j, k, incount : integer; inside : boolean;
begin
 inherited;
 if getnperiods > 1 then
 begin
  showmessage('WARNING: multi-sample data; immediately following samples will here be assumed');
  //exit;
 end;

 edit1.text := '';
 edit2.Text := '' ;

 if Selectionbox.itemindex = 0 then
  valuetypebox.Caption := 'Absolute Time';

 if Selectionbox.itemindex = 1 then
 begin
  valuetypebox.Caption := 'As Percentage of Duration';
 end;

 eventcombo.enabled := inrange( Selectionbox.itemindex, 2, 3 );

 if eventcombo.enabled then
 begin
  with fgettimewindow, fsetscope.ScopeGr do
   case itemindex of
      0 : eventcombo.items.assign( eventtypelist );
      1 : begin
           eventcombo.items.assign( ETsFoundInAllFiles );
          end;
    end;
  eventcombo.text := 'Select Event-Type';
 end;

 if Selectionbox.itemindex = 4 then
 begin
    for I := nprim+1 to nnodes do
       with bp[ i ]^ do
        if selected then
        begin
          incount := 0;
          for j := 1 to n do
          begin
           inside := false;
           for k := 1 to bp[ currentid ]^.N do
           begin
             inside := IntervalAinIntervalB( sert( b_ser, j ), sert( e_ser, j ),
                                             sert( bp[ currentid ]^.b_ser, k ), sert( bp[ currentid ]^.e_ser, k ) );
             if inside then
             begin
              inc( incount );
              break;
             end;
           end;
          end;
          if incount > n then
           showmessage('error incount > n');
        end;

  okbtn.Enabled := true;
 end;

  application.processmessages;

end;

procedure Tfgettimewindow.Edit1Change(Sender: TObject);
begin
  inherited;
  okbtn.enabled := ( edit1.text <> '' ) and ( edit2.Text <> '' );
end;

function GetPrePostWindowOf( et : string; pre : boolean; var t1, t2 : integer ): boolean;
var firstocctime : integer;
begin
result := false;
try

  if not GetFirstFileOccTime( 'dataname = ' + quotedstr( dm.basetable.fieldbyname('dataname').asstring ), et, firstocctime ) then exit;

  if firstocctime < 0 then exit;

  if pre then
     begin
       t1 := getPeriodstart( 1 );
       t2 := firstocctime;
     end;

  if not pre then
     begin
       t1 := firstocctime;
       t2 := getPeriodEnd( getnperiods );
     end;

except
 exit
end;
result := true;
end;

procedure Tfgettimewindow.eventcomboChange(Sender: TObject);
var i, j, k : integer; etname : string; t1, t2 : integer; inside : boolean;
begin
  inherited;
  with eventcombo do
    if itemindex > -1 then
    begin

       etname := items[ itemindex ];

       if not GetPrePostWindowOf( etname, Selectionbox.itemindex = 2, t1, t2 ) then exit;

       edit1.Text := inttostr( t1 );
       edit2.Text := inttostr( t2 );

       okbtn.enabled := true;

    end;

end;

procedure Tfgettimewindow.FormCreate(Sender: TObject);
var {x : tstringlist;} i, firstocc : integer;
begin
  inherited;
try

 if not UpProjectCommonEventTypes then exit;

 screen.cursor := crhourglass;

 Selectionbox.OnClick(self);

finally
  edit3.Text := floattostr( 0.01 );
 // okbtn.enabled := false;
  screen.cursor := crdefault;
end;

end;

end.

