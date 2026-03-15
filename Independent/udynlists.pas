unit udynlists;
// independent

interface

uses

 utypes, types, classes, graphics;

function InPointList2N( var a : Tpointdynarray; n, x, y : integer ) : boolean;

function InList2N( var x : Tintegerdynarray; n, v : integer ) : boolean; //not tested

function isordered( x : tintegerdynarray ) : boolean;

function ReverseIntarr( var A : Tintegerdynarray ): boolean;

function IntegerArr2double( A : Tintegerdynarray ): Tdoubledynarray;

function AddArrX2arrY( x : tintegerdynarray; var y : tintegerdynarray ): boolean;

function AddArrXfromi1ToY( x : tintegerdynarray; i1 : integer; var y : tintegerdynarray ): boolean;

function AllValuesAreV( x : Tbooleandynarray; v : boolean ) : boolean; 

function InitMpp( var x : Tmpp; len : integer ): boolean;

function InitializeMppDouble( var x : Tdoublempp; len : integer ): boolean;

function IndexInStringDynArray( x : Tstringdynarray; v : string ) : integer;

function AddAllNewIntValues( x : tintegerdynarray; var y : tintegerdynarray ): boolean;

function SetIntegerDynTable( var x : Tmpp; i, j, v : integer ) : boolean;

function AddDoublePair( var x : Tdoubledynpairs; v : Tdoublepair ) : boolean;

function InsertFrontInt( var x : Tintegerdynarray; v : integer ) : boolean;

function RotateXbyK( var x : tintegerdynarray; k : integer ): boolean;

function AddETcountrec( var x : Tetcountarr; v : Tetcountrec ) : boolean;

// pointers

function AddPointer( var x : Tpointerdynarray; v : pointer ) : boolean;

// Markers

function AddMarkRec( var x : Tmarkrecs; v : tmarkrec ) : boolean;

// filefunctions

function AddFileFunction( var x : Tfilefunctionarray; v : Tfilefunction ) : boolean;

function AddBoolFunction( var x : Tboolfunctionarray; v : TFuncBoolNoParam ) : boolean;

// Colors

function AddColor( var x : Tmycolorlist; v : Tcolor ) : boolean;

// points:

function AddPoint( var x : Tpointdynarray; pt : tpoint ) : boolean;

function PointInList( list : tpointdynarray; pt : tpoint ): boolean;

function PointInSetNo( pt : Tpoint; pointsets : tpointsets ): integer;

function RemoveFirstPointOccFromList( list : tpointdynarray; pt : tpoint ): boolean;

function Mat2PointList( A : t2dintegerdynarr; var points : Tpointdynarray; crit : double ) : boolean;

//-----------------------------------------------

function AddVariant( var x : Tvariantdynarray; v : variant ) : boolean;

function ValueRepeats( x : tintegerdynarray ): boolean;
function Repeats2List( a : tintegerdynarray; var b : tintegerdynarray ): boolean;

//function AddCiRecIfNew( var x : Tcirecdynarray; v : Tcirec ) : boolean;
//function IndexTciRecInList( var x : Tcirecdynarray; v : Tcirec ) : integer;

function CopyList2List( A : Tintegerdynarray; var B : tintegerdynarray ): boolean;
function CopyListInterval2List( A : Tintegerdynarray; i1, i2 : integer; var B : tintegerdynarray; add : boolean ): boolean;

function CopyDoubleList2List( A : Tdoubledynarray; var B : tdoubledynarray ): boolean;

function SetDoubleList( var x : Tdoubledynarray; i : integer; v : double ) : boolean;

function AddInt( var x : Tintegerdynarray; v : integer ) : boolean;
function AddIntIfNew( var x : Tintegerdynarray; v : integer ) : boolean;

function AddBranch( var x : Tbp; v : branch ) : boolean;

function ReverseCopy( a: tintegerdynarray; var b : tintegerdynarray ): boolean;
function ReverseList( var a: tintegerdynarray ): boolean;

function DeleteLast( var x : Tintegerdynarray ) : boolean;
function DeleteAtIndex( var x : Tintegerdynarray; index : integer ) : boolean;
function DeleteToIndex( var x : Tintegerdynarray; index : integer ) : boolean;

