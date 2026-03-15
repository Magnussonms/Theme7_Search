unit uoccchart;

interface

uses types, utypes, Vcl.Graphics, VCLTee.Chart, VCLTee.Series, VCLTee.TeEngine,
dialogs;

 procedure OccurrenceChartdraw;

 {
 function DrawTimedMultiTreeOccs( chart : tchart; idsarr : tintegerdynarray ): boolean ;

 function DrawOccurrenceTreeLines( chart : tchart; ip, il : integer; p : branch;
                        vertical, shownonterminalpoints, showterminalpoints : boolean; colo : integer ) : boolean;

 function DrawOccurrences: boolean;
 }

{    procedure FrameResize(Sender: TObject);
    procedure theoccchartMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
}



implementation
uses main, udynlists, udyntools, uvariables, ubpfunctions, utreetools, math, urawdata,
uselbuftools, udiagramtools, Winapi.Windows;

function DrawOccurrenceTreeLines( chart : tchart; ip, il : integer; p : branch;
    vertical, shownonterminalpoints, showterminalpoints : boolean; verticalcolor : Tcolor ) : boolean;
var x, y : integer;
begin
result := false;

try
 if p <> nil then
  with chart do
  begin

      with series[ ip ] as tpointseries do
      begin
        pointer.Style := pscircle;
      end;

      with series[ il ] as tlineseries do
      begin

       if vertical
        then pen.width := frcurrent.occurrencelinewith
        else pen.width := 1;

       if vertical
        then series[ il ].color := frcurrent.occurrencelinecolor
        else series[ il ].color := clblue;

     end;

     if vertical then
     with p^ do
     begin

       if level > 0 then
       begin

         if shownonterminalpoints then
         with series[ ip ] as tpointseries do
         begin
          //pointer.Size := ?
          AddXY( wtime, level, '', clblack )
         end;

         with series[ il ] as tlineseries do
         begin

           AddnullXY( wtime, level );

           AddXY( wtime, level );

           if left = nil then
             x := x + 0;

           AddXY( left^.wtime, level );


           AddXY( left^.wtime, left^.level );

           AddnullXY( left^.wtime, left^.level  );

           AddXY( wtime, level );

           AddXY( right^.wtime, level );
           AddXY( right^.wtime, right^.level );

           AddnullXY( right^.wtime, right^.level );

          end;

        end
        else
         if showterminalpoints then
           with series[ ip ] as tpointseries do
           begin
            pointer.Size := occtermpointsize;
            AddXY( wtime, level, '', occpointcolor );
           end;

      end; // vertical

      if not vertical then
      with p^ do
      begin

         if level > 0 then
         begin

           if shownonterminalpoints then
             with series[ ip ] as tpointseries do
             begin
              pointer.Size := 2; //fdiagramparameters.TreePSspin.Value;
              AddXY( level, wtime, '', clred {fdiagramparameters.sbTreePC.font.Color}  );
             end;

            with series[ il ] as tlineseries do
            begin

               AddnullXY( level, wtime );

               AddXY( level, wtime );

               AddXY( level, left^.wtime );
               AddXY( left^.level, left^.wtime );

               AddnullXY( left^.level, left^.wtime );

               AddXY( level, wtime);

               AddXY( level, right^.wtime);
               AddXY( right^.level, right^.wtime);

               AddnullXY( right^.level, right^.wtime );
            end;

          end
          else
           if showterminalpoints then
           with series[ ip ]  as tpointseries do
           begin
             pointer.Size := 2; //fdiagramparameters.TreePSspin.Value;
             pointer.Style := pscircle;
             AddXY( level, wtime, '', clblack {fdiagramparameters.sbTreePC.Font.Color}  );
           end;

        end; //not vertical

   if p^.left <> nil then
    DrawOccurrenceTreeLines( chart, ip, il, p^.left, vertical, shownonterminalpoints, showterminalpoints, verticalcolor);

   if p^.right <> nil then
    DrawOccurrenceTreeLines( chart, ip, il, p^.right, vertical, shownonterminalpoints, showterminalpoints, verticalcolor );

  end;

except
 exit
end;
result := true;
end;

function DrawTimedMultiTreeOccs( chart : tchart; idsarr : tintegerdynarray ): boolean ;
var i, j, k, id, etn, maxlevel : integer; pnew : branch; xok : boolean; xcolor : tcolor;
 tmplineSeries : TlineSeries;
 tmppointseries: Tpointseries;
