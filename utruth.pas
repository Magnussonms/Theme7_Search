unit utruth;

interface

uses uvariables, types, utypes, forms;

  procedure Mark( id : integer );
  procedure unMark( id : integer );
  function IsMarked( id : integer ) : boolean;

  procedure SetRedundant(   id : integer; val : boolean );
  procedure SetIndependent( id : integer; val : boolean );

  function  InitNodeSelection( n : integer; val : boolean ) : boolean;
  function  SelectAllBPnodes : boolean;

  procedure Select( id : integer ) ;
  procedure UnSelect( id : integer );
  function  IsSelected( id : integer ) : boolean;

  function  CountSelectedIDs( first, last : integer ) : integer;
  Function  GetTotOccsOfSelectedIds( first, last : integer ) : integer;
  Function  GetNlumped : integer;

  function  Lumped2Unselected : boolean;
  procedure SetLeftLumped( i : integer );
  procedure SetRightLumped( i : integer );
  function  IsLumped( i : integer ) : boolean;
  function  IsLeftLumped( i : integer ) : boolean;
  function  IsRightLumped( i : integer ) : boolean;

implementation
uses umemorychecks, urawdata, dialogs, udynlists, math, ufmemorycheck, sysutils;

function Lumped2Unselected : boolean;
var i, j : longint;
begin
result := false;
try
  for i := 1 to nnodes do
    if IsLumped( i ) then unselect( i );
except
 showmessage('UpLumpDrops: exception');
 exit;
end;
result := true;
end;

function IsSelected( id : integer ) : boolean;
begin
result := false;
try
 result := bp[ id ]^.selected;
except
 exit
end;
end;

procedure Mark( id : integer );
begin
 bp[ id ]^.marked := true;
end;
procedure unMark( id : integer );
begin
 bp[ id ]^.marked := false;
end;

function IsMarked( id : integer ) : boolean;
begin
 result := bp[ id ]^.marked;
end;

procedure Select( id : integer );
begin
 bp[ id ]^.selected := true;
end;

procedure UnSelect( id : integer );
begin
 bp[ id ]^.selected := false;
end;

procedure SetRedundant( id : integer; val : boolean );
begin
 bp[ id ]^.redun := val;
end;

procedure SetIndependent( id : integer; val : boolean );
begin
 bp[ id ]^.indep := val;
end;



function InitNodeSelection( n : integer; val : boolean ) : boolean;
var i : integer;
begin
result := false;
try

 for i := 1 to n do
   if val then select( i ) else unselect( i );

except
  exit;
end;
result := true;
end;

function IsLumped( i : integer ) : boolean;
begin
result := false;
 if inrange( i, 1, nnodes ) then
  result := bp[ i ]^.leftlumped or bp[ i ]^.rightlumped;
end;

function IsLeftLumped( i : integer ) : boolean;
begin
result := false;
 if inrange( i, 1, nnodes ) then
  result := bp[ i ]^.leftlumped;
end;

function IsRightLumped( i : integer ) : boolean;
begin
result := false;
 if inrange( i, 1, nnodes ) then
  result := bp[ i ]^.rightlumped;
end;

procedure SetLeftLumped( i : integer );
begin
 if inrange( i, 1, nnodes ) then
   bp[ i ]^.leftlumped  := true
end;

procedure SetRightLumped( i : integer );
begin
 if inrange( i, 1, nnodes ) then
   bp[ i ]^.rightlumped  := true
end;

Function CountSelectedIDs( first, last : integer ) : integer;
var i, count  : integer;
begin
  count := 0;
   for i := first to last do
     if  IsSelected( i ) then inc( count );
  result := count ;
end;

Function GetTotOccsOfSelectedIds( first, last : integer ) : integer;
var i : integer;
begin
result := 0;
for i := first to last do
    if  IsSelected( i )
      then inc( result );
end;

Function GetNlumped : integer;
var i, last : integer;
begin
result := 0;
last := max( nprim, nnodes );
for i := 1 to last do
    if  IsLumped( i )
      then inc( result );
end;

function SelectAllBPnodes : boolean;
var i : longint;
begin
result := false;
try

if length( bp ) > 0 then
 for i := 1 to high( bp ) do
   bp[ i ]^.selected := true;

except
 exit
end;
result := true;
end;

end.
