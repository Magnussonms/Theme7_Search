unit ufrranddistchecks;

interface

uses 
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs,
  vcltee.Chart, Spin;

type
  Tfrranddistchecks = class(TFrame)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    ComboBox1: TComboBox;
    Panel4: TPanel;
    Panel3: TPanel;
    Chart4: TChart;
    Series4: TPointSeries;
    Chart1: TChart;
    PointSeries1: TPointSeries;
    Chart2: TChart;
    LineSeries1: TBarSeries;
    Series1: TBarSeries;
    BitBtn3: TBitBtn;
    Chart3: TChart;
    BarSeries1: TBarSeries;
    procedure FrameResize(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Chart1Resize(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation
uses umppcharting, umpptools, umpptsp, udynsertools, utypes, udistri, uvariables;

{$R *.dfm}

procedure Tfrranddistchecks.FrameResize(Sender: TObject);
begin
align := alclient;
panel4.Hide;
panel3.Show;
panel3.align := alclient;
chart1.Align := altop;
chart1.Height := panel3.Height div 2;
chart4.Align := alclient;

panel4.Align := alclient;
chart2.Align := altop;
chart2.Height := panel3.Height div 2;
chart3.Align := alclient;

bitbtn1.Click;
end;

procedure Tfrranddistchecks.BitBtn1Click(Sender: TObject);
var F1, F2, C : T2Dintegerdynarr; m, k : integer;
begin
try
   screen.cursor := crhourglass;

   if not Tsp2Mpp then exit;
   chart1.Series[0].Clear;
   if not MppDyn2ChartSeries( xxMPP, chart1.Series[0] ) then exit;

   if not MPPintervals2Fre( xxmpp,  F1, 1 )   then showmessage('MPPintervals2Fre failed');
   if not Fre2ChartSer( F1, chart2, 0, 0 )  then showmessage('MPPintervals2Fre failed');

   m := FreTotal( f1 );

   //Randomize MPP

   with combobox1 do
   begin
     if itemindex < 1 then exit;
     if RandomizeMPP( itemindex ) < 1 then
     begin
       showmessage('RotateMPP failed');
       exit;
     end;
    end; 

   chart4.Series[0].Clear;
   if not MppDyn2ChartSeries( xxmpp, chart4.Series[0] ) then exit;

   if not MPPintervals2Fre( xxmpp,  F2, 1)    then showmessage('MPPintervals2Fre failed');
   if not Fre2ChartSer( F2, chart2, 1, 0 )  then showmessage('MPPintervals2Fre failed');

   Fre_A_minus_B( F1, F2, C );
   if not Fre2ChartSer( C, chart3, 0, 0 )  then showmessage('MPPintervals2Fre failed');
   k := absfretotal( C );
   with chart3.Title do
   begin
    if text.count > 1 then text.Delete(1);
    Text.Add( 'Total intervals=' + inttostr( m ) +
                           '   Differences=' + inttostr( k ) +
                           '   or ' +
                           inttostr( round( (k / m) * 1000 )) + ' promille');
   end;                        

finally
   screen.cursor := crdefault;
end;     
end;

procedure Tfrranddistchecks.Chart1Resize(Sender: TObject);
begin
// chart1.Align := alleft;
// chart4.align := alclient;
end;

procedure Tfrranddistchecks.BitBtn3Click(Sender: TObject);
begin
 if panel3.visible then
 begin
  panel3.Hide;
  panel4.show
 end
 else
 begin
  panel3.show;
  panel4.Hide;
 end
end;

end.
