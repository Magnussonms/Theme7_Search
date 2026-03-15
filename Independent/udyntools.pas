unit udyntools;
// independent

interface

uses types, utypes, usetoperations, vcltee.chart, classes;

//function RepeatCheck( x : tintegerdynarray ): boolean;

function CopyArr2MTseries( x : tintegerdynarray; serno : integer ): boolean;

function Inittmpp( x : tmpp; v: integer ): boolean;

function InitT2Dbytedynarr( x : T2Dbytedynarr ): boolean;

Function NNMatrix2ijPairs( A : tmpp; var w : tmpp ) : boolean;

function InitializePathPosCounts( x : tmpp; v : integer ): boolean;

function TotNofIDSlist( x : tintegerdynarray ): integer;

function SetFirstOccOfVtoZero( var x : tintegerdynarray; v : integer ): boolean;

function AplusBtoC( a, b : Tdyndouble_Series; var c : Tdyndouble_Series ): boolean;
function AplusV1V2toC( a : Tdyndouble_Series; v1, v2 : integer; var c : Tdyndouble_Series ): boolean;
function ProbsOfPosNegIntervals(  posneg : byte; a, z : Tdyndouble_Series; Nb, obstime : integer; var pi : tpiarr ): boolean;

function AppendDynRdtA2DynRdtB( a : teventdynarr; var b : teventdynarr ): boolean;

