unit udlinkli;
// independent


interface

uses utypes, types ;

Procedure AddLink( var premier : tplinkrec;  val : longint );

Procedure AddDifLink( var premier : tplinkrec;  val : longint );
function fAddDifLink( var premier : tplinkrec;  val : longint ) : boolean;

Function ListLength(  premier : tplinkrec ) : longint;

function GetLinkList( premier : tplinkrec; var section : tintegerdynarray ) : boolean;
Procedure GetDifLinkList( premier : tplinkrec; var section : tintegerdynarray );

Procedure DeleteLink(  premier : tplinkrec; val : longint );

Function LinkIndex(  premier : tplinkrec; val : longint ) : longint;

Procedure DeleteLinkList( var p : TpLinkRec ); {1996, feb}


{procedure BuildBinTreeModel;}
{procedure EventTreeSearch( root: TpEventTree; target: twevent ;
                     var position: TpEventTree );}
{procedure EventTreeInsert(var root: TpEventTree ; newnode:  TpEventTree );}

implementation
uses  udinbuf, udynlists;

Procedure DeleteLinkList( var p : TpLinkRec );
var ptemp : tplinkrec;
begin
try
 while p <> nil do
 begin
   ptemp := p^.nextp ;
   if ptemp <> nil then dispose( p );
   p := ptemp;
 end;
except
 exit;
end;
end;

Procedure  AddLink( var premier : tplinkrec;  val : longint );
var pt : tplinkrec;
begin
{changed nov '97}

  if premier = nil
  then
  begin
   new( premier );
   premier^.value := val;
   premier^.nextp := nil
  end
  else
  begin
    pt := premier;
    while pt^.nextp <> nil do pt := pt^.nextp ;
    new( pt^.nextp );
    pt^.nextp^.value := val;
    pt^.nextp^.nextp := nil
  end;   
end;

Procedure  AddDifLink( var premier : tplinkrec;  val : longint );
begin
  if LinkIndex( premier, val ) = 0
   then addlink( premier, val );
end;


function fAddDifLink( var premier : tplinkrec;  val : longint ) : boolean;
begin
  fadddiflink := false;
  if LinkIndex( premier, val ) = 0 then begin
   addlink( premier, val );
   fadddiflink := true;
  end;

end;

function GetLinkList( premier : tplinkrec; var section : tintegerdynarray ) : boolean;
var pt : tplinkrec;
begin
result := false;
try
  pt := premier;
  finalize( section );
  while pt <> nil do
  begin
     if not addint( section, pt^.value ) then exit;

     if pt^.value < 0 then exit;

     pt := pt^.nextp;
  end;

except
 exit
end;
result := true;
end;


Procedure GetDifLinkList( premier : tplinkrec; var section : tintegerdynarray );
var pt : tplinkrec;
begin
  pt := premier;

  while ( pt <> nil ) do begin
   if not inlist( section, pt^.value ) then
   begin
      if not addint( section, pt^.value ) then exit;
     end;
      pt := pt^.nextp;
   end;

end;


Procedure DeleteLink(  premier : tplinkrec; val : longint );
var pt : tplinkrec;
begin        

  if premier <> nil

   then if premier^.value = val

    then  premier := premier^.nextp

    else begin

           pt := premier;

           while pt^.nextp <> nil do

           if pt^.nextp^.value = val

           then pt^.nextp := pt^.nextp^.nextp

            else pt := pt^.nextp

           end;

end;

Function LinkIndex(  premier : tplinkrec; val : longint ) : longint;
var pt : tplinkrec;
    n  : longint;
begin
LinkIndex := 0;
  pt := premier;
  n := 0;

  while pt <> nil do begin

                       inc( n );
                       if pt^.value = val then begin
                                                 LinkIndex := n;
                                                 exit;
                                                end;
                       pt := pt^.nextp;

                     end;
end;


Function ListLength(  premier : tplinkrec ) : longint;
var pt : tplinkrec;
    n  : longint;
begin

  pt := premier;
  n := 0;

  while pt <> nil do begin

                       inc( n );

                       pt := pt^.nextp;

                     end;

ListLength := n;
end;


(*
procedure BuildBinTreeModel; {This should be build directly into ReadVVtab
                              in stead of varvalvvtindex[ ] }
var pnew: treepointer;
       i : longint;
begin

  rootvvttree := nil;

  for i := 1 to pdirvvt^.natoms do begin

     new( pnew );

     with pnew^, pdirvvt^ do begin

           entry := atomlist[ i ];
           {someproc( i, x, y, found );}
           varid := varvalvvtindex[ i, 1 ];
           valid := varvalvvtindex[ i, 2 ];
           index := varvalvvtindex[ i, 3 ];

     end;

{     with pnew^ do writeln('before:', entry, ' ', i, ' ',index,' ', varid, ' ', valid ); readln; }

     InsertTree( rootvvttree, pnew );

     if rootvvttree = nil then begin showmessage('rootvvttree=nil'); halt; end;

 end;

{ for i := 1 to pdirvvt^.natoms do begin

     TreeSearch( rootvvttree, pdirvvt^.atomlist[ i ], px );

     if px <> nil then with px^ do writeln( varid, ' ', valid, ' ', index );

 end;
 readln; }


end;
*)


(*
procedure EventTreeInsert( var root : TpEventTree; newnode : TpEventTree );
{Specifications:
 Pre:  The binary search tree to which root points has been created.  The
       variable newnode points to a node that has been created and contains
       a key in its entry.

 Post: The node newnode^ has been inserted into the tree in such a way
       that the properties of a binary search tree are preserved.
}
var
  position:  TpEventTree ;      {used to move through tree}
  finished:  Boolean;          {becomes true when the insertion is complete}

begin                          {procedure InsertTree}

 if newnode = nil then begin showmessage('new=nil'); halt; end;

{  writeln('inserttree: index, mem, entry =', memavail,' ',newnode^.entry ); }

  newnode^.left := nil;        {The new node will always be a leaf.}
  newnode^.right := nil;
  if root = nil then           {Care for the case of an empty tree.}
    root := newnode
  else begin                   {case of a nonempty tree}
    finished := false;
    position := root;
    if root = nil then begin showmessage('root=nil'); halt; end;

    REPEAT    {Begin a tree search to find the place for insertion.}

      if position = nil then begin
       showmessage('pos=nil   finished=');
       halt;
      end;

      if LessThanEvent( newnode^.DiffEvent,  position^.DiffEvent) then

        if position^.left <> nil then    {Move left and continue search.}
          position := position^.left
        else begin                       {Make the insertion on the left.}
          position^.left := newnode;
          {writeln('left add');}
          finished := true
        end
      else
        if position^.right <> nil then   {Move right and continue search.}
          position := position^.right
        else begin                       {Make the insertion on the right.}
          position^.right := newnode;
          {writeln('right add');}
          finished := true;
        end
    until finished
  end                                    {case of a nonempty tree}
end;                                     {procedure InsertTree}


procedure EventTreeSearch(root: TpEventTree ; target: Twevent ;
                     var position: TpEventTree );
var
  finished:    Boolean;
begin
{showmessage(' TreeSearch ');
if root = nil then showmessage('root=nil');}
  position := root;
  repeat
    if position = nil then
      finished := true
    else if IdentWEvents( position^.DiffEvent, target ) then
      finished := true
    else begin
          finished := false;
          if LessThanEvent( target , position^.DiffEvent) then
            position := position^.left
          else
            position := position^.right
    end
  until finished
end;                         {procedure TreeSearch}
*)
end.


