unit ufsetprojectminoccs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Mask, DBCtrls;

type
  TFsetprojectminoccs = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    WeightGroup: TRadioGroup;
    KindGroup: TRadioGroup;
    Edit1: TEdit;
    AdaptionGroup: TRadioGroup;
    Panel3: TPanel;
    statcombobox: TComboBox;
    Panel4: TPanel;
    Edit2: TEdit;
    Label2: TLabel;
    DBComboBox1: TDBComboBox;
    DBEdit13: TDBEdit;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    procedure KindGroupClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure AdaptionGroupClick(Sender: TObject);
    procedure DBComboBox1Click(Sender: TObject);
    procedure DBComboBox1Change(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function  ExecuteAdapt: boolean;
    procedure BitBtn3Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Fsetprojectminoccs: TFsetprojectminoccs;

implementation

uses udatamodule,
DB, udstring, udynlists, uDiaStringSelection;

{$R *.dfm}

function Adjust2DurationOrDatavolume( limitoccs : integer; minormax, durordata : boolean ) : boolean;
var i, j, minx, maxx : integer; bm : tbookmark; critrate : double;
fieldnam : string;
begin
result := false;
try

  with dm.basetable do
  begin

     if not active then exit;

     try

        bm := getbookmark;

        disablecontrols;

        minx    := maxint;
        maxx    := -maxint;

        if durordata
         then fieldnam := 'obstime'
         else fieldnam := 'datapoints';

        first;
        while not eof do
        begin

          if fieldbyname(fieldnam).asinteger < minx then
             begin
              minx := fieldbyname(fieldnam).asinteger;
              if minormax then critrate := limitoccs / minx;
             end;

          if fieldbyname(fieldnam).asinteger > maxx then
             begin
              maxx := fieldbyname(fieldnam).asinteger;
              critrate := 0;
              if not minormax then critrate := limitoccs / maxx;
             end;

          next;

        end;

        first;
        while not eof do
        begin

           edit;
           fieldbyname('minoccs').asinteger :=
                  round( ( critrate * fieldbyname(fieldnam).asinteger ) );

          next;

        end;

     finally
       gotobookmark( bm );
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function SetMinOccsRounded( fieldnam : string; procent : integer ) : boolean;
var i, j, v, kk : integer; bm : tbookmark; s,w : string;
begin
result := false;
try

  s := trim( fieldnam );
  for i := 1 to length( s ) do
    if s[ i ] = ',' then s[ i ] := '_';

  with dm.basetable do
  begin

     if not active then exit;

     try

        bm := getbookmark;

        disablecontrols;

        v := -maxint;

        first;
        while not eof do
        begin

           edit;
           w := fieldbyname('dataname').asstring;

           if procent < 0
            then v := round( fieldbyname( fieldnam ).asfloat )
            else
            begin
               Showmessage('SetMinOccsRounded -- empty block!');
               {if dm.etrawcountstable.locate( 'dataname', w, [locaseinsensitive ] ) then
               begin
                 kk := dm.etrawcountstable.fieldbyname( s ).asinteger;
                 v := round( kk * ( procent / 100 ) );
               end;}
            end;

           edit;
           fieldbyname('minoccs').asinteger := v;

           if v = -maxint then
             showmessage('Error: v = -maxint');

          next;

        end;

     finally
       gotobookmark( bm );
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function TFsetprojectminoccs.ExecuteAdapt: boolean;
begin
result := false;
try
bitbtn3.enabled := false;
case adaptiongroup.itemindex of
  0 : if not Adjust2DurationOrDatavolume( strtoint( edit1.Text ),
                            kindgroup.itemindex = 0, WeightGroup.itemindex = 0 )
        then showmessage('Error Setting Parameter');

{  1 : with statcombobox do
       if not SetMinOccsRounded( 'ET' + items[ itemindex ], -999 )
        then showmessage('Error Setting Parameter');}

  2 : with dbcombobox1 do
       if not SetMinOccsRounded( items[ itemindex ], strtoint( edit2.text ) )
        then showmessage('Error Setting Parameter');
end;
except
 exit
end;
result := true;
end;


procedure TFsetprojectminoccs.BitBtn2Click(Sender: TObject);
begin
adaptiongroup.itemindex := -1;
end;

procedure TFsetprojectminoccs.BitBtn3Click(Sender: TObject);
begin
 if not ExecuteAdapt then
  showmessage( 'Parameter setting failed');
end;

procedure TFsetprojectminoccs.DBComboBox1Change(Sender: TObject);
begin
 bitbtn3.enabled := dbcombobox1.itemindex >-1;
end;

procedure TFsetprojectminoccs.DBComboBox1Click(Sender: TObject);
begin
dm.basetable.edit;
end;

procedure TFsetprojectminoccs.Edit1Change(Sender: TObject);
begin
if edit1.text <> '' then
 if MyIsAlphanumeric( edit1.text,  '', '0123456789' ) then
 begin
  bitbtn3.enabled := true;
 end;
end;

procedure TFsetprojectminoccs.FormCreate(Sender: TObject);
begin
 adaptiongroup.itemindex := -1;
end;

procedure TFsetprojectminoccs.KindGroupClick(Sender: TObject);
begin
with KindGroup do
begin
  if itemindex = 0
   then label1.caption := 'Set Minimum'
   else label1.caption := 'Set Maximum';
end;
end;

Procedure GetCommonEventTypesList( var x : Tstringlist );
begin
x.clear;
with dm.eventtypetable do
begin
 if active then
 begin
   first;
   while not eof do
   begin
    if fieldbyname('percentDN').asinteger = 100 then
        x.add( fieldbyname('eventtype').asstring );
    next;
   end;
 end;
end;
end;

procedure TFsetprojectminoccs.AdaptionGroupClick(Sender: TObject);
var xx : tstringlist;
begin
try
xx := tstringlist.create;
bitbtn3.enabled := false;

if panel2.visible then
begin
  width          := width - panel2.width;
  panel2.visible := false;
end;

statcombobox.visible    := false;

label2.visible      := false;
edit2.visible       := false;
dbcombobox1.visible := false;

case adaptiongroup.itemindex of

  0 : if dm.BaseTable.recordcount > 1 then
      if not panel2.visible then
      begin
        panel2.visible := true;
        width          := width + panel2.width;
        Edit1Change( self );
        KindGroupClick( self );
        bitbtn3.enabled := false;
        edit1.clear;
      end
      else
      begin
        showmessage('Option not available, only one file in project. The other two options can be used.');
        exit;
      end;

  1 : begin

        if panel2.visible then
        begin
          width          := width - panel2.width;
          panel2.visible := false;
        end;

        statcombobox.visible    := true;
        statcombobox.itemindex  := 1;

        bitbtn3.enabled := true;

      end;

  2 : begin

       bitbtn3.enabled := false;

        if panel2.visible then
        begin
          width          := width - panel2.width;
          panel2.visible := false;
        end;

        GetCommonEventTypesList( xx );

        dbcombobox1.visible   := true;
        dbcombobox1.items.assign( xx );
        dbcombobox1.itemindex := 0;
        dbcombobox1.text      := 'Select Event-Type';

        label2.visible := true;
        edit2.visible  := true;
        edit2.text     := inttostr( 90 );
      end;
  end;
finally
 freeandnil( xx );
end;
end;

end.