function DeleteIntValue( var x : Tintegerdynarray; v : integer ) : boolean;
function DeleteLT( var x : Tintegerdynarray; v : integer ) : boolean;
function DeleteGT( var x : Tintegerdynarray; v : integer ) : boolean;

function InList( var x : Tintegerdynarray; v : integer ) : boolean;
function InIntegerDynList( var x : Tintegerdynarray; v : integer ) : integer;

function IndexInList( var x : Tintegerdynarray; v : integer ) : integer;
function IndexInListFrom( var x : Tintegerdynarray; start, v : integer ) : integer;
function ListPositionsInList( a, b : tintegerdynarray; var x : tintegerdynarray ): boolean;

Function IntListInList( a, b : Tintegerdynarray ) : boolean;
Function SeriesInSeries( a, b : Tintegerdynarray ) : boolean;

function InListDouble( var x : Tdoubledynarray; v : double ) : boolean;
function DoubleIndexInList( var x : Tdoubledynarray; v : double ) : integer;

function IdentDynLists( var x, y : Tintegerdynarray ) : boolean;
function AddIntList( var x : Tintegerdynarray; y : tintegerdynarray; newonly : boolean ) : boolean;

function AddIntPair( var x : Tdyndouble_Series; v1, v2 : integer ) : boolean;

function AddIntPair2( var x : TdynIntPairs; v1, v2 : integer ) : boolean;

function AddIfNewInd( var x : Tintegerdynarray; v : integer; var index : integer; var added : boolean ) : boolean;

function AddIntTriplet_Vertical( var x : Tmpp; v1, v2, v3 : integer ) : boolean;
function AddIntTriplet_Horizontal( var x : Tmpp; v1, v2, v3 : integer ) : boolean;

function SetIntegerList( var x : Tintegerdynarray; i, v : integer ) : boolean;
function SetSmallIntList( var x : Tsmallintdynarray; i, v : smallint ) : boolean;

function SetIntegerTable( var x : T3DSmallIntdynTable; i, j, k, v : integer ) : boolean;
function Get2dIntegerdynarr( var x : T2dintegerdynarr; i, j : integer ) : integer;

function SetByteList( var x : Tbytedynarray; i, v : byte ) : boolean;
function Set2Dbytedynarr( var x : T2Dbytedynarr; i, j : integer; v : byte ) : boolean;
function GeT2Dbytedynarr( var x : T2Dbytedynarr; i, j : integer ) : byte;

function Set2Dsmallintdynarr( var x : T2Dsmallintdynarr; i, j : integer; v : smallint ) : boolean;

function AddRdtRec( var x : Teventdynarr; v : trdtrec ) : boolean;

function AddDouble( var x : Tdoubledynarray; v : double ) : boolean;
function AddDoubleIfNew( var x : Tdoubledynarray; v : double ) : boolean;

function AddDoubleInd( var x : Tdoubledynarray; v : double; var index : integer ) : boolean;

function AddExtended( var x : Textendeddynarr; v : extended ) : boolean;

function AddToDoubleDynLists(  var x : tdoubledyndynarr; i : integer; value : extended): boolean ;

function AddToIntegerDynLists( var x : Tmpp; i : integer; value : integer; newonly : boolean ): boolean ;

function AddToDoubleDynTable( var x : Tdoublempp; i : integer; value : integer; newonly : boolean ): boolean ;

function AddAssociateRec( var x : TassociateArray; v : tassociaterec ) : boolean;

// ---

function InIntStrList( var arr : TDynIntStrArr; v : string ) : integer;

function AddIntStr( var x : TDynIntStrArr; v : TIntStr ): boolean ;

implementation
uses sysutils, dialogs, math, udyntools {urawdata,};

function AddArrXfromi1ToY( x : tintegerdynarray; i1 : integer; var y : tintegerdynarray ): boolean;
var i, len, k :integer;
begin
result := false;
try

  len := high( x ) - i1; // length of the part of X to be added to Y

  setlength( y, length( y ) + len ); // add that length to Y

  k := high( y ); // end point of Y

  for i := i1 to High( x ) do
    y[ k + i ] := x[ i ];

