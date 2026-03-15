unit umultiplexing;

interface

uses types, utypes;

function Arr2Value( x : tbytedynarray ) : byte;
function Value2Arr( v : integer ) : tbytedynarray;

function MultiplexValue2Arr( v : integer; var x : tbytedynarray; base : integer ) : boolean;
function MultiplexArr2Value( x : tbytedynarray; base : integer; var v : integer ) : boolean;

implementation
uses math, ustats, dialogs, sysutils;

function MultiplexValue2Arr( v : integer; var x : tbytedynarray; base : integer ) : boolean;
var w, q,  i, k : integer;
begin
result := false;
try

  w := v;
  for i := high( x ) downto 0 do
  begin

    q := myintpower( base, i );

    k := w div q ;

    if ( i ) > high( x ) then setlength( x, i + 1 );
    x[ i ] := k;

    w := w - ( k * myintpower( base, i ) );

  end;

except
 exit
end;
result := true;
end;


function Value2Arr( v : integer ) : tbytedynarray;
var w, q,  i, k : integer;
begin
finalize( result );
try

  setlength( result, 8 );
  w := v;
  for i := high( result ) downto 0 do
  begin

    q := myintpower( 2, i );

    k := w div q ;

    if ( i ) > high( result ) then setlength( result, i + 1 );
    result[ i ] := k;

    w := w - ( k * myintpower( 2, i ) );

  end;

except
 exit
end;
end;

function MultiplexArr2Value( x : tbytedynarray; base : integer; var v : integer ) : boolean;
var y, i, k : integer;
begin
result := false;
try

  v := 0;
  for i := 0 to high( x ) do
   inc( v, myintpower( base, i ) * x[ i ] );

except
 exit
end;
result := true;
end;

function Arr2Value( x : tbytedynarray ) : byte;
var i  : integer;
begin
result := 0;
i := 0;
try

  if length( x ) > 8 then
  begin
    showmessage('Arr2Value error: length( x )=' + inttostr( length( x )));
    exit;
  end;

  if length( x ) > 0 then
  begin
   i := 0;
   for i := 0 to high( x ) do
    inc( result, myintpower( 2, i ) * x[ i ] );
  end;

except
 showmessage('Arr2Value exception: i=' + inttostr( i ));
 exit
end;
end;




end.

