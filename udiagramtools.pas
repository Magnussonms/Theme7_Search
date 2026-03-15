unit udiagramtools;

interface

uses

 vcltee.dbchart, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, vcltee.series, types, StdCtrls,
 SysUtils, Graphics, utypes, Classes;

const

  colorlist : array[0..12] of tcolor =
   (clblack, clgray, clyellow,  clred, clgreen, clblue, cllime, claqua,
    clfuchsia, clpurple, clteal, clolive, clmaroon );


function HumMitoCrs2Refdiaarr( fn : string ) : boolean;

function HumMitoCrs2Tdata( fn : string ) : boolean;

//function DrawPatternTree( id : integer; chart : tchart ): boolean;

function  AddIdToTlist( occtrees : Tbp; var t_list : tmpp ): boolean ;
Procedure GetTerminalStrings( p : branch; var list : tstringlist );
function  DrawTlist( t_list : tmpp; chart : tchart; serno : integer ) : boolean ;

function AddHorizontalLines( chart : tchart; linecolo : tcolor; penwidth, kk : integer ): boolean;

function AddSampleSeparationLines( xchart : tchart; linecolo : tcolor; penwidth : integer ): boolean;
function DBAddSampleSeparationLines( chart : tdbchart; serno : byte): boolean;

function ShowEtOccLines( chart : tchart; list : tstrings; colorlist : Tmycolorlist ): Boolean;

//function DrawTimedTreeOccs( chart : tchart; id, pointserno, linserno, pointsize : integer): boolean ;


var icolo : integer;

implementation
uses umystatsandstrings, udstring, urawdata, ucharttools, uobspertools, ubpfunctions, uvariables, dialogs,
usertools, ustringlist, {uobsperiods,} utreetools, udynlists, udyntools, upacketfunctions,
umpmtfunctions, math;

