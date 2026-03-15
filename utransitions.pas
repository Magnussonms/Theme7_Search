unit utransitions;

interface

uses utypes;

function OutTimeEventList( var x : Tdyndouble_Series ): boolean;

function Write2Transmatrix( A : tmpp ): boolean;

function Tsp2Tdyndouble_Series( var x : Tdyndouble_Series ): boolean;

function Tsp2TransMat( var A : tmpp ): boolean;

function SortList2Transmatix( var x : Tdyndouble_Series; var A : tmpp ): boolean;

implementation
uses urawdata, uvariables, umpmtfunctions, ubpfunctions, dialogs, sysutils, udstring, idglobal, udiotool, udynlists, udsort;

function Tsp2Tdyndouble_Series( var x : Tdyndouble_Series ): boolean;
var i, j : integer;
begin
result := false;
try

finalize( x[0] );
finalize( x[1] );
//with vtsp do
  for i := 1 to nprim do
  begin
   for j := 1 to nofnode( i ) do
   begin
    addint( x[ 0 ], sert( bp[ i ]^.b_ser, j ));
    addint( x[ 1 ], i );
   end;
  end;

except
 exit
end;
result := true;
end;

function SortList2Transmatix( var x : Tdyndouble_Series; var A : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  if not SortTdyndouble_Series( x, 0 ) then exit;

  finalize( A );
  setlength( A, nprim, nprim );

  for i := 0 to high( x[ 0 ] )-1 do
    inc( A[ x[ 1, i ]-1, x[ 1, i+1 ]-1 ] ); 

except
 exit
end;
result := true;
end;

function OutTimeEventList( var x : Tdyndouble_Series ): boolean;
var i, j :integer;  s : string;
 tx : text; 
begin
result := false;
try

  if not SortTdyndouble_Series( x, 0 ) then exit;

  if fileexists( changefileext( currentdataname, '.tev' ) )
   then deletefile( changefileext( currentdataname, '.tev' ) );

   assignfile( tx, changefileext( currentdataname, '.tev' ));
   rewrite( tx );

  //optextwrite( tx, changefileext( vtsp.currentdataname, '.tev' ) );

  writeln( tx, 'Time', tab, 'Event' );
  for i := 0 to high( X[0] ) do
  begin
    s := eventtypelist[ X[ 1, i ]-1 ];
    //replacechar( s, ',', '_' );
    writeln( tx, X[ 0, i ], tab, s );
  end;

  closefile( tx );

except
 exit
end;
result := true;
end;

function Write2Transmatrix( A : tmpp ): boolean;
var i, j :integer;  tx : text; s : string;
begin
result := false;
try

  assignfile( tx, changefileext( currentdataname, '.trx' ) );
  if fileexists( changefileext( currentdataname, '.trx' )) then erase( tx );
  rewrite( tx );

  write( tx, 'EventType', tab );  
  for i := 0 to high( A ) do
  begin
    s := eventtypelist[ i ];
    replacechar( s, ',', '_' );
    write( tx, s, tab );
  end;
  writeln( tx );

  for i := 0 to high( A ) do
  begin
   s := eventtypelist[ i ];
   replacechar( s, ',', '_' );
   write( tx, s, tab );
   for j := 0 to high( A ) do
   begin
    write( tx, A[ i, j ], tab );
   end;
   writeln( tx );
  end;

  closefile( tx );

except
 exit
end;
result := true;
end;

function Tsp2TransMat( var A : tmpp ): boolean;
var i, j :integer;
x : Tdyndouble_Series;
begin
result := false;
try

  if not Tsp2Tdyndouble_Series( x ) then exit;

  if not SortList2Transmatix( x, A )then exit;

  if not OutTimeEventList( x ) then exit;

  if ( not Write2Transmatrix( A )) then
  begin
   showmessage('Error writing to file:' + changefileext( currentdataname, '.trx' ));
   exit;
  end;

  showmessage('The files ' + changefileext( currentdataname, '.trx' ) + '  and  ' +
   changefileext( currentdataname, '.tev' ) +'  have been created');

except
 exit
end;
finalize( x );
finalize( A );
result := true;
end;

end.
