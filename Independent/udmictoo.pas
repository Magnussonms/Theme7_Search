UNIT  udmictoo;
 
INTERFACE

uses utypes, umathlog, types, classes ;

//function NActorsInPat( id : integer ) : integer;

function CheckCodedSyntax( s : string; var e : Tintegerdynarray; var errstr : string ) : boolean;

function Initialize2SideDir( var x : t2sidedir ) : boolean;
function Count2sideDir( var n0, n1, s0, s1 : integer ): boolean;

function GetVarVal( item : string; var icol, irow : integer ): boolean;
function Code2EventArr( s : string; var e : Tintegerdynarray ) : boolean;
function EventType2BehaviorType( et : Tintegerdynarray; var bt : Tintegerdynarray; vvtvarnames : tstrings ): boolean;
function GetClassNameofItem( item : string; vvtfieldnames : tstrings; var classname : string ): boolean;

function TrunckedTo( str : string; len : integer ) : string;

// function LT3Ints( x, y : T3Ints ) : boolean;

function GetTime( x : string ) : integer;
function GetEvent( x : string ) : string;

function Float2Str( x : double ) : string;
function Text2Num( str : string ) : double;
function Text2Int( str : string ) : integer;
function BoolText2Int( str : string; var value : integer ) : boolean;

function xbetween( min, x, max : integer ) : boolean;

function procent( a, b : integer) : integer;

Function IntervalWithin( a,b, c, d : integer ) : boolean;

function Pow( Number, Exponent: double ): double;

Procedure Inv( var L : integer );
{Function Nocc( fmat : tfremat; i1, i2 : integer ) : integer; }

procedure IncReal( var x : real; increment : real );

Procedure ReplaceCharAbyB( var str : string; a, b : char );

Procedure CopyArr( var A, B : TpPatTab;  N : integer );

Procedure CopyIdsArray( var A : TpIdsArray;  var Na : integer;
                        var B : TpIdsArray;  var Nb : integer );

{Procedure ProCentFini( x, y , fini, last : real);}

Function AlphaNumeric( xxx : string ) : boolean ;

Function Numeric( xxx : string ) : boolean ;

Function IsInteger( xxx : string ) : boolean ;
Function IsPosInteger( xxx : string ) : boolean ;
Function IsRealNumber( str  : string ) : boolean ;

//Procedure xNew( var p : pointer );


Procedure IncDecARROW( ch : char; var i : integer; min, max : integer );

Function GetActorName( actor_number : integer ) : string;

//Procedure IniVarOnOff( truthval : boolean );
{Function SomeSelClass( event : tevent ) : boolean;}

Procedure DataTooBig( message : string );
Procedure JobTooBig( message : string );

Procedure ReadUpcase( var ch : char );

Procedure StrikeAnyKey;
Procedure StrikeAny;

//Procedure CopyFile( var tx, ty : text );

{Procedure FileToScreen(  filename : string );}
// Procedure FileToPrinter( filename : string );

Procedure ShowMem( mess : string );

function Rof( ival : integer ) : real ;
function RofWord( ival : word ) : real ;

PROCEDURE DelPreBlancks( VAR buf : string );
PROCEDURE DelBlancks( VAR buf : string );
Procedure RemoveSpaces( var s : string );

FUNCTION EmptyLine( line : string ) : boolean ;
Function Stringof( number : integer ) : string;


procedure ConvLow(var ConvString: String );

//function SumIdFreqs( i1, i2 : integer) : integer;

{procedure ConvUp(var ConvString: String );}

{Procedure WriteProcent( x, y, a, b : integer );}

IMPLEMENTATION
uses uio24,  ustringlist, urawdata, SysUtils, udsmall, udinbuf, Dialogs, math, uvariables,
udynlists;

function Initialize2SideDir( var x : T2sidedir ) : boolean;
var i, j :integer;
begin
result := false;
try

if length( x[ 0 ] ) > 0 then
 finalize( x[ 0 ] );

if length( x[ 1 ] ) > 0 then
 finalize( x[ 1 ] );

except
 exit
end;
result := true;
end;

