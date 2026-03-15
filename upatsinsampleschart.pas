unit upatsinsampleschart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, vcltee.DbChart, vcltee.Series, StdCtrls, Buttons;

const

 mybackcolors : array[0..1] of Tcolor = ( clwhite, clblack );

type
  Tfpatsinsampleschart = class(TFrame)
    ListBoxLeft: TListBox;
    ListBoxRight: TListBox;
    SplitterLeft: TSplitter;
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    SplitterRight: TSplitter;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    Chart1: TChart;
    Series1: TPointSeries;
    Series2: TPointSeries;
    Series3: TPointSeries;
    Series4: TLineSeries;
    Series5: TLineSeries;
    Series6: TPointSeries;
    Series7: TLineSeries;
    Series8: TLineSeries;
    Series9: TLineSeries;
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FrameResize(Sender: TObject);
    function PatPlot( id : longint ) : boolean;
    function PatInstancePlot( id : longint ) : boolean;
    function PacketInstanceGraph( chart : tchart; id : longint; showassoc : boolean ) : boolean;
    function PacketGraph( chart : tchart; Qid : longint; showassoc : boolean) : boolean;
    function ShowGraph : boolean;
    function ResetChartColors( chart : tchart ): boolean;
    
  private
    
  public

    graphindex : byte;

    h_gridindex : byte;

    backindex   : byte;

 end;

var


    slidepanelcolor, slideaxiscolor  : tcolor;

implementation
uses uselbuftools, umpmtfunctions, uobspertools, ubpfunctions, uvariables,
udstring, utestassociates, upackettools, udynlists, math, usertools, utypes,
upatout, udpatout, types,
  Main;

{$R *.dfm}

function SwitchBlackWhite( color : tcolor ): tcolor;
begin
result := color;
if ( color <> clwhite ) and ( color <> clblack ) then exit;
try

 if color = clwhite
  then result := clblack
  else result := clwhite;

except
 exit
end;
end;

function Tfpatsinsampleschart.ResetChartColors( chart : tchart ): boolean;
var i, j :integer; xcolor : tcolor;
begin
{result := true;
if color = mybackcolors[ backindex ] then exit; }
result := false;
try

with chart do
begin

  color := mybackcolors[ backindex ];

  title.Color := SwitchBlackWhite( color );

  title.Font.Color := SwitchBlackWhite( Color );
  
  axes.Left.Axis.Color   := SwitchBlackWhite( color );
  axes.Bottom.Axis.Color := SwitchBlackWhite( Color );

  axes.Left.ticks.Color   := SwitchBlackWhite( Color );
  axes.Bottom.ticks.Color := SwitchBlackWhite( Color );

  axes.Left.LabelsFont.Color   := SwitchBlackWhite( Color );
  axes.bottom.LabelsFont.Color := SwitchBlackWhite( Color );

  with leftaxis do
  begin
  
   {for i := 0 to items.count-1 do
    with items[i].Font do
     color := SwitchBlackWhite( chart.color );}

   title.Font.color := SwitchBlackWhite( chart.color );

  end;

  update;
  refresh;   
  repaint;

end;      
except
 exit
end;
result := true;
end;

function Tfpatsinsampleschart.PatPlot( id : longint ) : boolean;
var  i, j, ix, numper, val, t_first, rlen, noccs :  longint; s, w : string; list : tstringlist;
begin
result := false;
try

//if not assigned( vtsp ) then exit;

rlen := LengthOfNode(id);

noccs := nofnode( id );

PatUpTabs22(id);


