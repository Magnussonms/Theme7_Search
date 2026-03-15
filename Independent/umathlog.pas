unit umathlog;
// independent

interface

uses utypes;

Function Max( ival1, ival2 : longint ) : longint;
Function MIN( ival1, ival2 : longint ) : longint;
//function InRange( value, low, high : double ) : boolean ;
function GTintpair( x, y : Tpintpair ) : boolean;
function LTintpair( x, y : Tpintpair; col : byte ) : boolean;
function LT3Ints( x, y : T3Ints ) : boolean;
function Bool2int( x : boolean ) : byte;
function Int2bool( x : longint ) : boolean;

implementation

Function Max( ival1, ival2 : longint ) : longint;
begin
  Max := ival1;
  if ival2 > ival1 then Max := ival2 ;
end;

Function Min( ival1, ival2 : longint ) : longint;
begin
  Min := ival1;
  if ival2 < ival1 then min := ival2 ;
end;

function LTintpair( x, y : Tpintpair; col : byte ) : boolean;
var i : byte;
begin
LTintpair := false;
if not col in [1..2] then exit;
if col = 1 then
 for i := 1 to 2 do begin
  if y^[i] < x^[i] then exit;
  if y^[i] > x^[i] then
                   begin
                    LTintpair := true;
                    exit
                   end
  end
else
 for i := 2 downto 1 do begin
  if y^[i] < x^[i] then exit;
  if y^[i] > x^[i] then
                   begin
                    LTintpair := true;
                    exit
                   end
end;
end;


function LT3Ints( x, y : T3Ints ) : boolean;
var i : byte;
begin
 LT3Ints := false;

 for i := 1 to 3 do if x[i] >= y[i]
 then exit
 else
 begin
   LT3Ints := true;
   exit;
 end;
end;

function InRange( value, low, high : double ) : boolean ;
begin
if ( value  >= low ) and ( value <= high ) then result := true
                                           else result := false;
end;

function GTintpair( x, y : Tpintpair ) : boolean;
var i : byte;
begin
GTintpair := false;
for i := 1 to 2 do begin
 if y[i] > x[i] then exit;
 if y[i] < x[i] then
                begin
                 GTintpair := true;
                 exit
                end

 end;
end;

function Bool2int( x : boolean ) : byte;
begin
  if x then result := 1 else result := 0;
end;

function Int2bool( x : longint ) : boolean;
begin
  if x = 0 then result := false else result := true;
end;

end.
 