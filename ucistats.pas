unit ucistats;

interface

uses utsp;

implementation
uses urawdata, ubpfunctions, uvariables, idglobal, Classes, SysUtils;

function OutLengthDistanceLength : boolean;
var i : integer; list : tstringlist;
begin
//if not assigned( vtsp ) then exit;

list := tstringlist.create;

 for i := nprim+1 to nnodes do
 with list do
  add( inttostr( nofnode( i )) + tab +
       inttostr( levelofnode( bp[ i ]^.left.id )) + tab +
       inttostr( bp[ i ]^.bd1 ) + tab +
       inttostr( bp[ i ]^.bd2 ) + tab +
       inttostr( levelofnode( bp[ i ]^.right.id )));

freeandnil( list ); 
result := true;
end;


end.
