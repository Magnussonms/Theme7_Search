unit uselbuftools;

interface

uses types, utypes;

//function GETcurrpat : longint;

function InCurrentSelection( id : integer ): boolean;

function BPselectionToIntbuf( var dynarr : tintegerdynarray; i1, i2 : integer ): boolean;

//function LoadIntBuf : boolean;

function BPselection2SortedArr( i1, i2 : integer ) : boolean;

function GetSortIds22( i1 : integer ) : boolean;

function GetPatOfIndex( i : longint ) : longint;

function GetIthId( i : integer) : integer;

var

//   intbuf       : TidsArray;
//   nintbuf      : longint;
   selectiondynintbuf    : tintegerdynarray;

   spinvalue    : integer;

   sblastcaption : string;

implementation
uses urawdata, math, udinbuf, ufsorttools, utruth, ubpfunctions, uvariables, udynlists;

function InCurrentSelection( id : integer ): boolean;
begin
try

 result := inintegerdynlist( selectiondynintbuf, id ) > -1 ;

except
 exit
end;

end;

function GetPatOfIndex( i : longint ) : longint;
begin
 result := -1;
 if inrange( i, 0, high( selectiondynintbuf ) ) then result := selectiondynintbuf[ i ];
end;

function GetIthId( i : integer) : integer;
begin
 result := -1;
 if inrange( i, 0, high( selectiondynintbuf )) then result := selectiondynintbuf[i];
end;

function BPselectionToIntbuf( var dynarr : tintegerdynarray; i1, i2 : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( dynarr );

  for i := i1 to i2 do
   if bp[ i ]^.selected then
     addint( dynarr, i );

except
 exit
end;
result := true;
end;

function BPselection2SortedArr( i1, i2 : integer ) : boolean;
var x : longint;
begin
result := false;
try

  currentid := -1;

  if not BPselectionToIntbuf( selectiondynintbuf, i1, i2 ) then exit;

  finalize( lastshownids );
  //track := false;

  if ( length( selectiondynintbuf ) > 0 ) then
  begin

    if iseventtype( maxintvalue( selectiondynintbuf ) )
     then Sorter2010( 0 )
     else if not Sorter2010( sortindex ) then exit;

    currentid := selectiondynintbuf[ 0 ];

 //   lsind := -1;
    finalize( lastshownids );

  end;

except
 exit;
end;
result := true;
end;

function GetSortIds22( i1 : integer ) : boolean;
var i, x : longint;
begin
result := false;
try

  currentid := -1;

  finalize( selectiondynintbuf );

  for i := i1 to high( bp ) do
   if bp[ i ]^.selected then
     addint( selectiondynintbuf, i );

//  if not BPselectionToIntbuf( selectiondynintbuf, i1, i2 ) then exit;

  finalize( lastshownids );
  //track := false;

  if ( length( selectiondynintbuf ) > 0 ) then
  begin

    if iseventtype( maxintvalue( selectiondynintbuf ) )
     then Sorter2010( 0 )
     else if not Sorter2010( sortindex ) then exit;

    currentid := selectiondynintbuf[ 0 ];

 //   lsind := -1;
    finalize( lastshownids );

  end;

except
 exit;
end;
result := true;
end;
{
function GETcurrpat : longint;
begin
result := -1;
try

  if length( dynintbuf ) < 1 then exit;

  if not inrange( spinvalue, 0, high( dynintbuf )) then exit;

  result := dynintbuf[ spinvalue ] ;

  currentid := result;

except
 exit;
end;
end;
}

end.
