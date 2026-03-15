unit ufrpattables;

interface
uses uvariables, udatamodule, StdCtrls, ComCtrls, Grids, DBGrids, Controls, Classes,
  ExtCtrls, Windows, Messages, SysUtils, Graphics, Forms, Dialogs,
  ufrabsinttabs, utypes, Buttons;

type
  TFrPatTables = class(TFrame)
    PatterStringBox: TGroupBox;
    RichEdit1: TRichEdit;
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    frabsinttabs2: Tfrabsinttabs;
    frabsinttabs1: Tfrabsinttabs;
    frabsinttabs3: Tfrabsinttabs;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    frabsinttabs4: Tfrabsinttabs;
    SpeedButton5: TSpeedButton;
    procedure SpeedButton5Click(Sender: TObject);
    function SaveAsTextFiles( filename : string; delim : char  ) : boolean;

    procedure FrameResize(Sender: TObject);
    procedure UpdateTables;
//    Procedure PatColsOutGrid( id, rowlength : longint;var SGrid : TstringGrid; tabnam : string);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure frabsinttabs2Resize(Sender: TObject);

  private


  public


  end;

implementation
uses urawdata, uselbuftools, uobspertools, ubpfunctions, umhs, upattables,
udaddmhs, udintout, ustringgrid, idglobal, uintstats, math, udyntools, utrends ;


{$R *.dfm}

function TFrPatTables.SaveAsTextFiles( filename : string; delim : char  ) : boolean;
var ext : string;
begin
result := false;

if not ( delim  in [ tab, ';' ] ) then exit;

if delim = tab then ext := '.txt' else ext := '.csv';

richedit1.Lines.SaveToFile( changefileext( filename + '_pattern', ext));

if not SaveStringGridToDelimited( frabsinttabs3.stringgrid1, changefileext( filename + '_CritInt', ext), delim ) then
begin
 showmessage('Error saving file:'+ changefileext( filename + '_CritInt', ext));
 exit;
end;

if not LoadStringGridFromDelimited( frabsinttabs3.stringgrid1, changefileext( filename + '_CritInt', ext), delim ) then
begin
 showmessage('Error re-loading (for testing) file:'+ changefileext( filename + '_CritInt', ext));
end;

frabsinttabs1.SaveStringGridAs( changefileext( filename + 'Times', ext), delim );

PatColsOutGrid( selectiondynintbuf[ spinvalue ], frabsinttabs1.StringGrid1, false );

frabsinttabs1.SaveStringGridAs( changefileext( filename + '_Interv', ext), delim );

//frintstats1.SaveStringGridAs( changefileext( filename + '_IStats', ext), delim );

result := true;

end;


{Procedure TFrPatTables.PatColsOutGrid( id, rowlength : longint; var SGrid : TstringGrid; tabnam : string);
var  i, j, numper, t0, rowlen :  longint;  pTab : Tppattab;
begin

pTab := patinttab;
with SGrid do
begin
  hide;
  Rowcount := nofnode( id )+1;
  colcount := rowlength+1;
  if lowercase( tabnam ) = 'intervals' then
  begin
   pTab := patinttab;
   colcount := rowlength +1;
  end;

 for i := 1 to rowcount do
 begin
   numper := inpernum( GetTabValue( pTab, rowlen, 1, i ) ); //!! 21.03.02 temporary
   t0     := getPeriodStart( numper );
   if not ( lowercase( tabnam ) = 'plocations') then t0 := 0;

   cells[ 0, i ] := inttostr( numper );
   cells[ 1, i ] := inttostr( i ) ;

   for j := 1 to colcount do
   begin
    cells[ j+1, i ] := inttostr( GetTabValue( pTab, rowlength, j, i ) - t0 );  //!! 21.03.02 temporary
   end
  end;

  show;
  toprow := 1;
end;
end;
}


procedure TFrPatTables.UpdateTables;
var id, l1, l2, diff, i : integer;
btable : t2dintegerdynarr;
pfasterdynarr, pslowerdynarr : Textendeddynarr;
pfaster, pslower  : extended;
begin
valuelist := Tstringlist.create;
l1 := 0;
l2 := 0;

if length( selectiondynintbuf ) > 0 then
begin
  id := selectiondynintbuf[ spinvalue ];

  PatUpTabs22( id );
  vpatselout.memo1patout( id, true, richedit1, xci, xprimno );

