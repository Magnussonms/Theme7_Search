unit ufastaplot;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, StdCtrls, Buttons,
  vcltee.Series,
  utypes, ComCtrls;

const

  bases : string[7] = 'ACGT *#';

  basecolors: array[1..7] of tcolor = (clred, clblue, clyellow, clgreen, clwhite, clblack, claqua );

type


  Tffastaplot = class(TForm)
    Chart1: TChart;
    Series1: TPointSeries;
    BitBtn1: TBitBtn;
    RichEdit1: TRichEdit;
    procedure BitBtn1Click(Sender: TObject);
    function ShowFasta : boolean ;
    function Segments2Fasta : boolean;
    function Data2FastaArr : boolean;

  private
    { Private declarations }
  public
    fastaarr : array of char;

  end;

var
  ffastaplot: Tffastaplot;

implementation
uses ubpfunctions, uselbuftools, uobspertools, umpmtfunctions, uvariables, udintout,
idglobal, udatamodule, usernew, urawdata, usegments;

{$R *.dfm}

function Tffastaplot.Data2FastaArr : boolean;
var i, j, k, len : integer;  strdummy : string;
begin
 result := false;

 len := getPeriodEnd(1)+1;
 setlength( fastaarr, len);

 for i := 1 to nprim do
 with bp[i]^ do
 if n > 0 then
  for j := 1 to n do
  begin
    k := serT( b_ser, j )+1 ;
    if InPerNum( k ) = 1 then
      if length( EventTypeList[i-1] ) = 1 then
      begin
       strdummy := uppercase( EventTypeList[i-1] );
       fastaarr[ k-1 ] := strdummy[1];
      end;
  end;
  
  result := true;
end;



function Tffastaplot.ShowFasta : boolean ;
var i, j, linelen : integer;
begin
screen.cursor := crhourglass;
result := false;
randomize;
try
 linelen := 200;
 with chart1 do
  with series1 do
  begin
  
   coloreachpoint := true;

   for i := 0 to high( fastaarr ) do
    if pos( fastaarr[i], bases ) > 0 then 
     addxy( (i mod linelen), ((i div linelen) * linelen), '', basecolors[ pos( fastaarr[i], bases )]);

   result := true;

  end;
   finally
   screen.cursor := crdefault;
  end;
end;
      
function Tffastaplot.Segments2Fasta : boolean;
var i, j : integer;w : char;
begin
result := false;
w := ' ';
for i := 0 to high( descriptarr ) do
with descriptarr[i] do
begin
 if w = ' ' then w := '*' else w := ' ';
 for j := start to stop do fastaarr[ j ] := w;
end;
result := true;
end;    

procedure Tffastaplot.BitBtn1Click(Sender: TObject);
var i, k, currid  : integer; c : char;
begin
with dm do
 if basetable.active and (not basetable.IsEmpty) then
 begin

  vpatselout.memo1patoutnew05( selectiondynintbuf[ spinvalue ], true, true, richedit1 );
   for i := 0 to richedit1.lines.count-1 do
    richedit1.Lines[i] := uppercase(richedit1.Lines[i]);

  if not Data2FastaArr then exit;

  if SegmentsFileToDescriptarr( dm.basetable.fieldbyname('DATANAME').asstring ) then
  begin

     if Segments2Doubleser then 

     showmessage('Segment corssings= ' + inttostr( TimeHookedDouble( selectiondynintbuf[ spinvalue ], doubleser )));

    Segments2Fasta;

  end;
 end;

c := '#';
currid := selectiondynintbuf[ spinvalue ];
//with vtsp do
with bp[ currid ]^ do
for i := 1 to n do
begin
  //if c = ' ' then c := '*' else c := ' ';
  for k := sert( b_ser, i ) to sert( e_ser, i ) do
   if k <= length( fastaarr ) then fastaarr[ k ] := c;
end;

if not ShowFasta then showmessage('Error showing fasta string');

end;

end.