function Count2sideDir( var n0, n1, s0, s1 : integer ): boolean;
var i, j, k :integer; x, y: array[0..1] of integer;
begin
result := false;
try

  n0 := 0;
  n1 := 0;
  k := high( framedir[ 0 ] );
  if  high( framedir[ 1 ] ) > k then
   k := high( framedir[ 1 ] );

  x[ 0 ] := 0;
  x[ 1 ] := 0;

  y[ 0 ] := 0;
  y[ 1 ] := 0;

  for i := 0 to 1 do
   for j := nprim+1 to high( framedir[ i ] ) do
   begin
     if length( framedir[ i, j ] ) > 0 then
     begin
      if bp[ j ]^.selected then inc( y[ i ] );
      inc( x[ i ] );
     end;
   end;

   n0 := x[ 0 ];
   n1 := x[ 1 ];

   s0 := y[ 0 ];
   s1 := y[ 1 ];

except
 exit
end;
result := true;
end;


function ClassesOfEventType( s : string; var classlist : tstringlist ): boolean;
var i, j, icol, ival :integer; temp : tstringlist;
begin
result := false;
try

 classlist.clear;
 temp.Clear;
 //extracttokenss( s, ',', '"', true, temp );

 string2list( s, ',', temp, false ); // Berlin

 for i := 0 to temp.Count - 1 do
 begin
   getvarval( temp[ i ], icol, ival );
 end;

except
 exit
end;
result := true;
end;

function GetVarVal( item : string; var icol, irow : integer ): boolean;
var i, j : integer;
begin
 result := false;
 icol := -1;
 irow := -1;
 for i := 0 to high( varvaldir ) do
 begin
  j := varvaldir[i].indexof( item );
  if j > -1 then
  begin
   icol := i+1;
   irow := j+1;
   result := true;
   exit;
  end;
 end;
end;

function GetClassNameofItem( item : string; vvtfieldnames : tstrings; var classname : string ): boolean;
var i, j, icol, irow : integer;
begin
 result := false;
 icol := -1;
 irow := -1;
 for i := 0 to high( varvaldir ) do
 begin
  j := varvaldir[i].indexof( item );
  if j > -1 then
  begin
   classname := vvtfieldnames[ i ];
   result := true;
   exit;
  end;
 end;
end;

function Code2EventArr( s : string; var e : Tintegerdynarray ) : boolean;
var i, ivar, ival : integer; r : string;
begin
result := false;
try

  for i := 0 to high( e ) do e[ i ] := 0;

  r := trim( s );
  if pos(',', r ) = 0 then
   r := r + ',';
  //extracttokenss( r, ',', '"', false, codeworklist );
  string2list( r, ',', codeworklist, false ); // Berlin
  for i := 0 to codeworklist.Count - 1 do
    if not getvarval( codeworklist[i], ivar, ival ) //and
            // SetIntegerList( e, ivar-1, ival ) )
              then showmessage('EventTypeName2EventArr error: ' + codeworklist[i] + '  not found')
              else e[ ivar-1 ] := ival;
except
 exit
end;
result := true;
end;

function CheckCodedSyntax( s : string; var e : Tintegerdynarray; var errstr : string ) : boolean;
var i, ivar, ival : integer; r : string;
begin
result := false;
try
  finalize( e );
  r := trim( s );
  //extracttokenss( r, ',', '"', true, codeworklist );
  string2list( r, ',', codeworklist, false ); // Berlin
  for i := 0 to codeworklist.Count - 1 do
    if not ( getvarval( codeworklist[i], ivar, ival ) and SetIntegerList( e, ivar-1, ival ) )then
    begin
     errstr := codeworklist[i];
     exit;
    end;
except
 exit
end;
result := true;
end;



function EventType2BehaviorType( et : Tintegerdynarray; var bt : Tintegerdynarray; vvtvarnames : tstrings ): boolean;
var i :integer;
begin
result := false;
try

  finalize( bt );
  CopyList2List( et, bt );
  for i := 0 to high( et ) do
  begin
   if ( lowercase( vvtvarnames[i] ) = 'actor' ) or
      ( lowercase( vvtvarnames[i] ) = 'b_e' )
      then SetIntegerList( bt, i, 0 );
  end;

except
 exit
end;
result := true;
end;

function TrunckedTo( str : string; len : integer ) : string;
var s : string;
begin
   s := str;
   if length(s) > len then delete(s, len+1, 10000);
   TrunckedTo := s;
end;

function Float2Str( x : double ) : string;
begin
 Float2Str := FloatToStrF( x, ffGeneral, 15, 4);
end;

function GetTime( x : string ) : integer;
var i, T, err : integer; s : string;
begin
GetTime := -1;

  s := x;

  i := pos( ' ' , s );

  if i > 0 then
  begin
    val( copy( s, 1, i-1 ), T, err );
    if err = 0 then GetTime := T else exit;
  end;

