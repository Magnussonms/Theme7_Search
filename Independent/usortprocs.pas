unit usortprocs;
// INdependent

interface

uses utypes, types;

type

// any integer pair
 Tintpairrec = record

    a, b : longint;

 end;

//---------------------------------

function Int_Compare(const E1, E2) : Integer; far;

function Dname_Event_Time(const El1, El2) : Integer; far;

//function Dname_Event_BegEnd_Time(const El1, El2) : Integer; far;

function SortDname_T_Event(const El1, El2) : Integer; far;

function A_Compare(const E1, E2) : Integer; far;
function B_Compare(const E1, E2) : Integer; far;

function GTarray( this, X : tintegerdynarray ) : boolean;
function LTarray( this, X : tintegerdynarray ) : boolean;

function LessIntStr( a, b : Tintstr ) : boolean;
function GreaterIntStr( a, b : Tintstr ) : boolean;
function LessStr( a, b : Tintstr ) : boolean;
function GreaterStr( a, b : Tintstr ) : boolean;

//function LessBy( a, b, byvars : tintegerdynarray ) : boolean;
//function GreaterBy( a, b, byvars  : tintegerdynarray ) : boolean;

function LessBy( a, b, byvars : tintegerdynarray ) : boolean;
function GreaterBy( a, b, byvars  : tintegerdynarray ) : boolean;

Function CheckOrderIntStr( arr : Tdynintstrarr; order : byte; stringonly : boolean ) : boolean;

var

fx : function( a, b : double ) : boolean;

//fx : function( a, b : integer ) : boolean;



 fxintstr : function( a, b : tintstr ) : boolean;

 fxVVTsortBy : function( a, b, sortby : tintegerdynarray ) : boolean;

implementation
uses SysUtils, dialogs;

function LessBy( a, b, byvars : tintegerdynarray ) : boolean;
var i : integer;
begin
 result := true;
 for i := 0 to high( byvars ) do
 begin
  if a[ byvars[ i ] ] < b[ byvars[ i ] ] then exit;
  if a[ byvars[ i ] ] > b[ byvars[ i ] ] then
  begin
   result := false;
   exit;
  end;
 end;
 result := false;
end;

function GreaterBy( a, b, byvars  : tintegerdynarray ) : boolean;
var i : integer;
begin
 result := true;
 for i := 0 to high( byvars ) do
 begin
  if a[ byvars[ i ] ] > b[ byvars[ i ]] then exit;
  if a[ byvars[ i ] ] < b[ byvars[ i ] ] then
  begin
   result := false;
   exit;
  end;
 end;
 result := false;
end;


Function CheckOrderIntStr( arr : Tdynintstrarr; order : byte; stringonly : boolean ) : boolean;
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
    fxIntStr := lessIntStr;
    if stringonly then fxIntStr := LessStr;
    notok := false
   end;
   if order = 1 then
   begin
    fxIntStr := greaterIntStr;
    if stringonly then fxIntStr := greaterStr;
    notok := true
   end;

 for i := 0 to high( arr )-1 do
 begin
  if fxIntStr( arr[i], arr[i+1] ) = notok then
  begin
   showmessage( 'CheckOrder: arr[i] >= arr[i+1] =' + inttostr( arr[i].x ) + ' >= ' + inttostr( arr[ i + 1 ].x));
   exit;
  end
 end;

 result := true;
end;

function LessIntStr( a, b : Tintstr ) : boolean;
begin
 result := false;
 if ( a.x > b.x ) then exit;
 if ( a.x = b.x ) and ( a.str > b.str ) then exit;
 result := true;
end;

function GreaterIntStr( a, b : Tintstr ) : boolean;
begin
 result := false;
 if ( a.x < b.x ) then exit;
 if ( a.x = b.x ) and ( a.str < b.str ) then exit;
 result := true;
end;


function LessStr( a, b : Tintstr ) : boolean;
begin
 result := false;
 if( a.str >= b.str ) then exit;
 result := true;
end;

function GreaterStr( a, b : Tintstr ) : boolean;
begin
 result := false;
 if a.str <= b.str  then exit;
 result := true;
end;

function GTarray( this, X : tintegerdynarray ) : boolean;
var i : integer;
begin
result := true;

  for i := 0 to high( this ) do
  begin

   if this[ i ] > x[ i ] then
   begin
    result := true;
    exit;
   end;

   if this[ i ] < x[ i ] then
   begin
    result := false;
    exit;
   end;

  end;

end;

function LTarray( this, X : tintegerdynarray ) : boolean;
var i : integer;
begin
result := true;

  for i := 0 to high( this ) do
  begin

   if this[ i ] < x[ i ] then
   begin
    result := true;
    exit;
   end;

   if this[ i ] > x[ i ] then
   begin
    result := false;
    exit;
   end;

  end;

end;


function Int_Compare(const E1, E2) : Integer; far;
begin
  Result := Integer(E1) - Integer(E2);
end;

function A_Compare(const E1, E2) : Integer; far;
begin
  Result := Tintpairrec(E1).a - Tintpairrec(E2).a;
end;

function B_Compare(const E1, E2) : Integer; far;
begin
  Result := Tintpairrec(E2).b - Tintpairrec(E1).b;
end;


function SortDname_T_Event(const El1, El2) : Integer; far;
var
  R1, R2  : TRdtRec;
begin
  R1 := TRdtRec(El1);
  R2 := TRdtRec(El2);

  Result := CompareText(R1.Dataname,R2.DataName);
  if Result = 0 then
    Result := (R1.Tim - R2.Tim);
  if Result = 0 then
    Result := comparetext( R1.Event, R2.Event);
end;

function Dname_Event_Time(const El1, El2) : Integer; far;
var
  R1, R2  : TRdtRec;
begin
  R1 := TRdtRec(El1);
  R2 := TRdtRec(El2);

  Result := CompareText(R1.Dataname,R2.DataName);
  if Result = 0 then
    Result := comparetext( R1.Event, R2.Event);
  if Result = 0 then
    Result := (R1.Tim - R2.Tim);
end;

(*
function Dname_Event_BegEnd_Time(const El1, El2) : Integer; far;
var
  R1, R2  : TRdtRec;
begin
  R1 := TRdtRec(El1);
  R2 := TRdtRec(El2);

  Result := CompareText(R1.Dataname,R2.DataName);
  if Result = 0 then
    Result := comparetext( R1.Event, R2.Event);
  if Result = 0 then
    Result := comparetext( r1.fields[1], r2.fields[1] );
  if Result = 0 then
    Result := (R1.Tim - R2.Tim);
end;
*)

end.
