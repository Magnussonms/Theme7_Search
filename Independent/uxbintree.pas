unit uxbintree;
// ihndependent

interface

uses

Dialogs, Classes, SysUtils, utypes;

type

   Keytype     = string;


  Tbintree = class

    constructor create;
    destructor destroy; override;

    procedure InitTree( var root : Treepointer );

    procedure CreateNewNode( var p : treepointer; str : string; ix, jx, index : longint );

    procedure DoubleEntryCreateNewNode( var p : treepointer; str1, str2 : string; ix, jx, index: longint );
    procedure DoubleEntryAddIfNew( var root : treepointer; str1, str2 : string;
                              var position : treepointer; ix, jx, indx : longint );

    procedure InsertTree( var root: treepointer; newnode: treepointer );

    procedure TreeSearch( root: treepointer; target: keytype;
                          var position: treepointer;
                          var found : boolean );

    function DoubleTreeSearch( root: treepointer; target: keytype;
                     var position: treepointer; var substitute : string ) : boolean;


    procedure AddIfNew( var root : treepointer; str : string;
                              var position : treepointer; ix, jx, indx : longint );

    function  DeleteTree( var p : treepointer ) : boolean;
    procedure FormCreate(Sender: TObject);

    procedure Listbox2Tree( List : Tstrings; var root : treepointer );

    procedure Tree2ListBox( root : treepointer; list : Tstrings );

    procedure Tree2Listbox2( root : treepointer );
    function GetIndexes( root : treepointer; s : string; var ix, jx, indx : longint ) : boolean;
    function DoubleGetIndexes( root : treepointer; s : string; var ix, jx, indx : longint; var substitute : string ) : boolean;

  private

     pxx  : treepointer;

     found : boolean;

 //    index : longint;

  public

    listbox2 : Tstringlist;

    nodecount : longint;

  end;

var

   vbinVVT : Tbintree;

implementation
uses uvariables;

constructor Tbintree.create;
begin
  inherited create;

end;

destructor Tbintree.destroy;
begin

  inherited destroy;
end;

procedure Tbintree.CreateNewNode( var p : treepointer; str : string; ix, jx, index: longint );
begin
new( p );
with p^ do
begin

  entry  := str;

  i := ix;
  j := jx;
  indx := index;

  left  := nil;
  right := nil;

end
end;

procedure Tbintree.DoubleEntryCreateNewNode( var p : treepointer; str1, str2 : string; ix, jx, index: longint );
begin
new( p );
with p^ do
begin

  entry  := str1;
  entry2 := str2;

  i := ix;
  j := jx;
  indx := index;

  left  := nil;
  right := nil;

end
end;



procedure Tbintree.InsertTree(  var root : treepointer; newnode: treepointer);
{Specifications:
 Pre:  The binary search tree to which root points has been created.  The
       variable newnode points to a node that has been created and contains
       a key in its entry.

 post: The node newnode^ has been inserted into the tree in such a way
       that the properties of a binary search tree are preserved.
}
var
  position:  treepointer;      {used to move through tree}
  finished:  Boolean;          {becomes true when the insertion is complete}

begin                          {procedure InsertTree}

 if newnode = nil then
 begin
  showmessage('new=nil');
  halt;
 end;

 { writeln('inserttree: index, mem, entry =',
            newnode^.index, ' ',memavail,' ',newnode^.entry ); }

  newnode^.left := nil;        {The new node will always be a leaf.}
  newnode^.right := nil;
  if root = nil then           {Care for the case of an empty tree.}
    root := newnode
  else
  begin                   {case of a nonempty tree}
    finished := false;
    position := root;
    if root = nil then begin showmessage('root=nil'); halt; end;

    REPEAT    {Begin a tree search to find the place for insertion.}

      if position = nil then begin showmessage('pos=nil   finished=');
       halt;
      end;

      if newnode^.entry < position^.entry then

        if position^.left <> nil then    {Move left and continue search.}
          position := position^.left
        else begin                       {Make the insertion on the left.}
          position^.left := newnode;
          finished := true
        end
      else
        if position^.right <> nil then   {Move right and continue search.}
          position := position^.right
        else begin                       {Make the insertion on the right.}
          position^.right := newnode;
          finished := true;
        end
    until finished
  end                                    {case of a nonempty tree}
end;

procedure Tbintree.Tree2Listbox2( root : treepointer );
begin
if root <> nil then
with root^ do
begin
  if left <> nil then Tree2Listbox2( left );

  listbox2.add( root.entry + '  i=' + inttostr( i ) + '  j=' + inttostr( j ));

  if right <> nil then Tree2Listbox2( right );
 end
end;

