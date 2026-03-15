unit udsort;
// independent

interface

uses types, utypes, umathlog;

type

 txx = function( sortby, a, b : array of integer ) : boolean;

 tLtGt = function( a, b : TIntegerDynArray ) : boolean;

 // function StartsEarlier( id1, id2 : longint ) : boolean;

  procedure SortIntPairArray( var NumArray: Tintpairarray ; Count: longint; col : byte );

  function SortTdyndouble_Series( var x: Tdyndouble_Series ; col : byte ) : boolean;

  procedure Sort3Ints( var NumArray: Tpfremat ; Count : longint);
  procedure Sort3IntsCol( var NumArray: Tpfremat ; Count, Col : longint );  

  procedure SortIntbufIds( var NumArray: Tidsarray ; Count: integer; f : TBoolTwoInt );

//  Procedure Sort2d( var NumArray: TpFreqNodeOfSer; Count: integer);

  {Procedure SortPatSecRec( p : TpPatSecRec; col : integer );}

  procedure SortSIR( var NumArray: TpRealArray; Count: integer);

  procedure SortInt( var NumArray: TpPatTab; Count: integer);
//  procedure SortRawArr( var NumArray: TpRawArr; Count: integer);
  procedure SortIdsArray( var NumArray: TpIdsArray ; Count: integer);

 {Procedure SortTwoLists( var NumArray, Bnumarray : TpMt; Count: integer);}

  procedure SortTermList( var NumArray:TpTermList; Count: integer);

implementation
uses SysUtils, Dialogs, udyntools, udynsertools;

{function StartsEarlier( id1, id2 : longint ) : boolean;
begin
  with vtsp do
  StartsEarlier := sert( bp[ id1 ]^.b_ser, 1 ) < sert( bp[ id2 ]^.b_ser, 1 );
end;}

