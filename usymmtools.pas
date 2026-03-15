unit usymmtools;

// Theme symmetry functions

interface

uses types, utypes;

function ReflectionIdent( a, b : tintegerdynarray; x, y : integer ): boolean;

function Reflect( x, a, b : integer ): integer;

function ReflectOrCopy( a : tintegerdynarray; var b : tintegerdynarray; k, x, y : integer ): boolean;
function EventClassReflection( a, b : Tintegerdynarray; k, x, y : integer ): boolean;
function ETListItemReflection( a, b : tintegerdynarray; k, x, y : integer ): boolean;

function GetItemPairReflections( k, v1, v2 : integer; var c : tintegerdynarray ): boolean;

function GetIdReflections( dname : string; var substitutes, patterns : tintegerdynarray ) : boolean;

function GetRotations( x : tintegerdynarray; var rotations : tintegerdynarray  ): boolean;
function SelectAllRotationalPatterns : boolean;

function ReflectedArrays( a, b : tintegerdynarray ): boolean;
function SelectAllReflections : boolean;

function ShuffleIdentArrays( var a, b : tintegerdynarray ): boolean;
function SelectAllShuffleSets : boolean;

function AddShuffles( ida : integer; selunsel : boolean ): boolean;

//function UpClassItemSequence( classno : integer; x : tmpp; var z : tintegerdynarray;var xcopy : tmpp ): boolean;

implementation
uses uio24, udynlists, udynsort, uvariables, urawdata, ubpfunctions, udmictoo, sysutils, udirectorytools,
udatamodule, utabletools, ucreatetables, dialogs, Udxgroup, ushowprogress,
FireDAC.Comp.Client;

function QuoteIdentSQLite(const Ident: string): string;
begin
  Result := '"' + StringReplace(Ident, '"', '""', [rfReplaceAll]) + '"';
end;

function DeleteFilteredRecordsFD(Table: TFDTable; const FieldName: string; const Value: string): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (Table.TableName = '') then
      Exit;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    Table.Connection.ExecSQL(
      'DELETE FROM ' + QuoteIdentSQLite(Table.TableName) +
      ' WHERE ' + QuoteIdentSQLite(FieldName) + ' = :val',
      [Value]
    );
    if Table.Active then
      Table.Refresh;
    Result := True;
  except
    Exit(False);
  end;
end;

function Reflect( x, a, b : integer ): integer;
begin

  if ( x <> a ) and ( x <> b ) then
  begin
   result := x;
   exit;
  end;

  if x = a then result := b;
  if x = b then result := a;

end;

function ETListItemReflection( a, b : tintegerdynarray; k, x, y : integer ): boolean;
var i, j :integer; e1, e2, e : tintegerdynarray;
begin
result := false;
try

  if length( a ) <> length( b ) then exit;

  setlength( e1, length( varvaldir ));
  setlength( e2, length( varvaldir ));
  setlength( e,  length( varvaldir ));

  for i := 0 to high( a ) do
  begin

    if not Code2EventArr( eventtypelist[ a[ i ] -1 ], e1 ) then exit;

    if not Code2EventArr( eventtypelist[ b[ i ] -1 ], e2 ) then exit;

    if length( e1 ) <> length( e2 ) then exit;

    for j := 0 to high( e1 ) do
    begin
     if j <> k-1 then
      if e1[ j ] <> e2[ j ] then exit;

     if j = k-1 then
     begin

       if e1[ j ] = e2[ j ] then exit;

       if reflect( e1[ j ], x, y ) <> e2[ j ] then exit;

     end;
    end;

  end;
except
 exit
end;
result := true;
end;

function ReflectionIdent( a, b : tintegerdynarray; x, y : integer ): boolean;
var i, m :integer;
begin
result := false;
try
  if length( a ) <> length( b ) then exit;

  m := 0;
  for i := 0 to high( a ) do
  begin
    if a[ i ] <> b[ i ] then
    begin
     inc( m );
     if Reflect( a[ i ], x, y ) <> b[ i ] then exit;
    end;
  end;

except
 exit
end;
result := m > 0;
end;

