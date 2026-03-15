unit udstrlis;

interface

uses utypes, udstring, udpdirec, SysUtils,

{$IFDEF MSWINDOWS}

    dialogs, stdCtrls;

{$ELSE}

 QStdCtrls;

{$ENDIF}


type

TcStringLists = class

        constructor create;
  destructor Destroy; override;

        Procedure File2List( filename : string; var list : tlistbox );

        Procedure MakePrimitivesList( var list : Tlistbox );
        Procedure MakeTerminalList( var list : Tlistbox );

        Procedure UpdateStringFile( filename, newstring : string );

//        Procedure MergeList2File( newlist : Tlistbox ; filename : string );

//        Procedure MergeFile2File(  fromfilename, tofilename : string );

//        Procedure MergeFiles( firstnamelist : tlistbox; extension : string; outfilename : string );

//        Procedure MakeOtherList( var outlist : tlistbox; extension : string );


     end;


var vStringLists : TcStringLists;

implementation
uses urawdata, ubpfunctions, uvariables, udaddmhs, umhs;

constructor TcStringLists.create;
begin

end;

destructor TcStringLists.Destroy;
begin

  inherited Destroy;

end;

Procedure TcStringLists.File2List( filename : string; var list : tlistbox );
begin

 if fileexists( filename ) then list.items.loadfromfile( filename )
                           else list.items.clear;
end;

Procedure TcStringLists.MakeTerminalList( var list : Tlistbox );
var id, j : longint; z : Tintpair;
begin
list.items.clear ;
with vmhs do
for id := nprim+1 to nnodes do with bp[id]^ do begin
  z[ 1 ] := left^.id;
  z[ 2 ] := right^.id;
  for j := 1 to 2 do
    if z[ j ] <= nprim then
        if list.items.indexof( uppercase( idlabel( z[ j ] ) ) ) = -1
          then list.items.add( uppercase( idlabel( z[ j ] ) ) );
  end;
end;

Procedure TcStringLists.MakePrimitivesList( var list : Tlistbox );
var id : longint;
begin
list.items.clear ;
  with vmhs do
  for id := 1 to nprim do list.items.add( uppercase( idlabel( id ) ) );
end;


Procedure TcStringLists.UpdateStringFile( filename, newstring : string );
begin
{with fprolis do begin

 if fileexists( filename ) then worklistbox1.items.loadfromfile( filename )
                           else worklistbox1.items.clear;

 if worklistbox1.items.indexof( uppercase( newstring )) = -1
   then worklistbox1.items.add( newstring );

 worklistbox1.items.savetofile( filename );

 worklistbox1.items.clear;

end;}
end;

(* 16.11.01
Procedure TcStringLists.MergeList2File( newlist : Tlistbox; filename : string  );
var i : integer;
begin
with fprolis do begin

file2list( filename, listboxbuf );

for i := 0 to newlist.items.count-1 do
begin

   if ( listboxbuf.items.indexof( newlist.items[i] ) = -1 )
      then listboxbuf.items.add( newlist.items[i] );

end;

 listboxbuf.items.savetofile( filename );
end;
end;

Procedure TcStringLists.MergeFile2File(  fromfilename, tofilename : string );
begin

if fileexists( fromfilename ) then fprolis.worklistbox2.items.loadfromfile( fromfilename )
                              else exit ;

if fprolis.worklistbox2.items.count = 0 then exit;

MergeList2file( fprolis.worklistbox2 , tofilename );

fprolis.worklistbox2.items.clear;

end;


Procedure TcStringLists.MergeFiles( firstnamelist : tlistbox; extension : string; outfilename : string );
var i : integer;
begin

with firstnamelist do
 for i := 0 to items.count-1 do
  if fileexists( items[i] + extension )
   then Mergefile2file( items[i] + extension, outfilename );

end;


Procedure TcStringLists.MakeOtherList( var outlist : tlistbox ; extension : string);
var indx : integer;
begin {Create merged list of the lists found in project files having the names in
       project + '_files.ts1' and the extension specified. If the dataname of the
       current file is on the list then it is excluded.}

outlist.items.clear;

with fprolis do begin

  {file2list( ffilnam.GETproject + '_files.ts1', worklistbox1 ); 3.j�n�}

  indx := worklistbox1.items.indexof( uppercase( ffilnam.dataname ) );

  if indx <> -1 then worklistbox1.items.delete( indx );

 { if worklistbox1.items.count > 0 then
  begin
   MergeFiles( worklistbox1, extension, ffilnam.GETproject + '_pro' + extension );
   file2list( ffilnam.GETproject + '_pro' + extension, outlist );
  end;}

 end;

end;
*)

initialization
 vStringLists := TcStringlists.create;
finalization
 vStringLists.free;
end.
