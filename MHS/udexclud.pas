unit udexclud;
// independent

interface

uses utypes, uvariables;

  { function  SetExclude( id : longint; val : boolean ) : boolean;
   function  IsExcluded( id : longint ) : boolean;

   function  NpermmittedEventTypes : integer;
   function  GetNexcludedEventTypes : integer;}

//   procedure ExcludeRedunPrim;
   function  FreqEliminNodes( xstd : extended ) : boolean;
   function  Exclude2Unselect( first, last : integer) : boolean;
//   Procedure   PermExclude2Bp( first, last : integer);
   function  AlreadyInBelow( idnode, xb_ser, xe_ser : longint ) : boolean;
//   function  ClearPermExclude( first, last : integer) : boolean;
//   procedure PermExcludeAll( first, last : integer);
//   function  GetNpermexcluedPats: integer;


 var

   Nfreqelimin, NRandomElimin   : integer;
   freqelimin  : boolean;

implementation
uses  urawdata, ubpfunctions, utruth, math, sysutils, dialogs, uvarioustools;

{function SetExclude( id : longint; val : boolean ) : boolean;
begin
result := false;
try
  bp[ id ]^.qexclude := val;
except
 exit
end;
result := true;
end;

function IsExcluded( id : longint ) : boolean;
begin
try
 result := bp[ id ]^.qexclude;
 if result then
 begin
   showmessage('IsExcluded');
 end;
except
 exit
end;
end;

function NpermmittedEventTypes : integer;
var i, tot : integer;
begin
 tot := 0;
 for i := 1 to nprim do
  if not IsExcluded(i) then inc( tot );
 result := tot;
end;



function GetNexcludedEventTypes : integer;
var i: integer;
begin
 result := 0;
 for i := 1 to nprim do
  if IsExcluded(i) then inc( result );
end;
}

function Exclude2Unselect( first, last : integer) : boolean;
var i: integer;
begin
result := false;
try
{
  for i := first to last do
   if IsExcluded( i )
    then unselect( i ); }
except
 showmessage('Exclude2Unselect exception error');
 exit
end;
result := true;
end;

{
Procedure PermExclude2Bp( first, last : integer);
var i: integer;
begin
  for i := first to last do
  with bp[ i ]^ do
  begin
   if idright < 0 then idright := - idright;
   if getexclude( i ) and ( idright > 0 )
    then idright := -idright;
  end;
end;
}

{
function GetNpermexcluedPats: integer;
var i, n : integer;
begin
n := 0;
for i := nprim+1 to nnodes do
 if IsExcluded( i ) then inc( n );
result := n;
end;


function ClearPermExclude( first, last : integer) : boolean;
var i : integer;
begin
result := false;
try

 if first > Last then exit;

 for i := first to last do
  SetExclude( i, false );
  
except
 exit
end;
result := true;
end;

procedure PermExcludeAll( first, last : integer);
var i : integer;
begin
 for i := first to last do
  SetExclude( i, false );
end; }



function AlreadyInBelow( idnode, xb_ser, xe_ser : longint ) : boolean;
var i : longint;
begin
alreadyinbelow := false;

 if idnode > 1 then
  for i := 1 to idnode-1 do with bp[i]^ do

    if isselected( i ) and (b_ser = xb_ser) and (e_ser = xe_ser) then
    begin

      AlreadyInBelow := true;
      exit;

    end;

end;

{
procedure ExcludeRedunPrim;
var i : longint;
begin
 for i := 2 to nprim do with bp[i]^ do
  if alreadyinbelow( i, b_ser, e_ser )
   then setExclude( i, true );
end;

}



function FreqEliminNodes( xstd : extended ) : boolean;
var  i: integer;
var count, sum, Mean, Median, StanDev, MinValue, MaxValue : extended;
ncrit : integer;
begin
result := false;
try

 SerFreqStats( count, sum, Mean, Median, StanDev, MinValue, MaxValue );

 nfreqelimin := 0;

 ncrit := round( mean + ( abs( xstd ) * StanDev ));

 for i := 1 to nprim do
 with bp[ i ]^ do
  begin
    if xstd >= 0 then
    begin
      if n > ncrit then
      begin
        unselect( i );
        inc( nfreqelimin );
      end
    end
    else
    begin
      if n < ncrit then
      begin
        unselect( i );
        inc( nfreqelimin );
      end
    end;
 end;

 {showmessage(inttostr(nfreqelimin) + '  freq. excluded');}

// showmessage(inttostr( CountSelectedIDs(1, nprim )));

except
 exit
end;
result := true;
end;



end.