function GetItemPairReflections( k, v1, v2 : integer; var c : tintegerdynarray ): boolean;
var i, j :integer; a, b : tintegerdynarray; w : tmpp;
begin
result := false;
try

  finalize( c );

  finalize( w );
  for i := nprim+1 to nnodes do
   with bp[ i ]^ do
   if selected then
   begin
     if i > high( w ) then
      setlength( w, i + 1 );
     GetTerminalIdsList( i, w[ i ] );
   end;

  for i := nprim+1 to nnodes do
   with bp[ i ]^ do
    if selected then
      for j := nprim+1 to nnodes do
      if i <> j then
       if bp[ j ]^.selected and ( len = bp[ j ]^.len )
         //and ( nswitches = bp[ j ]^.nswitches )
         //and ( nactors = bp[ j ]^.nactors )
         then
           if ETListItemReflection( w[i], w[j], k, v1, v2 ) then
           begin
             if not addintifnew( c, i ) then exit;
             if not addintifnew( c, j ) then exit;
           end;
except
 exit
end;
result := true;
end;

function GetIdReflections( dname : string; var substitutes, patterns : tintegerdynarray ) : boolean;
var i, j, k, m, h :integer; alldiffids : tintegerdynarray; w : tmpp;
begin
result := false;
try
 try

  if not setsysdir then exit;

  with dm.idreflectiontable do
  begin
    Close;
    Connection := dm.FDConnection1;
    TableName := 'idreflectiontable';
    if not ConnectionTableExists(dm.FDConnection1, TableName) then
      if not createidreflectiontable then exit;
    Open;
  end;

  if not DeleteFilteredRecordsFD(dm.idreflectiontable, 'dataname', dname) then exit;

  finalize( w );
  finalize( alldiffids );
  finalize( substitutes );
  finalize( patterns );
  for i := nprim+1 to nnodes do
   with bp[ i ]^ do
     if selected then
     begin
       if i > high( w ) then
       begin
        setlength( w, i + 1 );
        finalize( w[i] );
       end;
       GetTerminalIdsList( i, w[ i ] );
       if not AddIntList( alldiffids, w[ i ], true ) then exit;
     end;


 with fshowprogress do
 begin
  progressbar1.max := nnodes;
  progressbar1.min := nprim;
  show;
 end;

 for i := nprim+1 to nnodes do
 begin
  fshowprogress.progressbar1.position := i;
  with bp[ i ]^ do
   if selected then
    for j := i+1 to nnodes do
    if bp[ j ]^.selected and ( len = bp[ j ]^.len ) then
     if TimeExclusive( i, j ) then
       for k := 0 to high( alldiffids ) do
        for m := k+1 to high( alldiffids )  do
         if ReflectionIdent( w[i], w[j], alldiffids[k], alldiffids[m]) then
         begin
           dm.idreflectiontable.appendrecord( [ dname, alldiffids[k], alldiffids[m], i, j, len, n, bp[ j ]^.n ] );

           if not addintifnew( substitutes, alldiffids[k] ) then exit;
           if not addintifnew( substitutes, alldiffids[m] ) then exit;

           if not addintifnew( patterns, i ) then exit;
           if not addintifnew( patterns, j ) then exit;
         end;
   end;

 finally
   finalize( w );
   fshowprogress.progressbar1.position := 0;
   fshowprogress.hide;
 end;
except
 exit
end;
//showmessage( inttostr( h ));
result := true;
end;


function ReflectOrCopy( a : tintegerdynarray; var b : tintegerdynarray; k, x, y : integer ): boolean;
var q :integer;
begin
result := false;

  if not CopyList2List( a, b ) then exit;

  q := reflect( a[ k ], x, y );

  if q > 0 then b[ k ] := q;

result := true;
end;


function EventClassReflection( a, b : Tintegerdynarray; k, x, y : integer ): boolean;
var i, j :integer; c : tintegerdynarray;
begin
result := false;
try

  for i := 0 to high( a ) do
  begin

    if ( i <> k ) and ( a[ i ] <> b[ i ] ) then exit;

    if i = k then
     if reflect( a[ i ], x, y ) <> b[ i ]  then exit;

  end;

except
 exit
end;
result := true;
end;