with chart1 do
begin

  PatEleString( true, id, false, false, w );
  ix := canvas.textwidth( 's' );
  ix := width div ix;
  list := tstringlist.Create;
  if not StringToCritList( w, round( ix * 0.95 ), list ) then exit;
  Title.Text.Assign(list);
  freeandnil( list );

  LeftAxis.Title.Caption := 'Sample';

  for i := 0 to seriescount-1 do series[i].clear;

  for i := 1 to noccs do
  begin

   numper := inpernum( GetTabValue( patinttab, rlen, 1, i ) );

   t_first := getPeriodStart( numper );

   for j := 2 to rlen-1 do
   begin
    val := GetTabValue( patinttab, rlen, j, i ) - t_first ;
    series[0].AddXY( val, numper, '', clyellow );
   end;

   update;

   val := GetTabValue( patinttab, rlen, rlen, i ) - t_first ;
   series[1].AddXY( val, numper, '', clred );

   update;

   val := GetTabValue( patinttab, rlen, 1, i ) - t_first ;
   series[1].AddXY( val, numper, '', claqua );

   update;

 end;
end;
except
 exit
end;
result := true;
end;

function Tfpatsinsampleschart.PatInstancePlot( id : longint ) : boolean;
var  i, j, ix, numper, val, t_first, rlen, noccs :  longint; s, w : string; list : tstringlist;
begin
result := false;
val := 0;
try

//  if not assigned( vtsp ) then exit;
  if GetNPeriods > 1 then
  begin
    showmessage('More than one periods in file -- chart not possible.');
    exit;
  end;

  rlen := LengthOfNode(id);

  noccs := nofnode( id );

  if noccs < 1 then exit;

  PatUpTabs22(id);

  with chart1 do
  begin

       PatEleString( true, id, false, false, w );
       ix := canvas.textwidth( 's' );
       ix := width div ix;
       list := tstringlist.Create;
       if not StringToCritList( w, round( ix * 0.95 ), list ) then exit;
       Title.Text.Assign(list);
       freeandnil( list );

       LeftAxis.Title.Caption := 'Pattern Instances';

       for i := 0 to seriescount-1 do series[i].clear;

      // Set leftaxis:
       with LeftAxis do
       begin
           Items.clear;
           Title.Caption := 'Pattern Instances';
           title.show;
           Automatic          := false;
           AutomaticMaximum   := false;
           AutomaticMinimum   := false;
           MinorTicks.Visible := False;
           TicksInner.Visible := False;
           Labels             := true;
           leftaxis.Maximum   := noccs+ 0.5;
           leftaxis.Minimum   := 0.5;
           axis.Color         := grid.Color;

          { for i := 1 to noccs do
           begin
             items.add( i, inttostr( i ));
             items[ i-1 ].font.style := [ fsbold ];
             items[ i-1 ].Font.Color := SwitchBlackWhite( chart1.color );
             items[ i-1 ].Font.size  := font.Size + 4;
           end; }
           
       end;

       with axes.Bottom do
       begin
        axis.color := grid.Color;
       end;

       with series[ 0 ] as tpointseries do
       with pointer do
       begin
         Style := pstriangle;
         HorizSize := 6;
         VertSize := 8;
         LinePen.Width := 4;
       end;

       with series4 do
       begin
        clear;
        Color := clblue;
        XValues.Order := loNone;
        LinePen.Width := 8;
       end;

      // draw pattern instances:
      for i := 1 to noccs do
      begin

       // numper := vtsp.inpernum( GetTabValue( patinttab, rlen, 1, i ) );

       t_first := GetTabValue( patinttab, rlen, 1, i );

       for j := 1 to rlen do
       begin
        val := GetTabValue( patinttab, rlen, j, i ) - t_first ;
        series[ 0 ].AddXY( val, i + 0.25, '', clblue );
        series[ 3 ].AddXY( val, i, '' );
        series[ 3 ].AddXY( val, i + 0.25, '' );
        series[ 3 ].AddXY( val, i, '' );
       end;
        series[ 3 ].AddNullXY( val, i, '' );

       update;

     end;
  end; // end chart

except
 exit
end;
result := true;
end;



function Tfpatsinsampleschart.PacketInstanceGraph( chart : tchart; id : longint; showassoc : boolean ) : boolean;
var  i, j, ix, numper, val, t_first, rlen, noccs, L1, L2, np, AssocId, k, kx, xposneg, zw :  integer;
Qprepost : tintpair;
 SubSer : Tintegerdynarray;  s, w : string; list : tstringlist;
r : double;
begin
result := false;

xposneg := 0;

