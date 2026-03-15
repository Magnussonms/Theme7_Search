unit udrawconnchart;

interface

uses types,  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, utypes, VCLTee.TeEngine, VCLTee.Chart, Vcl.Dialogs, VCLTee.Series;

function zzDrawConnectionsChart( yychart : tchart; markcrit : integer ) : boolean;

var

dynbranches : tbp;

implementation
uses uio24,  u7fastarrays, ucurrentnode, utreetools, udiagramtools, uvariables, ubpfunctions, urawdata, usertools;

var

  enodia : integer;

  connpointstyle : Tseriespointerstyle;

 // AOsimpleser : tintegerdynarray;



function zzAddConnectingLines( chart : tchart; pcl : branch; start_j : integer; showpoints : boolean ): boolean ;
var i, j, nx, k : integer;  PointSeries1 : TPointSeries;
begin
result := false;

pointseries1 := tpointseries.create(chart);

PatUpTabs22( pcl^.id );

with chart do
begin

 series[ connlineserno ].Pen.Width := pcl.nodefr.connectionLinesWidth;

 series[ connlineserno ].pen.Color := pcl^.nodefr.connectionLinesColor; //p^.nodecolor; // 2.4.2015

 with series[ connlineserno ] do
 begin

   xvalues.order := loNone;
   yvalues.order := loNone;

   nx := pcl^.len;

   for i := 0 to pcl^.N - 1 do
   begin
      for j := 1 to nx-1 do
      begin

       k := j + start_j;

       addxy( PatAbsTab^[ ( i * nx ) + j ],     k -1 );
       addxy( PatAbsTab^[ ( i * nx ) + j ],     k - 0.5  );
       addxy( PatAbsTab^[ ( i * nx ) + j + 1 ], k - 0.5 );
       addxy( PatAbsTab^[ ( i * nx ) + j + 1 ], k );

       addnullxy( PatAbsTab^[ ( i * nx ) + j +1 ], k );

      if showpoints then
       begin
        // sshowmessage('pointserno=' + inttostr( pointserno ));
       // pointseries1.Create(chart);

        with Tpointseries( series[ connpointserno ] ).Pointer do
          begin
           size  := pcl^.nodefr.connectionspointsize;
           Style := connpointstyle;   // missing!!
           Color := pcl^.nodefr.connectionspointcolor;
          end;
          series[ connpointserno ].addxy( PatAbsTab^[ ( i * nx ) + j ],    k-1 {, ' ', pcl^.nodepointcolo});
          series[ connpointserno ].addxy( PatAbsTab^[ ( i * nx ) + j +1 ], k  {, ' ', pcl^.nodepointcolo});
       end;

     end;

   end;

 end;

end;
result := true;
end;

function zzAddLevelConnections( chart : tchart; p_lc : branch ) : boolean;
begin
result := false;
//showmessage('in zzAddLevelConnections');
try

 if p_lc <> nil then
 with p_lc^ do
 begin

   if id <= nprim
    then inc( enodia )
    else
    if level = connxlevel then
    begin
      //VIC theconnchart.series[ lineno ].color := nodelinecolo; //nodecolo;
       zzAddConnectingLines( chart, p_lc, enodia, true );
    end;

   if left <> nil then
    zzAddLevelConnections( chart, left );

   if right <> nil then
    zzAddLevelConnections( chart, right );

 end;
except
 exit
end;
result := true;
end;

function AddOccSer( serao : tpointseries; dynplist : tbp ) : boolean;
var i, j, serid : integer;
begin
result := false;
try

  with serao  do
  begin

    clear;

    with Pointer do
    begin
       {size  := psizeao;
       Style := psrectangle;
       Color := dynplist[ i ]^.nodepointcolo; }
    end;

    for i := 0 to high( dynplist ) do
    begin

      with Pointer do
        begin
{         size  := psizeao;
         Style := psrectangle;
         Color := dynplist[ i ]^.nodepointcolo; }
        end;

      serid := dynplist[ i ]^.b_ser;

      for j := 0 to high( mpsample[ serid ] ) do
           addxy( mpsample[ serid, j ], i+1, '', dynplist[ i ]^.nodefr.nodepointcolor );

    end

  end;
except
 exit
end;
result := true;
end;

