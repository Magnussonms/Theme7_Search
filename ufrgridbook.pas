unit ufrgridbook;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, ComCtrls, StdCtrls, Vcl.Menus,
  ///LMDCustomComponent,
 /// LMDVistaDialogs,
  Data.DB, VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs,
  VCLTee.Chart, VCLTee.DBChart, VCLTee.Series;

type
  Tfrgridbook = class(TFrame)
    RichEdit1: TRichEdit;
    PageControl: TPageControl;
    TabSheet1: TTabSheet;
    adv1: TStringGrid;
    TabSheet2: TTabSheet;
    adv2: TStringGrid;
    TabSheet3: TTabSheet;
    adv3: TStringGrid;
    TabSheet4: TTabSheet;
    adv4: TStringGrid;
    PopupMenu1: TPopupMenu;
    CopyToClipboard1: TMenuItem;
    SaveToFile1: TMenuItem;
    TabSheet5: TTabSheet;
    DBChart1: TDBChart;
    Series1: TPointSeries;
    function UpdateTables09( id : integer ) : boolean;
    procedure FrameResize(Sender: TObject);
    procedure CopyToClipboard1Click(Sender: TObject);
    procedure SaveToFile1Click(Sender: TObject);
    procedure TabSheet5Show(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses utypes, math, urawdata, ubpfunctions, uvariables, udintout, upattables, uintstats,
uobspertools;

{$R *.dfm}

function Pat2Grid( id : longint; var SGrid : TStringGrid; xabs : boolean) : boolean;
var  i, j, numper, t0, rlen, noccs :  longint;  ptab : Tppattab; prefix : string;
begin
result := false;
try

  rlen := LengthOfNode(id);

  noccs := nofnode( id );

  sgrid.RowCount := noccs;

  if xabs
   then ptab := patabstab
   else ptab := patinttab;

  if not xabs then rlen  := rlen -1;

  with sgrid do
  begin

   RowCount := noccs +1;
   ColCount := rlen + 2;

   if xabs then prefix := 'L' else prefix := 'I';

   cells[ 0, 0 ] := 'Sample';
   cells[ 1, 0 ] := 'Occur';

   for j := 1 to rlen do cells[ 1+j, 0 ] := prefix + inttostr( j );

  end;

  for i := 1 to noccs do
  begin

   numper := inpernum( GetTabValue( patabstab, LengthOfNode( id ), 1, i ) );

   {if abs then t0 := vtsp.getPeriodStart( numper ) else} t0 := 0;

   Sgrid.cells[ 0, i ] := inttostr( numper );
   Sgrid.cells[ 1, i ] := inttostr( i ) ;

   for j := 1 to rlen do
    Sgrid.cells[ j+1, i ] := inttostr( GetTabValue( pTab, rlen, j, i ) - t0 );

  end;

except
 exit;
end;
result := true;
end;


function Tfrgridbook.UpdateTables09( id : integer ) : boolean;
var l1, l2, diff, i : integer;
begin
result := false;
l1 := 0;
l2 := 0;
try

    valuelist.Clear;
    PatUpTabs22( id );
    vpatselout.memo1patout( id, true, richedit1, xci, xprimno );

    with adv1 do
    begin
     RowCount := 6;
     ColCount := lengthofnode( id );
     Cells[ 0, 0 ] := 'CritInt';

    for i := 1 to lengthofnode( id )-1 do
     Cells[ i, 0 ] := 'CI' + inttostr(i);

    end;

    NonTermParam2SG( id, 'p',   adv1, 1 );
    NonTermParam2SG( id, 'd1',  adv1, 2 );
    NonTermParam2SG( id, 'd2',  adv1, 3 );
    NonTermParam2SG( id, 'cpf', adv1, 4 );
    NonTermParam2SG( id, 'cpb', adv1, 5 );

   PatIntsStats2Grid( id, adv4 );

   diff := round( abs( l1-l2));

   if not Pat2Grid( id, adv2, true ) then exit;

   if not Pat2Grid( id, adv3, false ) then exit;

except
  exit;
end;
result := true;
end;

procedure Tfrgridbook.SaveToFile1Click(Sender: TObject);
begin
(*
  with FileSaveDialog1 do
   if Execute then
    with pagecontrol do
    case TabIndex of
     0 : adv1.SaveToCSV(filename);
     1 : adv2.SaveToCSV(filename);
     2 : adv3.SaveToCSV(filename);
     3 : adv4.SaveToCSV(filename);
    end;
*)
end;

procedure Tfrgridbook.TabSheet5Show(Sender: TObject);
var col, row, t : integer;
begin
 dbchart1.Align := alclient;

 col := 0;
 row := 0;

 with dbchart1 do
 begin
  series[0].Clear;

  for row := 0 to High( graphdynarr[ 0 ] ) do
  begin

    t := round( graphdynarr[ 0, row ] );

    series[0].Addxy( t, row, '', tcolor( row+1 ) );

    for col := 1 to High( graphdynarr ) do
    begin

       t := t + round( graphdynarr[ col, row ] );

       series[0].Addxy( t, row, '', tcolor( row+1 ) );

    end;

  //  series[0].Addnullxy( t, row );

  end;
 end;

end;

procedure Tfrgridbook.CopyToClipboard1Click(Sender: TObject);
begin
{with pagecontrol do
 if activepage = Tabsheet1 then
   adv1.CopyToClipBoard;}
end;

procedure Tfrgridbook.FrameResize(Sender: TObject);
begin
 { richedit1.Align    := altop;
  PageControl.Align := alclient;
  adv1.Align         := alclient;
  adv2.Align         := alclient;
  adv3.Align         := alclient;
  adv4.Align         := alclient;}
end;

end.
