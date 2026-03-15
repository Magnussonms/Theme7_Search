unit ufileroutines;

interface

uses Classes, SysUtils;

function SplitMultiSampleTxt( fname : string; var nfiles : integer ) : boolean;

function DeleteFileList( list : Tstrings; ext : string) : integer;

implementation
uses dialogs;

function SplitMultiSampleTxt( fname : string; var nfiles : integer ) : boolean;
var  I, j, len : integer; s, w, a, xdir, dname : string; newsample : boolean; memox, q : tstringlist;
begin
result := false;
try

 memox := tstringlist.Create;
 memox.LoadfromFile( fname );

 q := tstringlist.Create;

 if memox.count < 1 then
 begin
  showmessage( 'File ' + fname + ' is empty');
  exit;
 end;

 s := memox[ 0 ];
 len := 0;
 for j := 1 to length( s ) do
    if s[ j ] = #9 then
     inc( len );

 if len <> 2 then
 begin
  showmessage( 'The number of columns in file is not 3' );
  exit;
 end;

 q := tstringlist.Create;

 nfiles := 0;

 newsample := false;
 for i := 1 to memox.count-1 do
  begin

     s := memox[ i ];

     dname := copy( s, 1, pos( #9, s ) -1) + '.txt';

     system.delete( s, 1, pos( #9, s ));

     a := s;

     w := copy( s, pos( #9, s )+1, 999 );

     if trim( w ) = ':' then
     begin
       newsample := true;
     end;

     if trim( w ) = '&' then
      begin
        q.add( a );
        q.Insert(0, 'time' + #9 + 'event');
        if not ( dname[ 1 ] in [ 'a'..'z' ] ) then dname := 'd' + dname;

        xdir := extractfilepath( fname );
        if xdir[ length( xdir ) ] <> '\'
         then xdir := xdir + '\';

        q.SaveToFile( xdir +  dname );
        q.Clear;
        inc( nfiles );
        newsample := false;
      end;

     if newsample
       then q.add( a );

  end;
finally
  freeandnil( memox );
  freeandnil( q );
 end;
result := true;
end;

function DeleteFileList( list : Tstrings; ext : string) : integer;
var I : integer; s : string; n : integer;
begin
  n := 0;
  for i := 0 to list.count-1 do
  begin
   s  := changefileext( list[i], ext );

   if fileexists( s )
    then if not DeleteFile( PChar(s) ) then inc( n );
  end;

result := n ;
end;

end.
 