//  showmessage('Faster slower module starts; needs to be changed to interval tables');
{  New Module:
   if not DynTableTurner( vtsp.dynterminaltimes, btable ) then exit;

  if not TwoD_FasterSlowerProb( btable, pfasterdynarr, pslowerdynarr, pfaster, pslower ) then
  begin
   showmessage('Errir 1 in UpDateTables');
   exit;
  end;
  finalize( btable );
  }


//  vpatselout.memo1patout( getcurrpat, expand, richedit1, memo2 ); //!! 21.03.02 temporary
    //fviewerform.AbsPatColsOutTable( id, bp[getcurrpat]^.len, 'abslocations');
    //fviewerform.IntPatColsOutTable( id, bp[getcurrpat]^.len-1, 'intervals' );

   with frabsinttabs1 do
   begin
    groupbox1.Caption := 'Critical Interval Parameters';
    stringgrid1.Align := alclient;
    stringgrid1.RowCount := 6;
    stringgrid1.ColCount := lengthofnode( id );
    stringgrid1.Cells[ 0, 0 ] := 'CritInt';

    for i := 1 to lengthofnode( id )-1 do
     stringgrid1.Cells[ i, 0 ] := 'CI' + inttostr(i);
     
    NonTermParam2SG( id, 'p',   stringgrid1, 1 );
    NonTermParam2SG( id, 'd1',  stringgrid1, 2 );
    NonTermParam2SG( id, 'd2',  stringgrid1, 3 );
    NonTermParam2SG( id, 'cpf', stringgrid1, 4 );
    NonTermParam2SG( id, 'cpb', stringgrid1, 5 );    
   end;

 //  l1 := frabsinttabs4.top + frabsinttabs4.height;

   PatIntsStats2Grid( id, frabsinttabs4.StringGrid1 );
   frabsinttabs4.groupbox1.Caption := 'Interval Statistics';
//!   l2 := intervalstatisticsbox.top;

   diff := round( abs( l1-l2));

   {frabsinttabs1.StringGrid1.align := alClient;
   frabsinttabs2.height := diff div 2;}
   frabsinttabs2.groupbox1.Caption := 'Occurrence Times';
   frabsinttabs2.showtable( id, true );

  { frabsinttabs2.StringGrid1.align := alClient;}
   frabsinttabs3.showtable( id, false );
   frabsinttabs3.groupbox1.Caption := 'Internal Intervals';   

 end;
end;


procedure TFrPatTables.frabsinttabs2Resize(Sender: TObject);
begin
showmessage('Frabsinttabsresize');
end;

procedure TFrPatTables.FrameResize(Sender: TObject);
begin
 Updatetables;
 align := alclient;
end;

procedure TFrPatTables.SpeedButton1Click(Sender: TObject);
var x : Tsplitter;
begin
x := splitter2;
with frabsinttabs1 do
  if Visible then
  begin
   Visible := not Visible;
   x.Visible := not x.Visible;
  end
  else
  begin
   x.Visible := not x.Visible;
   Visible := not Visible;
  end;
splitter2 := x;
end;

procedure TFrPatTables.SpeedButton2Click(Sender: TObject);
var x : Tsplitter;
begin
x := splitter1;
with Frabsinttabs2 do
  if Visible then
  begin
   Visible := not Visible;
   x.Visible := not x.Visible;
  end
  else
  begin
   x.Visible := not x.Visible;
   Visible := not Visible;
  end;
splitter1 := x;
end;

procedure TFrPatTables.SpeedButton3Click(Sender: TObject);
var x : Tsplitter;
begin
x := splitter2;
with frabsinttabs3 do
 if Visible then
 begin
  Visible := not Visible;
  x.Visible := not x.Visible;
 end
 else
 begin
  x.Visible := not x.Visible;
  Visible := not Visible;
 end;
splitter2 := x;
end;

procedure TFrPatTables.SpeedButton4Click(Sender: TObject);
begin
  xci := not xci;
  vpatselout.memo1patout( selectiondynintbuf[ spinvalue ], true, richedit1, xci, false );
end;

procedure TFrPatTables.SpeedButton5Click(Sender: TObject);
begin
 xprimno := not xprimno;
 vpatselout.memo1patout( selectiondynintbuf[ spinvalue ], true, richedit1, xci, xprimno );
end;

end.