begin
result := false;
try

 if length( idsarr ) < 1 then exit;

 with chart do
    for I := 0 to seriesCount - 1 do
       series[ i ].clear;

 maxlevel := -1;
 for i := 0 to high( idsarr ) do
  with bp[ idsarr[ i ] ]^ do
   if level > maxlevel
    then maxlevel := level;

 if length( idsarr ) = 1 then
 begin
  finalize(vlinecolors);
  AddColor( vlinecolors, frcurrent.occurrencelinecolor );
 end;

 for k := 0 to high( idsarr ) do
 begin

   id := idsarr[ k ];

   if length( idsarr ) > 1
    then xcolor := vlinecolors[ k ];

   //patterntopcolor := bp[ id ]^.nodecolor;

   PatUpTabs22( id );

   with chart do
   begin

     if length( idsarr ) = 1 then
      while serieslist.count > 0 do
       serieslist.Delete( seriescount-1 );

     tmpLineSeries              := TlineSeries.Create(Chart);
     tmplineSeries.ParentChart  := chart;

     tmpPointSeries             := TpointSeries.Create(chart);
     tmpPointSeries.ParentChart := chart;

     {if length( idsarr ) = 1 then
      for i := 0 to seriescount-1 do
       series[ i ].clear;}

     title.Font.Size := 14;
     title.caption   := 'Occurrences' ;
     title.visible   := false;

     LeftAxis.Items.clear;
     Leftaxis.Title.Caption      := 'Level';
     Leftaxis.Title.visible      := false;
     Leftaxis.LabelsAlign        := alDefault;
    // leftaxis.Labels             := false;
    // leftaxis.LabelsSize         := 10;
     leftaxis.Inverted           := false;
     leftAxis.Grid.Visible       := false;
     leftAxis.automaticmaximum   := false;
     leftAxis.automaticminimum   := false;
     leftAxis.maximum := maxlevel + 0.5;
     leftAxis.minimum := -0.1;

     leftAxis.visible          := frcurrent.showconnleftaxis;
     leftaxis.Ticks.Visible    := true;
     leftaxis.TickOnLabelsOnly := true;
     leftaxis.Labels           := true;
     leftaxis.Increment        := 1;

     series[ seriescount-2 ].xvalues.order     := loNone;
     series[ seriescount-2 ].yvalues.order     := loNone;

     series[ seriescount-1 ].xvalues.order     := loNone;
     series[ seriescount-1 ].yvalues.order     := loNone;

     bottomaxis.Items.clear;
     //BottomAxis.Title.Caption    := 'Time';
     bottomAxis.Grid.Visible     := false;
     BottomAxis.inverted         := false;
     bottomaxis.automaticminimum := false;
     bottomaxis.automaticmaximum := false;

     bottomaxis.minimum := -99999;
     bottomaxis.maximum := qqints[ 1, high( qqints[ 1 ] ) ] + 5;
     bottomaxis.minimum := qqints[ 0, 0 ] - 5;

     bottomaxis.Visible := frcurrent.showoccsbottomaxis;

     with series[ seriescount-1 ] as tpointseries do
     begin

       xvalues.order           := loNone;
       yvalues.order           := loNone;

       with Pointer do
       begin
         size  := 2;//occtermpointsize;
         Style := psrectangle;
       end;

       for i := 0 to nofnode( id )-1 do
       begin

          pnew := nil;
          etn  := 0;
          if not CopyBPtree( bp[ id ], pnew {, etn} ) then exit;
          SetPatternFormat( pnew, frcurrent );

          etn  := 0;
          if not Times2TreeOcc( pnew, etn, dynterms[ i ] ) then exit;

          xok := false;
          while not xok do
          begin
           xok := true;
           if not UpTreeOccTiming( pnew, xok ) then exit;
          end;

        //  if not DrawOccurrenceTreeLines( chart, seriescount-1, seriescount-2, pnew, true, false, false, xcolor ) then exit;

          dispose( pnew );
          pnew := nil;

       end;

     end;

   end;
 end;

except
 exit
end;
result := true;
end;

function DrawOccurrences : boolean;
begin
result := false;
try

  if inrange( currentid, nprim + 1, nnodes ) then
  begin

    if not DrawTimedMultiTreeOccs( mainform.zzoccchart, drawOccsidsarr ) then
            showmessage('failed');

    if not AddSampleSeparationLines( mainform.zzoccchart, clblue, sampleseparationlinewidth ) then exit;

  end;

except
  exit
end;
result := true;
end;

procedure OccurrenceChartdraw;
begin
try

 if not candrawoccurrences then exit;

 finalize( drawOccsidsarr);
 if currentonly then
 begin
   addint( drawOccsidsarr, currentid );
 end
 else
 begin
   Copyintegerdynarr( selectiondynintbuf, drawOccsidsarr );
 end;

 if not DrawOccurrences then
  showmessage('DrawOccurrences failed');

except
 showmessage('DrawOccurrences exception');
end;
end;

end.
