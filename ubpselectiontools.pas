unit ubpselectiontools;

interface

uses uvariables, types, utypes, forms;

  function BpColorsTolist   : boolean;
  function BpColorsFromlist : boolean;

  function MHSMarkedToBp : boolean;

  function LevelUnSelectUnderCritPercent( dname : string; lev, critpercent : integer): boolean;
  function GetLevelpValues( lev : integer; var x : tdoubledynarray ): boolean;
  function GetTopXpercentValue( lev, critprecent : integer; var value : double  ): boolean;

  function InitNodeSelection( n : integer; val : boolean ) : boolean;
  function SelectAllBPnodes : boolean;
  function SelectOnlyIdInList( idslist : tintegerdynarray )  : boolean;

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
uses umhstools, udynsort, umemorychecks, urawdata, dialogs, udynlists,
math, ufmemorycheck, sysutils, udatamodule, classes;

function MHSMarkedToBp: boolean;
var id :integer;
begin
result := false;
try

  with dm.mhstable do
  begin
    first;
    while not eof do
    begin

      edit;

      id :=  fieldbyname( 'id' ).AsInteger ;

      if fieldbyname('marked').asboolean
       then bp[ id ]^.marked := true;

      next;
    end;

 end;
except
 exit
end;
result := true;
end;


function MHSTupledToBp: boolean;
var id :integer;
begin
result := false;
try

  with dm.mhstable do
  begin
    first;
    while not eof do
    begin

      edit;

      id :=  fieldbyname( 'id' ).AsInteger ;

      if fieldbyname('marked').asboolean
       then bp[ id ]^.marked := true;

      next;
    end;

 end;
except
 exit
end;
result := true;
end;

function GetLevelpvalues( lev : integer; var x : tdoubledynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( x );
  for i := nprim+1 to nnodes do
   with bp[ i ]^ do
   if ( selected ) and ( level = lev ) then
   begin
     adddouble( x, node_p )
   end;

except
 exit
end;
result := true;
end;

function BpColorsTolist: boolean;
var i, j :integer;
begin
result := false;
try

  colorlist := tstringlist.create;
  for i := 1 to nnodes do
   with bp[ i ]^ do
    colorlist.Add( inttostr( i ) + #9 + inttostr( color ));

except
 exit
end;
result := true;
end;

function BpColorsfromlist: boolean;
var i, j :integer; s : string;
begin
result := false;
try

  for i := 0 to colorlist.Count-1 do
  begin
   s := colorlist[ i ];
   j := strtoint( copy( s, 1, pos( #9, s ) -1 ));
   bp[ j ]^.color := strtoint( copy( s, pos( #9, s )+1, length( s )));
  end;

except
 exit
end;
result := true;
end;

function GetTopXpercentValue( lev, critprecent : integer; var value : double  ): boolean;
var i, j :integer; w : tdoubledynarray;
begin
result := false;
try

  value := 1.1;

  if not GetLevelpvalues( lev, w ) then exit;

  if length( w ) > 1 then
  begin
    i := round( ( length( w ) / 100. ) * critprecent );

    if not SorTDoubleDynArrayOrder( w, 0 ) then  exit;

    value := w[ i ];
  end;

except
 exit
end;
result := true;
end;

function LevelUnSelectUnderCritPercent( dname : string; lev, critpercent : integer): boolean;
var i, j :integer; limitvalue : double;
begin
result := false;
try

  if not GetTopXpercentValue( lev, critpercent, limitvalue ) then exit;

  for i := nprim+1 to nnodes do
  with bp[ i ]^ do
  if selected and ( level = lev ) then  
    if node_p > limitvalue then unselect( i );

//  if not UpdateMHSselection( dm.mhstable, dname ) then exit;

except
 exit
end;
result := true;
end;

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

procedure Select( id : integer );
begin
 bp[ id ]^.selected := true;
end;

procedure UnSelect( id : integer );
begin
 bp[ id ]^.selected := false;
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

function SelectOnlyIdInList( idslist : tintegerdynarray )  : boolean;
var i : longint;
begin
result := false;
try

if length( bp ) > 0 then
 for i := 1 to high( bp ) do
   bp[ i ]^.selected := inlist( idslist, i );

except
 exit
end;
result := true;
end;

end.
