unit utimeoverlaps;

interface

Function Section( a1, a2, b1, b2 : longint ) : integer;
function IdOverlapSum( ida, idb : longint; var noverlaps : integer ) : integer;

Procedure GetDoubleTime03( id, i : longint; var t1, t2 : longint );

implementation
uses ubpfunctions, umpmtfunctions, uvariables, umathlog, uddura, Dialogs, SysUtils, math;

Procedure GetDoubleTime03( id, i : longint; var t1, t2 : longint );
begin
//with vtsp do
with bp[id]^  do
begin

   t1 := SerT( b_ser, -1 +i );
   t2 := SerT( e_ser, -1 +i );

end;end;

Function SumAndSection( a1, a2, b1, b2 : longint; var xsum, xsec : longint ) : boolean;
begin
result := false;

if  inrange( b1, a1, a2 ) or inrange( a1, b1, b2 )  or
    inrange( a2, b1, b2 ) or inrange( b2, a1, a2 )  then
begin

  xsum := Max( a2, b2 ) - Min( a1, b1 ) +1;
  xsec := Min( a2, b2 ) - Max( a1, b1 ) +1;

  if xsec > 0 then
  begin
   result := true;
  end;
end;
end;

Function Section( a1, a2, b1, b2 : longint ) : integer;
begin
result := 0;

if  inrange( b1, a1, a2 ) or inrange( b2, a1, a2 ) then
begin

  result := Min( a2, b2 ) - Max( a1, b1 ) +1;

end;
end;

function IdOverlapSum( ida, idb : longint; var noverlaps : integer ) : integer;
var i, j, a1, a2, b1, b2, sec, sectot, diff, nx, dur : longint;
begin
sectot    := 0;
result    := 0;
noverlaps := 0;

//with vtsp do
for i := 1 to nofnode( ida ) do
begin

  a1 := SerT( bp[ida]^.b_ser, i );
  a2 := SerT( bp[ida]^.e_ser, i );

 for j := 1 to nofnode( idb ) do
 begin

  b1 := SerT( bp[idb]^.b_ser, j );
  b2 := SerT( bp[idb]^.e_ser, j );

  sec := Section( a1, a2, b1, b2 );

  if sec > 0 then inc( noverlaps );

  sectot := sectot +  sec;
 end;
end;

result := sectot;

end;

(*
Procedure GetOverlapStats( ida, idb : longint; var aveoverlap, minoverlap : longint );
var over, i, a1, a2, b1, b2, sum, suMTot, sec, sectot : longint;
begin
minoverlap := 30000;
aveoverlap := -88;
suMTot := 0;
sectot := 0;

with vtsp do
if nofnode( ida ) = nofnode( idb ) then
for i := 1 to nofnode( ida ) do begin

  GetDoubleTime03( ida, i, a1, a2 );
  GetDoubleTime03( idb, i, b1, b2 );

  {writeln('a1, a2, b1, b2 = ', a1, ' ', a2, ' ', b1, ' ', b2 );}

  if OverLap03( a1, a2, b1, b2 , sum, sec ) then begin

    over := 0;
    if sum > 0 then over := round( ( sec / sum ) * 100.0 ) ;
    if over < minoverlap then minoverlap := over;

    suMTot := suMTot + sum ;
    sectot := sectot + sec ;

   end else exit;
 end;

 aveoverlap := -88;
 if suMTot > 0 then aveoverlap := round( (sectot / suMTot ) * 100.0 );

end;
  *)

end.
