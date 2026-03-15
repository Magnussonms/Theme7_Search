unit udyntabletools;

interface

uses utypes, Types, classes;

function GetByteValue( x : T2Dbytedynarr; i, j : integer ) : byte;

function AddLineNamesToStringlist( linenames : tstringlist; var w : tstringlist  ) : boolean;

function GetNcolumnsInString( s, delim : string ): integer;

function GetMaxWidthofDynTable( var x : tmpp ): integer ;

function AddVarNamesToTableList( x : tmpp; prefix : string; var w : tstringlist ): boolean;


function IntDynTable2List( x : tmpp; var list : tstringlist ): boolean;
//function IntDynTableFromList( x : tmpp; var list : tstringlist ): boolean;

function SaveDynTableToFile( x : tmpp; xpath, xname : string ): boolean;
//function LoadDynTableFromFile( x : tmpp; xpath, xname : string ): boolean;

function InitByteSquare( var x : T2dbytedynarr; c : byte ): boolean;
function IncInitByteSquare( var x : T2dbytedynarr; c : byte  ): boolean;
function SetByteSquare( var x : T2Dbytedynarr; i, j : integer; v : byte ) : boolean;

//function MPS2EventList( var A, B : tmpp ): boolean;
function EventList2StringList( A : tmpp; ETS : tstrings; var z : tstringlist ): boolean;
function EventList2File( var z : tstringlist; filnam : string ): boolean;

function Ncells( A : tmpp ): integer;

function Get2dIntSum( A : T2dintegerdynarr ): integer;
function Get2dByteSum( A : T2dbytedynarr ): integer;

function CountNonZeroCells( A : T2dintegerdynarr ): integer;

function CountNonZeroByteCells( A : T2dbytedynarr ): integer;

function CopyAtoB( A : T2dintegerdynarr; var B : T2dintegerdynarr ): boolean;

Function TurnSquareDynTabe2Table( A : tdoublempp; var A_turned : tdoublempp ) : boolean;

Function Standardize( arr : tdoubledynarray ) : boolean;

Function StandardizeTurnedSquareTable( startarr : integer; A : tdoublempp ) : boolean;

implementation
uses ustats, umemorychecks, dialogs, math, udsort, udstring,
idglobal, sysutils, umystatsandstrings, udynlists;

function AddLineNamesToStringlist( linenames : tstringlist; var w : tstringlist  ) : boolean;
var i : integer;
begin
result := false;
try

 for i := 0 to w.Count-1 do
    w[ i ] := linenames[ i ] + tab + w[ i ];

except
 exit
end;
result := true;
end;


function GetNcolumnsInString( s, delim : string ): integer;
var i, j :integer;  list : tstringlist;
begin
result := -1;
try

 list := tstringlist.Create;
 
 if not MyExtractTokens( s, delim, list ) then exit;

 result := list.Count;

 freeandnil( list );

except
 exit
end;
end;

function GetMaxWidthofDynTable( var x : tmpp ): integer ;
var i : integer;
begin
 result := 0;
 try

 for i := 0 to High( x ) do
   if High( x[ i ] ) > result then
     result := High( x[ i ] );

 except
  exit
 end;
end;

function AddVarNamesToTableList( x : tmpp; prefix : string; var w : tstringlist ): boolean;
var i, j :integer; s : string;
begin
try

 s := '';

 if GetNcolumnsInString( w[ 0 ], tab ) > GetMaxWidthofDynTable( x )
  then s := 'RecName';

 for i := 0 to GetMaxWidthofDynTable( x ) do
   if s = ''
    then s := 'n' + inttostr( i )
    else s := s + tab + 'n' + inttostr( i + 1 );

 w.Insert( 0, s );

except
 exit;
end;
end;

