unit umppcharting;

interface

uses vcltee.TeEngine, utypes;

function MPPdyn2ChartSeries( const xxmpp: tmpp; Series : TchartSeries ) : boolean;

procedure MPPfreqChart( xmpp : Tmpp; Series : TchartSeries );


implementation

function MPPdyn2ChartSeries( const xxmpp: tmpp; Series : TchartSeries ) : boolean;
var i, j : integer;
begin
result := false;
try
  with series do
    for i := 0 to high( xxmpp ) do
    if assigned( xxmpp[ i ] ) then
    for j := 0 to high( xxmpp[ i ] ) do
    begin
     addxy( xxmpp[ i, j ], i+1, '', clTeeColor );
    end;
except
  exit
end;
result := true;
end;

procedure MPPfreqChart( xmpp : Tmpp; Series : TchartSeries );
var i : integer;
begin
with series do
 for i := 0 to high( xmpp ) do
  if assigned( xmpp[ i ] ) then
    addxy( i+1, length( xmpp[i] ) );
end;


end.