function GetRotations( x : tintegerdynarray; var rotations : tintegerdynarray  ): boolean;
var i, j :integer; w : tintegerdynarray;
begin
result := false;
try

 finalize( rotations );
 if not CopyList2List( x, w ) then exit;

 for i := 1 to high( x ) do
   begin

     if not RotateXbyK( w, 1 ) then exit;

     if IdentDynLists( x, w ) then
      if not addint( rotations, i ) then exit;

   end;

except
 exit
end;
result := true;
end;

function ShuffleIdentArrays( var a, b : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  SorTIntegerDynArray( a, 0 );
  SorTIntegerDynArray( b, 0 );

  if not IdentDynLists( a, b ) then exit;

except
 exit
end;
result := true;
end;

function ReflectedArrays( a, b : tintegerdynarray ): boolean;
var i :integer; //c : tintegerdynarray;
begin
result := false;
try

 if length( a ) <> length( b ) then exit;

 for i := 0 to high( a ) do
  if a[ i ] <> ( high( a ) - i ) then exit;
   
except
 exit
end;
result := true;
end;


function AddShuffles( ida : integer; selunsel : boolean ): boolean;
var i, j :integer; a, b : tintegerdynarray;
begin
result := false;
try

 GetTerminalIdsList( ida, a );

 for i := nprim+1 to nnodes do
  if i <> ida then
   with bp[ i ]^ do
    if ( n = bp[ i ]^.n ) then
    begin

     GetTerminalIdsList( i, b );

     if ShuffleIdentArrays( a, b )
      then selected := selunsel
      else selected := not selunsel;

    end;

except
 exit
end;
result := true;
end;



function SelectAllRotationalPatterns : boolean;
var i : integer; a, rotations : tintegerdynarray;
begin
result := false;
try

 for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
  begin

      GetTerminalIdsList( i, a );

      if not GetRotations( a, rotations ) then exit;

      if length( rotations ) = 0
       then bp[ i ]^.selected := false;

   end;

except
 exit
end;
result := true;
end;

function SelectAllShuffleSets : boolean;
var i, j :integer; a, b : tintegerdynarray;
begin
result := false;
try

 for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
  begin

   GetTerminalIdsList( i, a );

   for j := nprim+1 to nnodes do
    if bp[ j ]^.selected then
     if i <> j then
      if ( bp[ i ]^.n = bp[ j ]^.n ) then
      begin

       GetTerminalIdsList( j, b );

       if ShuffleIdentArrays( a, b ) then break;

      end;

      bp[ i ]^.selected := false;

   end;

except
 exit
end;
result := true;
end;

function SelectAllReflections : boolean;
var i, j :integer; a, b : tintegerdynarray;
begin
result := false;
try

 for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
  begin

    GetTerminalIdsList( i, a );

    for j := nprim+1 to nnodes do
    if bp[ j ]^.selected then
     if i <> j then
      if ( bp[ i ]^.n = bp[ j ]^.n ) then
      begin

         GetTerminalIdsList( j, b );

         if ReflectedArrays( a, b ) then break;

      end;

    bp[ i ]^.selected := false;
  end;

except
 exit
end;
result := true;
end;


(*

  function UpClassItemSequence( classno : integer; x : tmpp; var z : tintegerdynarray; var xcopy : tmpp ): boolean;
  var i, j, k, w :integer;
  // x : the list of the terminal eventtypes in a pattern
  // function :
  // Copies x to xcopy and then
  // replaces xcopy[ classno ] by the "first occurrence order" of e[ classno ]
  // as established in z
  begin
  result := false;
  try
   try

    for i := 0 to high( x ) do
      for j := 0 to high( x[ i ] ) do
       Setmpp( xcopy, i, j, x[ i, j ] );

    finalize( z ); {will contain the ordered first occurrences of all clasno items}

    for i := 0 to high( x ) do
    begin

       w := 0;
       if classno <= high( x[ i ] ) then
        w := x[ i, classno ];

       if not inlist( z, w ) then
        if not addint( z, w ) then exit;

       k := IndexInList( z,  w );

       xcopy[ i, classno ] := k;

    end;
   finally
     finalize( z );
    end;
  except
   exit
  end;
  result := true;
  end;


*)
end.