function IntDynTable2List( x : tmpp; var list : tstringlist ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  list := Tstringlist.create;

  for I := 0 to high( x ) do
      begin

        s := '';

        for j := 0 to high( x[ i ] ) do
        begin
          s := s + inttostr( x[ i, j ] );

          if j < high( x[ i ] ) then
           s := s + tab;

        end;

      end;

except
 exit
end;
result := true;
end;

(*

  function IntDynTableFromList( x : tmpp; var list : tstringlist ): boolean;
  var i, k, j, v :integer; s : string;
  begin
  result := false;
  try

    list := Tstringlist.create;

    finalize( x );

    try

        for I := 0 to list.count -1 do
        begin

          s := list[ i ];

          j := 0;

          while length( s ) > 0 do
          begin

            k := pos( tab, s );

            if k > 0 then
            begin
             v := strtoint( copy( s, k-1 ));
             delete( s, 1, k )
            end
            else
            begin
             v := strtoint( s );
             s := '';
            end;

            if not Setmpp( x, i, j, v ) then exit;

            inc( j );

          end;

        end;

     finally
       freeandnil( list );
     end;
  except
   exit
  end;
  result := true;
  end;

*)
function SaveDynTableToFile( x : tmpp; xpath, xname : string ): boolean;
var i, j :integer; s : string; list : tstringlist;
begin
result := false;
try

  if not IntDynTable2List( x, list ) then exit;

  try

    list.savetofile( addbackslashs( xpath ) + xname + '.txt');

   finally
     freeandnil( list );
   end;
except
 exit
end;
result := true;
end;

(*

  function LoadDynTableFromFile( x : tmpp; xpath, xname : string ): boolean;
  var i, j :integer; s : string; list : tstringlist;
  begin
  result := false;
  try
    try

      list.loadfromfile( addbackslashs( xpath ) + xname + '.txt' );

      if not IntDynTableFromList( x, list ) then exit;

    finally
     freeandnil( list );
    end;
  except
   exit
  end;
  result := true;
  end;


*)

function InitByteSquare( var x : T2dbytedynarr; c : byte ): boolean;
var i, j :integer;
begin
result := false;
try

 for i := 0 to high( x ) do
   for j := 0 to high( x ) do
   begin
     x[ i, j ] := c;
   end;

except
 exit
end;
result := true;
end;

function IncInitByteSquare( var x : T2dbytedynarr; c : byte ): boolean;
var i :integer;
begin
result := false;
try

 setlength( x, length( x ) + 1, length( x ) + 1 );

 for i := 0 to high( x ) do
 begin
   x[ i, high( x ) ] := 0;
   x[ high( x ), i ] := 0;
 end;

except
 showmessage('Fatal Error: the probable cause is "Out of Memory"');
 QuickCheckMem2011;
 halt;
 exit
end;
result := true;
end;

function GetByteValue( x : T2Dbytedynarr; i, j : integer ) : byte;
begin
result := 0;
try

if x = nil then exit;

if ( i >= 0 ) and ( i <= high( x )) then
 if  ( j >= 0 ) and ( j <= high( x[ i ] )) then
    result:= x[ i, j ];

except
 exit
end;
end;

function SetByteSquare( var x : T2Dbytedynarr; i, j : integer; v : byte ) : boolean;
var k, ix : integer;
begin
result := false;
try

 if max( i, j ) > high( x ) then
 begin
  k := max( i, j ) - high( x ) ;
  for ix := 1 to k do
   if not IncInitByteSquare( x, 0 ) then exit;
 end;

 x[ i, j ] := v;

except
 exit
end;
result := true;
end;

function EventList2StringList( A : tmpp; ETS : tstrings; var z : tstringlist ): boolean;
var i :integer;
begin
result := false;
try

  z.Clear;
  for i := 0 to high( A ) do
  begin
   z.add( inttostr( A[ i, 0 ] ) + tab + ETS[ A[ i, 1 ] ] );
  end;

except
 exit
end;
result := true;
end;

function EventList2File( var z : tstringlist; filnam : string ): boolean;
var s : string;
begin
result := false;
try

  z.insert( 0, '0' + tab + ':' );
  z.insert( 0, 'Time' + tab + 'Event' );

  s := z[ z.Count-1 ];
  s := copy( s, 1, pos( tab, s )-1);
  z.add( s + tab + '&' );

  z.savetofile( filnam );

except
 exit
end;
result := true;
end;

{
function MPS2EventList( var A, B : tmpp ): boolean;
var i, j, k :integer;
begin
result := false;
try

  setlength( B, Ncells( A ), 2 );
  k := 0;
  for i := 0 to high( A ) do
   for j := 0 to high( A[ i ] ) do
   begin
     B[ k, 0 ] := A[ i, j ];
     B[ k, 1 ] := i;
     inc( k );
   end;

except
 exit
end;
result := Sort2Dintegerdynarray( B, true  );
end;
}

function Ncells( A : tmpp ): integer;
var i, j, n :integer;
begin
result := -1;
try

  n := 0;
  for i := 0 to high( A )  do
   if assigned( A[ i ] ) then
    inc( n, length( A[ i ] ));

except
 exit
end;
result := n;
end;

function CountNonZeroCells( A : T2dintegerdynarr ): integer;
var i, j, n :integer;
begin
result := -1;
try

  n := 0;
  for i := 0 to high( A ) do
   if assigned( A[ i ] ) then
    for j := 0 to high( A[ i ] ) do
     if A[ i, j ] <> 0 then inc( n );

except
 exit
end;
result := n;
end;

function CountNonZeroByteCells( A : T2dbytedynarr ): integer;
var i, j, n :integer;
begin
result := -1;
try

  n := 0;
  for i := 0 to high( A ) do
   if assigned( A[ i ] ) then
    for j := 0 to high( A[ i ] ) do
     if A[ i, j ] <> 0 then inc( n );

except
 exit
end;
result := n;
end;

function Get2dIntSum( A : T2dintegerdynarr ): integer;
var i, j, n :integer;
begin
result := -1;
try

  n := 0;
  for i := 0 to high( A ) do
   if assigned( A[ i ] ) then
    for j := 0 to high( A[ i ] ) do
     inc( n, A[ i, j ] );

except
 exit
end;
result := n;
end;

function Get2dByteSum( A : T2dbytedynarr ): integer;
var i, j, n :integer;
begin
result := -1;
try

  n := 0;
  for i := 0 to high( A ) do
   if assigned( A[ i ] ) then
    for j := 0 to high( A[ i ] ) do
     inc( n, A[ i, j ] );

except
 exit
end;
result := n;
end;

function CopyAtoB( A : T2dintegerdynarr; var B : T2dintegerdynarr ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( B );
  setlength( B, length( A ));

  for i := 0 to high( A ) do
  begin

   finalize( B[ i ] );
   setlength( B[ i ], Length( A[ i ] ));

   for j := 0 to high( A[ i ] )
    do B[ i, j ] := A[ i, j ];

  end;

except
 exit
end;
result := true;
end;

Function Standardize( arr : tdoubledynarray ) : boolean;
var i : integer; xmean, xstd : extended;
begin
 result := false;
 if not assigned( arr ) then exit;
 if length( arr ) < 2 then exit;
 MyMeanAndStdDev( arr, xmean, xstd );
 for i := 0 to high( arr ) do
 begin
  if xstd <> 0 then arr[ i ] := ( arr[ i ] - xmean ) / xstd ;
 end;
 result := true;
end;

Function TurnSquareDynTabe2Table( A : tdoublempp; var A_turned : tdoublempp ) : boolean;
var i, j : integer;
begin
 result := false;
 if not assigned( A ) then exit;
 setlength( A_turned, length( A[0] ), length( A ) );

 for i := 0 to high( A ) do
  for j := 0 to high( A[i] ) do
  begin
   A_turned[ j, i ] := A[ i, j ];
  end;
  
 result := true;
end;

Function StandardizeTurnedSquareTable( startarr : integer; A : tdoublempp ) : boolean;
var i : integer;
begin
 result := false;
 if not assigned( A ) then exit;

 for i := startarr to high( A ) do Standardize( A[ i ] );

 result := true;
end;

end.
