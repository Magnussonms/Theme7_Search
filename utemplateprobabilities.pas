unit utemplateprobabilities;
// independent

interface

uses vcltee.chart, utypes;

function NewPofTemplate( nodeid : integer ): double ;

//function PofTemplate( nodeid : integer ): double ;

function PofQ( nodeid : integer): double ;

function ChartOfTemplate_P_vs_Length( chart : tchart; f : Tdoublefunconeint; titlestr : string  ): boolean;

function MeanProbabilityChart1( chart : tchart; f : Tdoublefunconeint; titlestr : string  ): boolean;


implementation
uses udistandtest, ubintest2011, uintstats, urawdata, uobspertools, ubpfunctions, uvariables, upatfunctions, udyntools,
utreetemplates, math, types, dialogs, udynpattools, uddura, SysUtils, uio24, Graphics;

function ChartOfTemplate_P_vs_Length( chart : tchart; f : Tdoublefunconeint; titlestr : string  ): boolean;
var i, j : integer;  p : extended;
begin
result := false;
//if not assigned( vtsp ) then exit;
with Chart do
begin

  series[0].Title := 'Mean';
  series[1].Title := 'Min';
  series[2].Title := 'Max';

  with title do
  begin
   Font.Name  := 'Arial';
   Font.Size  := 14;
   Font.Color := clBlack;
   Font.Style := [fsBold];
   Text[0]    := TitleStr;
  end;

  with leftaxis.title do
  begin
   Font.Name := 'Arial';
   Font.Size := 12;
   Caption   := 'Log10( P( Template ) )';
  end;

  with bottomaxis.title do
  begin
   Font.Name := 'Arial';
   Font.Size := 12;
   Caption := 'Template Length';
  end;
  
end;

with {vtsp,} chart do
begin
 for i := 0 to seriescount-1 do series[i].Clear;
 with series[0] do
 for i := nprim+1 to nnodes do
 begin
   p := pofq( i );
   if ( p <> 0 )
    then addxy( bp[i]^.len, log10( f( i )))
    else addxy( bp[i]^.len, log10( myminfloat));
 end;
end;
result := true;
end;

{function PofTemplate( nodeid : integer ): double ;
var p : extended;  i, x1, x2, id, kz, totobst : integer;
x : ttemplate;
begin
result := 999;
try

  kz := 0;
  setlength( x, bp[ nodeid ]^.len, 3 );
  MakeTemplate( bp[ nodeid ], x, kz );

  fsetobstime;
  p := 1;
  for i := 1 to high( x ) do
  begin

     id := x[ i, 0 ];

     x1 := x[ i-1, 1 ];
     x2 := x[ i-1, 2 ];

     if not inrange( id, 1, nprim )
      then showmessage('inrange( id, 1, nprim )');

     totobst := fgetobstime;
     if totobst = 0 then
     begin
      showmessage('PofTemplate: totobst = 0 ');
      exit;
     end;
     p := p * (1. - power( 1. - ( nofnode( id ) / totobst  ), x2-x1+1 ) )

  end;

result := p;
except
  exit;
end;
end;

}

function NewPofTemplate( nodeid : integer ): double ;
var p : extended;  i, totobst : integer;
 terms : tintegerdynarray;
 xmin, xmax : integer; xmean, xmedian, xmode, xstd, xrange : extended;
begin
result := 999;
try

  if not  GetDynTermList( bp[ nodeid ], terms ) then exit;

  totobst := fgetobstime;
  if totobst = 0 then
  begin
    showmessage('PofTemplate: totobst = 0 ');
    exit;
  end;

  p := 1.0;

  for i := 1 to high( terms ) do
  begin

     OneColumnStats( nodeid, i, xmin, xmax, xmean, xmedian, xmode, xstd, xrange ); //first col is #1

     if not inrange( terms[ i ], 1, nprim )
      then showmessage('NewPofTemplate: not inrange( id, 1, nprim )');

     p := p * (1. - power( 1. - ( nofnode( terms[ i ] ) / totobst  ), xrange ) )

  end;

result := p;
except
  exit;
end;
end;

function PofQ( nodeid : integer ): double ;
var p : extended; na : integer; arr : tintegerdynarray;
begin
result := 999;

try

 if not  GetDynTermList( bp[ nodeid ], arr ) then exit;

 na := nofnode( arr[ 0 ] );

 p := newpoftemplate( nodeid );

 result := GeneralTestESBPCSDaniel( na, nofnode( nodeid ), p );

except
  exit;
end;

if result < mindouble
 then result := mindouble;
end;


function MeanProbabilityChart1( chart : tchart; f : tdoublefunconeint; titlestr : string  ): boolean;
var x, y : tdoubledyndynarr;
begin

//GetTemplate_P_distri( x, f );
 if not GetPatFdistri( xlengthofnode, f, x ) then exit;
 if GetDynDynStats( x, y ) then DoubleDynStatsToChart( log10, Chart, y );

with Chart do
begin

  with title do
  begin
   Font.Name  := 'Arial';
   Font.Size  := 14;
   Font.Color := clBlack;
   Font.Style := [fsBold];
   Text[0]    := titlestr;
  end;

  with leftaxis.title do
  begin
   Font.Name := 'Arial';
   Font.Size := 12;
   Caption   := 'Mean Log10( P( Template ) )';
  end;

  with bottomaxis.title do
  begin
   Font.Name := 'Arial';
   Font.Size := 12;
   Caption := 'Template Length';
  end;

 end;
end;



end.
