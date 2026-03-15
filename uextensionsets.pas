unit uextensionsets;

interface

uses types, utypes;

function GetAllExtensionSetsOflevel( xlevel : integer; sort : boolean ): boolean ;

function GetMinimalExtensionGeneratorSet( var gen :  tintegerdynarray ) : integer ;

var

 extensionsets : tmpp;
 currset : integer;

 idsinpat : Tintegerdynarray;

implementation
uses urawdata, ubpfunctions, uvariables, udynlists, dialogs, udyntools, udynsertools, udynsort, usetoperations,
SysUtils;

Procedure NewGetIds( R : branch );
var dummy : string;
begin
 if r = nil then exit;

  addint( idsinpat, r^.id );

  if (r^.left  <> nil) then NewGetIds( r^.left );

  if ( r^.left  <> nil ) then NewGetIds( r^.right ); 

end;

function GetExtensionSetOf( id : integer ): integer;
var j, count : integer;
begin
result := 0;
// if not assigned( vtsp ) then exit;
 count := 0;
//with vtsp do
//begin
 finalize( extensionsets[ id-1-nprim ] );

 if levelofnode( id ) > 1 then
  showmessage('GetExtensionSetOf id level > 1' );

  for j := nprim+1 to nnodes do
  if j <> id then
  begin
    finalize( idsinpat );
    NewGetIds( bp[ j ] );
    if isins( id, idsinpat ) then
    begin
      addint( extensionsets[ id-1-nprim ], j );
      inc( count );
    end;
  end;
//end;

//with vtsp do
for j := 0 to high( extensionsets ) do
 if length( extensionsets[ j ] ) > 0 then
  if bp[ j + nprim + 1 ]^.level > 1 then
  showmessage('GetExtensionSetOf error 2:  id level > 1' );
result := count;
end;


function GetAllExtensionSetsOflevel( xlevel : integer; sort : boolean ): boolean ;
var i : integer;
begin
result := false;
finalize( extensionsets );
//if not assigned( vtsp ) then exit;

//with vtsp do
 setlength( extensionsets, nnodes - nprim +1 );
 for i := 0 to high( extensionsets ) do finalize( extensionsets[i] );

//with vtsp do
 for i := nprim+1 to nnodes do
  if bp[i]^.level = xlevel then
  begin
    GetExtensionSetOf( i );
  end;

result := true;
end;

function GetMinimalExtensionGeneratorSet( var gen :  tintegerdynarray ) : integer ;
var i, j, max, n, k, tot : integer;
x, c, alldiffextensions : tintegerdynarray;
begin

result := -1;
k := 0;

if not assigned( extensionsets ) then exit;

finalize( alldiffextensions );
if not GetAllDiffElements( extensionsets, alldiffextensions ) then exit;

tot := length( alldiffextensions );

finalize( gen );

max := -1;
for i := 0 to high( extensionsets ) do
 if length( extensionsets[ i ] ) > max then
 begin
   max := length( extensionsets[ i ] );
   k := i;
 end;

for j := 0 to high( extensionsets[ k ] ) do
 addint( x, extensionsets[ k, j ] );
  
for i := 0 to high( extensionsets ) do
if length( x ) < tot then
begin

 //find best additional generator = k
 k := -1;
 max := -1;
 for j := 0 to high( extensionsets ) do
 if assigned( extensionsets[ j ] ) then
 begin
   n := InAnotInB( extensionsets[ j ], x, c );
   if n > max then
   begin
     max := n;
     k := j;
   end;
 end;

 if k > -1 then
 begin
  addint( gen, k );
  AddDiffToB( extensionsets[ k ], x );
 end;
end;

if not SorTIntegerDynArray( gen, 0 ) then exit;

 result := length( gen );
end; 

end.