try

  {if not assigned( posnegassociates ) then exit;

  if ( length( posnegassociates[ id-1 ] ) = 0 ) then exit;

  if not GetQPrePost( id, Qprepost, true ) then exit;

  listboxleft.Clear;
  listboxright.Clear;

  if not QAssociatesToItems( id,  1, listboxleft.items ) then exit;
  if not QAssociatesToItems( id, -1, listboxright.items ) then exit;

  listboxleft.hide;
  listboxright.hide;

//  if not assigned( vtsp ) then exit;
  if GetNPeriods > 1 then
  begin
    showmessage('More than one period in file -- chart not possible at this time.');
    exit;
  end;

  rlen := LengthOfNode(id);

  noccs := NofNode( id );

  PatUpTabs(id);

  with chart do
  begin

    PatEleString( true, id, false, false, w );
    ix := canvas.textwidth( 's' );
    ix := width div ix;
    list := tstringlist.Create;
    if not StringToCritList( w, round( ix * 0.95 ), list ) then exit;
    Title.Text.Assign(list);
    freeandnil( list );

     title.Text.Add( '( Pre=' + inttostr( qprepost[1] ) + '  Post=' + inttostr( qprepost[2]) + ' )');

    // Set leftaxis :
     with Axes.left do
     begin
         Items.clear;
         Title.Caption := 'Packet and Associates';
         title.hide;
         Automatic          := false;
         AutomaticMaximum   := false;
         AutomaticMinimum   := false;
         //leftaxis.LabelsAlign        := alOpposite;
         Maximum            := noccs * ( listboxleft.Count + 1 );
         Minimum            := -0.5;
         //Axis.Width         := 1;
         Increment          := 1;
         Inverted           := false;
         MinorTicks.Visible := False;
         TicksInner.Visible := False;
         Labels             := true;
         axis.Color         := grid.Color;
        end;

       try
        k := 0;
        for i := 0 to noccs-1 do // set the axis labels
        with  LeftAxis do
        begin
        
         Items.Add( k, inttostr( i+1 ) );
         Items[k].Font.Style := [fsbold];
         Items[k].Font.size  := Items[k].Font.size + 4;
         Items[k].Font.color := SwitchBlackWhite( chart1.color );

         inc( k );

         for j := 0 to listboxleft.count -1 do
         begin
           LeftAxis.Items.Add( k, listboxleft.Items[ j ] );
           Items[k].Font.Style := [];
           Items[k].Font.color := SwitchBlackWhite( chart1.color );
           inc( k );
          end;

        end;
       except
        exit
    end;
    // End set left axis

     with axes.Bottom do
     begin
       axis.Color := grid.Color;
     end;

    // set series parameters:
     for i := 0 to seriescount-1 do series[i].clear;

     with series[ 5 ] as tpointseries do
     with pointer do
     begin
       Style := psrectangle;
       HorizSize := 6;
       VertSize := 8;
       LinePen.Width := 4;
     end;

     with series[ 2 ] as tpointseries do
     with pointer do
     begin
      Style     := psrectangle;
      HorizSize := 2;
      VertSize  := 4;
      Color     := clyellow;
     end;

     with series[ 1 ] as tpointseries do  // associate
     with pointer do
     begin
      Style     := psrectangle;
      HorizSize := 3;
      VertSize  := 3;
      Color     := clyellow;
     end;

     with series[ 3 ] as tlineseries do // pre- & post zones
     with pointer do
     begin
      clear;
      Color := clgreen;
      XValues.Order := loNone;
      LinePen.Width := 2;
     end;

     with series[ 4 ] as tlineseries do // pattern 
     begin
      clear;
      Color := clblue;
      XValues.Order := loNone;
      LinePen.Width := series4.LinePen.Width + 2;
     end;

    // -------------------------------------------------------------------
    // Start Drawing
  try
    k := 0;
    for i := 1 to noccs do
    begin

       t_first := GetTabValue( patinttab, rlen, 1, i );

       // pattern instance with zones:
       for j := 1 to rlen do
       begin

          val := GetTabValue( patinttab, rlen, j, i ) - t_first ;

          // Draw pattern:
          with series[ 4 ] do
          begin
           series[ 5 ].AddXY( val, k + 0.30, '', clblue );
           AddXY( val, k, '' );
           if ( j = 1 ) and ( h_gridindex = 0 ) 
            then AddXY( val, k + 0.3, inttostr( val ))
            else AddXY( val, k + 0.3 );
           AddXY( val, k + 0.3, '' );
           AddXY( val, k, '' );
          end;

          //Draw Pre and Post zones:
          if j = 1 then
          with series[ 3 ] do
          begin
           color := clgreen;
           L1  := val - qprepost[1];
           AddXY( L1, k, '' );
           if h_gridindex = 0
            then AddXY( L1, k + 0.20, inttostr( L1 ))
            else AddXY( L1, k + 0.20 );
           AddXY( L1, k, '' );
           AddXY( val, k, '' );
           AddNullXY( val, k, '' );
           //series[ 2 ].AddXY( L1, k + 0.20, '', clgreen );
          end;

          if j = rlen then
          with series[ 3 ] do
          begin
           color := clgreen;
           L2  := val + qprepost[2];
           AddXY( val, k, '' );
           AddXY( L2, k, '' );
           if h_gridindex = 0
            then AddXY( L2, k + 0.20, inttostr( L2 ))
            else AddXY( L2, k + 0.20 );
           AddXY( L2, k, '' );
           AddNullXY( L2, k, '' );
           //series[ 2 ].AddXY( L2, k + 0.20, '', clgreen );
          end;
          // end pre and post zones

       end; // len

       series[ 4 ].AddNullXY( val, k, '' );

       // add associates of current pattern/packet instance
       if showassoc then
       for ix := 0 to high( posnegassociates[ id-1 ] ) do
       begin

           AssocId := absint( posnegassociates[ id-1, ix, 0 ] );

           if associd <= 0 then
            showmessage('associd <= 0');

           Np := NpointsInInterval( bp[ AssocId ]^.b_ser, L1 + t_first, L2 + t_first );

           if not GetPointsInInterval( bp[ AssocId ]^.b_ser, L1 + t_first, L2 + t_first, SubSer ) then exit;

           if not np = length( SubSer ) then exit;

           inc( k );  // new associate series added
           for kx := 0 to high( SubSer ) do
             series[ 1 ].AddXY( SubSer[ kx ] - t_first, k );

        end;

      inc( k );

      update;

    end; // noccs
  except
   exit
  end;   
  end; }
