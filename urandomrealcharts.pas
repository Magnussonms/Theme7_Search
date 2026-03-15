unit urandomrealcharts;
//independent

interface

uses vcltee.chart;

function RealMaxLength : integer;
function RandomMaxLength : integer;
function RRdiffSum : double;

function RealToChart( chart : tchart ) : boolean;
function RealToChart2010( chart : tchart ) : boolean;

function RandomStatsTochart( chart : Tchart; randomkind : byte ) : boolean;
function StatToChart( chart : tchart; randomkind : byte ): boolean;
function ProbsToChart ( chart : Tchart; randomkind : byte ): boolean;
function RRfreqDiffToChart( chart : tchart; randomkind : byte ): boolean;

procedure InitChart1( chart : tchart; dnam, param : string; loops : integer);

procedure InitChart2( chart : tchart; dnam, param : string; loops : integer  );

procedure InitChart3( chart : tchart; dnam, param : string; loops : integer );

procedure InitChart4( chart : tchart; dnam, param : string; loops : integer );

implementation
uses uvariables, dialogs, graphics,
 SysUtils, types, math, udyntools, udynstats, udatamodule, udynlists ;

procedure InitChart1( chart : tchart; dnam, param : string; loops : integer);
var i : integer;
begin
with chart do
begin

 update;

 with title do
 begin
   Font.Name := 'Arial';
   Font.Size := 14;
   Font.Color := clBlack;
   Font.Style := [fsBold];
   text.Clear;
   Text.Add('Pattern ' + param + ' Distributions' );
   {if testindex > -1
    then text.add( 'With mean and std for ' + inttostr(loops) + ' runs.' + '  Data=' + dnam)
    else text.add( 'With mean and std for ' + inttostr(loops) + '  ' + 'Random' + ' runs.' + '  Data=' + dnam); }
 end;

 with BottomAxis.title do
 begin
   Caption := 'Pattern ' + param;
   Font.Name := 'Arial';
   Font.Size := 12;
 end;

 with LeftAxis.Title do
 begin
   Caption   := 'Independent Patterns';
   Font.Name := 'Arial';
   Font.Size := 12;
 end;

 series[0].Title := 'Real';
 series[1].Title := 'Shuffling Mean';
 series[2].Title := 'Rotation  Mean';

 update;

end;
end;

procedure InitChart2( chart : tchart; dnam, param : string; loops : integer  );
var i : integer;
begin

with chart do
begin

//  for i := 0 to seriescount-1 do series[i].Clear;

  update;

  with title do
  begin
   Font.Name := 'Arial';
   Font.Size := 14;
   Font.Color := clBlack;
   Font.Style := [fsBold];
   text.Clear;
   Text.add( 'Global Deviation From Random' );
{   if testindex > -1
    then text.add( 'With mean and std for ' + inttostr(loops) + ' runs.' + '  Data=' + dnam)
    else text.add( 'With mean and std for ' + inttostr(loops) + '  ' + 'Random' + ' runs.' + '  Data=' + dnam);}
  end;

  with BottomAxis.title do
  begin
   Caption := 'Pattern ' + param;
   Font.Name := 'Arial';
   Font.Size := 12;
  end;

  with LeftAxis.Title do
  begin
   Caption   := 'Standard Deviations from Random Mean';
   Font.Name := 'Arial';
   Font.Size := 12;
  end;

 update;

 end;
end;

procedure InitChart3( chart : tchart; dnam, param : string; loops : integer );
var i : integer;
begin
with chart do
begin

//  for i := 0 to seriescount-1 do series[i].Clear;

  update;

  with title do
  begin
   Font.Name := 'Arial';
   Font.Size := 14;
   Font.Color := clBlack;
   Font.Style := [fsBold];
   text.Clear;
   Text.add( 'Probability of Real Deviation From Random'  );
{   if testindex > -1
    then text.add( 'With mean and std for ' + inttostr(loops) + ' runs.' + '  Data=' + dnam)
    else text.add( 'With mean and std for ' + inttostr(loops) + '  ' + 'Random' + ' runs.' + '  Data=' + dnam);}
  end;

  with BottomAxis.title do
  begin
   Caption := 'Pattern ' + param;
   Font.Name := 'Arial';
   Font.Size := 12;
  end;

  with LeftAxis do
  begin
    with Title do
    begin
     Caption   := 'Log10( Probability of Real = Random ) -- only values > approx. -7';
     Font.Name := 'Arial';
     Font.Size := 12;
    end;
    automatic := true;
  end;

 update;

 end;
end;

procedure InitChart4( chart : tchart; dnam, param : string; loops : integer );
var i : integer;
begin

with chart do
begin

 // for i := 0 to seriescount-1 do series[i].Clear;

  update;

  with title do
  begin
   Font.Name := 'Arial';
   Font.Size := 14;
   Font.Color := clBlack;
   Font.Style := [fsBold];
   text.Clear;
   Text.add( 'Mean Occurrence in Randomized Data as % of Real Data Occurrence' );
  end;

  with BottomAxis.title do
  begin
   Caption   := 'Pattern ' + param;
   Font.Name := 'Arial';
   Font.Size := 12;
  end;

  with LeftAxis do
  begin
    with Title do
    begin
     Caption   := 'Random as % of Real';
     Font.Name := 'Arial';
     Font.Size := 12;
    end;
    automatic := true;
  end;

  update;

 end;
