unit upatfunctions;
// independent

interface

uses types;

function alwaystrue( id : integer ) : boolean;

function xPatDuration( id : integer ) : integer;

function xLengthOfNode( id : integer ) : integer;

function xLevelOfNode( id : integer ) : integer;

function xNofNode( id : integer ) : integer;

function xFreqLenOfNode( id : integer ) : integer;

function xInterOrder( id : integer ) : integer;

function PatPercentInclusion( id : integer ) : integer;

function PatInclusion( id : integer ) : integer;

implementation
uses ubpfunctions, uddura;

function alwaystrue( id : integer ) : boolean;
begin
  result := true
end;

function PatInclusion( id : integer ) : integer;
var i : integer; x : tintegerdynarray;
begin
 result := 0;
 GetTerminalIdsList( id, x );
 if length( x ) > 0 then
  for I := 0 to High( x ) do
   result := result + nofnode( x[ i ] );
end;

function PatPercentInclusion( id : integer ) : integer;
begin
 result := round( (( nofnode( id ) * lengthofnode( id )) / PatInclusion( id ) ) * 100. );
end;

function xPatDuration( id : integer ) : integer;
begin
 result := PatDuration(id);
end;
function xLengthOfNode( id : integer ) : integer;
begin
 result := LengthOfNode(id);
end;
function xLevelOfNode( id : integer ) : integer;
begin
 result := LevelOfNode(id);
end;
function xNofNode( id : integer ) : integer;
begin
 result := NofNode(id);
end;
function xFreqLenOfNode( id : integer ) : integer;
begin
 result := FreqLenOfNode(id);
end;
function xInterOrder( id : integer ) : integer;
begin
// result := vtsp.InterOrder(id);
end;

end.
 