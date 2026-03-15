unit udynsort;

interface

uses utypes, types;

  procedure SortEventdynarr( var rdtdyn : Teventdynarr; comp : TmyCompare );

  function SortdoublemppByCol( var A : tdoublempp; col : integer ) : boolean;

  procedure SorTDoubleDynArray( var Arr: TDoubleDynArray );
  function SorTDoubleDynArrayOrder( var Arr: TdoubleDynArray; order : byte ) : boolean;


  function SorTIntegerDynArray( var Arr: TIntegerDynArray; order : byte ) : boolean;

  function SorTIntStrDynArray( var Arr: Tdynintstrarr; order : byte; stringonly : boolean ) : boolean;

  function SortVVTsortArr( var Arr: TdynVVTsortArr; order : byte; sortbyvars : tintegerdynarray ) : boolean;

implementation
uses SysUtils, Dialogs, udyntools, udynsertools, usortprocs;

procedure SortEventdynarr( var rdtdyn : Teventdynarr; comp : TmyCompare );
var
   J, K      : longint;
   ThisValue : trdtrec;                                    {Mod. #1}
begin
try
   if high(rdtdyn) < 1 then exit;                             {Mod. #2}
   for J := 1 to high(rdtdyn) do
      begin
         ThisValue := rdtdyn[J];
         K := J - 1;
         while (K >= 0) and ( Comp( ThisValue, rdtdyn[K] ) < 0 ) do            {Mod. #4}
            begin
               rdtdyn[ K + 1 ] := rdtdyn[ K ];
               K := K - 1
            end;
         rdtdyn[ K + 1 ] := ThisValue
      end;
except
  exit;
end;
end;


function SortdoublemppByCol( var A : tdoublempp; col : integer ) : boolean;
var
   j, K, count : integer;
   ThisValue   : tdoubledynarray;
begin
result := false;
try

   if length( A ) < 1 then exit;   

   if length( A ) <= col then
   begin
    result := true;
    exit;
   end;

   if length( A[ col ] ) < 1 then
   begin
    result := true;
    exit;
   end;

   setlength( thisvalue, length( A[ 0 ] ));

   for j := 1 to high( A ) do
   begin

     CopyDoubleDynArr( A[ j ], thisvalue );

     K := j - 1;

     while ( K > -1 ) and ( ThisValue[ col ] > A[ K, col ] ) do            {Mod. #4}
     begin
      CopyDoubleDynArr( A[ k ], A[ k + 1 ] );
      K := K - 1
     end;

     CopyDoubleDynArr( thisvalue, A[ k + 1 ] );

   end;

  for j := 0 to high( A )-1 do
   if not ( A[ j, col ] >= A[ j+1, col ] ) then
    showmessage( 'Error in SortdoublemppByCol: j=' + inttostr( j ));

except
 exit
end;
result := true;
end;




procedure SorTDoubleDynArray( var Arr: TDoubleDynArray );
var
   i, count : integer;
   J, K      : integer;
   ThisValue : double;                                    {Mod. #1}
begin
{   writeln('Begin SortSIR:  count=', count ); }        {Mod. #3}
   count := high( Arr );
   if Count <= 1 then exit;                             {Mod. #2}
   for J := 1 to Count do
   begin
     ThisValue := Arr[J];
     K := J - 1;
     while (K > -1) and (ThisValue > Arr[K]) do            {Mod. #4}
     begin
      Arr[ K + 1 ] := Arr[ K ];
      K := K - 1
     end;
      Arr[K + 1] := ThisValue
   end;

  for i := 0 to high( arr )-1 do
   if arr[i] < arr[ i+1 ] then
    showmessage( 'Error in SorTDoubleDynArrayay: i=' + inttostr( i ));

{ writeln(Count, ' entries sorted') ;}                   {Mod. #3}
end;

function SorTIntegerDynArray( var Arr: TIntegerDynArray; order : byte ) : boolean;
var
   count : integer;
   J, K      : integer;
   ThisValue : integer;                                    {Mod. #1}
begin
result := false;

   if not order in [0..1] then exit;
   if order = 0 then fx := less;
   if order = 1 then fx := greater;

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
         while (K > -1) and {(ThisValue > Arr[K])} fx( ThisValue, Arr[K] ) do            {Mod. #4}
            begin
               Arr[K + 1] := Arr[K];
               K := K - 1
            end;
         Arr[K + 1] := ThisValue
      end;

result := CheckOrder( arr, order );
end;


function SorTDoubleDynArrayOrder( var Arr: TdoubleDynArray; order : byte ) : boolean;
var
   count : integer;
   J, K      : integer;
   ThisValue : double;                                    {Mod. #1}
begin
result := false;

   if not order in [0..1] then exit;
   if order = 0 then fx := less;
   if order = 1 then fx := greater;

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
         while (K > -1) and {(ThisValue > Arr[K])} fx( ThisValue, Arr[K] ) do            {Mod. #4}
            begin
               Arr[K + 1] := Arr[K];
               K := K - 1
            end;
         Arr[K + 1] := ThisValue
      end;

result := CheckOrderDouble( arr, order );
end;


function SorTIntStrDynArray( var Arr: Tdynintstrarr; order : byte; stringonly : boolean ) : boolean;
var
   count : integer;
   J, K      : integer;
   ThisValue : Tintstr;
                                 {Mod. #1}
begin
   result := false;
   if not order in [0..1] then exit;
   if order = 0 then
   begin
    fxIntStr := lessIntStr;
    if stringonly then fxIntStr := LessStr;
   end;
   if order = 1 then
   begin
    fxIntStr := greaterIntStr;
    if stringonly then fxIntStr := greaterStr;
   end;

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
         while (K > -1) and fxIntStr( ThisValue, Arr[K] ) do            {Mod. #4}
            begin
               Arr[K + 1] := Arr[K];
               K := K - 1
            end;
         Arr[K + 1] := ThisValue
      end;

//      setlength( xarr, length( arr ));
//      for i := 0 to high( arr ) do xarr[i] := arr[i].x;

 result := CheckOrderIntStr( arr, order, stringonly );


{ showmessage(inttostr(Count) + ' entries sorted') ;}                   {Mod. #3}
end;

Function CheckOrderVVTsort( arr : TdynVVTsortArr; order : byte; sortbyarr : tintegerdynarray) : boolean;
var i : integer; notok : boolean;
begin
 result := false;
 notok := false;

   if length( arr ) <= 1 then
   begin
    result := true;
    exit;
   end;

   if not order in [0..1] then exit;
   if order = 0 then
   begin
    fxVVTsortBy := LessBy;//lessby;
    notok := false
   end;
   if order = 1 then
   begin
    fxVVTsortBy := GreaterBy; //greaterby;
    notok := true
   end;

   for i := 0 to high( arr )-1 do
   begin
    if fxVVTsortBy( arr[i].intarr, arr[i+1].intarr, sortbyarr ) = notok then
    begin
     showmessage( 'CheckOrder: arr[i] >= arr[i+1] =' + inttostr( arr[i].x ) + ' >= ' + inttostr( arr[ i + 1 ].x));
     exit;
    end
   end;

 result := true;
end;

function SortVVTsortArr( var Arr: TdynVVTsortArr; order : byte; sortbyvars : tintegerdynarray) : boolean;
var
   count : integer;
   J, K      : integer;
   ThisValue : tvvtsort;
begin
   result := false;

   if not order in [0..1] then exit;
   if order = 0 then
   begin
    fxVVTsortBy := LessBy; //lessBy;
   end;
   if order = 1 then
   begin
    fxVVTsortBy := GreaterBy; //greaterBy;
   end;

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
     ThisValue := Arr[ J ];
     K := J - 1;
     while ( K > -1 ) and fxVVTsortBy( ThisValue.intarr, Arr[ K ].intarr, sortbyvars ) do            {Mod. #4}
     begin
       Arr[ K + 1 ] := Arr[ K ];
       K := K - 1
     end;
       Arr[K + 1] := ThisValue
   end;

//      setlength( xarr, length( arr ));
//      for i := 0 to high( arr ) do xarr[i] := arr[i].x;

 result := CheckOrderVVTsort( arr, order, sortbyvars );


{ showmessage(inttostr(Count) + ' entries sorted') ;}                   {Mod. #3}
end;



end.
