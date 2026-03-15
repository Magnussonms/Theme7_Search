unit ufcolorgird;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, types, VCLTee.TeEngine,
  Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.Series, Vcl.StdCtrls,
  utypes, Vcl.Buttons, Vcl.Grids;

type
  Tfcolorgrid = class(TForm)
    Chart1: TChart;
    Series1: TPointSeries;
    Panel1: TPanel;
    Edit3: TEdit;
    ListBox1: TListBox;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Edit4: TEdit;
    Label1: TLabel;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    StringGrid1: TStringGrid;
    procedure FormShow(Sender: TObject);
    procedure Chart1ClickAxis(Sender: TCustomChart; Axis: TChartAxis;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Chart1ClickSeries(Sender: TCustomChart; Series: TChartSeries;
      ValueIndex: Integer; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure comboselectionhandler( sender : tobject );
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);

  private
    { Private declarations }
  public
 //  labelslist : tstringlist;
   coocctable : tmpp; //T2Dintegerdynarr;
   ntot       : integer;
   // Map chart point index -> (x,z)
   IndexMap: array of record X, Z: Integer; end;
  end;

var

  fcolorgrid: Tfcolorgrid;

implementation
uses umpptools, ubpfunctions, udyntools, udynsort, ueventtools, urawdata;

{$R *.dfm}

procedure Tfcolorgrid.BitBtn1Click(Sender: TObject);
begin
 chart1.hide;
 stringgrid1.Hide;
 listbox1.Align := alclient;
 listbox1.show;
end;

procedure Tfcolorgrid.BitBtn3Click(Sender: TObject);
begin
 chart1.hide;
 listbox1.Hide;
 stringgrid1.Align := alclient;
 stringgrid1.show;
end;

procedure Tfcolorgrid.BitBtn4Click(Sender: TObject);
begin
 stringgrid1.Hide;
 listbox1.hide;
 chart1.Align := alclient;
 chart1.show;
end;

procedure Tfcolorgrid.Chart1ClickAxis(Sender: TCustomChart; Axis: TChartAxis;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
 showmessage( inttostr( x ) + ', ' + inttostr( y ));
end;

procedure Tfcolorgrid.Chart1ClickSeries( Sender: TCustomChart; Series: TChartSeries;
  ValueIndex: Integer; Button: TMouseButton; Shift: TShiftState; X, Y: Integer );
begin

 with Series1 do
 begin
    // Use recorded (x,z) mapping for the clicked point
    if (ValueIndex >= 0) and (ValueIndex <= High(IndexMap)) then
    begin
      with listbox1 do
      begin
        combobox1.ItemIndex := combobox1.items.indexof( items[ IndexMap[ValueIndex].Z ] );
        combobox2.ItemIndex := combobox2.items.IndexOf( items[ IndexMap[ValueIndex].X ] );
      end;

      edit3.Text := IntToStr(Round(Series.YValue[ValueIndex]));
      edit4.Text := IntToStr(Round((Series.YValue[ValueIndex] / ntot) * 100.0));
    end;
 end;
end;

procedure Tfcolorgrid.comboselectionhandler( sender : tobject );
var x, z : integer;
begin
try

 x := listbox1.Items.IndexOf( combobox1.text );
 z := listbox1.Items.IndexOf( combobox2.text );

 with chart1 do
 begin
  edit3.text := inttostr( coocctable[ x, z ] );
  edit4.Text := inttostr( round(( coocctable[ x, z ] / ntot ) * 100 ));
 end;

except
 exit
end;
end;

procedure Tfcolorgrid.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 finalize(   coocctable );
end;

procedure Tfcolorgrid.FormCreate(Sender: TObject);
var xx : tintegerdynarray; yy : tmpp;
  i: Integer;
begin
try
  screen.cursor := crhourglass;

  setlength( coocctable, listbox1.Count );

  if not GetPrimIdsInSelectedPats( xx ) then exit;
  if not EventTypelistSubset2Blist( xx, eventtypelist, listbox1.items ) then exit;
  if not GetCooccurrenceTable( xx, coocctable, ntot ) then exit;

  if not NNmatrix2ijPairs( coocctable, yy ) then exit;
  if not Sortmpp( yy, true ) then exit;

  stringgrid1.rowcount := length( yy )+1;
  with stringgrid1 do
  begin

    colwidths[ 2 ] := defaultcolwidth * 4;
    colwidths[ 3 ] := defaultcolwidth * 4;

    cells[ 0, 0 ] := 'N Pats.';
    cells[ 1, 0 ] := '% Pats.';

    for i := 0 to high( yy ) do
    begin
      cells[ 0, i+1 ] := inttostr( yy[ i, 0 ] );
      cells[ 1, i+1 ] := inttostr( round( ( yy[ i, 0 ] / ntot ) * 100. ));
      cells[ 2, i+1 ] := listbox1.Items[ yy[ i, 1 ]];
      cells[ 3, i+1 ] := listbox1.Items[ yy[ i, 2 ]];
    end;

  end;
finally
 screen.Cursor := crdefault;
 stringgrid1.Hide;
 listbox1.hide;
 chart1.Align := alclient;
 chart1.show;
end;
end;

procedure Tfcolorgrid.FormShow(Sender: TObject);
var x, z, k, n, qmax : integer;
begin

  combobox1.items.Assign( listbox1.items);
  combobox2.items.Assign( listbox1.items);

  with chart1 do
  begin

    align := alclient;
    Series1.Clear;
    SetLength(IndexMap, 0);

    for x := 0 to high( coocctable ) do
     for z := 0 to high( coocctable[ 0 ] ) do
      begin
        Series1.AddXY( x, coocctable[ x, z ] );
        SetLength(IndexMap, Length(IndexMap) + 1);
        IndexMap[High(IndexMap)].X := x;
        IndexMap[High(IndexMap)].Z := z;
      end;

  end;

  qmax := MaxValueIJ( coocctable, x, z );

  with listbox1 do
  begin
   combobox1.ItemIndex := combobox1.items.indexof( items[ round( z ) ] );
   combobox2.ItemIndex := combobox2.items.IndexOf( items[ round( x ) ] );
  end;

  comboselectionhandler(combobox1);

end;

procedure Tfcolorgrid.StringGrid1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var s1, s2 : string;
begin
  with sender as tstringgrid do
  begin
   if cells[ 2, arow ] <> '' then
   begin

     with listbox1 do
     begin
      combobox1.ItemIndex := combobox1.items.indexof( cells[ 2, arow ] );
      combobox2.ItemIndex := combobox2.items.IndexOf( cells[ 3, arow ] );
     end;

     comboselectionhandler(combobox1);

   end;

  end;
end;

end.
