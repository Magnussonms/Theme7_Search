unit ufindepsasexons;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart;

type
  Tfindepsasexons = class(TForm)
    Chart1: TChart;
    Series1: TLineSeries;
    procedure FormShow(Sender: TObject);
    function pat2genechart( id : integer ): boolean;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  findepsasexons: Tfindepsasexons;

implementation
uses uselbuftools, ubpfunctions, udaddmhs, utypes, umhs, uvariables;

Procedure Traverse(   p : branch );
begin
if p <> nil then
 with p^ do
 begin

 { if (not primitive) and indep then ......
  begin

  end; }

  Traverse( left );
  Traverse( right );

 end;
end;

function Tfindepsasexons.pat2genechart( id : integer ): boolean;
var i, j : integer;  x : integer;
begin
with chart1, vmhs do
begin
  series[0].clear;

  leftAxis.automatic := false;

  series[0].xvalues.order     := loNone;
  series[0].yvalues.order     := loNone;


  leftAxis.maximum := nOfNode(id ) + 1;
  leftAxis.minimum := -1;

  patuptabs22( id );

  for i := 0 to high( dynterms ) do
  with series[0] do
  begin

   addnullxy( 0, i );

   for j := 0 to high( dynterms[ i ] ) do
   begin
    x := dynterms[ i, j ] - dynterms[ i, 0 ];
    addxy( x, i ) ;
   end;

  end;

  update;
end;

end;


{$R *.dfm}

procedure Tfindepsasexons.FormShow(Sender: TObject);
begin
 if assigned( vmhs ) then
  if not pat2genechart( selectiondynintbuf[ spinvalue ] ) then exit;;
end;

end.