procedure Tbintree.TreeSearch( root: treepointer; target: keytype;
                     var position: treepointer; var found : boolean );
var
  finished: Boolean;
begin
  position := root;
  REPEAT
    if position = nil then
      finished := true
    else
    if lowercase(position^.entry) = lowercase(target) then
    begin
     finished := true ;
     found := true
    end
    else
    begin
      finished := false;
      if lowercase(target) < lowercase(position^.entry)
      then
        position := position^.left
      else
        position := position^.right
    end
  UNTIL finished;

end;

function Tbintree.DoubleTreeSearch( root: treepointer; target: keytype;
                     var position: treepointer; var substitute : string ) : boolean;
var
  finished: Boolean;
begin
  position := root;
  result := false;
  substitute := '';
  REPEAT
    if position = nil then
      finished := true
    else
    if (lowercase(position^.entry) = lowercase(target)) then
    begin
     substitute := position^.entry2;
     result := true;
     finished := true
    end
    else
    begin
      finished := false;
      if lowercase(target) < lowercase(position^.entry)
      then
        position := position^.left
      else
        position := position^.right
    end
  UNTIL finished;

end;




procedure  Tbintree.Tree2ListBox( root : treepointer; list : Tstrings);
var ok : boolean;
procedure xxx( px : treepointer );
begin
 if px <> nil then
 begin
   if px^.left <> nil then xxx( px^.left );

   if not ok then list.add( px^.entry )
             else list[ px^.i-1 ] := px^.entry;

   if px^.right <> nil then xxx( px^.right )
 end
end;
begin
   list.clear;
   ok := false;
   xxx( root );
   {ok := true;
   xxx( root );}
end;

procedure Tbintree.InitTree( var root : Treepointer );
begin

 if assigned( root ) then deletetree( root );

// index := 0;
 root  := nil;

end;

procedure Tbintree.AddIfNew( var root : treepointer; str : string;
                              var position : treepointer; ix, jx, indx : longint );
begin

  found := false;

  if root <> nil then TreeSearch( root, str, position, found );

  if not found then
  begin

   CreateNewNode( pxx, str, ix, jx, indx );

   InsertTree( root, pxx );

   position := pxx;

  end;
 { else
   showmessage( str + ' is already in the tree');}
end;

procedure Tbintree.DoubleEntryAddIfNew( var root : treepointer; str1, str2 : string;
                              var position : treepointer; ix, jx, indx : longint );
begin

  found := false;

  if root <> nil then TreeSearch( root, str1, position, found );

  if not found then
  begin

   DoubleEntryCreateNewNode( pxx, str1, str2 , ix, jx, indx );

   InsertTree( root, pxx );

   position := pxx;

  end;
 { else
   showmessage( str + ' is already in the tree');}
end;


function Tbintree.DeleteTree( var p : treepointer ) : boolean;
begin
result := false;
try
if p <> nil then
begin

  if p^.left  <> nil
   then DeleteTree( p^.left );

  if p^.right <> nil
   then DeleteTree( p^.right );

  dispose( p );
  p := nil;

 end;
except
 exit;
end;
result := true;
end;

procedure Tbintree.FormCreate(Sender: TObject);
begin
// index := 0;
 listbox2 := Tstringlist.create;
end;

procedure Tbintree.Listbox2Tree( List : Tstrings; var root : treepointer );
var i : longint; w : string; p : treepointer;
begin

   inittree( root );
   p := nil;
   nodecount := 0;


 for i := 0 to list.count-1 do
 begin

    w := list[i];
    w := trim( lowercase(w) );

    if ( w <> '' ) then
    begin
     AddIfNew( root, w, p, i, 0, 0 );

     inc( nodecount );

    end;

  end
end;


function Tbintree.GetIndexes( root : treepointer; s : string; var ix, jx, indx : longint ) : boolean;
var found : boolean; p : treepointer;
begin
 result := false;

 ix := -1;
 jx := -1;
 indx := -1;
 found := false;

 if root = nil then exit;

 TreeSearch( root, s, p, found );

 if found and ( p <> nil ) then
 begin
  ix := p^.i;
  jx := p^.j;
  indx := p^.indx;
  result := true;
 end;

end;


function Tbintree.DoubleGetIndexes( root : treepointer; s : string; var ix, jx, indx : longint; var substitute : string ) : boolean;
var found : boolean; p : treepointer;
begin
 result := false;

 ix := -1;
 jx := -1;
 indx := -1;
 found := false;
 if root = nil then exit;

 if DoubleTreeSearch( root, s, p, substitute ) and ( p <> nil ) then
 begin
  ix := p^.i;
  jx := p^.j;
  indx := p^.indx;
  result := true;
 end;

end;

end.

