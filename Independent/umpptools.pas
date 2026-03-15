unit umpptools;

interface

uses usortprocs, types, utypes, Classes;

function SortmppByCol( var A : tmpp; col : integer ) : boolean;

function SortmppByColumns( var A : tmpp; columns : tintegerdynarray; increasing : boolean ) : boolean;

function Sortmpp( var A : tmpp; increasing : boolean ) : boolean;

function SortmppByColReverse( var A : tmpp; col : integer ) : boolean;


function MppTofile( const x : tmpp; const dname : string ) : boolean;

function MppFromfile( const dname : string; var x : tmpp ) : boolean;

function StoreGenserTofile( const dname : string ) : boolean;
function GetGenserFromfile( const dname : string ) : boolean;

function MppPosiveOrZero( x : tmpp ): boolean;

function GetMppCountStats( x : tmpp; var n : integer; var mean, std, median, mode : extended ): boolean;

function GetMPPcounts( x : Tmpp; var y : Tintegerdynarray ) : boolean;

function NmppValues( const x : tmpp; const i1 : integer ): integer;

function MlenMppser( x : Tmpp ) : integer;

//Function MPP2Data( zmpp : Tintegerdyndynarr; perilist : tdynfre; zmpplabels : tstrings; var data : TDynIntStrArr ) : boolean;

Function CreateThemeTxtFile( xData : TDynIntStrArr; filename : string ) : boolean;

//procedure MPP2Arr;
//procedure MPP2ChartSeries( Series : TchartSeries );

var datalist : tstringlist;


implementation
uses ESBPCSGlobals, ESBPCSStatistics, math, ustats, idglobal, udynsort, udynsertools, SysUtils, Dialogs,
udyntools, uvariables, ustattools, urawdata, u7fastarrays, uio24;

{Var  Arec : Tintpairrec; }

function Sortmpp( var A : tmpp; increasing : boolean ) : boolean;
var
   j, K, count : integer;
   ThisValue   : tintegerdynarray;
   compare : T2dynintarrfunction;