except
 exit
end;
result := true;
end;


function Tfpatsinsampleschart.PacketGraph( chart : tchart; Qid : longint; showassoc : boolean ) : boolean;
var  i, j, ix, numper, val, {t_first, } rlen, noccs, L1, L2, np, AssocId, k, kx, xposneg, zw, dpre, dpost :  integer;
ninside, noutside, packettotdur, first_L1, last_L2 : integer;
Qprepost : tintpair;
 SubSer : Tintegerdynarray;  s, w : string; list : tstringlist;
r : double;
begin
result := false;

xposneg := 0;

try

  (*
  if not assigned( posnegassociates ) then exit;

  if ( length( posnegassociates[ qid-1 ] ) = 0 ) then exit;

  if not GetQPrePost( Qid, Qprepost, true ) then exit;

  listboxleft.Clear;
  listboxright.Clear;

  if not QAssociatesToItems( Qid,  1, listboxleft.items ) then exit;
  if not QAssociatesToItems( Qid, -1, listboxright.items ) then exit;

  listboxleft.hide;
  listboxright.hide;

//  if not assigned( vtsp ) then exit;
  if GetNPeriods > 1 then
  begin
    showmessage('More than one period in file -- chart not possible at this time.');
    exit;
  end;

  rlen := LengthOfNode(Qid);

  noccs := NofNode( Qid );

  PatUpTabs(Qid);

  with chart do
  begin

     PatEleString( true, Qid, false, false, w );
     ix := canvas.textwidth( 's' );
     ix := width div ix;
     list := tstringlist.Create;
     if not StringToCritList( w, round( ix * 0.95 ), list ) then exit;
     Title.Text.Assign(list);
     freeandnil( list );

     //title.Caption := 'Packet Graph'  ;
     title.Text.Add( '( Pre=' + inttostr( qprepost[1] ) + '  Post=' + inttostr( qprepost[2]) + ' )');

     axes.bottom.Automatic := true;

    // Set leftaxis :
     with Axes.left do
     begin
         Items.clear;
         Title.Caption := 'Packet and Associates';
         title.hide;
         Automatic          := false;
         AutomaticMaximum   := false;
         AutomaticMinimum   := false;
         //leftaxis.LabelsAlign        := alOpposite;
         Minimum            := -0.5;
         Maximum            := listboxleft.Count + 1;
         //Axis.Width         := 1;
         Increment          := 1;
         Inverted           := false;
         MinorTicks.Visible := False;
         TicksInner.Visible := False;
         Labels             := true;
         axis.Color         := grid.Color;
        end;

       try
        k := 0;
        for i := 0 to 0 do // set the axis labels
        with  LeftAxis do
        begin
        
         Items.Add( k, {inttostr( i+1 )} 'Packet-Base ' );
         Items[k].Font.Style := [fsbold];
         Items[k].Font.size  := Items[k].Font.size + 4;
         Items[k].Font.color := SwitchBlackWhite( chart1.color );

         inc( k );

         for j := 0 to listboxleft.count -1 do
         begin
           LeftAxis.Items.Add( k, listboxleft.Items[ j ] );
           Items[k].Font.Style := [];
           Items[k].Font.color := SwitchBlackWhite( chart1.color );
           inc( k );
          end;

        end;
       except
        exit
    end;
    // End set left axis

//    with vtsp do
     with axes.Bottom do
     begin
       axis.Color := grid.Color;
       //leftaxis.LabelsAlign        := alOpposite;

     end;

    // set series parameters:
     for i := 0 to seriescount-1 do series[i].clear;

     with series[ 5 ] as tpointseries do
     with pointer do
     begin
       Style := psrectangle;
       HorizSize := 3;
       VertSize := 4;
       LinePen.Width := 2;
     end;

     with series[ 1 ] as tpointseries do  // associate
     with pointer do
     begin
      Style     := psrectangle;
      HorizSize := 2;
      VertSize  := 2;
      Color     := clyellow
     end;

     with series[ 2 ] as tpointseries do
     with pointer do
     begin
      Style     := psrectangle;
      HorizSize := 2;
      VertSize  := 2;
      Color     := clyellow;
     end;

     with series[ 3 ] as tlineseries do // pre- & post zones
     with pointer do
     begin
      clear;
      Color := clgreen;
      XValues.Order := loNone;
      LinePen.Width := 2;
     end;

     with series[ 4 ] as tlineseries do // pattern
     begin
      clear;
      Color := clblue;
      XValues.Order := loNone;
      LinePen.Width := 2;
     end;

     with series[ 6 ] as tlineseries do // pattern
     begin
      clear;
      Color         := clgreen;
      Linepen.width := 4;
      XValues.Order := loNone;
     end;

     {with series[ 7 ] as tlineseries do // obs period limits
     begin
      clear;
      Color         := clred;
      LinePen.Width := 2;
      with axes, vtsp do
      begin
       addxy( getPeriodStart(1)-5, left.Minimum );
       addxy( getPeriodStart(1)-5, left.Maximum );

       addnullxy( getPeriodStart(1)-5, left.Maximum );

       addxy( getPeriodEnd( getnperiods ) + 5, left.Minimum+1 );
       addxy( getPeriodEnd( getnperiods ) + 5, left.Maximum-1 );
      end;
     end; }

     with series[ 8 ] as tlineseries do
     begin
       color := clyellow;
       LinePen.Width := 2;
       with pointer do
       begin
        clear;
        Color     := clyellow;
       end;
      XValues.Order := loNone;
     end;

    // -------------------------------------------------------------------
    // Start Drawing

  try
    packettotdur := 0;
    k := 0;
    for i := 1 to noccs do
    begin

       // pattern instances with zones:
       for j := 1 to rlen do
       begin

          val := GetTabValue( patinttab, rlen, j, i ) {- t_first} ;

          // Draw pattern:
          with series[ 4 ] do
          begin
           series[ 5 ].AddXY( val, k + 0.30, '', clblue );
           AddXY( val, k, '' );
           AddXY( val, k + 0.3, '' );
           AddXY( val, k, '' );
          end;

          //Draw Pre and Post zones:
          if j = 1 then
          with series[ 3 ] do
          begin
           color := clgreen;
           L1  := val - qprepost[1];
           AddXY( L1, k, '' );
           if h_gridindex = 0
            then AddXY( L1, k + 0.20, inttostr( L1 ) )
            else AddXY( L1, k + 0.20 );
           AddXY( L1, k, '' );
           AddXY( val, k, '' );
           AddNullXY( val, k, '' );
           //series[ 2 ].AddXY( L1, k + 0.20, '', clgreen );
          end;

          if j = rlen then
          with series[ 3 ] do
          begin
           color := clgreen;
           L2  := val + qprepost[2];
           AddXY( val, k, '' );
           AddXY( L2, k, '' );
           if h_gridindex = 0
            then AddXY( L2, k + 0.20, inttostr( L2 ) )
            else AddXY( L2, k + 0.20 );
           AddXY( L2, k, '' );
           AddNullXY( L2, k, '' );
           //series[ 2 ].AddXY( L2, k + 0.20, '', clgreen );
          end;
          // end pre and post zones

       end; // len   

       if i = 1     then first_L1 := L1;
       if i = noccs then last_L2 := L2;

       inc( packettotdur, L2 - L1 );

       series[ 4 ].AddNullXY( val, k, '' );

      end; // noccs;

      ninside  := 0;
      noutside := 0;
     // add associates of current pattern/packet instance
      if showassoc then
      for ix := 0 to high( posnegassociates[ Qid-1 ] ) do
      begin

           AssocId := absint( posnegassociates[ Qid-1, ix, 0 ] );

           if associd <= 0 then
            showmessage('associd <= 0');

           dpre  := posnegassociates[ Qid-1, ix, 1 ];
           dpost := posnegassociates[ Qid-1, ix, 2 ];   

           inc( k );  // new associate series added

           finalize( subser );
           if not SubSerInPacket( Qid, bp[ associd ]^.b_ser, dpre, dpost, subser ) then exit;

           if not ( length( subser ) > 0 ) then exit;

           with bp[ Qid ]^ do
           for kx := 1 to nofnode( Qid ) do
           begin
             series[ 6 ].AddXY( sert( b_ser, kx ) - dpre, k, '' );
             series[ 6 ].AddXY( sert( e_ser, kx ) + dpost, k, '' );
             series[ 6 ].AddNullXY( sert( e_ser, kx ) + dpost, k, '' );
           end;         

           with bp[ associd ]^ do
           begin

             for kx := 1 to nofnode( associd ) do
             begin
              //if InIntegerDynList( subser, sert( b_ser, kx ) ) = -1 then
              series[ 8 ].AddXY( sert( b_ser, kx ), k, '');
              series[ 8 ].AddXY( sert( e_ser, kx ), k, '');
              series[ 8 ].AddNullXY( sert( e_ser, kx ), k, '');
             end;
               
           end;    

           {for kx := 0 to high( SubSer ) do
             series[ 8 ].AddXY( SubSer[ kx ] , k, '', clred ); }

        end;

      //inc( k );

      update;

  except
   exit
  end;   
  end;
  *)
