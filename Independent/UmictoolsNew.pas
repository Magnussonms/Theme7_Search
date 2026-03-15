unit UmictoolsNew;

interface

uses types;

function IsPointInRect( pt : tpoint; arect : Trect ): boolean;

function BoolToNum( a : boolean ) : integer;

function BoolToNumStr( a : boolean ): string;

function AbsInt( x : integer ) : integer ;

function Overlap( a, b, c, d : integer ): boolean;

function ProCentProgressStr( value, maxvalue : integer ) : string;

function GetOtherString( str : string; sep : string; var out1, out2 : string ) : boolean;

implementation
uses sysutils, udynlists, math;

function IsPointInRect( pt : tpoint; arect : Trect ): boolean;
begin
with arect do
  result := ( pt.X >= min(left, right) ) and ( pt.X <= max(left, right) )  and
            ( pt.Y >= min( top, bottom ) ) and ( pt.Y <= max( top, bottom ) ) ;
end;

function GetOtherString( str : string; sep : string; var out1, out2 : string ) : boolean;
var i : integer; s : string;
begin
  result := false;
  s := str;
  out1 := s;
  out2 := '';
  i := pos( sep, s );
  if i <= 0 then exit;
  out1 := trim( copy( s, 0, i-1 ));
  delete( s, 1, i );
  out2 := trim( s );
  result := true;
end;

function BoolToNum( a : boolean ) : integer;
begin
 result := 0;
 if a then result := 1;
end;

function BoolToNumStr( a : boolean ): string;
begin
  result := inttostr( booltonum( a ));
end;

function AbsInt( x : integer ) : integer ;
begin
  if x >= 0 then AbsInt := x else Absint := -x;
end;

function Overlap( a, b, c, d : integer ): boolean;
begin
 result := (( a >= c ) and ( a <= d )) or
           (( b >= c ) and ( b <= d ));
end;

function ProCentProgressStr( value, maxvalue : integer ) : string;
begin
result := '-1';
if ( value >= 0 ) and ( value <= maxvalue ) and ( maxvalue > 0 ) then
 result := inttostr( round(( value / maxvalue ) * 100. )) ;
end;


end.
