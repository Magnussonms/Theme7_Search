unit uintervalcharting;
interface
uses
   vcltee.chart, vcltee.TeEngine, types, graphics, vcltee.series, ueventtools,
   classes, utypes;
{function Durations2chart( chart  : tchart; list : tstrings ) : boolean;
function Intervals2ChartSeries(   chart : tchart; intvals : tdoublempp ) : boolean;
function X_Intervals2ChartSeries( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
function X_IntervalsDelimiters2Series( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;}
function DurationsChart2010( chart  : tchart; list : tstrings ) : boolean;
function Intervals2Chart2010(   chart : tchart; intvals : tdoublempp; y : integer ) : boolean;
function X_Intervals2Chart2010( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
function X_Delimiters2Series2010( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
function CreateRandomIntervals( var intvals : tdoublempp; n, maxdurlength, maxspacinglength : integer; missingprob : double ): boolean;
function CharTrealdyntable( chart : tchart) : boolean;
implementation
uses dialogs, windows, ubpfunctions, uvvttools, uvariables, uintervals, udaddmhs, umhs,
usertools, sysutils, udynlists,  uio24, udynsertools, udiagramtools, uobspertools, ustringlist;

function DurationsChart2010( chart  : tchart; list : tstrings ) : boolean;
var ok : boolean;
id1, id2, i, k, y, ik : integer;  a, b, L : tintegerdynarray;
dAB :  tdoublempp; xname : string; xl, templist : tstringlist;
begin
result := false;
try
 list.Clear;
// if not upVVTvarvaldir then exit;
 with chart do
 begin
   title.Font.Size  := 14;
   title.Font.Color := clblack;
   title.Caption    := 'State or Duration';
   subtitle.Caption := 'Green: begin point only.  Red: end point only';
   leftaxis.Automatic := false;
   leftaxis.Title.Caption := 'States';
   leftaxis.Title.Font.Size := 12;
   leftaxis.Inverted := false;
   leftaxis.Maximum := leftaxis.Minimum + 99;
   leftaxis.Minimum := 0.5;
   leftaxis.Maximum := 2;
   Axes.left.Increment := 1;
   axes.bottom.Title.caption := 'Length';
   bottomaxis.Title.Font.Size := 12;
   for i := 0 to seriescount-1 do
    series[i].Clear;
   legend.Visible := false;
 end;
 if not UpDurationEventList( xetarr ) then exit;
 {if list.count < 1 then
 begin
  showmessage('B_E variable in VVT.vvt but no states detected');
  exit;
 end;}
 k := vvtclassnames.IndexOf( 'b_e' ); // Get_b_e_index;
 list.Clear;
 y := 0;
 templist := tstringlist.Create;
 while GetDurationIds( xetarr, k, id1, id2, xname  ) do
 begin
     if SerId2DynIntarr( bp[ id1 ]^.b_ser, a ) then
     if SerId2DynIntarr( bp[ id2 ]^.b_ser, b ) then
     if GetABDurIntervals( A, B, L, dAB ) then
     if X_Intervals2Chart2010( chart.series[0], y+1, dAB, false ) then
     if X_Delimiters2Series2010( chart.series[1], y+1, dAB, false ) then
     //if Intervals2Chart2010( chart, dAB, y+1 ) then
     begin
       // extracttokenss( xname,',','"', false, templist );
        string2list( xname,',', templist, false ); // Berlin
        lowercaselist( templist );
        ik := templist.IndexOf( 'b' );
        if ik >-1 then templist.Delete( ik );
        ik := templist.IndexOf( 'e' );
        if ik >-1 then templist.Delete( ik );
        List2delimString( templist, ',', xname );
        if list.IndexOf( xname ) = -1
         then list.add( inttostr( y+1 ) + '  ' + xname );
     end;
     inc( y );
 end;
 freeandnil( templist);
 if list.count < 1 then
 begin
  showmessage('B_E variable in VVT.vvt but no states detected');
  exit;
 end;
 with chart do
 begin
  if y >= leftaxis.Minimum then
   leftaxis.Maximum := y + 0.5;
   if not AddSampleSeparationLines( chart, clred, 2 ) then exit;
    bottomaxis.automatic := false;
    bottomaxis.maximum   := chart.bottomaxis.minimum + 999;
    bottomaxis.minimum   := 0;
    bottomaxis.maximum   := getperiodend( getnperiods ) + 20;
    bottomaxis.minimum   := getperiodstart( 1 ) - 20;
 end;
except
 exit
end;
result := true;
end;
{
function Durations2chart( chart  : tchart; list : tstrings ) : boolean;
var ok : boolean;
id1, id2, i, k : integer;  a, b, L : tintegerdynarray;
dAB :  tdoublempp; xname : string; xl : tstringlist;
begin
result := false;
try
 list.Clear;
 if not upVVTvarvaldir then exit;
 with chart do
 begin
   title.Font.Size := 14;
   title.Caption := 'State or Duration Chart';
   subtitle.Caption := 'Green: begin point only.  Red: end point only';
   leftaxis.Automatic := true;
   leftaxis.Title.Caption := 'States (intervals between b and e event-types)';
   Axes.left.Increment := 1;
   axes.bottom.Title.caption := 'Time';
   for i := 0 to seriescount-1 do
   series[i].Clear;
   chart.SeriesList.Clear;
   legend.Visible := false;
 end;
 if not UpDurationEventList( xetarr ) then exit;
 k := Get_b_e_index;
 list.Clear;
 while GetDurationIds( xetarr, k, id1, id2, xname  ) do
 begin
     if SerId2DynIntarr( bp[ id1 ]^.b_ser, a ) then
     if SerId2DynIntarr( bp[ id2 ]^.b_ser, b ) then
     if GetABDurIntervals( A, B, L, dAB ) then
     if Intervals2ChartSeries( chart, dAB ) then
     if list.IndexOf( xname ) = -1 then list.Add( xname );
 end;
 xl := tstringlist.Create;
 for i := list.count-1 downto 0 do
  xl.Add( inttostr( i+1 ) + ' ' + list[i] );
 list.assign( xl );
 freeandnil( xl );
except
 exit
end;
result := true;
end;
}

function CreateRandomIntervals( var intvals : tdoublempp; n, maxdurlength, maxspacinglength : integer; missingprob : double ): boolean;
var i, t : integer;
begin
result := false;
finalize( intvals );
setlength( intvals, 2, n );
try
 t := random( maxspacinglength);
 for i := 0 to n-1 do
 begin
  intvals[ 0, i ] := -1;
  intvals[ 1, i ] := -1;
  inc( t, random( maxspacinglength ) +3 );
  if random > missingprob then intvals[ 0, i ] := t;
  inc( t, random( maxdurlength ) );
  if random > missingprob then intvals[ 1, i ] := t;
 end;
except
 exit;
end;
 result := true;
end;
function X_Intervals2ChartSeries( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
var i, k : integer;
begin
result := false;
try
with series do
begin
 if initseries then clear;
 if length( intervals ) < 1 then exit;
 seriescolor := clblack;
 for i := 0 to high( intervals[ 0 ] ) do
   if ( intervals[ 0, i ] > -1 ) and ( intervals[ 1, i ] > -1 ) then
   begin
     addxy( intervals[ 0, i ], y );
     addxy( intervals[ 1, i ], y );
     addnullxy( intervals[ 1, i ], y );
   end;
end;
except
 exit
end;
result := true;
end;
function X_Intervals2Chart2010( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
var i, k : integer;
begin
result := false;
try
with series do
begin
  xvalues.Order := lonone;
 if initseries then clear;
 if length( intervals ) < 1 then exit;
 //seriescolor := clblack;
 pen.Width := 3;
 for i := 0 to high( intervals[ 0 ] ) do
   if ( intervals[ 0, i ] > -1 ) and ( intervals[ 1, i ] > -1 ) then
   begin
     addnullxy( intervals[ 0, i ], y );
     addxy( intervals[ 0, i ], y );
     addxy( intervals[ 1, i ], y );
     addnullxy( intervals[ 1, i ], y );
   end;
end;
except
 exit
end;
result := true;
end;

function X_Delimiters2Series2010( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
var i, k : integer;
begin
result := false;
try
with series do
begin
 if initseries then clear;
 if length( intervals ) < 1 then exit;
 coloreachpoint := true;
 for i := 0 to high( intervals[ 0 ] ) do
 if ( intervals[ 0, i ] = -1 ) or ( intervals[ 1, i ] = -1 ) then
 begin
   if ( intervals[ 0, i ] > -1 ) then
   begin
    addxy( intervals[ 0, i ], y, '', clgreen );
    //valuecolor[ count -1 ] := clgreen;
    addnullxy( intervals[ 0, i ], y );
   end;
   if ( intervals[ 1, i ] > -1 ) then
   begin
    addxy( intervals[ 1, i ], y, '', clred );
    valuecolor[ count -1 ] := clred;
    addnullxy( intervals[ 1, i ], y );
   end;
 end;
end;
except
 exit
end;
result := true;
end;
function Intervals2Chart2010( chart : tchart; intvals : tdoublempp; y : integer ) : boolean;
var k : integer;
    line : tchartseries;
begin
result := false;
try
  with chart do
  begin
    {with series[0] do
    begin
     pen.Style := psSolid;
     pen.width := 4;
    end; }
    X_Intervals2Chart2010( series[4], y, intvals, false );
    X_Delimiters2Series2010( series[5], y, intvals, false );
   end;
except
 exit
end;
result := true;
end;
function X_IntervalsDelimiters2Series( series : tchartseries; y : integer; intervals : tdoublempp; initseries : boolean ): boolean;
var i, k : integer;
begin
result := false;
try
with series do
begin
 if initseries then clear;
 if length( intervals ) < 1 then exit;
 coloreachpoint := true;
 for i := 0 to high( intervals[ 0 ] ) do
 if ( intervals[ 0, i ] = -1 ) or ( intervals[ 1, i ] = -1 ) then
 begin
   if ( intervals[ 0, i ] > -1 ) then
   begin
    addxy( intervals[ 0, i ], y );
    valuecolor[ count -1 ] := clgreen;
   end;
   if ( intervals[ 1, i ] > -1 ) then
   begin
    addxy( intervals[ 1, i ], y );
    valuecolor[ count -1 ] := clred;
   end;
 end;
end;
except
 exit
end;
result := true;
end;
function Intervals2ChartSeries( chart : tchart; intvals : tdoublempp ) : boolean;
var k : integer;
    line : tchartseries;
begin
result := false;
try
  with chart do
  begin
    k := (seriescount div 2) +1;
    Line:= AddSeries(TLineSeries);
    with line do
    begin
     pen.Style := psSolid;
     pen.width := 4;
    end;
    X_Intervals2ChartSeries( line, k, intvals, true );
    Line:= AddSeries(TPointSeries);
    X_IntervalsDelimiters2Series( line, k, intvals, true );
   end;
except
 exit
end;
result := true;
end;
function CharTrealdyntable( chart : tchart ) : boolean;
var i : integer;
    intvals : tdoublempp;
    group1 : tseriesgroup;
    A, B, L : tintegerdynarray;
begin
randomize;
with chart do
begin
  leftaxis.Automatic := true;
 // LeftAxis.Minimum := 0;
 // LeftAxis.Maximum := 10 ;
  Axes.left.Increment := 1;
  for i := 0 to seriescount-1 do
   series[i].Clear;
  chart.SeriesList.Clear;
  legend.Visible := false;
  with title do
  begin
   text.Clear;
   Text.Add('Interval Chart');
   Font.Size := 14;
  // text.add('(Green: Interval Start Point Missing;  Red: Interval End Point Missing)');
  end;
  for i :=1 to 10 do
  begin
    //get interval data : {use a "dist" routine with two interger/occurrence dyn arrays as input }
//    CreateRandomIntervals( intvals, random( 50 )+1, random( 100 ) +10, random( 100 ) +10, 0.05 );
    CreateRandomSeries( A, 10 + random( 20 ), 10 + random( 100 ) );
    CreateRandomSeries( B, 10 + random( 20 ), 10 + random( 100 ) );
    if not GetABDurIntervals( A, B, L, intvals ) then exit;
    //add the data to chart series:
    if not Intervals2ChartSeries( chart, intvals ) then exit;
  end;
  Group1:= SeriesList.AddGroup('First group');
  for i := 0 to chart.SeriesCount-1 do
   Group1.Add( Chart[i] );
  SeriesList.Groups[0].Show;
end;

end;

end.