end;

function GetEvent( x : string ) : string;
var s : string;
begin

    s := x;
    delete( s, 1, pos( ' ' , s ) );
    GetEvent := trim( s );

end;

Function IntervalWithin( a,b, c, d : integer ) : boolean;
begin

  IntervalWithin := ( a >= c ) and ( b <= d ) ;

end;

function Text2Num( str : string ) : double;
var code : integer;  x : double; s : string;
begin
 s := trimleft( str );
 val( s, x, code );
 if code = 0 then Text2Num := x
             else Text2num := -9999999;
end;

function Text2Int( str : string ) : integer;
var code : integer;  x : integer; s : string;
begin
 s := trimleft( str );
 val( s, x, code );
 if code = 0 then Text2int := x
             else Text2int := -9999999;
end;

function BoolText2Int( str : string; var value : integer ) : boolean;
var code : integer;  x : integer;
begin
 BoolText2Int := true;

 val( str, x, code );
 if code = 0 then value := x
             else BoolText2Int := false;
end;


function xbetween( min, x, max : integer ) : boolean;
begin

 xbetween := ( min < x ) and ( x < max );

end;

function procent( a, b : integer) : integer;
var x : integer;
begin
//if b = 0 then showmessage( 'b=0');
if b > 0 then  x := round( ( a / b ) * 100.0 ) else x := 0;
result := x;
//showmessage( inttostr( x ));
end;


Procedure ReplaceCharAbyB( var str : string; a, b : char );
var i : integer;
begin

 for i := 1 to length( str ) do
  if str[i] = a then str[i] := b;

end;


Procedure WriteProcent( x, y, a, b : integer );
begin

end;


Procedure RemoveSpaces( var s : string );
var i, zlen : integer;
begin

  Zlen := length( s );
  For i := 1 to zlen do while s[i] = ' ' do delete( s, i, 1 );

end;


Procedure ProCentFini( x, y , fini, last : real );
begin

   write( ( fini / last ) * 100.0 :10:1, '%' );

end;

Function IsRealNumber( str  : string ) : boolean ;
var i  : integer;  s : string;
begin
result := false;

s := trim( str );

if s = '' then exit;

result := true;
for i := 1 to length( s ) do
 if not ( s[ i ]  in  [ '0'..'9', '.', ',' ] ) then result := false ;

end;


Function AlphaNumeric( xxx : string ) : boolean ;
var i, len : integer;
begin
  AlphaNumeric := true;
  len := length( xxx );
  if len <= 0 then begin
                      AlphaNumeric := false;
                      exit;
                   end;
  for i := 1 to len  do

      if not ( xxx[i] in [ '0'..'9', 'a'..'Z' ] ) then
      begin
       AlphaNumeric := false;
       exit;
      end;
end;


Function Numeric( xxx : string ) : boolean ;
var i, len : integer;
begin
  result := true;
  len := length( xxx );
  if len <= 0 then begin
                      result := false;
                      exit;
                   end;

  for i := 1 to len  do
      if not ( xxx[i] in [ '0'..'9', ',' ] ) then
      begin
       result := false;
       exit;
      end;
end;


Function IsPosInteger( xxx : string ) : boolean ;
var i, len : integer;
begin
result := true;

 len := length( xxx );
 if len <= 0 then
 begin
   result := false;
   exit;
 end;

 for i := 1 to len  do
   if not ( xxx[i] in [ '0'..'9' ] ) then
   begin
     result := false;
     exit;
   end;
end;

Function IsInteger( xxx : string ) : boolean ;
var i, len : integer;
begin
result := true;

 len := length( xxx );
 if len <= 0 then
 begin
   result := false;
   exit;
 end;

 for i := 1 to len  do
   if ( not ( xxx[i] in [ '-', '0'..'9' ] )) or ( xxx[i] in [ '.', ',' ] ) then
   begin
     result := false;
     exit;
   end;
end;

{Procedure xNew( var p : pointer );
begin
 new( p );
 if p = nil then begin
                    showmessage('No more memory left - the job is too big');
                    showmessage('You may try to split your file up and');
                    showmessage('analyse its parts separately.');
                    halt;
                  end;
end;}




Procedure IncDecARROW( ch : char; var i : integer; min, max : integer );
begin

  case ch of

    #72 : if i > min then dec( i );

    #80 : if i < max then inc( i );

  end;