end;

function RealToChart2010( chart : tchart ) : boolean;
var i : integer; v : extended;
begin
result := false;

try

 with chart do
 begin

   with series[0] do
   begin
     clear;
     for i := 2 to high( xrealstats ) do
     begin
      AddXY( i, xrealstats[ i, 1 ] );
     end;
   end;

 end;

except
 showmessage('RealToChart2010');
 exit;
end;

result := true;
end;



function RealToChart( chart : tchart ) : boolean;
var i : integer; v : extended;
begin
result := false;

try

 with chart do
 begin

   with series[0] do
   begin
     clear;
     for i := 0 to high( realdatafre ) do
     begin
      AddXY( realdatafre[ i, 0], realdatafre[ i, 1 ] );
     end;
   end;

 end;

except
 showmessage('RealToChart');
 exit;
end;

result := true;

end;


function RandomStatsTochart( chart : Tchart; randomkind : byte ) : boolean;
var i, j : integer; v : extended;
begin
result := false;

try

 //if randomkind = 1 then j := 2 else j := 1;

 with chart do
 begin

  j := randomkind;

  with series[ j ] do
  begin
     clear;
     for i := 2 to high( ranstats ) do
     begin
      addxy( i, ranstats[ i, 1 ]);
     end;
  end;

  with series[ j+2 ] do
  begin
     clear;
     for i := 2 to high( ranstats ) do
     if i <= high( xrealstats ) then
     begin
      addxy( i, (ranstats[ i, 1 ] +  ranstats[ i, 3 ]) );
     end;
  end;

  chart.Update;
end;
except
 exit
end;
result := true;
end;

function StatToChart( chart : tchart; randomkind : byte ): boolean;
var i, k, j : integer; x : tdoubledynarray;
begin
result := false;
try

 if randomkind = 1 then j := 2 else j := 1;

 with chart do
 begin
    Series[ j-1 ].Clear;
    if length( ranstats ) > 0 then
     with series[ j-1 ] do
      for i := 0 to high( ranstats ) do
       if i <= high( xrealstats ) then
        if ( ranstats[ i, 3 ] > 0 ) then
         AddXY( i, ( xrealstats[ i, 1 ] - ranstats[ i, 1 ] ) /  ranstats[ i, 3 ] );

  Update;
 end;

except
  exit
end;
result := true;
end;

function RRfreqDiffToChart( chart : tchart; randomkind : byte ): boolean;
var i, k : integer;
begin
result := false;
try

 with chart do
 begin
    Series[ randomkind-1 ].Clear;
    with series[ randomkind-1 ] do
     for i := 2 to high( ranstats ) do
     if i <= high( xrealstats ) then
     begin
       if xrealstats[ i, 1 ] > 0 then
        AddXY( i, ( ranstats[ i, 1 ] / xrealstats[ i, 1 ] ) * 100.0 );
     end;

//   series[ randomkind - 1 + 2 ].clear;
//   series[ randomkind - 1 + 2 ].DataSource := series[ randomkind-1 ];
//   series[ randomkind - 1 + 2 ].checkdatasource;
  Update;
 end;


except
  exit
end;
result := true;
end;

function RandomMaxLength : integer;
var i : integer;
begin
  for i := 0 to high( ranstats ) do
  begin
    if ranstats[ i, 1 ] > 0
     then result := i;
  end;
end;

function RealMaxLength : integer;
var i : integer;
begin
  result := -1;
  for i := 0 to high( realdatafre ) do
  begin
    if realdatafre[ i, 1 ] > 0 then
     if realdatafre[ i, 0 ] > result
      then result := round( realdatafre[ i, 0 ] );
  end;
end;       

function RRdiffSum : double;
var i, k, randmaxlen : integer; diff, diffsum : double;
begin
result := -1;
try

  diffsum := 0;
  diffsum   := 0;

  for i := 0 to high( ranstats ) do
  begin
   k := GetFreIndexof( realdatafre, i );
   if ( k > -1 ) and ( ranstats[ i, 3 ] > 0 ) and ( realdatafre[ k, 0 ] = i ) then
   begin
     diff := ( realdatafre[ k, 1 ] - ranstats[ i, 1 ] ) / ranstats[ i, 3 ] ;
     diffsum := diffsum + diff;
   end;
  end;
  
except
  exit
end;
 result := diffsum;
end;




function ProbsToChart ( chart : Tchart; randomkind : byte ): boolean;
var i, k : integer; v : extended;
begin
result := false;
v := 0;
try
 with chart do
 begin
  Series[ randomkind - 1].Clear;
  with series[randomkind - 1] do
   for i := 0 to high( ranstats )do
   begin
     k := GetFreIndexof( realdatafre, i );
     if ( k > -1 ) and ( realdatafre[ k, 1 ] > ranstats[ i , 1 ] ) and ( ranstats[ i , 3 ] > 0 ) then
     begin
      // Berlin!
      {try
       v := NormDist( realdatafre[ k, 1 ], ranstats[ i , 1 ], ranstats[ i, 3 ], true );
      except
       exit;
      end; }
      v := 1 - v;
    //  if v < mindouble then v := mindouble;
      if v > 0 then AddXY( i, log10( v ));
     end;
   end;  
 Update; //chart1
 end;
except
 exit;
end;
result := true;
end;


end.
