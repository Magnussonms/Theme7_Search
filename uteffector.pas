unit uteffector;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, types, tdbdataset, utypes, FireDAC.Comp.Client, FireDAC.Comp.DataSet, Data.DB;

type
  Tfteffector = class(TForm)
    OKbtn: TBitBtn;
    BitBtn2: TBitBtn;
    ComboBox1: TComboBox;
    RadioGroup1: TRadioGroup;
    Edit2: TEdit;
    Label1: TLabel;
    Edit3: TEdit;
    Label2: TLabel;
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

function CreateTeffectorTable( table : ttdbtable; dbase, tablenam, inddef  : string ): boolean; overload;
function CreateTeffectorTable( table : TFDTable; dbase, tablenam, inddef  : string ): boolean; overload;

function TeffectorMHSDetection( tbl : FireDAC.Comp.Client.TFDTable; effectorkind : string; scope : integer; maxp : extended): boolean;

var
  fteffector: Tfteffector;

implementation
uses umystatsandstrings, math, udistandtest, {ubintest2011,} uobspertools, udatamodule, ushowprogress, umhstools, ueventtools,
udoubleseries, udynlists, utabletools, uio24,uvarioustools;

var dslist : tdyndouble_series_list;
function UpDoubleSeriesListLocal(tbl: FireDAC.Comp.Client.TFDTable; filterstr: string; var x: Tdyndouble_Series_List): boolean;
var idx: integer;
begin
  Result := false;
  try
    if not InitDoubleSeriesList(x) then Exit;
    idx := -1;
    with tbl do
    begin
      if not Active then Exit;
      DisableControls;
      try
        Filtered := False;
        Filter := filterstr;
        Filtered := True;
        First;
        while not EOF do
        begin
          if FieldByName('id').AsInteger <> idx then
          begin
            SetLength(x, Length(x) + 1);
            idx := FieldByName('id').AsInteger;
          end;
          if not AddInt(x[High(x), 0], FieldByName('t1').AsInteger) then Exit;
          if not AddInt(x[High(x), 1], FieldByName('t2').AsInteger) then Exit;
          Next;
        end;
      finally
        Filtered := False;
        EnableControls;
      end;
    end;
    Result := true;
  except
    Exit;
  end;
end;

{$R *.dfm}

function CreateTeffectorTable( table : ttdbtable; dbase, tablenam, inddef  : string ): boolean;
begin
result := false;
try

 with table do
 begin
  close;
  databasename := dbase;
  tablename    := tablenam;

  if exists
   then deletetable;

  with fielddefs do
  begin
    clear;
    add( 'dataname',     ftstring, 128, true );
    add( 'effectortime', ftinteger, 0, true );
    add( 'IdAffected',   ftinteger, 0, true );
    add( 't',            ftinteger, 0, true );
    add( 'effector',     ftstring, 128, true );
  end;

  with indexdefs do
  begin
   clear;
   add( 'teffectorindex', inddef, [ ixcaseinsensitive, ixprimary ] );
  end;

  createtable;
  open;

 end;
except
 exit
end;
result := true;
end;

function CreateTeffectorTable( table : TFDTable; dbase, tablenam, inddef  : string ): boolean;
begin
  Result := False;
  try
    if table = nil then Exit;
    with table do
    begin
      Close;
      Connection := dm.FDConnection1;
      TableName := tablenam;
      if ConnectionTableExists(dm.FDConnection1, TableName) then
        dm.FDConnection1.ExecSQL('DROP TABLE ' + TableName);

      FieldDefs.Clear;
      IndexDefs.Clear;
      FieldDefs.Add('dataname',     ftString, 128, False);
      FieldDefs.Add('effectortime', ftInteger, 0, False);
      FieldDefs.Add('IdAffected',   ftInteger, 0, False);
      FieldDefs.Add('t',            ftInteger, 0, False);
      FieldDefs.Add('effector',     ftString, 128, False);

      CreateTable;
      Open;
    end;
  except
    Exit;
  end;
  Result := True;
end;

function  GetTeffector( effectortime : integer; x : tintegerdynarray; crit : extended; var t : integer ) : boolean;
var i, Nabtemp, Lentemp, k : integer; ptemp : double;
begin
result := false;
try

 t := -1;

 if ( length( x ) < 2 ) then exit;

 k := -1;
 for i := high( x ) downto 0 do
  if x[ i ] >= effectortime
  then k := i
  else break;

 if k > -1 then
 for i := high( x ) downto k do
 begin

   nabtemp := i - k + 1;
   lentemp := x[ i ] - effectortime + 1;

   ptemp := 678;
   if fgetobstime <= 0 then exit;
   
   if ( nabtemp > 0 ) and ( lentemp > 0 ) then
    ptemp := GeneralTestESBPCSDaniel( length( x ), nabtemp, lentemp / fgetobstime );

   if ptemp <= crit then
   begin
     t := x[ i ];
     break;
   end;

 end;
except
 exit
end;
result := true;
end;

