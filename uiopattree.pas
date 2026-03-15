unit uiopattree;

interface
uses types, utypes, classes;

function Pattreefromstringlist( q : tstringlist; var p1 : branch; var nnonterm : integer ): boolean;

function PattreeTostringlist( var p1 : branch; var nnonterm : integer ): boolean;

var

  etlist : tstringlist;

  patets : tstringlist;

  z : tstringlist;

implementation
uses idglobal, sysutils, dialogs, udstring;

var patlevel, listind : integer;

cclist : tstringlist;

//nodes : tintegerdynarray;


//   for patlevel := maxlev downto 0 do
  //   xstoretree( p1, w );


function Pattreefromstringlist( q : tstringlist; var p1 : branch; var nnonterm : integer ): boolean;
var i, j, maxlev :integer;
 Procedure xReadtree( p : branch );
 var s : string;
 begin
   if p = nil then exit;

     if ( p^.level = patlevel ) then
     begin

       inc( listind );

       if listind > q.Count-1 then
         listind := listind + 0;

       if p^.left = nil then
       begin
         new( p^.left );
         p^.left.left  := nil;
         p^.left.right := nil;
       end;

       s := q[ listind ];

       if not MyExtractTokens( s, ' ', cclist ) then exit;
       p^.left.ID    := strtoint( cclist[0] );
       p^.left.level := strtoint( cclist[1] );
       p^.left.len   := strtoint( cclist[2] );

       if p^.left.level = 0 then inc( nnonterm );

       inc( listind );

       if p^.right = nil then
       begin
         new( p^.right );
         p^.right.left  := nil;
         p^.right.right := nil;
       end;

       s := q[ listind ];

       if not MyExtractTokens( s, ' ', cclist ) then exit;
       p^.right.ID    := strtoint( cclist[0] );
       p^.right.level := strtoint( cclist[1] );
       p^.right.len   := strtoint( cclist[2] );

     end;

     if (p^.left  <> nil) then
        xReadtree( p^.left );

     if ( p^.right  <> nil ) then
        xReadtree( p^.right );

  end;

begin
result := false;
try

   if q.Count < 1 then
   begin
     showmessage('stringlist is empty');
     exit;
   end;

 //  if p1 <> nil then
//    dispose( p1 );

   nnonterm := 0;
   listind  := 0;

   p1 := nil;
   new( p1 );

   cclist := tstringlist.Create;

   if not MyExtractTokens( q[ 0 ], ' ', cclist ) then exit;

   p1.ID := strtoint( cclist[ 0 ] );
   p1.level := strtoint( cclist[ 1 ] );
   p1.len   := strtoint( cclist[ 2 ] );
   p1.left  := nil;
   p1.right := nil;

   maxlev := p1.level;

   for patlevel := maxlev downto 1 do
     xReadtree( p1 );

  // p1.len := nnonterm;

except
 exit
end;
result := true;
end;

function Pattreetostringlist( var p1 : branch; var nnonterm : integer ): boolean;
var i, j, maxlev :integer;
 Procedure xStoretree( p : branch );
 var w : string;
 begin
   if p = nil then exit;

     if ( p^.level = patlevel ) then
     begin

       w := inttostr( p^.left.ID ) + ' '  + inttostr( p^.left.level ) + ' ' + inttostr( p^.left.len );

       z.Add( inttostr( p^.left.ID ) + ' '  + inttostr( p^.left.level ) + ' ' + inttostr( p^.left.len ) );

       w := inttostr( p^.right.ID )+ ' '  + inttostr( p^.right.level ) + ' '  + inttostr( p^.right.len );

       z.Add( inttostr( p^.right.ID )+ ' '  + inttostr( p^.right.level ) + ' '  + inttostr( p^.right.len ) );

     end;

     if (p^.left  <> nil) then
        xStoretree( p^.left );

     if ( p^.right  <> nil ) then
        xStoretree( p^.right );

  end;

begin
result := false;
try

   z := tstringlist.Create;

   nnonterm := 0;

   maxlev := p1.level;

   z.clear;

   z.Add( inttostr( p1.ID )+ ' '  + inttostr( p1.level ) + ' '  + inttostr( p1.len ) );

   for patlevel := maxlev downto 1 do
     xstoretree( p1 );

except
 exit
end;
result := true;
end;


initialization

patets := tstringlist.create;

cclist := tstringlist.Create;

end.