except
 exit
end;
//showmessage('obstime=' + inttostr( vtsp.fGetObsTime ) );
//showmessage('L1 to L2 time=' + inttostr( last_L2 - first_L1 ) );
//showmessage('packettotdur=' + inttostr( packettotdur ) );
//showmessage('point ratio=' + floattostr( ninside / (noutside + ninside ) ) + '  time ratio=' + floattostr( packettotdur / (last_L2 - first_L1) ) );
result := true;
end;



procedure Tfpatsinsampleschart.FrameResize(Sender: TObject);
begin

 speedbutton3.Caption := #8;
 //speedbutton3.Click;
 speedbutton1.Hide;
// speedbutton2.Hide;
 listboxleft.Hide;
 listboxright.Hide;
 splitterleft.Hide;

 slidepanelcolor := clblack;
 slideaxiscolor  := chart1.Axes.Left.Grid.Color;

end;

procedure Tfpatsinsampleschart.SpeedButton1Click(Sender: TObject);
begin
 splitterleft.visible := not splitterleft.visible;
 listboxleft.visible  := not listboxleft.visible; 
end;

procedure Tfpatsinsampleschart.SpeedButton2Click(Sender: TObject);
begin
 listboxright.visible  := not listboxright.visible;
 splitterright.visible := not splitterright.visible;