function zzdiagramVic( pdia : branch; showets : boolean; var chart : tchart ) : boolean;
var i, j, nx, k, x : integer ; EtList : tstringlist;
begin
//showmessage('Diagram1');
result := false;
if pdia <> nil then
try

if length( mpsample[ 0 ] ) < 1 then exit;  ///??????


//  if not PatDynTermList( p^.ID,  dynterminals ) then exit;

  if not GetDynBranchList( pdia, dynbranches ) then exit;
//-----------------------------------
  EtList := tstringlist.Create;

  for i := 0 to high( dynbranches ) do
    with dynbranches[ i ]^ do
     if id <= nprim
      then EtList.add( eventtypelist[ id ] );

  //if not JustifyList( EtList, false, 'x' ) then exit;

//-------------------------------

  with chart do
  begin

     for i := 0 to seriescount-1 do
      series[i].clear;

     while seriescount > 3 do
     begin
      SeriesList.Delete( seriescount - 1 );
     end;

 //-----------------------------------------------------------
     leftaxis.Automatic        := true;
     leftaxis.AutomaticMaximum := true;
     leftaxis.AutomaticMinimum := true;
     bottomaxis.Automatic      := true;
     bottomaxis.AutomaticMaximum := true;
     bottomaxis.AutomaticMinimum := true;

 //==============================================================

     title.Font.Size := 14;
     title.caption := 'Connections' ;
     title.visible := false;

     //LeftAxis.Items.clear;
     leftaxis.Title.Caption := 'Event-Types';
     leftaxis.title.Hide;
     LeftAxis.Automatic          := false;
     LeftAxis.AutomaticMaximum   := false;
     LeftAxis.AutomaticMinimum   := false;
     leftaxis.LabelsAlign        := alOpposite;
     leftaxis.Maximum            := EtList.count + 0.5 ; //-0.5;
     leftaxis.Minimum            := 0.5 ; //-0.5;
     leftAxis.Axis.Width         := 1;
     leftAxis.Grid.visible       := true;
     leftaxis.Increment          := 1;
     leftaxis.Inverted           := true;
     leftaxis.Visible            := frcurrent.showconnleftaxis;

 //    leftaxis.Ticks.Visible    := true;
     leftaxis.TickOnLabelsOnly := true;
     leftaxis.Labels           := true;

     freeandnil( EtList );

     bottomaxis.automaticminimum := false;
     bottomaxis.automaticmaximum := false;
     bottomaxis.Minimum := -9999;

     bottomaxis.Maximum := qqints[ 1, high( qqints[ 1 ] ) ] +5;
     bottomaxis.Minimum := qqints[ 0, 0 ] -5;

     bottomaxis.inverted         := false;
     bottomaxis.Grid.visible     := false;
     bottomaxis.Visible          := frcurrent.showconnbottomaxis;
     //bottomaxis.title.Caption    := 'Time';

    // Add the connecting lines:

     if seriescount > 3 then
        for I := 3 to seriescount-1 do
         series[i].Clear;

      // VIC AddNonTermSeries( pdia );

 //    connlinewidth  := ;

     connlineserno  := 0;
     connpointserno := 1;

     series[ connlineserno ].Pen.Width := pdia^.nodefr.connectionLinesWidth;

     series[ connlineserno ].color     := pdia^.nodefr.connectionLinesColor; //p^.nodecolor; // 2.4.2015

     for i := 1 to pdia^.level do
     begin
      enodia := 1;
      connxlevel := i;
      if not zzAddLevelConnections( chart, pdia ) then exit;
     end;
  end;

 // Add Occurrence Time Points:

   if not AddOccSer( tpointseries( chart.series[1] ), dynbranches ) then exit;

    freeandnil( etlist );
    finalize( dynbranches );

except
 exit;
end;
result := true;
end;


function zzDrawConnectionsChart( yychart : tchart; markcrit : integer ) : boolean;
begin
result := false;
try

  if not zzdiagramVic( pdisambiguated, false, yychart ) then exit;

  //----

  if not AddSampleSeparationLines( yychart, FRcurrent.sampleseplinescolor, FRcurrent.sampleseplineswidth ) then exit;

  //vic if not ShowEtOccLines( theconnchart, patelist, colorlist) then exit;

  if not AddHorizontalLines( yychart, clscrollbar, 1, pdisambiguated^.len ) then exit;

except
 exit
end;
result := true;
end;

end.
