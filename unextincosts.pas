unit unextincosts;

interface

uses types, Data.DB, VCLTee.TeEngine,
  System.Classes, Vcl.Controls, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart,
  VCLTee.DBChart,

  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, Vcl.Graphics,
  Vcl.Forms, Vcl.Dialogs, VCLTee.Series, Vcl.StdCtrls, Vcl.Buttons;

type
  Tfnextincosts = class(TForm)
    DBChart1: TDBChart;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    Series1: TLineSeries;
    DBChart2: TDBChart;
    Splitter1: TSplitter;
    Series4: TLineSeries;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fnextincosts: Tfnextincosts;

  nextinarr, rannextinarr : array[0..2] of Tdoubledynarray;

  randomdata : boolean;


implementation
uses udynlists, udyncounters, udynstats, math, udynsort;

{$R *.dfm}

procedure Tfnextincosts.BitBtn1Click(Sender: TObject);
var i : integer; px, lastp, crit : double; xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended; w : tdoubledynarray;
begin

if length( nextinarr ) = 0 then exit;

 crit := nextinarr[ 2, 0 ];

  with DBChart1 do
   begin
     title.Text[0] := 'Real Data';

     for i := 0 to seriescount-1 do series[0].Clear;

     CopyDoubleList2List( arrayaddition2( nextinarr[ 1 ], -crit ), w );

     SorTDoubleDynArrayOrder( w, 0 );

     for i := 0 to High( w ) do
     begin

         {px    := nextinarr[ 0, i ];
         lastp := nextinarr[ 1, i ];
         crit  := nextinarr[ 2, i ];}

         series1.addxy( i, w[ i ] );

     end;
   end;

  with DBChart2 do
   begin
     title.Text[0] := 'Random Data';

     for i := 0 to seriescount-1 do series[0].Clear;

     CopyDoubleList2List( arrayaddition2( rannextinarr[ 1 ], -crit ), w );

     SorTDoubleDynArrayOrder( w, 0 );

     for i := 0 to High( w ) do
     begin

         {px    := rannextinarr[ 0, i ];
         lastp := rannextinarr[ 1, i ];
         crit  := rannextinarr[ 2, i ]; }

         series4.addxy( i, w[ i ] );

     end;
   end;


 if not DynArrayStats( arrayaddition2( nextinarr[ 1 ], -crit ), xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval ) then exit;

 CopyDoubleList2List( arrayaddition2( nextinarr[ 1 ], -crit ), w );

 SorTDoubleDynArrayOrder( w, 0 );

end;


end.