end;

procedure Tfpatsinsampleschart.SpeedButton3Click(Sender: TObject);
begin
inc( backindex );
backindex := backindex mod 2;

 if not ResetChartColors( chart1 ) then showmessage('Error');

 SpeedButton3.font.Color := SwitchBlackWhite( chart1.color );

end;

procedure Tfpatsinsampleschart.SpeedButton4Click(Sender: TObject);
begin
try
 inc( h_gridindex );
 h_gridindex := h_gridindex mod 3;
 with chart1 do
 begin

   case h_gridindex of
    0 : begin
          showgraph;
          //PacketGraph( GETcurrpat, true );
          axes.Bottom.Grid.show;
         end;

    1 : begin
          axes.Bottom.Grid.hide;
          //PacketGraph( GETcurrpat, true );
          showgraph;
         end;

    2 : begin
          axes.Bottom.Grid.show;
          //PacketGraph( GETcurrpat, true );
          showgraph;
         end;
   end;
 end; // chart
except
 exit
 end;
end;

procedure Tfpatsinsampleschart.SpeedButton5Click(Sender: TObject);
begin
with chart1 do
begin

 axes.left.Grid.Visible := not axes.left.Grid.Visible;

end;
end;

function Tfpatsinsampleschart.ShowGraph : boolean;
var i, j, idcurr :integer;
begin
result := false;
idcurr := selectiondynintbuf[ spinvalue ];
hide;
try

  case graphindex of

    0 : if not PacketInstanceGraph( chart1, idcurr, true ) then exit;

    1 : if not PacketGraph( chart1 , idcurr, true ) then exit;

  end;

