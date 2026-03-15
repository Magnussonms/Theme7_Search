unit uintervals2;

interface

uses types, utypes;

Function InIntervalNum( a : Longint; intervals : TdynIntPairs ) : Longint;

function GetABintervals( A, B : Tintegerdynarray; mindt, maxdt : integer; var L : Tintegerdynarray;
                        intervals : TdynIntPairs; var zdab : Tdab ) : boolean;

function DynInt2Fre( L : TIntegerDynArray; var fredyn : T2Dintegerdynarr ) : boolean;

implementation
uses math, dialogs;

function xxSorTIntegerDynArray( var Arr: TIntegerDynArray; order : byte ) : boolean;
var
   count : integer;
   J, K      : integer;
   ThisValue : integer;
                                      {Mod. #1}
function LOrG( a, b : double; order : byte ) : boolean;
begin
result := false;
 if order = 0 then result := a < b;
 if order = 1 then result := a > b;
end;
begin
result := false;

   if not order in [0..1] then exit;
//   if order = 0 then fx := less;
//   if order = 1 then fx := greater;

   //Checks -----------------------------------
   if not assigned( arr ) then
   begin
    //showmessage( 'SorTIntegerDynArray: not assigned( arr )');
    exit;
   end;
{   writeln('Begin SortSIR:  count=', count ); }        {Mod. #3}
   count := high( Arr );
   if Count < 0 then
   begin
    //showmessage( 'SorTIntegerDynArray: Count <= 1');
    exit;                             {Mod. #2}
   end;
   //-------------------------

   for J := 1 to Count do
      begin
         ThisValue := Arr[J];
         K := J - 1;
         while (K > -1) and {(ThisValue > Arr[K])} LorG( ThisValue, Arr[K], order ) do            {Mod. #4}
            begin
               Arr[K + 1] := Arr[K];
               K := K - 1
            end;
         Arr[K + 1] := ThisValue
      end;

result := true;//CheckOrder( arr, order );
end;


function DynInt2Fre( L : TIntegerDynArray; var fredyn : T2Dintegerdynarr ) : boolean;
var i, v, xv: integer;
begin
result := false;
try

  if length( L ) < 2 then exit;

  if not xxSorTIntegerDynArray(  L, 0 ) then
  begin
   showmessage('not SorTIntegerDynArray(  L )');
   exit;
  end;

  finalize( fredyn );
  v  := -maxint;

  for i := 0 to high( L ) do
  begin

   xv := round( L[ i ] );

   if xv <> v then
   begin

       v := xv;

       setlength( fredyn, length( fredyn ) + 1, 2 );

       fredyn[ high( fredyn ), 0 ] := v;
       fredyn[ high( fredyn ), 1 ] := 1

   end
   else inc( fredyn[ high( fredyn ), 1 ] );

  end;

except
end;
result := length( fredyn ) > 0;
end;


Function InIntervalNum( a : Longint; intervals : TdynIntPairs ) : Longint;
var i : Longint;
begin
result := -1;
for i := 0 to high( intervals ) do
 if ( a >= intervals[ i, 1 ] ) and ( a <= intervals[ i, 2 ] ) then
 begin
   result := i;
   exit
 end;
end;

function AdddAB( var x : TdAB; v1, v2, v3 : integer ) : boolean;
var i : integer;
begin
result := false;
try

  setlength( x, length( x ) +1 );

  x[ high( x ), 1 ] := v1;
  x[ high( x ), 2 ] := v2;
  x[ high( x ), 3 ] := v3;

except
  exit
end;
result := true;
end;

function CheckTdab( odab : tdab ): boolean;
var i : integer;
begin
result := false;
try

  if length( odab ) > 1 then
   for i := 0 to high( odab )-1 do
   begin

       if odab[ i+1, 1 ] <= odab[ i, 1 ] then exit;

       if odab[ i+1, 2 ] <= odab[ i, 2 ] then exit;

   end;

except
 showmessage('Checkodab: exception');
 exit;
end;
result := true;
end;

function xxAddInt( var x : Tintegerdynarray; v : integer ) : boolean;
begin
result := false;
try

 setlength( x, length( x ) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;


function GetABintervals( A, B : Tintegerdynarray; mindt, maxdt : integer; var L : Tintegerdynarray;
                        intervals : TdynIntPairs; var zdab : Tdab ) : boolean;
var i, j, dt : integer;
begin
result := false;
try

  finalize( L );
  finalize( zdab );

  i := 0;
  j := 0;

  while ( i <= high( A ) ) and ( j <= high( B ) ) do
  begin

     dt := ( B[ j ] - A[ i ] );

     if ( dt < mindt ) then
     begin
       inc( j )
     end;

     if ( dt > maxdt ) then
     begin
       inc( i )
     end;

     if {( dt >= mindt )} inrange( dt, mindt, maxdt ) then
       if (( i < high( A ) ) and ( B[ j ] - A[ i + 1 ] >= mindt  )) then
       begin
        inc( i )
       end
       else
       begin
         if ( InIntervalNum( B[ j ], intervals ) = InIntervalNum ( A[ i ] , intervals )) then
         begin
            if not AdddAB( zdab, i{+1}, j{+1}, dt ) then exit;
            if not CheckTdab(zdab ) then exit;
            if not xxaddint( L, dt ) then exit;
         end;

         inc( i );
         inc( j )

       end;

  end;

  if length( L ) <= 0 then exit;

  if length( zdab ) > min( length(a), length(b)) then exit;

  if length( L ) <> length( zdab ) then exit;

except
  showmessage('GetABintervals: exception');
  exit
end;
result := true;
end;


end.