begin
result := false;
try

   if length( A ) <= 1 then exit;

   setlength( thisvalue, length( A[ 0 ] ));

   if increasing = true
    then compare := GTarray
    else compare := LTarray;


   for j := 1 to high( A ) do
   begin
     CopyIntegerDynArr( A[ j ], thisvalue );
     K := j - 1;
     while ( K > -1 ) and compare( ThisValue, A[ K ] ) do            {Mod. #4}
     begin
      CopyIntegerDynArr( A[ k ], A[ k + 1 ] );
      K := K - 1
     end;
      CopyIntegerDynArr( thisvalue, A[ k + 1 ] );
   end;

  for j := 0 to high( A )-1 do
   if not compare( A[ j ], A[ j+1 ] ) then
    showmessage( 'Error in Sortmpp: j=' + inttostr( j ));

except
 exit
end;
result := true;
end;


function SortmppByColReverse( var A : tmpp; col : integer ) : boolean;
var
   j, K, count : integer;
   ThisValue   : tintegerdynarray;
begin
result := false;
try

   if length( A ) <= 1 then exit;

   setlength( thisvalue, length( A[ 0 ] ));

   for j := 1 to high( A ) do
   begin

     CopyIntegerDynArr( A[ j ], thisvalue );

     K := j - 1;

     while ( K > -1 ) and ( ThisValue[ col ] < A[ K, col ] ) do            {Mod. #4}
     begin
      CopyIntegerDynArr( A[ k ], A[ k + 1 ] );
      K := K - 1
     end;

     CopyIntegerDynArr( thisvalue, A[ k + 1 ] );

   end;

  for j := 0 to high( A )-1 do
   if not ( A[ j, col ] <= A[ j+1, col ] ) then
    showmessage( 'Error in SortmppByCol: j=' + inttostr( j ));

except
 exit
end;
result := true;
end;

function SortmppByColumns( var A : tmpp; columns : tintegerdynarray; increasing : boolean ) : boolean;
var
   j, K, count : integer;
   ThisValue   : tintegerdynarray;
   compare : T3dynintarrfunction;
   ok : boolean;
begin
result := false;
try

   if length( A ) <= 1 then exit;

   setlength( thisvalue, length( A[ 0 ] ));

   if increasing = true
    then compare := GreaterBy
    else compare := LessBy;

  ok := true;
  for j := 0 to high( A )-1 do
   if not compare( A[ j ], A[ j+1 ], columns ) then
   begin
    ok := false;
    break;
   end;

   if ok = true then
   begin
    result := true;
    exit;
   end;

   for j := 1 to high( A ) do
   begin
     CopyIntegerDynArr( A[ j ], thisvalue );
     K := j - 1;
     while ( K > -1 ) and compare( ThisValue, A[ K ], columns ) do            {Mod. #4}
     begin
      CopyIntegerDynArr( A[ k ], A[ k + 1 ] );
      K := K - 1
     end;
      CopyIntegerDynArr( thisvalue, A[ k + 1 ] );
   end;

except
 exit
end;
result := true;
end;

function MppTofile( const x : tmpp; const dname : string ) : boolean;
var i, j, k, nvals, w1 : integer; f : file of integer; y : tmpp;
begin
result := false;
try
 try

   setcurrentdir( syspath );

   assignfile( f, dname + '.ser' );
   rewrite( f );

   for I := 0 to high( x ) do
   begin

     k := length( x[ i ] );

     write( f, k );

     for j := 0 to k - 1 do
       write( f, x[ i, j ] );

   end;

 finally

   closefile( f );

 end;

except
 exit
end;
result := true;
end;

function SortmppByCol( var A : tmpp; col : integer ) : boolean;
var
   j, K, count : integer;
   ThisValue   : tintegerdynarray;
begin
result := false;
try

   if length( A ) <= 1 then exit;

   setlength( thisvalue, length( A[ 0 ] ));

   for j := 1 to high( A ) do
   begin

     CopyIntegerDynArr( A[ j ], thisvalue );

     K := j - 1;

     while ( K > -1 ) and ( ThisValue[ col ] > A[ K, col ] ) do            {Mod. #4}
     begin
      CopyIntegerDynArr( A[ k ], A[ k + 1 ] );
      K := K - 1
     end;

     CopyIntegerDynArr( thisvalue, A[ k + 1 ] );

   end;

  for j := 0 to high( A )-1 do
   if not ( A[ j, col ] >= A[ j+1, col ] ) then
    showmessage( 'Error in SortmppByCol: j=' + inttostr( j ));

except
 exit
end;
result := true;
end;


function MppFromfile( const dname : string; var x : tmpp ) : boolean;
var i, j, k, nvalues : integer; f : file of integer;
begin
result := false;
try

   setcurrentdir( syspath );

   if not fileexists( dname + '.ser' ) then exit;

   finalize( x );

 try

   assignfile( f, dname + '.ser' );
   reset( f );

  while not eof( f ) do
  begin

     read( f, k );

     setlength( x, length( x )+1 );

     setlength( x[ high( x ) ], k );

     for j := 0 to k - 1 do
       read( f, x[ high( x ), j ] );

   end;

 finally

   closefile( f );

 end;

except
 exit
end;
nvalues := NmppValues( x, 0 );
result := nvalues >= 0;
end;

function StoreGenserTofile( const dname : string ) : boolean;
var i, j, k, nvalues : integer; f : file of integer;
begin
result := false;
try

   setcurrentdir( syspath );

 try

   assignfile( f, dname + '.ser' );
   rewrite( f );

  for i := nprim to High( mpsample ) do
   begin

    k :=  length( mpsample[ i ] );

    write( f, k );

    for j := 0 to k-1 do
       write( f, mpsample[ i, j ] );

  end;

 finally

   closefile( f );

 end;

except
 exit
end;
result := true;
end;

function MlenMppser( x : Tmpp ) : integer;
var i : integer;
begin
try
result := -1;

 for I := 0 to High( x ) do
   if length( x[ i ] ) > result then
     result := length( x[ i ] );

except
 exit
end;
end;


function GetGenserFromfile( const dname : string ) : boolean;
var i, j, k, nvalues : integer; f : file of integer;
begin
result := false;
try

   setcurrentdir( syspath );

   if not fileexists( dname + '.ser' ) then exit;

 try

   assignfile( f, dname + '.ser' );
   reset( f );

   setlength( mpsample, nprim );

  while not eof( f ) do
  begin

     read( f, k );

     setlength( mpsample, length( mpsample )+1 );

     setlength( mpsample[ high( mpsample ) ], k );

     for j := 0 to k - 1 do
       read( f, mpsample[ high( mpsample ), j ] );

   end;

 finally

   closefile( f );

 end;

except
 exit
end;
result := true;
end;



function GetMppCountStats( x : tmpp; var n : integer; var mean, std, median, mode : extended ): boolean;
var i, j :integer; xmean, xstd : double; counts : Tintegerdynarray; dcounts : array of Double;
xyz : TESBLIntVector; fxyz : TESBFloatVector;
begin
result := false;
try
 try

   setlength(  counts, length( x ));

   if not GetMPPcounts( x, counts ) then exit;

   n := length( x );

   setlength( dcounts, length( x ));

   for i := 0 to High( counts ) do
     dcounts[ i ] := counts[ i ];

   MeanAndStdDev( dcounts, xmean, xstd );

   mean := xmean;
   std  := xstd;

   SorTIntegerDynArray( counts, 0 );

   setlength( xyz, length( counts ));
   for i := 0 to High( counts ) do
     xyz[ i ] := counts[ i ];

   median := getmedian( xyz ); //median22( counts );

   setlength( fxyz, length( counts ));
   for i := 0 to High( counts ) do
     fxyz[ i ] := counts[ i ];

   if not GetMode ( fxyz, Mode )then
    mode := -maxint;

 finally
   finalize( counts );
   finalize( dcounts );
   finalize( xyz );
   finalize( fxyz );
 end;

except
 exit
end;
result := true;
end;

function GetMPPcounts( x : Tmpp; var y : Tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try

 finalize( y );
 setlength( y, length( x ));

 for i := 0 to high( x ) do
    y[ i ] := length( x[i] );

except
 exit
end;
result := true;
end;

function NmppValues( const x : tmpp; const i1 : integer ): integer;
var i :integer;
begin
result := 0;
try

  if length( x ) = 0 then exit;

  for I := i1 to High( x ) do
    if length( x[ i ] ) > 0 then
     inc( result, length( x[ i ] ));

except
 exit
end;
end;

function MppPosiveOrZero( x : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  if length( x ) = 0 then exit;

  for I := 0 to High( x ) do
  if length( x[ i ] ) > 0 then
   for j := 0 to High( x[ i ] ) do
     if x[ i, j ] < 0 then exit;

except
 exit
end;
result := true;
end;

{
Function MPP2Data( zmpp : Tintegerdyndynarr; perilist : tdynfre; zmpplabels : tstrings; var data : TDynIntStrArr ) : boolean;
var i, j, k, w : integer;  s : string[2];
begin
 result := false;

 if not assigned( zMPP ) then exit;
 //if not assigned( pointnames ) then exit;

 if zmpplabels <> nil then
 if not ( zmpplabels.count = length( zmpp )) then
 begin
  showmessage( 'mpplabels.count = length( mpp ):' + inttostr( zmpplabels.count ) + ' <> '
                                 + inttostr( length( zmpp )));
  exit;
 end;

 w := 1;
 if perilist <> nil then w := length( perilist );
 setlength( data, GetN_of_dyndynarr( xxmpp ) + ( 2 * w));
 k := 0;

 // store period info
  s := ':&';
  if perilist <> nil then
  begin
    for i := 0 to high( perilist ) do
    for j := 1 to 2 do
    with data[ k ] do
    begin
      x  := perilist[ i, j ];
      if j = 1 then str := '  ' + s[ j ]
               else str := s[j];
      inc( k );
    end;
   end;

   if perilist = nil then
   begin
      data[k].x   := MinMppValue( xxmpp );
      data[k].str := '  ' + ':';

      inc( k );
      data[k].x   := MaxDynDynValue( xxmpp );
      data[k].str := '&';
      inc( k );
    end;

 // sorte mpp
 if assigned( zmpp ) then
 begin
   for i := 0 to high( zMPP ) do
   for j := 0 to high( zMPP[ i ] ) do
    with data[ k ] do
    begin
      x := round( zmpp[ i, j ]  );
      if zmpplabels <> nil then str := ' ' + zmpplabels[ i ] else str := ' ' + char( ord('a') +i );
      inc( k );
     end;

   if not SorTIntStrDynArray( data, 0 ) then
   begin
    showmessage('SorTIntStrDynArray failed');
    exit;
   end;
  end;
 result := true;
end;
}


Function CreateThemeTxtFile( xData : TDynIntStrArr; filename : string ) : boolean;
var i: integer;
begin
 result := false;

 if not SorTIntStrDynArray( xdata, 0, false ) then
 begin
  showmessage('SorTIntStrDynArray failed');
  exit;
 end;

 datalist := tstringlist.create;
 datalist.add( 'Time' + tab + 'Event' );

 for i := 0 to high( xdata ) do
  with xdata[i] do datalist.add( inttostr( x ) + tab + str );

 datalist.SaveToFile( filename );

 result := true;
end;



{procedure MPP2Arr;
var i, j, xcount, k : integer;
begin
vtsp.etnameslist.clear;
with vtsp do  for i := 1 to nprim do etnameslist.add( leftpads( inttostr(i), 4 ) + '  '  +  vtsp.EventTypeList[ i-1 ] );
xcount := 0;
with vtsp do  for i := 1 to nprim do inc( xcount, nofnode( i ) );

if Assigned( MyMPParr ) then
begin
 MyMPParr.Free;
 MyMPParr := nil;
end;

MyMPParr := TSt...LArray.Create( xcount, sizeof( ARec ));

MyMPParr.Clear;
with arec do
begin
 a := 0;
 b := 0;
end;

k := -1;
with vtsp do
 for i := 1 to nprim do
 begin
    with bp[i]^ do
    for j := 1 to n do
    begin
     arec.a := sert( b_ser, j );
     arec.b := i;
     inc( k );
     MyMPParr.Put( k, arec );
    end;
 end;

MyMPParr.Sort( A_compare );

end;

procedure MPP2ChartSeries( Series : TchartSeries );
var i : integer;
begin

  MPP2Arr;

  with series do
    for i := 0 to MyMppArr.count-1 do
    begin
     MyMppArr.get( i, arec );
     addxy( arec.a, arec.b, '', clTeeColor );
    end;
end;  }

end.
