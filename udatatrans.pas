unit udatatrans;

interface

uses utypes;

function TspToChronological( var A : tmpp ): boolean;

implementation
uses umpptools, urawdata, ubpfunctions, uobspertools, umpmtfunctions, uvariables, udynlists, udynsort;

function TspToChronological( var A : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

 finalize( A );
// with vtsp do
  for i := 1 to nprim do
  begin
   for j := 1 to nofnode( i ) do
   begin
    setlength( A, length( A ) + 1 );
    setlength( A[ high( A ) ], 2 );
    A[ high( A ), 0 ] := sert( bp[ i ]^.b_ser, j );
    A[ high( A ), 1 ] := i;
   end;
  end;

// with vtsp do
 for i := 1 to GetNPeriods do
 for j := 1 to 2 do
 begin
   setlength( A, length( A ) + 1 );
   setlength( A[ high( A ) ], 2 );
   if j = 1 then
   begin
    A[ high( A ), 0 ] := getperiodstart( i );
    A[ high( A ), 1 ] := -maxint;
   end
   else
   begin
    A[ high( A ), 0 ] := getperiodend( i );
    A[ high( A ), 1 ] := maxint;
   end;
 end;

 Sortmpp( A, true );

except
 exit
end;
result := true;
end;

end.