function SearchTeffectsFD( tbl : FireDAC.Comp.Client.TFDTable; effectorkind : string; filterstr : string; maxp : extended ): boolean;
var id, nofnode, firstpatid, effectortime, t : integer; hastzone : boolean; w : string;
begin
result := false;
try

 if effectorkind = '' then exit;
 w := effectorkind;

 if not PeriodesFromTable( 'dataname = ' + quotedstr( dm.basetable.fieldbyname('dataname').asstring ) ) then exit;

 if w[1] = '!' then
 begin
   delete( effectorkind, 1, 1 );
   effectortime := strtoint( effectorkind );
 end;

 if w[1] = '%' then
 begin
   delete( effectorkind, 1, 1 );
   effectortime := TimeProcentToAbs( strtoint( effectorkind ) );
 end;

 if not ( w[1] in [ '!', '%' ] ) then
 begin
   if not GetFirstFileOccTime( 'dataname = ' + quotedstr( dm.basetable.fieldbyname('dataname').asstring ), effectorkind, effectortime ) then exit;
 end;
 if effectortime < 0 then exit;
 
 if not deletefilteredrecords( dm.teffectortable, 'dataname', dm.basetable.fieldbyname('dataname').asstring ) then exit;

 with tbl do  //mhstable {or mhsrandomtable}
  if not isempty then
  begin

    filtered := false;
    filter   := filterstr;
    filtered := true;

    first;
    firstpatid := fieldbyname('id').asinteger;

    while not eof do
    begin
      if fieldbyname('selected').asboolean then
      begin

         id      := fieldbyname('id').asinteger;
         nofnode := fieldbyname('n').asinteger;

        // if id = 312 then
        //  showmessage('id = 312');

         if nofnode <> length( dslist[ id - firstpatid, 0 ] ) then
         begin
          exit;
         end;

         t := -1;
         if not Getteffector( effectortime, dslist[ id - firstpatid, 0 ], maxp, t ) then
         begin
          exit;
         end;

         if t = -1 then
         begin
          edit;
          fieldbyname('selected').asboolean := false;
         end;

         if t > 0 then
           dm.teffectortable.appendrecord( [ dm.basetable.fieldbyname('dataname').asstring, effectortime, id, t, w ] );

       end;
      next; // next mhs(random)table
   end;

   filtered := false;
end;

except
 exit
end;
result := true;
end;

function TeffectorMHSDetection( tbl : FireDAC.Comp.Client.TFDTable; effectorkind : string; scope : integer; maxp : extended): boolean;
var i, j, firstpatid, id, nofnode, kinds, loops, start, effectortime : integer; intervals : TdynIntPairs;
 dname : string; sub : string;
begin
result := false;
try
 try

 if not dm.basetable.active then exit;
 if not tbl.active then exit;

 fshowprogress.show;

 with dm.basetable do
 begin
   if scope > 0 then first;
   while not eof do
   begin

      dname := dm.basetable.fieldbyname('dataname').asstring;
      sub := 'dataname = ' + quotedstr( dname );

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
      // detect random runs by trying to read 'kind' and 'loop' fields
      try
        with tbl do
        begin
          last;
          kinds := fieldbyname('kind').asinteger;
          loops := fieldbyname('loop').asinteger;
          start := 1;
        end;
      except
        start := 0;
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

          sub := 'dataname = ' + quotedstr( dname );

          if start = 1 then
          begin
           sub := sub + ' and kind = ' + quotedstr( inttostr( i ) );
           sub := sub + ' and loop = ' + quotedstr( inttostr( j ) );
          end;

          if start = 0 then
            if not UpDoubleSeriesListLocal( dm.DoubleSeriesTable,       sub, dslist ) then exit;
          if start = 1 then
            if not UpDoubleSeriesListLocal( dm.randomdoubleseriestable, sub, dslist ) then exit;

          if not SearchTeffectsFD( tbl, effectorkind, sub, maxp ) then exit;

       end;
       if scope = 0 then
       begin
        result := true;
        exit;
       end;

    fshowprogress.progressbar2.position := recno;
    application.processmessages;
    next;
   end;
 end;
 if tbl.state in [ dsedit ] then
 begin
  tbl.post;
  tbl.edit;
 end;
finally
  tbl.filtered := false;
  fshowprogress.hide;
end;
except
 exit;
end;
result := true;
end;

procedure Tfteffector.Edit1Change(Sender: TObject);
begin
 if not IsStrNumeric( edit3.text, '0123456789') then
 begin
   showmessage('This value must be an integer');
   exit;
 end;
end;

procedure Tfteffector.Edit3Change(Sender: TObject);
begin
with radiogroup1 do
case itemindex of
 0 :  if ( not IsStrNumeric( edit3.text, '0123456789')) then
      begin
       showmessage('This value must be an integer');
       exit;
      end;
 1 : if ( not IsStrNumeric( edit3.text, '0123456789')) or
        ( not inrange( strtoint( edit3.text ), 1, 99 )) then
     begin
      showmessage('This value must be an integer value between 1 and 99, inclusive');
      exit;
     end;
end;
end;

procedure Tfteffector.FormCreate(Sender: TObject);
begin
 edit2.text := floattostr( 0.05 );
end;

procedure Tfteffector.FormShow(Sender: TObject);
begin
 combobox1.enabled := radiogroup1.itemindex = 2;
 edit3.enabled     := radiogroup1.itemindex < 2;
end;

procedure Tfteffector.RadioGroup1Click(Sender: TObject);
begin

 edit3.enabled := false;
 combobox1.enabled := false;

 with radiogroup1 do
 begin
  edit3.enabled     := itemindex < 2;

  label2.visible    := itemindex = 1;

  combobox1.enabled := itemindex = 2;
 end;

 okbtn.enabled := ( strtofloat( edit2.text ) > 0 ) and ( strtofloat( edit2.text ) <= 1 );

 if okbtn.enabled and combobox1.enabled then
  okbtn.enabled := combobox1.itemindex >= 0 ;

end;

end.
