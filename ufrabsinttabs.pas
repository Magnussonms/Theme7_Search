unit ufrabsinttabs;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  utypes, Grids, StdCtrls;

type
  Tfrabsinttabs = class(TFrame)
    GroupBox1: TGroupBox;
    StringGrid1: TStringGrid;

   procedure SaveStringGridAs( filename : string; delim : char );

   procedure ShowTable( id : integer; abs : boolean );
{    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);}
   procedure SortIntarr;
   procedure StringGrid1DblClick(Sender:  TObject);
   procedure SortedArr2FreTab;
    procedure StringGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    intarr : Tpattab;
    nvals  : integer;
    F : array[1..2] of tpattab;
    ndiff : integer;
  public
    { Public declarations }
  end;

//   Procedure PatColsOutGridxx( id : longint; var SGrid : TstringGrid; abs : boolean);

implementation
uses uvariables, uobspertools, ubpfunctions, udaddmhs, {umychartform1,}
ustringgrid, Clipbrd , umychartform1, umhs, upattables;

{$R *.dfm}

procedure Tfrabsinttabs.SaveStringGridAs( filename : string; delim : char );
begin
    SaveStringGrid2DelimText( stringgrid1, filename, delim );
end;


procedure Tfrabsinttabs.ShowTable( id : integer; abs : boolean );
begin
stringgrid1.align := alclient;
PatColsOutGrid( id, Stringgrid1, abs );
Stringgrid1.Show;
end;

(*
Procedure PatColsOutGridxx( id : longint; var SGrid : TstringGrid; abs : boolean);
var  i, j, numper, t0, rlen, noccs :  longint;  ptab : Tppattab; prefix : string;
begin

SGrid.hide;

rlen := LengthOfNode(id);

noccs := nofnode( id );

sgrid.RowCount := noccs;

if abs then ptab := patabstab else ptab := patinttab;

if not abs then rlen  := rlen -1;

with sgrid do
begin

 RowCount := noccs +1;
 ColCount := rlen + 2;

 if abs then prefix := 'L' else prefix := 'I';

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

sgrid.show;
end;
*)

procedure Tfrabsinttabs.SortIntarr;
var
   J, K      : longint;
   ThisValue : longint;                                    {Mod. #1}
begin
{writeln('Begin SortB:  NB=' + int2str( NB ));}         {Mod. #3}
   if Nvals <= 1 then exit;                             {Mod. #2}
   for J := 2 to Nvals do
      begin
         ThisValue := intarr[J];
         K := J - 1;
         while (K > 0) and (ThisValue < intarr[K]) do            {Mod. #4}
            begin
               intarr[K + 1] := intarr[K];
               K := K - 1
            end;
         intarr[K + 1] := ThisValue
      end;
{writeln( int2str(NB) + ' entries sorted')}                    {Mod. #3}
end;


procedure Tfrabsinttabs.SortedArr2FreTab;
var i, v, n : longint;
begin

ndiff := 0;

if nvals > 0 then
begin

 SortIntarr;

 fillchar( F, sizeof(F), 0 );

v  := -intarr[1]; 

 for i := 1 to nvals do
   if IntArr[ i ] <> v then
   begin
     inc( ndiff );
     v := IntArr[ i ];
     F[ 1, ndiff ] := v;
     F[ 2, ndiff ] := 1;
   end
   else inc( F[ 2, ndiff ] );

end;

end;

procedure Tfrabsinttabs.StringGrid1DblClick(Sender: TObject);
var i : integer;
begin

exit;

with sender as tstringgrid do
with stringgrid1 do
begin
// showmessage( cells[ col, 0 ] );

 nvals := 0;
 with stringgrid1 do
 for i := 1 to rowcount-1 do
 begin
  if trim( cells[ col, i ] ) <> '' then
  begin
   inc( nvals );
   intarr[ nvals ] := strtoint( cells[ col, i ] );
  end;
 end;

 with mychartform1 do
 begin
  dbchart1.series[0].clear;
  dbchart1.Title.text[0] := cells[ col, 0 ] + '  not sorted';
  for i := 1 to nvals do
   dbchart1.series[0].AddXY( i, intarr[i], '', clblue );

  dbchart1.Update;
 end;

 SortedArr2FreTab;
 with mychartform1 do
 begin
  dbchart2.series[0].clear;
  dbchart2.Title.Text[0] := cells[ col, 0 ] ;
  for i := 1 to ndiff do
   dbchart2.series[0].AddXY( F[ 1, i ], F[ 2, i ], '', clblue );

  dbchart1.Update;
 end;

 mychartform1 := TMyChartForm1(self);
  mychartform1.showmodal;
  mychartform1.Release;

 end;
end;

procedure Tfrabsinttabs.StringGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  x,y                     : Integer;
  Left_cell,Right_cell    : Integer;
  Bottom_cell, Top_cell   : Integer;
  Text2copy               : WideString;
  Selection               : TGridRect;

  begin

  if (Shift = [ssCtrl]) and ((Key = ord('a')) or (Key = ord('A'))) then
  begin
       Selection.Left := 0;
       Selection.Top := 0;
       Selection.Right :=tstringgrid(sender).colcount-1;
       Selection.Bottom := tstringgrid(sender).Rowcount-1;

     tstringgrid(sender).Selection  := Selection;
  end;

  //
  if (Shift = [ssCtrl]) and ((Key = ord('c')) or (Key = ord('C'))) then
  begin

     Left_cell   := tstringgrid(sender).Selection.Left;
     Right_cell  := tstringgrid(sender).Selection.Right;
     Top_cell    := tstringgrid(sender).Selection.Top;
     Bottom_cell := tstringgrid(sender).Selection.Bottom;
     Text2copy := '';


     for y := Top_cell to Bottom_cell do begin
        for x := Left_cell to Right_cell do begin
           if x = Left_cell then //Starting a line
              Text2copy := Text2copy + tstringgrid(sender).Cells[x,y]
           else
              Text2copy := Text2copy + #09 + tstringgrid(sender).Cells[x,y];
        end;
        Text2copy := Text2copy + #13#10; //Ending a line
     end;

     Clipboard.AsText := Text2copy;
  end;

end;

end.