function HumMitoCrs2Refdiaarr( fn : string ) : boolean;
var i, j : integer; f, w : tstringlist;
begin
result := false;
try

  finalize( refdiaarr );

  f := tstringlist.Create;
  w := tstringlist.Create;

  if not fileexists( fn ) then exit;

  f.LoadFromFile( fn );

  if f.Count = 0 then exit;

  for I := 0 to f.Count-1 do
  if trim( f[ i ] ) <> '' then  
  begin

    if not myextracttokens( trim( f[ i ] ), #9, w ) then exit;

    setlength( refdiaarr, length( refdiaarr ) +1 );

    with refdiaarr[ high( refdiaarr ) ] do
      begin

        a    := strtoint( w[ 0 ] );
        b    := strtoint( w[ 1 ] );

        color := 0;

        if w.Count > 3 then
        begin

          if lowercase( w[ 3 ] ) = 'protcode'
           then color := clyellow;

          if lowercase( w[ 3 ] ) = 'trna'
          then color := clred;

          if lowercase( w[ 3 ] ) = 'rrna'
           then color := clblue;

          if lowercase( w[ w.Count-1 ] ) = 'rrna'
           then color := claqua;

        end;

        if w.Count > 3 then
        begin        
         labellist := tstringlist.Create; 
         for j := 3 to w.Count-1 do
           labellist.add( w[ j ] );
        end;
      end;

  end;

except
 exit;
end;
result := true;
end;

function HumMitoCrs2Tdata( fn : string ) : boolean;
var i, k : integer; f, w : tstringlist; s : string;
var tdatalist : Tstringlist;
begin
result := false;
try

  if not fileexists( fn ) then exit;

  f := tstringlist.Create;
  f.LoadFromFile( fn );

  if f.Count = 0 then exit;

  w := tstringlist.Create;

  tdatalist := Tstringlist.Create;

  Tdatalist.Add('time' +#9 + 'event');

  k := 0;

  for I := 0 to f.Count-1 do
   if trim( f[ i ] ) <> '' then
   begin

      if not myextracttokens( trim( f[ i ] ), #9, w ) then exit;

      s := lowercase( w[ 3 ] );

      if s = 'trna'
       then s := 'tr,rna';

      if s = 'rrna'
       then s := 'ri,rna';

      s := s + ',' + lowercase( w[ w.Count-1 ] );

      with tdatalist do
        begin

          if k = 0 then
           Add( w[ 0 ] + #9 + ':' );

          add( w[ 0 ] + #9 + 'b,' +  s );

          add( w[ 1 ] + #9 + 'e,' +  s );

        end;

      inc( k );

   end;

  Tdatalist.Add( w[ 1 ] + #9 + '&' );

  s := ExtractDataName( fn ) + 'Tdata' + '.txt';

  tdatalist.SaveToFile( addbackslashs( projectpath ) + s );

except
 exit;
end;
result := true;
end;



function AddHorizontalLines( chart : tchart; linecolo : tcolor; penwidth, kk : integer ): boolean;
var i : integer; j1, j2 : double; ints : Tdyndouble_Series;
tmpLineSeries : tlineseries;
begin
result := false;
try

 if not Periods2Dyndoubleseries( ints  ) then exit;

 with chart do
 begin

//    bottomaxis.automatic := true;

    tmpLineSeries := TlineSeries.Create(Chart);

    tmplineSeries.ParentChart := chart;

    with series[ seriescount-1 ] do
    begin

      color     := linecolo;
      pen.Width := penwidth;
      pen.Style := psdot;

      xvalues.order := loNone;
      yvalues.order := loNone;

      j1 := ints[ 0, 0 ];
      j2 := ints[ 1, high( ints[ 1 ] ) ];

      for i := 1 to kk do
      begin

        addxy(     j1, i );
        addxy(     j2, i );
        addnullxy( j2, i );

     end;
   end;
 end;
except
 exit
end;
result := true;
end;

function AddSampleSeparationLines( xchart : tchart; linecolo : tcolor; penwidth : integer ): boolean;
var i : integer; //leftaxauto : boolean;
tmpLineSeries : tlineseries;
begin
result := false;
try
   if not Periods2Dyndoubleseries( qqints  ) then exit;

   with xchart do
   begin
    try

        //leftaxauto := LeftAxis.automatic;

        tmpLineSeries := TlineSeries.Create(xChart);
        tmplineSeries.ParentChart := xchart;

        with series[ seriescount-1 ] as tlineseries do
        begin

          color     := linecolo;
          pen.Width := penwidth;
          pen.Style := psdot;

          xvalues.order := loNone;
          yvalues.order := loNone;

          for i := 0 to high( qqints[ 0 ] ) do
          begin

           addxy( qqints[ 0, i ],      LeftAxis.Minimum );
           addxy( qqints[ 0, i ] ,     LeftAxis.Maximum );
           addnullxy( qqints[ 0, i ] , LeftAxis.Maximum );

           addxy( qqints[ 1, i ],      LeftAxis.Minimum );
           addxy( qqints[ 1, i ] ,     LeftAxis.Maximum );
           addnullxy( qqints[ 1, i ] , LeftAxis.Maximum );

          end;
        end;

    finally
      // LeftAxis.automatic := true;
    end;
   end;
except
 exit
end;
result := true;
end;

function AddTimeTrackerLine( t : integer; var xchart : tchart ): boolean;
begin
result := false;
try

{     addxy( t,      LeftAxis.Minimum );
     addxy( t ,     LeftAxis.Maximum );
     addnullxy( t , LeftAxis.Maximum );
 }

except
 exit
end;
result := true;
end;

function ShowEtOccLines( chart : tchart; list : tstrings; colorlist : Tmycolorlist ): Boolean;
var i, id : integer; simpleser : tintegerdynarray;
begin
  result := false;
  try

   for i := 0 to List.Count - 1 do
   begin

    id := eventtypelist.IndexOf( list[ i ] );
    if id  < 0 then exit;
    inc( id );
    if not SerId2DynIntarr( bp[id]^.b_ser, simpleser ) then exit;
    if not AddMultipleVerticalLines( chart, simpleser, colorlist[ i ] ) then exit;

   end;
  except
   exit
  end;
  result := true;
end;


function DBAddSampleSeparationLines( chart : tdbchart; serno : byte): boolean;
var i : integer;
begin
result := false;
try
 //showmessage( inttostr( chart.seriescount ));
 with chart do
 with series[ serno ] do
 begin
    clear;
    leftaxis.Maximum := series[0].yvalues.MaxValue;
    color := clblue;
    //pen.Style := psdot;
    for i := 1 to GetNPeriods do
    begin
     addxy( getperiodstart(i),     LeftAxis.Minimum );
     addxy( getperiodstart(i),     LeftAxis.Maximum );
     addnullxy( getperiodstart(i), LeftAxis.Maximum );
     addxy( getperiodend(i),       LeftAxis.Minimum );
     addxy( getperiodend(i),       LeftAxis.Maximum );
     addnullxy( getperiodend(i),   LeftAxis.Maximum );
    end;
  end;
except
 exit
end;
result := true;
end;


function DrawTreeNodes( p : branch; ser : tchartseries ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

//   showmessage(inttostr( xtime) + '   ' + inttostr( level ));
   ser.AddXY( wtime, level );

   if left <> nil then
    DrawTreeNodes( left, ser );

   if right <> nil then
    DrawTreeNodes( right, ser );

 end;
except
 exit
end;
result := true;
end;




{function DrawTimedTreeOccs( chart : tchart; id, pointserno, linserno, pointsize : integer): boolean ;
var i, j, etn : integer; pointser, linser : tchartseries; pnew : branch; xok : boolean;
begin
result := false;
try

 vtsp.PatUpTabs( id );

 with chart do
 begin

   title.Font.Size := 14;
   title.caption := 'Occurrences' ;
   title.visible := false;

   for i := 0 to seriescount-1 do
    series[i].clear;

   LeftAxis.Items.clear;
   Leftaxis.Title.Caption      := 'Level';
   Leftaxis.Title.visible      := false;
   Leftaxis.LabelsAlign        := alDefault;
   leftaxis.Labels             := false;
   leftaxis.LabelsSize         := 10;
   leftaxis.Inverted           := false;
   leftAxis.Grid.Visible       := false;
   leftAxis.automaticmaximum   := false;
   leftAxis.automaticminimum   := false;
   leftAxis.Maximum := vtsp.LevelOfNode(id ) + 0.5;
   leftAxis.Minimum := -0.1;

   series[0].xvalues.order     := loNone;
   series[0].yvalues.order     := loNone;

   series[1].xvalues.order     := loNone;
   series[1].yvalues.order     := loNone;


   bottomaxis.Items.clear;
   BottomAxis.Title.Caption    := 'Time';
   bottomAxis.Grid.Visible     := false;
   BottomAxis.inverted         := false;
   bottomaxis.automaticminimum := true;
   bottomaxis.automaticmaximum := true;



   with series[ pointserno ] as tpointseries do
   begin

     //clear;
     xvalues.order           := loNone;
     yvalues.order           := loNone;

     with Pointer do
     begin
         size  := pointsize;
         Style := psrectangle;
     end;

     with vtsp do
     for i := 0 to nofnode( id )-1 do
     begin

        pnew := nil;
        etn  := 0;
        if not CopyTree( vtsp.bp[ id ], pnew, etn ) then exit;

        etn  := 0;
        if not Times2TreeOcc( pnew, etn, vtsp.dynterminaltimes[ i ] ) then exit;

        xok := false;
        while not xok do
        begin
         xok := true;
         if not UpTreeOccTiming( pnew, xok ) then exit;
        end;

        if not DrawTreeLines( chart, pnew, true, false, false ) then exit;

        dispose( pnew );
        pnew := nil;

     end;
    end;
 end;
except
 exit
end;
result := true;
end;}






function ForAllTrees( x : tbp; f : TbranchfuncDynArr; var dynarr : tdoubledynarray ): integer;
var i :integer;
begin
result := 1;
try

  for i := 0 to high( x ) do
    if f( x[ i ], dynarr ) > 0 then exit;

except
 exit
end;
result := 0;
end;


Procedure GetTerminalStrings( p : branch; var list : tstringlist );
begin
if p <> nil then
 with p^ do
 begin

  if left  <> nil then GetTerminalStrings( left, list );

  if id <= nprim then
  begin
   if list = nil
    then list := tstringlist.Create;
   list.Add( eventtypelist[ id-1 ] );
  end;

  if right <> nil then GetTerminalStrings( right, list );

 end;
end;

Procedure TreeOccToTlist( p : branch; occno : integer; var tlist : tmpp );
begin
if p <> nil then
 with p^ do
 begin

  if left  <> nil then TreeOccToTlist( left, occno, tlist );

  if id <= nprim then
  begin
   AddIntTriplet_Horizontal( tlist,  occno, wtime, id );
  end;

  if right <> nil then TreeOccToTlist( right, occno, tlist );

 end;
end;

function AddIdToTlist( occtrees : Tbp; var t_list : tmpp ): boolean ;
var i : integer;
begin
result := false;
try

  //PatUpTabs( p^.id );  // presupposes that PatUpTabs has been run

  finalize( t_list );

  for i := 0 to high( occtrees ) do
  begin

    {etn  := 0;
    if not CopyTree( p, pnew, etn ) then exit;

    etn  := 0;
    if not Times2TreeOcc( pnew, etn, dynterminaltimes[ i ] ) then exit; }

    TreeOccToTlist( occtrees[i], i+1, t_list );

    //dispose( pnew );
    //pnew := nil;

 end;

except
 exit
end;
result := true;
end;

function DrawTlist( t_list : tmpp; chart : tchart; serno : integer ) : boolean ;
var i, j : integer;
begin
result := false;
try

  j := 0;
  with chart.Series[serno] do
  begin
    clear;
    for i := 0 to high( t_list ) do
    begin

     inc( j );
     addxy( t_list[ i, 1 ], j );

     if ( i < high( t_list )) and ( t_list[ i+1, 0 ] = t_list[ i, 0 ] ) then
     begin
      addxy( t_list[ i, 1 ], j + 0.5 );
      addxy( t_list[ i+1, 1 ], j + 0.5 );
      addxy( t_list[ i+1, 1 ], j + 1 );
     end;

     if ( i < high( t_list )) and ( t_list[ i+1, 0 ] <> t_list[ i, 0 ] )then
     begin
      addnullxy( t_list[ i+1, 1 ], j+1 );
      j := 0;
     end;

    end;
  end;

except
 exit
end;
result := true;
end;




procedure CopyFontParam( f1, f2 : tfont );
begin
 f2.size  := f1.Size;

 f2.Name  := f1.name;

 f2.color := f1.color;

 f2.style := f1.style;
end;


(*
function AddLeftAxisLabels( list : tstrings; chart : tchart; xlabels : boolean; labelfont : tfont ) : boolean;
var i, oldsize : integer;  oldfont : tfont;
begin
result := false;

try

with chart do
begin

   leftaxis.items.clear;

   if not xlabels then
   begin
    leftaxis.labels := false;
    result := true;
    exit;
   end;

   for i := 0 to List.Count-1 do
   with leftaxis do
   begin

    if xlabels then
    begin
     LeftAxis.Items.Add( i, '(' + inttostr( i+1 ) + ') ' + List[i] );
    // Items[i].Font.Style := []
    end;

     //Modifying CASE, font etc:
    {if random < 0.5
     then LeftAxis.Items.Add( i, lowercase( EtList[i] ))
     else LeftAxis.Items.Add( i, uppercase( EtList[i] )); }


     {leftaxis.Items[i].Font.size  := labelfont.Size;

     leftaxis.Items[i].Font.Name  := labelfont.name;

     leftaxis.Items[i].Font.color := labelfont.color;

     leftaxis.Items[i].Font.style := labelfont.style;}

//     CopyFontparam( labelfont, leftaxis.Items[i].Font );

    {if random < 0.5
     then Items[i].Font.Style := [ fsitalic, fsbold ]
     else Items[i].Font.Style := [ fsitalic, fsunderline ];}

   end;

   if xlabels then
   begin
     oldsize := chart.canvas.font.size;
     oldfont := chart.canvas.font;
     with leftaxis do
     begin
      labelssize := 0;
      for i := 0 to Items.Count-1 do
      begin
       oldsize := chart.canvas.font.Size;
     //  CopyFontparam( items[i].font, chart.canvas.font );
      // chart.canvas.font.Size := items[i].font.Size;
       if LabelsSize < chart.canvas.TextWidth( items[i].text )
        then LabelsSize := round( chart.canvas.TextWidth( items[i].text ) * 1.15 );
      end;
       CopyFontparam( oldfont, chart.canvas.font );
     end;
   end;

 end;

except
 exit
end;
result := true;
end;
*)


(*
function DrawPatternTree( id : integer; chart : tchart ): boolean;
var i, etn : integer; pnew : branch; xok : boolean;
begin
result := false;

try

 pnew := nil;
 etn  := 0;
 if not CopyTree( bp[ id ], pnew, etn ) then exit;
 etn  := 0;
 if not Terminalnumbering( pnew, etn, 100 ) then exit;
 xok := false;

 while not xok do
 begin
   xok := true;
   if not UpTreeOccTiming( pnew, xok ) then exit;
 end;

 with chart do
 begin

   for i := 0 to seriescount-1 do
    with series[i] do
    begin
     clear;
     xvalues.order          := loNone;
     yvalues.order          := loNone;
    end;

   {series[0].xvalues.order     := loNone;
   series[0].yvalues.order     := loNone;}

   title.Font.Size := 14;
   title.Caption   := 'Detection Tree';
   title.visible   := false;

   Leftaxis.items.Clear;
   leftaxis.Labels        := false;
   Leftaxis.title.caption := '';

   leftaxis.Increment     := 1;

   leftaxis.Automatic   := false;
   leftaxis.inverted    := true;
   //leftaxis.automaticMinimum := true;
   //leftaxis.automaticMaximum := true;
   leftaxis.Minimum     := - 50;
   leftaxis.Maximum     := (LengthOfNode(id) * 100) -50;

   bottomaxis.title.Caption    := 'Level';
   bottomaxis.Inverted  := true;
   bottomaxis.Grid.Hide;
   bottomaxis.AutomaticMaximum := true;
   bottomaxis.AutomaticMinimum := true;

  // series[1].ColorEachPoint := false;

 end;

  if not DrawTreeLines( chart, 1, 0, pnew, false, true, false, patterntopcolor ) then exit;

  dispose( pnew );
  pnew := nil;
except
 exit
end;

result := true;

end;
*)

end.