procedure SortIntPairArray( var NumArray: Tintpairarray ; Count: longint; col : byte );
var
   J, K      : longint;
   ThisValue : Tpintpair;                                    {Mod. #1}
begin
   if not col in [1..2] then exit;
   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray[J];
         K := J - 1;
         while (K > 0) and LtIntPair( ThisValue, NumArray[K], col ) do            {Mod. #4}
            begin
               NumArray[K + 1] := NumArray[K];
               K := K - 1
            end;
         NumArray[K + 1] := ThisValue
      end;
end;

function LtIntDynArr( A, B : tintegerdynarray ) : boolean ;
var i : integer;
begin
result := false;
try

 if not ( assigned( A ) or assigned( B )) then exit;

 for i := 0 to min( high( A ), high( B )) do
 if B[ i ] <> A[ i ] then
 begin

   if B[ i ] < A[ i ] then exit;

   if B[ i ] > A[ i ] then
   begin
    result := true;
    exit;
   end;
   
  end;

except
 exit
end;
end;

function GtIntDynArr( A, B : tintegerdynarray ) : boolean ;
var i : integer;
begin
result := false;
try

 if not ( assigned( A ) or assigned( B )) then exit;

 for i := 0 to min( high( A ), high( B )) do
 if B[ i ] <> A[ i ] then
 begin

   if B[ i ] > A[ i ] then exit;

   if B[ i ] < A[ i ] then
   begin
    result := true;
    exit;
   end;
   
  end;

except
 exit
end;
end;

function SortTdyndouble_Series( var x: Tdyndouble_Series ; col : byte ) : boolean;
var
   J, K      : longint;
   ThisValue : array[ 0..1 ] of integer;                                    {Mod. #1}
begin
result := false;
try

   if not col in [ 0..1 ] then exit;

   if high( x[ 0 ] ) = 1 then exit;
                              {Mod. #2}
   for J := 1 to high( x[ 0 ] ) do
      begin

         ThisValue[ 0 ] := x[ 0, J ];
         ThisValue[ 1 ] := x[ 1, J ];

         K := J - 1;
         while ( K > -1 ) and ( ThisValue[ col ] < x[ col, k ] ) do            {Mod. #4}
            begin
               x[ 0, K + 1 ] := x[ 0, K ];
               x[ 1, K + 1 ] := x[ 1, K ];
               K := K - 1
            end;
         x[ 0, K + 1] :=  ThisValue[ 0 ];
         x[ 1, K + 1 ] := ThisValue[ 1 ];
      end;
except
 exit;
end;

for j := 0 to high( x[ 0 ] )-1 do
 if x[ col, j ] > x[ col, j+1 ]then
 begin
  exit;
 end;

result := true;
end;


procedure Sort3Ints( var NumArray: Tpfremat ; Count : longint );
var
   J, K      : longint;
   ThisValue : T3Ints;                                    {Mod. #1}
begin
   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray[J];
         K := J - 1;
         while (K > 0) and Lt3Ints( ThisValue, NumArray[K]) do            {Mod. #4}
            begin
               NumArray[K + 1] := NumArray[K];
               K := K - 1
            end;
         NumArray[K + 1] := ThisValue
      end;
end;

procedure Sort3IntsCol( var NumArray: Tpfremat ; Count, Col : longint );
var
   J, K      : longint;
   ThisValue : integer;                                    {Mod. #1}
begin
   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray[J, col ];
         K := J - 1;
         while (K > 0) and ( ThisValue < NumArray[ K, col] ) do            {Mod. #4}
            begin
               NumArray[K + 1] := NumArray[K];
               K := K - 1
            end;
         NumArray[K + 1, col] := ThisValue
      end;
end;

procedure SortIntbufIds( var NumArray: Tidsarray ; Count: integer; f : TBoolTwoInt );
var
   J, K      : longint;
   ThisValue : Longint;                                    {Mod. #1}
begin
   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray[J];
         K := J - 1;
         while (K > 0) and f( ThisValue, NumArray[K] ) do            {Mod. #4}
            begin
               NumArray[K + 1] := NumArray[K];
               K := K - 1
            end;
         NumArray[K + 1] := ThisValue
      end;
end;


procedure SortSIR( var NumArray: TpRealArray; Count: integer);
var
   J, K      : integer;
   ThisValue : real;                                    {Mod. #1}
begin
{showmessage('Begin SortSIR:  count=' + int2str( count ));}         {Mod. #3}
   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray^[J];
         K := J - 1;
         while (K > 0) and (ThisValue < NumArray^[K]) do            {Mod. #4}
            begin
               NumArray^[K + 1] := NumArray^[K];
               K := K - 1
            end;
         NumArray^[K + 1] := ThisValue
      end;
{showmessage( int2str(Count) + ' entries sorted')}                    {Mod. #3}
end;


procedure SortInt( var NumArray: TpPatTab ; Count: integer);
var
   J, K      : longint;
   ThisValue : longint;                                   {Mod. #1}

begin
{   showmessage('Begin Sortint:  count=', count ); }        {Mod. #3}

   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray^[J];
         K := J - 1;
         while (K > 0) and (ThisValue < NumArray^[K]) do            {Mod. #4}
            begin
               NumArray^[K + 1] := NumArray^[K];
               K := K - 1
            end;
         NumArray^[K + 1] := ThisValue
      end;

//showmessage( inttostr(Count) + ' entries sorted') ;                   {Mod. #3}
end;


(*
procedure SortRawArr( var NumArray: TpRawArr ; Count: integer);
var
   J, K      : longint;
   ThisValue : longint;                                   {Mod. #1}

begin
{   writeln('Begin Sortint:  count=', count ); }        {Mod. #3}

   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray^[J];
         K := J - 1;
         while (K > 0) and (ThisValue < NumArray^[K]) do            {Mod. #4}
            begin
               NumArray^[K + 1] := NumArray^[K];
               K := K - 1
            end;
         NumArray^[K + 1] := ThisValue
      end;
{showmessage( int2str(Count) + ' entries sorted') ; }                  {Mod. #3}
end;
*)
procedure SortIdsArray( var NumArray: TpIdsArray ; Count: integer);
var
   J, K      : integer;
   ThisValue : longint;                                    {Mod. #1}
begin
{   writeln('Begin SortSIR:  count=', count ); }        {Mod. #3}

   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray^[J];
         K := J - 1;
         while (K > 0) and (ThisValue > NumArray^[K]) do            {Mod. #4}
            begin
               NumArray^[K + 1] := NumArray^[K];
               K := K - 1
            end;
         NumArray^[K + 1] := ThisValue
      end;
{ writeln(Count, ' entries sorted') ;}                   {Mod. #3}
end;





(*
procedure TcStatistics.SortTwoLists( var numarray, Bnumarray: TpMT; Count: integer);

var
   J, K      : integer;
   ThisValue : integer;                                    {Mod. #1}
   Bthis     : integer;

begin
   writeln('Begin SortSIR:  count=', count );         {Mod. #3}

   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray^[J];
         Bthis     := BNumArray^[j];
         K := J - 1;
         while (K > 0) and (ThisValue < NumArray^[K]) do            {Mod. #4}
            begin
               NumArray^[K + 1] := NumArray^[K];
               BNumArray^[K + 1] := BNumArray^[K];
               K := K - 1
            end;
         NumArray^[K + 1] := ThisValue;
         BNumArray^[k+1 ] := Bthis;
      end;
 writeln(Count, ' entries sorted') ;                   {Mod. #3}
end;

*)



procedure SortTermList( var NumArray:TpTermList ; Count: integer);
var
   J, K      : integer;
   ThisValue : integer;                                    {Mod. #1}

begin
{   writeln('Begin SortSIR:  count=', count ); }        {Mod. #3}

   if Count <= 1 then exit;                             {Mod. #2}
   for J := 2 to Count do
      begin
         ThisValue := NumArray^[J];
         K := J - 1;
         while (K > 0) and (ThisValue < NumArray^[K]) do            {Mod. #4}
            begin
               NumArray^[K + 1] := NumArray^[K];
               K := K - 1
            end;
         NumArray^[K + 1] := ThisValue
      end;
{ writeln(Count, ' entries sorted') ; }                   {Mod. #3}
end;

(*
procedure Sort2d( var NumArray: TpFreqNodeOfSer; Count: integer);
var
   J, K, m      : integer;
   ThisValue, x : integer;                                    {Mod. #1}   
begin
   if Count <= 1 then exit;                             {Mod. #2}

//   showmessage('Begin Sort2d');                            {Mod. #3}

   for J := 2 to Count do      begin

         ThisValue := NumArray^[ J ]^[ 1 ];
         x         := NumArray^[ j ]^[ 2 ];
         K := J - 1;

         while ( K > 0 ) and ( ThisValue < NumArray^[ K ]^[ 1 ] ) {Mod. #4}
                do
            begin
               for m := 1 to 2 do NumArray^[ K + 1]^[ m ] := NumArray^[ K ]^[ m ];
               K := K - 1
            end;
          NumArray^[ K + 1 ]^[ 1 ] := ThisValue;
          NumArray^[ k + 1 ]^[ 2 ] := x ;
      end;
{   writeln(Count, ' entries sorted')                    {Mod. #3}
end;
*)


end.