function CopyIntegerDynArr( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;
function CopybyteDynArr( a : Tbytedynarray; var b : Tbytedynarray ) : boolean;
function CopyDoubleDynArr( a : Tdoubledynarray; var b : Tdoubledynarray ) : boolean;

function CopyDynArrFrom( a : Tintegerdynarray; start : integer; var b : Tintegerdynarray ) : boolean;

function CopySelectedIds( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;

function CopyNonNegDynArr( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;
function CopyNonTerminals( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;

function IdentIntegerDynArr( a, b : Tintegerdynarray ) : boolean;
function IdentByteDynArr( a, b : Tbytedynarray ) : boolean;

function DoubleserRealToInteger( a : tdoublempp; var bx : Tdyndouble_Series ): boolean;

function FloatStringlist2Dynarr( filelist : tstringlist; delim : char; A : tdoubledyndynarr ): boolean;

function DynTableTurner( a : T2Dintegerdynarr; var b : T2Dintegerdynarr ) : boolean;
Function MaxDynDynValue( A : tmpp ) : integer;
Function MaxValueIJ( A : tmpp; var ix, jx : integer ) : integer;


function CopyDynDynArrs( a : tmpp; var b : tmpp ): boolean;

Function MinMPPvalue( A : tmpp ) : integer;

function CopyDynInt2Double( A : TIntegerDynArray; var B : TDoubleDynArray ) : boolean;
Function CopyDynDouble2Int( A : TDoubleDynArray; var B : TIntegerDynArray ) : boolean;
function CopyTdAB( a : Tdab; var b : Tdab ): boolean;
function CopyT2Dintegerdynarr( a : T2Dintegerdynarr; var b : T2Dintegerdynarr ): boolean;

function CopyTdyndouble_Series( a : Tdyndouble_Series; var b : Tdyndouble_Series ): boolean;

function GetAllDiffElements( x : tmpp; var c : tintegerdynarray ): boolean;

function GetDynDynStats( w : tdoubledyndynarr; var x : tdoubledyndynarr ): boolean ;

function GetFreIndexof( fre : T2Dintegerdynarr; val : integer ): integer ;
function DynInt2Fre( L : TIntegerDynArray; var fredyn : T2Dintegerdynarr ) : boolean;
function DynInt2FreDouble( L : TIntegerDynArray; var fredyn : tdoublempp ) : boolean;

//function DynFreToChart( fre : T2Dintegerdynarr; chart : tchart; no : integer ): boolean ;

implementation
uses ustats, ubpfunctions, math, udsort,  udstring, sysutils, dialogs, udynsort, udynlists, urawdata, utruth;

(*
  function RepeatCheck( x : tintegerdynarray ): boolean;
  var i, j, z :integer;
  begin
  result := false;
  try

    if length( x ) > 1 then
     for i := 1 to high( x ) do
      for j := i+1 to high( x ) do
      if i <> j then
        if xtimes[ i ] = xtimes[ j ] then
        begin
          z := 1; // dummy
          exit;
        end;

  except
   exit
  end;
  result := true;
  end;

*)

function CopyArr2MTseries( x : tintegerdynarray; serno : integer ): boolean;
var i, j :integer;
begin
result := false;
try

   for I := 0 to High( x ) do
//     xtimes[ mp[ serno ] + i ] := x[ i ];

except
 exit
end;
result := true;
end;


function Inittmpp( x : tmpp; v: integer ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( x ) do
  begin
   for j := 0 to high( x[ i ] ) do
   begin
     x[ i, j ] := v;
   end;
  end;

except
 exit
end;
result := true;
end;

function InitT2Dbytedynarr( x : T2Dbytedynarr ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( x ) do
  begin
   for j := 0 to high( x[ i ] ) do
   begin
     x[ i, j ] := 0;
   end;
  end;

except
 exit
end;
result := true;
end;


function InitializePathPosCounts( x : tmpp; v : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( x ) do
   for j := 0 to 2 do x[ i, j ] := v;

except
 exit
end;
result := true;
end;

function TotNofIDSlist( x : tintegerdynarray ): integer;
var i :integer;
begin
result := 0;
try

  for i := 0 to high( x ) do
  begin
    inc( result, nofnode( x[ i ] ));
  end;

except
 exit
end;
end;

function CopySelectedIds( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;
var i : integer; z : tintegerdynarray;
begin
result := false;
try

  finalize( b );

  if length( a ) > 0 then
  begin

     CopyIntegerDynArr( a, z );

     for i := 0 to high( z ) do
      if isselected( z[ i ] ) then
       addint( b, a[ i ]);

     finalize( z );

  end;

except
 exit
end;
result := true;
end;

function SetFirstOccOfVtoZero( var x : tintegerdynarray; v : integer ): boolean;
var i :integer;
begin
result := false;
try
  for i := 0 to high( x ) do
     if x[ i ] = v then
     begin
       x[ i ] := 0;
       result := true;
       break;
     end;
except
 exit
end;
end;

function AplusBtoC( a, b : Tdyndouble_Series; var c : Tdyndouble_Series ): boolean;
var i, j :integer;
begin
result := false;
try

 if not ( length( a[ 0 ] ) = length( b[ 0 ] ) )  then exit;

 for i := 0 to 1 do
 begin
  setlength( c[ i ], length( a[ i ] ));
  for j := 0 to high( a[ 0 ] ) do
    c[ i, j ] := a[ i, j ] + b[ i, j ];
 end;

except
 exit
end;
result := true;
end;

function AplusV1V2toC( a : Tdyndouble_Series; v1, v2 : integer; var c : Tdyndouble_Series ): boolean;
var i :integer;
begin
result := false;
try

 if ( length( a[ 0 ] ) < 1 )  then exit;

 for i := 0 to 1 do
 begin
  setlength( c[ i ], length( a[ i ] ));
 end;

 for i := 0 to high( a[ 0 ] ) do
 begin
   c[ 0, i ] := a[ 0, i ] + v1;
   c[ 1, i ] := a[ 1, i ] + v2;
 end;

except
 exit
end;
result := true;
end;

function ProbsOfPosNegIntervals( posneg : byte; a, z : Tdyndouble_Series; Nb, obstime : integer; var pi : tpiarr ): boolean;
var i, j :integer; pb, pnotb, poflen : extended; len : integer;
begin
result := false;
try

 if length( a[ 0 ] ) < 1  then exit;

 pb := nb / obstime;
 pnotb := 1 - pb;

 for i := 0 to high( a[ 0 ] ) do
 begin

   len := a[ 1, i ] - a[ 0, i ] +1;

   if posneg = 1 then
   begin
      if -z[ 0, i ] > 0 then dec( len );
      if  z[ 1, i ] > 0 then dec( len );
   end;

   poflen := power( pnotb, len );

   if posneg = 0
     then pi[ i+1 ] := 1 - poflen
     else pi[ i+1 ] := poflen;

 end;

except
 exit
end;
result := true;
end;

function AppendDynRdtA2DynRdtB( a : teventdynarr; var b : teventdynarr ): boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to high( a ) do
       addrdtrec( b, a[ i ] );

except
 exit
end;
result := true;
end;

function CopyIntegerDynArr( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;
var i : integer; z : tintegerdynarray;
begin
result := false;
try
 try

  finalize( z );
  for i := 0 to high( a ) do
   addint( z, a[ i ] );

  finalize( b );

  for i := 0 to high( z ) do
   addint( b, z[ i ] );

 finally
  finalize( z );
 end;
except
 exit
end;
result := true;
end;

function CopybyteDynArr( a : Tbytedynarray; var b : Tbytedynarray ) : boolean;
var i : integer;
begin
result := false;
try

  setlength( b, length( a ));

  for i := 0 to high( a ) do
   b[ i ] := a[ i ];

except
 exit
end;
result := true;
end;


function CopyDoubleDynArr( a : Tdoubledynarray; var b : Tdoubledynarray ) : boolean;
var i : integer; z : tdoubledynarray;
begin
result := false;
try
 try

  finalize( z );
  for i := 0 to high( a ) do
   adddouble( z, a[ i ] );

  finalize( b );

  for i := 0 to high( z ) do
   adddouble( b, z[ i ] );

 finally
  finalize( z );
 end;
except
 exit
end;
result := true;
end;

function CopyDynArrFrom( a : Tintegerdynarray; start : integer; var b : Tintegerdynarray ) : boolean;
var i : integer; z : tintegerdynarray;
begin
result := false;
try
 try

  finalize( b );

  finalize( z );
  if start > high( a ) then exit;

  for i := start to high( a ) do
   addint( z, a[ i ] );

  for i := 0 to high( z ) do
   addint( b, z[ i ] );

 finally
  finalize( z );
 end;
except
 exit
end;
result := true;
end;



function CopyNonNegDynArr( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;
var i : integer; z : tintegerdynarray;
begin
result := false;
try
 try

  CopyIntegerDynArr( a, z );

  finalize( b );

  for i := 0 to high( z ) do
   if z[ i ] >= 0 then
    addint( b, a[ i ]);

 finally
  finalize( z );
 end;
except
 exit
end;
result := true;
end;

function CopyNonTerminals( a : Tintegerdynarray; var b : Tintegerdynarray ) : boolean;
var i : integer; z : tintegerdynarray;
begin
result := false;
try
 try

  CopyIntegerDynArr( a, z );

  finalize( b );

  for i := 0 to high( z ) do
   if z[ i ] > nprim then
    addint( b, a[ i ]);

 finally
  finalize( z );
 end;
except
 exit
end;
result := true;
end;


function IdentIntegerDynArr( a, b : Tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;

if length( a ) <> length( b ) then exit;

try

  for i := 0 to high( a ) do
   if b[ i ] <> a[ i ] then exit;

except
 exit
end;
result := true;
end;

function IdentByteDynArr( a, b : Tbytedynarray ) : boolean;
var i : integer;
begin
result := false;

if length( a ) <> length( b ) then exit;

try

  for i := 0 to high( a ) do
   if b[ i ] <> a[ i ] then exit;

except
 exit
end;
result := true;
end;


function DoubleserRealToInteger( a : tdoublempp; var bx : Tdyndouble_Series ): boolean;
var i, j :integer;
begin
result := false;
try

  setlength( bx[ 0 ], length( a[ 0 ] ) );
  setlength( bx[ 1 ], length( a[ 1 ] ) );

  for i := 0 to high( a ) do
  begin
   for j := 0 to high( a[ i ] ) do
   begin
     bx[ i, j ] := round( a[ i, j ] );
   end;
  end;

except
 exit
end;
result := true;
end;


function FloatStringlist2Dynarr( filelist : tstringlist; delim : char; A : tdoubledyndynarr ): boolean;
var i, j, nlines : integer; xvarlist, rowlist : tstringlist; s : string;
begin
result := false;

try

  nlines := 0;
  for i := 0 to filelist.count-1 do
   if length( filelist[ i ] ) > 0 then inc( nlines );

  xvarlist := tstringlist.Create;
  s := filelist[0];
  if not myextracttokens( s, delim, xvarlist ) then exit;

  filelist.Delete(0);

  finalize( A );
  setlength( A, xvarlist.count, nlines);

  rowlist := tstringlist.Create;
  nlines := 0;
  for i := 0 to filelist.count-1 do
  if length( filelist[i] )> 0 then
  begin
   myextracttokens( filelist[ i ], delim, rowlist );
   for j := 0 to rowlist.count-1 do
   begin
    A[ j, nlines ] := strtofloat( rowlist[ j ] );
   end;
   inc( nlines );
  end;

  freeandnil( xvarlist );
  freeandnil( rowlist );

except
 exit
end;
result := true;
end;

function DynTableTurner( a : T2Dintegerdynarr; var b : T2Dintegerdynarr ) : boolean;
var i, j : integer;
begin
result := false;
try
 setlength( b, length( a[ 0 ] ), length( a ) );
 for i := 0 to high( a ) do
  for j := 0 to high( a[ i ] ) do
   b[ j, i ] := a[ i, j ];
except
 exit;
end;
 result := true;
end;

function GetFreIndexof( fre : T2Dintegerdynarr; val : integer ): integer ;
var i : integer;
begin
result := -1;
for i := 0 to high( fre ) do
 if fre[ i, 0 ] = val then
 begin
  result := i;
  exit;
 end;  
end;


function DynInt2Fre( L : TIntegerDynArray; var fredyn : T2Dintegerdynarr ) : boolean;
var i, v, xv: integer;
begin
result := false;
try

  if length( L ) < 2 then exit;

  if not SorTIntegerDynArray(  L, 0 ) then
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

function DynInt2FreDouble( L : TIntegerDynArray; var fredyn : tdoublempp ) : boolean;
var i, v, xv: integer;
begin
result := false;
try

  if length( L ) < 2 then exit;

  if not SorTIntegerDynArray(  L, 0 ) then
  begin
   showmessage('not SorTIntegerDynArray(  L )');
   exit;
  end;

  finalize( fredyn );
  setlength( fredyn, 2 );
  finalize( fredyn[ 0 ] );
  finalize( fredyn[ 1 ] );

  v  := -maxint;

  for i := 0 to high( L ) do
  begin

   xv := round( L[ i ] );

   if xv <> v then
   begin

       v := xv;

       setlength( fredyn[ 0 ], length( fredyn[ 0 ] ) + 1 );
       setlength( fredyn[ 1 ], length( fredyn[ 1 ] ) + 1 );

       fredyn[ 0, high( fredyn[ 0 ] ) ] := v;
       fredyn[ 1, high( fredyn[ 1 ] ) ] := 1

   end
   else fredyn[ 1, high( fredyn[ 1 ] ) ] := fredyn[ 1, high( fredyn[ 1 ] ) ] + 1;

 end;
except
end;
result := length( fredyn[0] ) > 0;
end;

(*
function DynFreToChart( fre : T2Dintegerdynarr; chart : tchart; no : integer ): boolean ;
var i : integer;
begin
result := false;
 if not assigned( fre ) then exit;
 if length( fre ) < 1 then exit;

 with chart do
 begin

  series[no].Clear;

  for i := 0 to high( fre ) do
   series[ no ].AddXY( fre[ i, 0 ], fre[ i, 1 ] );

 end;
result := true;
end;
*)

function GetDynDynStats( w : tdoubledyndynarr; var x : tdoubledyndynarr ): boolean ;
var i : integer; xmean, xstd : extended;
begin
result := true;
try

  if not assigned( w ) then exit;
  if length( w ) < 1   then exit;

  result := false;

  finalize( x );
  setlength( x, length( w ), 6 );

  for i := 0 to high( w ) do
   if length( w[ i ] ) > 0 then
   begin

     MyMeanAndStdDev( w[ i ], xmean, xstd );

     x[ i, 0 ] := length( w[i ] );    // N
     x[ i, 1 ] := xmean;              // mean
  //   x[ i, 2 ] := median( w[ i ] );   // median
     x[ i, 3 ] := xstd;               // std
     x[ i, 4 ] := minvalue( w[ i ] ); // min
     x[ i, 5 ] := maxvalue( w[ i ] ); // max

  end;
except
 exit;
end;
 result := true;
end;


function CopyDynDynArrs( a : tmpp; var b : tmpp ): boolean;
var i, j : integer;
begin
result := false;
try

 finalize( b );

if not assigned( a ) then exit;
if length( a ) < 1 then exit;

  setlength( b, length( a ));

  for i := 0 to high( a ) do
  begin
   setlength( b[ i ], length( a[ i ] ));
   for j := 0 to high( a[ i ] ) do
   begin
     b[ i, j ] := a[ i, j ];
   end;
  end;

except
 exit;
end;

result := true;

end;

function CopyTdyndouble_Series( a : Tdyndouble_Series; var b : Tdyndouble_Series ): boolean;
var i, j : integer;
begin
result := false;
try

finalize( b );

if not assigned( a[0] ) then exit;
if not assigned( a[1] ) then exit;
if length( a[0] ) < 1 then exit;

  setlength( b[0], length( a[0] ));
  setlength( b[1], length( a[1] ));

  for i := 0 to 1 do
  begin
   //setlength( b[ i ], length( a[ i ] ));
   for j := 0 to high( a[ i ] ) do
   begin
     b[ i, j ] := a[ i, j ];
   end;
  end;

except
 exit;
end;
result := true;
end;

function CopyTdAB( a : Tdab; var b : Tdab ): boolean;
var i, j : integer;
begin
result := false;
try

  finalize( b );

if not assigned( a ) then exit;
if length( a ) < 1 then exit;

  setlength( b, length( a ));

  for i := 0 to high( a ) do
  begin
   for j := 0 to high( a[ i ] ) do
   begin
     b[ i, j ] := a[ i, j ];
   end;
  end;

except
 exit;
end;

result := true;
end;

function CopyT2Dintegerdynarr( a : T2Dintegerdynarr; var b : T2Dintegerdynarr ): boolean;
var i, j : integer;
begin
result := false;
try

  finalize( b );

  if not assigned( a ) then exit;
  if length( a ) < 1 then exit;

  setlength( b, length( a ), length( a[0] ));

  for i := 0 to high( a ) do
  begin
   for j := 0 to high( a[ i ] ) do
   begin
     b[ i, j ] := a[ i, j ];
   end;
  end;

except
 exit;
end;
result := true;
end;

function GetAllDiffElements( x : tmpp; var c : tintegerdynarray ): boolean;
var i : integer;
begin
result := false;

if not assigned( x ) then exit;

finalize( c );

 for i := 0 to high( x ) do
   AddDiffToB( x[ i ], c );

result := true;
end;


Function CopyDynInt2Double( A : TIntegerDynArray; var B : TDoubleDynArray ) : boolean;
var i : integer;
begin
result := false;
try

 finalize( b );

 if not assigned( A ) then exit;
 if length( A ) < 1 then exit;

 setlength( B, length(A));

 for i := 0 to high( A ) do B[ i ] := A[ i ];

except
 exit;
end;

result := true;
end;

Function CopyDynDouble2Int( A : TDoubleDynArray; var B : TIntegerDynArray ) : boolean;
var i : integer;
begin
result := false;
try

 finalize( b );

 if not assigned( A ) then exit;
 if length( A ) < 1 then exit;
 setlength( B, length(A));

 for i := 0 to high( A ) do B[ i ] := round( A[ i ] );
 
except
 exit
end;

result := true;
end;


Function MaxDynDynValue( A : tmpp ) : integer;
var i, j, xmax : integer;
begin
 result := -maxint;
 if not assigned( A ) then exit;
 xmax := -maxint;
 for i := 0 to high( A ) do
 for j := 0 to high( A[i] ) do
 begin
   if A[i,j] > xmax then xmax := A[i,j];
 end;
 result := xmax;
end;

Function MaxValueIJ( A : tmpp; var ix, jx : integer ) : integer;
var i, j, xmax : integer;
begin
 result := -maxint;
 if not assigned( A ) then exit;
 xmax := -maxint;
 for i := 0 to high( A ) do
 for j := 0 to high( A[i] ) do
 begin
   if A[i,j] > xmax then
   begin
    xmax := A[i,j];
    ix := i;
    jx := j;
   end;
 end;
 result := xmax;
end;

Function NNMatrix2ijPairs( A : tmpp; var w : tmpp ) : boolean;
var i, j : integer;
begin
 result := false;
 if not assigned( A ) then exit;
 finalize( w );
 for i := 0 to high( A ) do
  for j := 0 to high( A[i] ) do
  begin
    setlength( w, length( w)+1, 3 );
    w[ high( w ), 0 ] := A[ i, j ];;
    w[ high( w ), 1 ] := i;
    w[ high( w ), 2 ] := j;
  end;
 result := true;
end;

Function MinMPPvalue( A : tmpp ) : integer;
var i, j, xmin : integer;
begin
 result := maxint;
 if not assigned( A ) then exit;
 xmin := maxint;
 for i := 0 to high( A ) do
 for j := 0 to high( A[i] ) do
 begin
   if A[i,j] < xmin then xmin := A[i,j];
 end;
 result := xmin;
end;

end.