end;



Function GetActorName( actor_number : integer ) : string;
//var x : string;
begin
//showmessage('check this: in GetActorName');
{ 13.11.01 GetActorName := '';
with fdbvvt do
  if  getnameofvarval( 1, actor_number, x ) then GetActorName := x}
end;

(*
Procedure IniVarOnOff( truthval : boolean );
var i : integer;
begin
 for i := 1 to maxvariables do varonoff[ i ] := truthval ;
end;

Function SomeSelClass( event : tevent ) : boolean;
var i : integer;
begin
 SomeSelClass := false;
 for i := 3 to pdirvvt^.nv do if varonoff[ i ] and ( event[i] > 0 ) then begin
   SomeSelClass := true;
   exit;
 end;
end;
*)


procedure ConvLow(var ConvString: String );
var
   TestChar : char;
   J        : byte;
begin
   for J := 1 to Length( ConvString ) do
      begin
         TestChar := ConvString[J];
         if TestChar in ['A'..'Z'] then
            ConvString[J] := chr(ord(TestChar) + 32)
      end
end;


Procedure JobTooBig( message : string );
begin


end;


Procedure DataTooBig( message  :  string );
begin
end;



{Procedure CopyFile( var tx, ty : text );
var line : string;
begin

 While not eof( tx ) do begin

   readln( tx, line );

   writeln(ty, line );

  end;
end; }

(*
Procedure FileToPrinter( filename : string );
var tx : text;
begin

 // OpTextRead( tx, filename );

{  CopyFile( tx, lst );}

  close( tx );

end;
*)



Procedure ReadUpcase( var ch : char );
begin end;


Procedure StrikeAnyKey;
begin

end;

Procedure StrikeAny;
begin

end;  


Function Stringof( number : integer ) : string;
var s : string[ 20 ] ;
begin
     str( number, s );  Stringof := s ;
end;

Procedure ShowMem( mess : string );
begin

end;


function Rof( ival : integer ) : real ;
begin  Rof := ival; end;

function RofWord( ival : word ) : real ;
begin  RofWord := ival; end;

PROCEDURE DelPreBlancks( VAR buf : string );
begin  while  buf[ 1 ] = ' ' do  DELETE( buf, 1, 1 );  end;

PROCEDURE DelBlancks( VAR buf : string );
var i : integer;
begin

i := 0;

while i <= length( buf ) do
begin

   inc( i );

   if buf[ i ] = ' ' then  begin
                             DELETE( buf, i, 1 );
                             dec( i );
                            end;
end;
end;



FUNCTION EmptyLine( line : string ) : boolean ;
var i : integer;
BEGIN
 Emptyline := true;
 if length( line ) = 0 then exit;

 Emptyline := false ;
 for i := 1 to length( line ) do   if line[ i ] <> ' ' then exit;

 Emptyline := true;
END;

Procedure CopyArr( var A, B : TpPatTab;  N : integer );
{ array A is copied to B }
var i : integer;
begin
  for i := 1 to n do  B^[i] := A^[i]  ;
end;

Procedure CopyIdsArray( var A : TpIdsArray;  var Na : integer; var B : TpIdsArray; var  Nb : integer );
var i : integer;
begin

  for i := 1 to na do  B^[i] := A^[i]  ;

  nb := na;

end;

function Pow( Number, Exponent: double ): double;
begin
 if Number > 0.0 then
   Pow := exp( Exponent * ln(Number) )
 else
   Pow := 0.0
end;


Procedure Inv( var L : integer );
var x : integer;
begin
 X := 999;
 if not inrange(L,1,2) then  begin
                               writeln('INV: err   L=');
                               halt(0);
                             end;
 if L = 1 then X := 2 ;
 if L = 2 then X := 1 ;
 L := X ;
end;

(* 12. Oct. '97
Function Nocc( fmat : tfremat; i1, i2 : integer ) : integer;
var i , sum : integer;
begin
Sum  := 0 ;
Nocc := 0 ;
if i1 > i2 then begin
                  {writeln('Nocc: err i1>i2 ',i1,' ',i2 );}
                  exit;
                end;
 for i := i1 to i2 do  sum := sum + fmat[ i, ifrecol ] ;
 Nocc := sum;
 if sum < 0 then showmessage('Nocc: err sum=');
end;
*)

procedure IncReal( var x : real; increment : real );
begin
  x := x + increment;
end;
end.

