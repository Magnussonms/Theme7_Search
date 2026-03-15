unit udynio;

interface

uses classes, types, utypes;

type
 tfoneextended = function( a : string ): extended;

function save_tdoubledynarray( var x : tdoubledynarray; filnam : string ): boolean;
function load_tdoubledynarray( var x : tdoubledynarray; filnam : string ): boolean;

function save_tintegerdyntable( x : tmpp; filnam : string ): boolean;
function load_tintegerdyntable( var x : tmpp; filnam : string ): boolean;

function save_tdoubledyntable( x : tdoublempp; filnam : string ): boolean;
function load_tdoubledyntable( var x : tdoublempp; filnam : string ): boolean;


implementation
uses sysutils;

var l, ww : tstringlist;

function save_tintegerdyntable( x : tmpp; filnam : string ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  L.Clear;

  for i := 0 to high( x ) do
  begin

     s := '';

     for j := 0 to high( x[ i ] ) do
     begin

        if j = 0
          then s := inttostr( x[ i, j ] )
          else s := s + #9 + inttostr( x[ i, j ] );

     end;

     l.Add( s );

  end;

except
 exit
end;
result := true;
end;

function save_tdoubledyntable( x : tdoublempp; filnam : string ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  L.Clear;

  for i := 0 to high( x ) do
  begin

   s := '';

   for j := 0 to high( x[ i ] ) do
   begin

      if j = 0
        then s := floattostr( x[ i, j ] )
        else s := s + #9 + floattostr( x[ i, j ] );

   end;

   l.Add( s );

  end;

  l.SaveToFile(filnam);

except
 exit
end;
result := true;
end;


function MyExtractTokens( s, delim : string; var list : tstringlist ): boolean;
var w : string;
begin
  w := trimleft( s );
  if w[ length( w ) ] <> delim then w := w + delim;

  if assigned( list ) then list.Clear
                      else list := tstringlist.create;

  while pos( delim, w ) > 0 do
  begin
   list.Add( copy( w, 1, pos( delim, w )-1 ));
   delete( w, 1, pos( delim, w ));
   w := trimleft( w );
  end;
  //showmessage('count=' + inttostr( list.count ));

result := true;
end;

function load_tintegerdyntable( var x : tmpp; filnam : string ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  l.LoadFromFile( filnam );

  if l.Count > 0 then
  begin

    myextracttokens( l[0] + #9, #9, ww );

    setlength( x, l.count, ww.count );

    for i := 0 to l.Count-1 do
    begin
     s := l[ i ]+ #9;
     j := 0;
     while s <> '' do
     begin
       x[ i, j ] := strtoint( copy( s, 1, pos( #9, s )-1) );
       delete( s, 1, pos( #9, s ));
       inc( j );
     end;

    end;
  end;

except
 exit
end;
result := true;
end;

function load_tdoubledyntable( var x : tdoublempp; filnam : string ): boolean;
var i, j :integer;
begin
result := false;
try

  l.LoadFromFile( filnam );

  if l.Count > 0 then
  begin

    myextracttokens( l[0] + #9, #9, ww );

    setlength( x, l.count, ww.count );

    for i := 0 to l.Count-1 do
    begin
     myextracttokens( l[i] + #9, #9, ww );
     for j := 0 to ww.Count-1 do
       x[ i, j ] := strtofloat( ww[ j ] );
    end;
  end;

except
 exit
end;
result := true;
end;



function load_tdoubledynarray( var x : tdoubledynarray; filnam : string ): boolean;
var i :integer;
begin
result := false;
try

  if sysutils.fileexists( filnam ) then
  begin

    l.LoadFromFile( filnam );
    setlength( x, l.Count );

    for i := 0 to l.Count-1 do
       x[ i ] := strtofloat( l[ i ] );;

  end;

except
 exit
end;
result := true;
end;

function save_tdoubledynarray( var x : tdoubledynarray; filnam : string ): boolean;
var i :integer;
begin
result := false;
try

  if length( x ) > 0 then
  begin

    l.clear;

    for i := 0 to high( x ) do
       l.Add( floattostr( x[ i ] ));

    l.savetofile( filnam );

  end;

except
 exit
end;
result := true;
end;


initialization

   L := tstringlist.Create;
   ww := tstringlist.Create;

finalization

   freeandnil( L );
   freeandnil( ww );

end.