except
 exit
end;
show;
result := true;
end;

(*

function AssocOccsOfPacketInstance( t1,  : integer; posneg : integer; assoc : tintegerdynarray; var packSubSer : tintegerdynarray ) : boolean;
var i, j, ida, ntot, nx :integer; qx, x : Tdyndouble_Series; colo : array[0..1] of tcolor;
begin
result := false;
try

    colo[ 0 ] := clyellow;
    colo[ 1 ] := clred;

    ida  := assoc[ 0 ];


    dpre := assoc[ 1 ];
    dpost:= assoc[ 2 ];

    nx := AssociatePacketInstanceCount( qid, iocc, X[0], dpre, dpost );

    ntot := 0;

    with vtsp do
     for j := 0 to high( x ) do
     begin
        if inrange( x[ j, 0 ], , t2 ) then
        begin
          ser.addxy( t, y_start + ( (i+1) * y_increment ), '', colo[ posneg ] );
          inc( ntot );
        end;
     end;
   end;
   
     if nx <> ntot then
     begin
      exit;
     end;

  end;
except
 exit
end;
result := true;
end;
*)

procedure Tfpatsinsampleschart.SpeedButton6Click(Sender: TObject);
begin
 inc( graphindex );
 graphindex := graphindex mod 2;
 hide;
 //mainform.btdiagrams23.click;
 showgraph;
 show;
 {if not memo1.visible then showmessage(' not memo1.visible');
 if not memo1.enabled then showmessage(' not memo1.enabled');
 showmessage(memo1.Lines[0]); }
end;

end.