except
 exit
end;
result := true;
end;

function AddArrX2arrY( x : tintegerdynarray; var y : tintegerdynarray ): boolean;
var i, k :integer;
begin
result := false;
try

  k := high( y ) + 1;

  setlength( y, length( y ) + length( x ));

  for i := 0 to High( x ) do
   y[ k + i ] := x[ i ];

except
 exit
end;
result := true;
end;

function AllValuesAreV( x : Tbooleandynarray; v : boolean ) : boolean;
var i :integer;
begin
result := false;
try

  if length( x ) < 1 then exit;  

  for I := 0 to High( x ) do
      if x[ i ] <> v then exit;

except
 exit
end;
result := true;
end;

function InitMpp( var x : Tmpp; len : integer ): boolean;
var i :integer;
begin
result := false;
try

 for i := 0 to high( x ) do
    finalize( x[ i ] );

 finalize( x );

 setlength( x, len );

except
 exit
end;
result := true;
end;

function InitializeMppDouble( var x : Tdoublempp; len : integer ): boolean;
var i :integer;
begin
result := false;
try

 for i := 0 to high( x ) do
    finalize( x[ i ] );

 finalize( x );

 setlength( x, len );

except
 exit
end;
result := true;
end;


function AddAllNewIntValues( x : tintegerdynarray; var y : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  // add to y all values in x not in y:

  for i := 0 to High( x ) do
   addintifnew( y, x[ i ] );

except
 exit
end;
result := true;
end;


function AddDoublePair( var x : Tdoubledynpairs; v : Tdoublepair ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;

function isordered( x : tintegerdynarray ) : boolean;
var i : integer;
begin
 result := false;

 for I := 0 to High(x)-1 do
   if x[i] > x[i+1] then exit;

 result := true;
end;

Function IntListInList( a, b : Tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try

  if length( a ) = 0 then
  begin
   showmessage('IntListInList: a = 0');
   exit;
  end;

  if length( b ) = 0 then
  begin
   showmessage('IntListInList: b = 0');
   exit;
  end;

  if length( a ) > length( b ) then exit;

  if not isordered( a ) then
  begin
   showmessage('IntListInList  a : isordered failed');
   exit;
  end;

  if not isordered( b ) then
  begin
   showmessage('IntListInList b : isordered failed');
   exit;
  end;

  for i := 0 to high( a )  do
   if not inlist( b, a[ i ] ) then exit;

except
exit;
end;
result := true;
end;

Function SeriesInSeries( a, b : Tintegerdynarray ) : boolean;
var i, j, k, m : integer;
begin
result := false;
try

  if length( a ) > length( b )  then exit;

  m := 0;
  k := 0;
  for i := 0 to high( a ) do
  begin
   for j := k to high( b ) do
    if a[ i ] = b[ j ] then
    begin
      k := j+1;
      inc( m );
      break;
    end;
  end;

except
exit;
end;
result := length( a ) = m;
end;



function AddIfNewInd( var x : Tintegerdynarray; v : integer; var index : integer; var added : boolean ) : boolean;
begin
result := false;
try

 added := false;
 index := Indexinlist( x, v );
 if index = -1 then
 begin
  added := true;
  setlength( x, length( x ) + 1 );
  x[ high( x ) ] := v;
  index := high( x );
 end;

except
 showmessage('AddIfNewInd exception');
 exit
end;
result := true;
end;


function ListPositionsInList( a, b : tintegerdynarray; var x : tintegerdynarray ): boolean;
var i, j, k :integer;
begin
result := false;
try

  setlength( x, length( a ));

  k := 0;
  for i := 0 to high( a ) do
  begin

    j := indexinlistfrom( b, k, a[ i ] );

    if j > -1 then
    begin
      x[ i ] := j;
    end
    else
    begin
     finalize( x );
     result := true;
     exit;
    end;

    k := j + 1;
  end;

except
 exit
end;
result := true;
end;

function InIntStrList( var arr : TDynIntStrArr; v : string ) : integer;
var i : integer;
begin
result := -1;
if not assigned( arr ) then exit;
if length( arr ) < 1 then exit;
try

  for i := 0 to high( arr ) do
    if lowercase( v ) = lowercase( arr[ i ].str ) then
    begin
     result := i;
     exit;
    end;

except
 exit
end;
end;

function AddIntStr( var x : TDynIntStrArr; v : TIntStr ): boolean ;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

 except
 exit
end;
result := true;
end;

function AddFileFunction( var x : Tfilefunctionarray; v : Tfilefunction ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

 except
 exit
end;
result := true;
end;

function AddBoolFunction( var x : Tboolfunctionarray; v : TFuncBoolNoParam ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

 except
 exit
end;
result := true;
end;

function AddETcountrec( var x : Tetcountarr; v : Tetcountrec ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

 except
 exit
end;
result := true;
end;

function InList( var x : Tintegerdynarray; v : integer ) : boolean;
var i : integer;
begin
result := false;
try

 if length( x ) = 0 then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := true;
   exit;
  end;

except
 exit
end;
end;

function InList2N( var x : Tintegerdynarray; n, v : integer ) : boolean;
var i : integer;
begin
result := false;
try

 if n <= 0 then exit;

 for i := 0 to n-1 do
  if v = x[ i ] then
  begin
   result := true;
   exit;
  end;

except
 exit
end;
end;

function InPointList2N( var a : Tpointdynarray; n, x, y : integer ) : boolean;
var i : integer;
begin
result := false;
try

 if n <= 0 then exit;

 for i := 0 to n-1 do
  if ( x = a[ i ].x ) and ( y = a[ i ].y ) then
  begin
   result := true;
   exit;
  end;

except
 exit
end;
end;

function InListDouble( var x : Tdoubledynarray; v : double ) : boolean;
var i : integer;
begin
result := false;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := true;
   exit;
  end;

except
 exit
end;
end;

function IndexInList( var x : Tintegerdynarray; v : integer ) : integer;
var i : integer;
begin
result := -1;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;


function IndexInStringDynArray( x : Tstringdynarray; v : string ) : integer;
var i : integer;
begin
result := -1;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;



function IndexInListFrom( var x : Tintegerdynarray; start, v : integer ) : integer;
var i : integer;
begin
result := -1;
try

 if not assigned( x ) then exit;

 if start > high( x ) then exit;   

 for i := start to high( x ) do
  if v = x[ i ] then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;

function DoubleIndexInList( var x : Tdoubledynarray; v : double ) : integer;
var i : integer;
begin
result := -1;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;

function AddIntIfNew( var x : Tintegerdynarray; v : integer ) : boolean;
begin
result := false;
try

 if not inlist( x, v ) then
 begin
  setlength( x, length( x ) +1 );
  x[ high( x ) ] := v;
 end;

except
 exit
end;
result := true;
end;

{
function IdentCiRecs( a, b : Tcirec ): boolean;
var i, j :integer;
begin
try

   result := ( b.cs1 = a.cs1 ) and ( b.cs2 = a.cs2 ) and ( b.cscrit = a.cscrit ) and
             ( b.cmindist = a.cmindist ) and ( b.cburstorcycle = a.cburstorcycle )
              and ( b.clevel = a.clevel );

except
 exit
end;
end;


function IndexTciRecInList( var x : Tcirecdynarray; v : Tcirec ) : integer;
var i : integer;
begin
result := -1;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if IdentCiRecs( v, x[ i ] ) then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;


function AddCiRecIfNew( var x : Tcirecdynarray; v : Tcirec ) : boolean;
begin
result := false;
try

 if IndexTciRecInList( x, v ) = -1 then
 begin
  setlength( x, length( x ) +1 );
  x[ high( x ) ] := v;
 end;

except
 exit
end;
result := true;
end;
}

function CopyList2List( A : Tintegerdynarray; var B : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  finalize( B );
  setlength( B, length( A ));

  for i := 0 to high( A ) do
    B[ i ] := A[ i ];

except
 exit
end;
result := true;
end;

function ReverseIntarr( var A : Tintegerdynarray ): boolean;
var i, j, k : integer;
begin
result := false;
try

  j := high( A );
  for i := 0 to high( A ) do
  begin
    k := a[ i ];
    a[ i ] := a[ j ];
    a[ j ] := k;
    dec( j );
  end;

except
 exit
end;
result := true;
end;


function IntegerArr2double( A : Tintegerdynarray ): Tdoubledynarray;
var i :integer;
begin
finalize( result );
try

  setlength( result, length( A ));

  for i := 0 to high( A ) do
    result[ i ] := A[ i ];

except
 exit
end;
end;

function CopyDoubleList2List( A : Tdoubledynarray; var B : tdoubledynarray ): boolean;
var i :integer;
begin
result := false;
try

  finalize( B );
  setlength( B, length( A ));

  for i := 0 to high( A ) do
    B[ i ] := A[ i ];

except
 exit
end;
result := true;
end;

function CopyListInterval2List( A : Tintegerdynarray; i1, i2 : integer; var B : tintegerdynarray; add : boolean ): boolean;
var i :integer;
begin
result := false;
try

  if not add
   then finalize( B );

  if i1 <= high( A ) then
   for i := i1 to min( high( A ), i2 ) do
    if not addint( B, A[ i ] ) then exit;

except
 exit
end;
result := true;
end;

function PointInSetNo( pt : Tpoint; pointsets : tpointsets ): integer;
var i :integer;
begin
result := -1;
try
  for i := 0 to high( pointsets ) do
   if assigned( pointsets[ i ] ) then
   if pointinlist( pointsets[ i ], pt ) then
   begin
     result := i;
     exit;
   end;   
except
 exit
end;
end;

function Mat2PointList( A : t2dintegerdynarr; var points : Tpointdynarray; crit : double ) : boolean;
var i, j : integer;
begin
result := false;

try

  finalize( points );

  for i := 0 to high( A ) do
   for j := 0 to high( A ) do
   begin
      if ( A[ i, j ] > crit ) then
         AddPoint( points, point( i, j ));
   end;

except
  exit
end;

result := true;
end;

function RotateXbyK( var x : tintegerdynarray; k : integer ): boolean;
var i, j :integer; w : tintegerdynarray;
begin
result := false;
try

 setlength( w, length( x ) );

 for i := 0 to high( x ) do
 begin

  j := ( i + k ) mod ( high( x ) + 1 );

  if not SetIntegerList( w, j, x[ i ] ) then exit;

 end;

 CopyList2List( w, x );

except
 exit
end;
result := true;
end;


function ReverseCopy( a: tintegerdynarray; var b : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

 finalize( b );
 for i := high( a ) to 0 do
  if not addint( b, a[ i ] ) then exit;

except
 exit
end;
result := true;
end;

function ReverseList( var a: tintegerdynarray ): boolean;
var i, j :integer; b: tintegerdynarray;
begin
result := false;
try

 finalize( b );
 for i := high( a ) to 0 do
  if not addint( b, a[ i ] ) then exit;

 copylist2list( b, a );

except
 exit
end;
result := true;
end;


function IdentDynLists( var x, y : Tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;

if not assigned( x ) then exit;
if not assigned( y ) then exit;
if length( x ) <> length( y ) then exit;

try

  for i := 0 to high( x ) do
   if y[ i ] <> x[ i ] then exit;

except
 exit
end;
result := true;
end;

function InIntegerDynList( var x : Tintegerdynarray; v : integer ) : integer;
var i : integer;
begin
result := -1;
if not assigned( x ) then exit;
if length( x ) < 1 then exit;
try

  for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;

function InsertFrontInt( var x : Tintegerdynarray; v : integer ) : boolean;
var i : integer;
begin
result := false;
try

   setlength( x, length( x ) + 1 );

   if length( x ) = 1
    then x[ 0 ] := v
    else
     for i := 1 to High( x ) do
       x[ i ] := x[ i-1 ];

   x[ 0 ] := v;

except
 exit
end;
result := true;
end;

function AddPointer( var x : Tpointerdynarray; v : pointer ) : boolean;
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


function AddInt( var x : Tintegerdynarray; v : integer ) : boolean;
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

function AddBranch( var x : Tbp; v : branch ) : boolean;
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


function AddIntList( var x : Tintegerdynarray; y : tintegerdynarray; newonly : boolean ) : boolean;
var i : integer;
begin
result := false;
try

 for i := 0 to high( y ) do
  if newonly
   then addintifnew( x, y[ i ] )
   else addint( x, y[ i ] );

except
 exit
end;
result := true;
end;

function DeleteLast( var x : Tintegerdynarray ) : boolean;
begin
result := false;
try

if length( x ) > 0 then
 setlength( x, length( x ) - 1 );

except
 exit
end;
result := true;
end;

function DeleteAtIndex( var x : Tintegerdynarray; index : integer ) : boolean;
var y : tintegerdynarray;
begin
result := false;
try
 try

 finalize( y );

 if length( x ) > 0 then
  if inrange( index, 0, high( x )) then
  begin

     if index = 0 then
      if not CopyListInterval2List( x, 0, 0, y, true )then exit;

     if index >= 0 then
      if not CopyListInterval2List( x, 0, index-1, y, true )then exit;

     if index < high( x ) then
      if not CopyListInterval2List( x, index+1, high( x ), y, true )then exit;

  end;

 finally
  if length( y ) = 0
   then finalize( x )
   else copylist2list( y, x );
 end;

except
 exit
end;
result := true;
end;

function DeleteToIndex( var x : Tintegerdynarray; index : integer ) : boolean;
var y : tintegerdynarray;
begin
result := false;
try
 try

   finalize( y );

   if length( x ) > 0 then
    if inrange( index+1, 1, high( x )) then
    begin

        if not CopyListInterval2List( x, index+1, high( x ), y, true )then exit;

       copylist2list( y, x );

    end;

 finally
  if length( y ) = 0
   then finalize( x )
   else copylist2list( y, x );
 end;

except
 exit
end;
result := true;
end;


function DeleteIntValue( var x : Tintegerdynarray; v : integer ) : boolean;
var i, ix : integer;
begin
result := false;
try

  if length( x ) <= 1 then
  begin
    finalize( x );
  end;

  if length( x ) > 1 then
  begin

    ix := indexinlist( x, v );

    if ix > -1 then
    begin

      for i := ix to high( x )-1 do
      begin
        x[ i ] := x[ i + 1 ];
      end;

      if length( x ) - 1 > 0
       then setlength( x, length( x ) -1 )
       else finalize( x );

    end;

  end;

except
 exit
end;
result := true;
end;

function DeleteLT( var x : Tintegerdynarray; v : integer ) : boolean;
var i : integer; y : tintegerdynarray;
begin
result := false;
try

  finalize( y );
  copyintegerdynarr( x, y );
  finalize( x );

  for i := 0 to high( y ) do
   if y[ i ] >= v  then
     if not addint( x, y[ i ] ) then exit;

except
 exit
end;
result := true;
end;


function DeleteGT( var x : Tintegerdynarray; v : integer ) : boolean;
var i : integer; y : tintegerdynarray;
begin
result := false;
try

  finalize( y );
  copyintegerdynarr( x, y );
  finalize( x );

  for i := 0 to high( y ) do
   if y[ i ] <= v  then
     if not addint( x, y[ i ] ) then exit;

except
 exit
end;
result := true;
end;


function AddIntPair( var x : Tdyndouble_Series; v1, v2 : integer ) : boolean;
begin
result := false;
try

 if not addint( x[0], v1 ) then exit;

 if not addint( x[1], v2 ) then exit;

except
 exit
end;
result := true;
end;

function AddIntPair2( var x : TdynIntPairs; v1, v2 : integer ) : boolean;
begin
result := false;
try

 setlength( x, length( x ) + 1 );

 x[ high( x ), 1 ] := v1 ;

 x[ high( x ), 2 ] := v2 ;


except
 exit
end;
result := true;
end;

function AddIntTriplet_Vertical( var x : Tmpp; v1, v2, v3 : integer ) : boolean;
begin
result := false;
try

 if length( x ) <> 3 then setlength( x, 3 );

 if not addint( x[0], v1 ) then exit;

 if not addint( x[1], v2 ) then exit;

 if not addint( x[2], v3 ) then exit;

except
 exit
end;
result := true;
end;

function AddIntTriplet_Horizontal( var x : Tmpp; v1, v2, v3 : integer ) : boolean;
begin
result := false;
try

 setlength( x, length( x ) + 1 );

 if not addint( x[ high( x ) ], v1 ) then exit;

 if not addint( x[ high( x ) ], v2 ) then exit;

 if not addint( x[ high( x ) ], v3 ) then exit;

except
 exit
end;
result := true;
end;

function AddMarkRec( var x : Tmarkrecs; v : tmarkrec ) : boolean;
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

function AddColor( var x : Tmycolorlist; v : Tcolor ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

 except
 exit
end;
result := true;
end;

function ValueRepeats( x : tintegerdynarray ): boolean;
var i, j : integer;
begin
result := false;

for i := 0 to high( x ) do
 for j := i+1 to high( x ) do
  if ( x[ i ] = x[ j ]) then
  begin
   result := true;
   exit;
  end;
end;

function Repeats2List( a : tintegerdynarray; var b : tintegerdynarray ): boolean;
var i, j : integer;
begin
result := false;

finalize( b );
for i := 0 to high( a ) do
 for j := 0 to high( b ) do
  if ( i <> j ) and ( a[ i ] = a[ j ]) then
   addint( b, a[ i ] );

result := true;
end;

function AddAssociateRec( var x : TassociateArray; v : tassociaterec ) : boolean;
var i : integer;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 with x[ high( x ) ] do
 begin
  packetid       := v.packetid;
  packet_pre     := v.packet_pre;
  packet_post    := v.packet_post;
  associateid    := v.associateid;
  associate_p    := v.associate_p;
  associate_pre  := v.associate_pre;
  associate_post := v.associate_post;
 end;

 except
 exit
end;
result := true;
end;

function AddDouble( var x : Tdoubledynarray; v : double ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;

function AddDoubleIfNew( var x : Tdoubledynarray; v : double ) : boolean;
begin
result := false;
try

 if not inlistdouble( x, v ) then
 begin
  setlength( x, length( x ) +1 );
  x[ high( x ) ] := v;
 end;

except
 exit
end;
result := true;
end;

function AddDoubleInd( var x : Tdoubledynarray; v : double; var index : integer ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

 index := high( x );

except
 exit
end;
result := true;
end;

function AddExtended( var x : Textendeddynarr; v : extended ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;


function SetDoubleList( var x : Tdoubledynarray; i : integer; v : double ) : boolean;
begin
result := false;
try

 if i > high( x ) then setlength( x, i+1 );
 x[ i ] := v;

except
 exit
end;
result := true;
end;

function SetSmallIntList( var x : Tsmallintdynarray; i, v : smallint ) : boolean;
begin
result := false;
try

 if i > high( x ) then setlength( x, i+1 );
 x[ i ] := v;

except
 showmessage('SetSmallIntList: exception');
 exit
end;
result := true;
end;

function SetIntegerList( var x : Tintegerdynarray; i, v : integer ) : boolean;
begin
result := false;
try

 if i > high( x ) then setlength( x, i+1 );
 x[ i ] := v;

except
 showmessage('SetIntegerList: exception');
 exit
end;
result := true;
end;


function SetByteList( var x : Tbytedynarray; i, v : byte ) : boolean;
begin
result := false;
try

 if i > high( x ) then setlength( x, i+1 );
 x[ i ] := v;

except
 showmessage('SetIntegerList: exception');
 exit
end;
result := true;
end;

function SeT2Dbytedynarr( var x : T2Dbytedynarr; i, j : integer; v : byte ) : boolean;
begin
result := false;
try

 if i > high( x ) then setlength( x, i+1 );
 if j > high( x[ i ]) then setlength( X[ i ], j + 1 );

 x[ i, j ] := v;

except
 exit
end;
result := true;
end;

function Set2Dsmallintdynarr( var x : T2Dsmallintdynarr; i, j : integer; v : smallint ) : boolean;
begin
result := false;
try

 if i > high( x ) then setlength( x, i+1 );
 if j > high( x[ i ] ) then setlength( x[ i ], j + 1 );

 x[ i, j ] := v;

except
 exit
end;
result := true;
end;

function GeT2Dbytedynarr( var x : T2Dbytedynarr; i, j : integer ) : byte;
begin
result := 0;
try

 if ( i > high( x )) then exit;

 if ( j > high( x[ i ] )) then exit;

 result := x[ i, j ];

except
 exit
end;
end;


function Get2dIntegerdynarr( var x : T2dintegerdynarr; i, j : integer ) : integer;
begin
result := 0;
try

 if ( i > high( x )) then exit;

 if ( j > high( x[ i ] )) then exit;

 result := x[ i, j ];

except
 exit
end;
end;

function SetIntegerTable( var x : T3DSmallIntdynTable; i, j, k, v : integer ) : boolean;
begin
result := false;
try

 if i > high( x )      then setlength( x, i+1 );
 if j > high( x[ i ] ) then setlength( x[ i ], j+1 );
 if k > high( x[ i, j ] ) then setlength( x[ i, j ], k+1 );
  x[ i, j, k ] := v;

except
 showmessage('SetIntegerList: exception');
 exit
end;
result := true;
end;

function SetIntegerDynTable( var x : Tmpp; i, j, v : integer ) : boolean;
begin
result := false;
try

 if i > high( x )      then setlength( x, i+1 );
 if j > high( x[ i ] ) then setlength( x[ i ], j+1 );

 x[ i, j ] := v;

except
 showmessage('SetIntegerList: exception');
 exit
end;
result := true;
end;

function AddPoint( var x : Tpointdynarray; pt : tpoint ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := pt;

except
 exit
end;
result := true;
end;

function AddVariant( var x : Tvariantdynarray; v : variant ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;

function PointInList( list : tpointdynarray; pt : tpoint ): boolean;
var i :integer;
begin
result := false;
try

  if not assigned( list ) then exit;

  for i := 0 to high( list ) do
  begin
   if ( list[ i ].x = pt.x ) and ( list[ i ].y = pt.y ) then
   begin
    result := true;
    exit;
   end;
  end;

except
 exit
end;
result := false;
end;

function RemoveFirstPointOccFromList( list : tpointdynarray; pt : tpoint ): boolean;
var i, j :integer;
begin
result := true;
try

  j := -1;
  for i := 0 to high( list ) do
  begin
   if ( list[ i ].x = pt.x ) and ( list[ i ].y = pt.y )
    then j := i;
  end;

  if j <> -1 then
  begin
    for i := j to high( list )-1 do
    begin
      list[ i ].x := list[ i+1 ].x;
      list[ i ].y := list[ i+1 ].y;
    end;

    setlength( list, length( list ) - 1 );
  end;

except
 exit
end;
result := false;
end;

function AddRdtRec( var x : Teventdynarr; v : trdtrec ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;

function AddToDoubleDynLists( var x : tdoubledyndynarr; i : integer; value : extended): boolean ;
begin
result := false;
try

 if i > high( x ) then setlength( x, length(x)+ (i - high(x)));
 setlength( x[ i ], length( x[ i ] ) + 1 );
 x[ i, high( x[i] ) ] := value;

except
 exit
end;
result := true;
end;

function AddToIntegerDynLists( var x : Tmpp; i : integer; value : integer; newonly : boolean ): boolean ;
begin
result := false;
try

 if i > high( x ) then
  setlength( x, i+1 {length(x)+ (i - high(x))});

  if newonly
   then addintifnew( x[ i ], value )
   else addint(  x[ i ], value  );

except
 exit
end;
result := true;
end;

function AddToDoubleDynTable( var x : Tdoublempp; i : integer; value : integer; newonly : boolean ): boolean ;
begin
result := false;
try

 if i > high( x ) then
  setlength( x, i+1 {length(x)+ (i - high(x))});

  if newonly
   then adddoubleifnew( x[ i ], value )
   else adddouble(  x[ i ], value  );

except
 exit
end;
result := true;
end;

end.
