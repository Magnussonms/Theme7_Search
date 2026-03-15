unit usampleserio;

interface

uses utypes, classes;

function Loadsamplesers( filnam : string; var sample : tmpp ) : boolean;
function Savesamplesers( filnam : string; sample : Tmpp ): boolean;


implementation
uses dialogs, sysutils;

function Savesamplesers( filnam : string; sample : tmpp ): boolean;
var i, j :integer; strlist : tstringlist;
// See also Loadsamplesers below (not yet tested)
begin
result := false;
try

  strlist := tstringlist.Create;
  with strlist do
  begin

    add( inttostr( length( sample )));

    for I := 0 to High( sample ) do
    begin
     add( inttostr( length( sample[ i ] )));

     for j := 0 to High( sample[ i ] ) do
      strlist.add( inttostr( sample[ i, j ] ));

    end;
  end;
  strlist.SaveToFile( filnam );
except
 exit
end;
result := true;
end;

function Loadsamplesers( filnam : string; var sample : tmpp ): boolean;
var i, j, serid :integer; strlist : tstringlist;
begin
result := false;
try

  strlist := tstringlist.Create;
  finalize( sample );
  strlist.LoadfromFile( filnam );

  i := 0;
  setlength( sample, strtoint( strlist[ i ] ));

  for serid := 0 to High( sample ) do
  begin

    inc( i );
    setlength( sample[ serid ], strtoint( strlist[ i ] ));

    // read next series:
    inc( i );
    j := 0;
    for j := 0 to high( sample[ serid ] ) do
     sample[ serid, j ] := strtoint( strlist[ i + j ] );

    i := i + j -1;
   end;
   
except
 exit
end;
result := true;
end;

end.

