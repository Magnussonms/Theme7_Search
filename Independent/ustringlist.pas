unit ustringlist;
// independent

interface

uses Classes, StdCtrls, CheckLst;

function SplitMultisamplefile( filnam : string; lines : tstrings ) : boolean;

function CharList2Text( List : tstrings; var x : tstringlist ): boolean;

function AddStringIfNew( var somelist : tstringlist; somestring : string ): integer;

function IndexOfLeftInteger( i1 : integer; x : tstrings; leftinteger : double ) : integer;

Procedure SetIndexOfLeftInteger( listbox : tlistbox; i1 : integer; xvalue : double );

function GetListMaxStringLength( list : tstrings; var ix : integer ): integer;

function ListInString( list : tstrings; s : string ): boolean;

function VvtTranslateData( var list : tstringlist; alist, blist : tstrings ): boolean;

function GetRecurrenceList( temp : tstrings; var outlist : tstringlist  ): boolean;

function AppendBtoA( a, b : tstrings; onlyifnew : boolean ): boolean;

function List2TokenList( List : tstrings; Tokens : Tstringlist; nullallowed: boolean ): boolean;

function AppendStringlist2File( var tx : text; list : tstringlist ): boolean;

function CommonList( a, b, common : tstrings ): boolean;

function FixVarNames( list : tstrings; var errortarget : string{; firstchar : char } ): boolean;

function IsStringInList( list : tstrings; str : string ): boolean ;

function IdenticalLists( list1, list2 : tstrings ) : boolean;

function IsListAInListB( listA, listB : tstrings ): boolean;

function ListOfAnotB( A, B : tstrings ): Tstringlist;

procedure List2delimString( strlist : Tstrings; delim : char; var s : string );

procedure Instring2List( Instring : string;  delimiter : char;
                         var list : Tlistbox ; add : boolean );

procedure String2List( Instring : string;  delimiter : char;
                       var list : Tstringlist ; add : boolean );

function fString2List( Instring : string;  delimiter : char )  : tstringlist;

function List2CharListAdd( InList: tstrings; charlist : Tstringlist; add : boolean ) : boolean;

function  IsListAlphaNumeric( list : tstrings; numerics : string; var hurt : string ) : boolean;

function  ReplaceCharInList( list : tstrings; old, new : char; recurrence : boolean ): boolean ;

function DeleteListItem( list : tstrings; w : string ): boolean ;
function DeleteStringInList( list : tstrings; w : string ): boolean ;

function ReplaceNonalphaNumericsInList( var list : tstringlist; numeric : string; newchar : char ): boolean ;

function PrefixLeadingNumericsInList( list : tstrings; prefix : char ): boolean ;

procedure ReplaceStringInList( list : tstrings; strold, strnew : string ); //untested
function ReplaceSubStringsInList( var list : tstringlist; old, new : string; var xcount : integer ): boolean;

function ReplaceStringInText( filename : string; old, new : string; var xcount : integer ): boolean;

function DeleteLinesContainingStr( filename : string; str : string; var xcount : integer ): boolean;

procedure ToDiffStringList( var list : Tstringlist; item : string );

procedure UppercaseList( list : tstrings );
procedure LowercaseList( list : tstrings );

procedure MergeListsAwithB( A, B : Tstrings );

function GetListMaxStringWidth( list : tchecklistbox ) : integer;

function GetMarkedValues( inlist, outlist : tstringlist; marker : string ): boolean;

procedure AdjustListboxWidth( listbox : tlistbox );

implementation
uses math, SysUtils, udstring, dialogs, idglobal;

var tempstrlist : tstringlist;

function SplitMultisamplefile( filnam : string; lines : tstrings ) : boolean;
var i, j, k, i1 :integer; s, w : string; q : boolean; sampletemp : tstringlist; fname : string;
begin
result := false;
try

   sampletemp := tstringlist.Create;
   sampletemp.Clear;

   fname := filnam;
   k := 0;
   q := false;
   w := '';
   for i := 0 to lines.count-1 do
    if lines[i] <> '' then
    begin

      s := trimleft( lines[ i ] );

      if pos( ':', s ) > 0 then q := true;

      if q then
         sampletemp.Add( s );

      if pos( '&', s ) > 0 then
      begin

         //save this k'th sample:
         inc( k );

         fname := copy( fname, pos( '.', fname ) -1 );
         fname := fname + w +
          extractfileext( fname ) ;

         sampletemp.savetofile( fname );

         // new sample:
         sampletemp.Clear;
         w := leftpadded( inttostr( k ), 5 );
         q := false;
      end;
     end;
except
 exit
end;
result := true;
end;

function CharList2Text( List : tstrings; var x : tstringlist ): boolean;
var i, k : integer; s : string;
begin
result := false;
try

  x.Clear;

  k := 0;
  s := '';
  for i := 0 to List.Count - 1 do
    if List[ i ] <> '' then
    begin
     s := s + list[ i ];
     if i > 0 then
       if i mod 70 = 0 then
       begin
         x.Add( s );
         s := '';
       end;
    end;

//    showmessage( 'Enter to continue' );

except
 exit
end;
result := true;
end;


function AddStringIfNew( var somelist : tstringlist; somestring : string ): integer;
var i : integer;
begin
result := -1;
try

 i := somelist.IndexOf( somestring );
 if i <> -1
   then result := i
   else
   begin
    somelist.Add(somestring);
    result := somelist.Count;
   end;

except
 exit
end;
end;


function IndexOfLeftInteger( i1 : integer; x : tstrings; leftinteger : double ) : integer;
var i : integer;   s : string;
begin
result := -maxint;
   for I := i1 to x.count-1 do
   begin
     s := trim( x[ i ] );
     s := copy( s, 1, pos( ' ', s ) -1 );
     if strtoint( s ) = round( leftinteger ) then
     begin
      result := i;
      exit;
     end;
   end;
end;

Procedure SetIndexOfLeftInteger( listbox : tlistbox; i1 : integer; xvalue : double );
var i : Integer;
begin
 with listbox do
  begin
    i := IndexOfLeftInteger( i1, items, xvalue );
    if inrange( i, i1, items.Count-1 ) then itemindex := i;
  end;
end;

function GetListMaxStringLength( list : tstrings; var ix : integer ): integer;
var i :integer;
begin
result := -1;
ix     := -1;
try

  for i := 0 to list.Count-1 do
   if length( list[ i ] ) > result then
   begin
    result := length( list[ i ] );
    ix     := i;
   end;

except
 exit
end;
end;


function ListInString( list : tstrings; s : string ): boolean;
var i, j :integer;
begin
result := false;
try

 for j := 0 to list.Count-1 do
  if pos( list[ j ], s ) < 1 then exit;

except
 exit
end;
result := true;
end;


function VvtTranslateData( var list : tstringlist; alist, blist : tstrings ): boolean;
var i, j, k : integer; s, tim, dn : string; ylist, wlist : tstringlist;
begin
result := false;
try
 try

  if list.count < 2 then exit;

  ylist := tstringlist.Create;
  wlist := tstringlist.Create;
  dn    := '';

  s := list[ 0 ];
  //ExtractTokensS( s, tab, '"', false, ylist );

  string2list( s, tab, ylist, false );  // Berlin

  if ylist.Count < 2 then exit;

  wlist.Assign(alist);
  for I := 0 to wlist.Count-1 do
    if ( wlist[ i ] <> '' ) then
     if ( wlist[ i ][1] = ' ' )or ( wlist[ i ][1] = tab ) then
      wlist[ i ] := trim( wlist[ i ] );

  for i := 1 to list.count-1 do
  begin

    s := list[ i ];
    //ExtractTokensS( s, tab, '"', false, ylist );

    string2list( s, tab, ylist, false ); // Berlin

    if ylist.Count = 2 then
     begin
      dn := '';
      tim := ylist[ 0 ];
      s   := ylist[ 1 ];
     end
     else
     begin
      dn  := ylist[ 0 ];
      tim := ylist[ 1 ];
      s   := ylist[ 2 ];
     end;

     //ExtractTokensS( s, ',', '"', false, ylist ); // ylist gets items in event

     string2list( s, ',', ylist, false); // Berlin

     for j := 0 to ylist.Count-1 do
     begin
       k := wlist.IndexOf( ylist[ j ] );
       if k > -1 then
        ylist[ j ] := trim( blist[ k ] );
     end;

     List2delimString( ylist, ',', s );
     if dn = ''
      then list[ i ] := tim + tab + s
      else list[ i ] := dn + tab + tim + tab + s;

  end;
 finally
   freeandnil( ylist );
   freeandnil( wlist );
 end;

except
 exit
end;
result := true;
end;

function ReplaceSubStringsInList( var list : tstringlist; old, new : string; var xcount : integer ): boolean;
var i, nn : integer; s, w : string;
begin
result := false;
try

  xcount := 0;
  for i := 0 to list.count-1 do
  begin

     s := list[ i ];

     if not ReplaceFirstSubString( s, old, new, nn ) then exit;

     inc( xcount, nn );

     list[ i ] := s;

  end;

except
 exit
end;
result := true;
end;

function ReplaceStringInText( filename : string; old, new : string; var xcount : integer ): boolean;
var s : string; list: tstringlist;  xold, xnew : string;
begin
result := false;
try
 try

  list := tstringlist.Create;
  list.LoadFromFile(filename);

  xold := lowercase( old );
  xnew := lowercase( new );

  xcount := 0;
  if not ReplaceSubStringsInList( list, xold, xnew, xcount ) then exit;

  list.SaveToFile(filename);

 finally
   freeandnil( list );
 end;

except
 exit
end;
result := true;
end;

function DeleteLinesContainingStr( filename : string; str : string; var xcount : integer ): boolean;
var i : integer; s : string; list: tstringlist;
begin
result := false;
try
 try

  list := tstringlist.Create;
  list.LoadFromFile(filename);

  xcount := 0;
  i := 0;
  while i <= list.Count-1 do
  begin
    if pos( str, list[ i ] ) > 0 then
    begin
     list.delete( i );
     inc( xcount );
    end
    else inc( i );
  end;

  list.SaveToFile(filename);

 finally
   freeandnil( list );
 end;

except
 exit
end;
result := true;
end;

function GetRecurrenceList( temp : tstrings; var outlist : tstringlist  ): boolean;
var i, j, nn :integer;
begin
result := false;
try

  outlist.Clear;
  for i := 0 to temp.Count - 1 do
  begin
    nn := 0;
      for j := 0 to temp.Count - 1 do
        if temp[ i ] = temp[ j ] then inc( nn );
      if nn > 1 then
      begin
        outlist.Add(temp[ i ] );
//        showmessage( temp[ i ] );
      end;

  end;
except
 exit
end;
result := true;
end;

function AppendBtoA( a, b : tstrings; onlyifnew : boolean ): boolean;
var i, j :integer;
begin
result := false;
try

 for i := 0 to b.Count - 1 do
  if ( not onlyifnew ) or ( a.indexof( b[ i ] ) = -1 ) then
   a.add( b[ i ] );

except
 exit
end;
result := true;
end;

function List2TokenList( List : tstrings; Tokens : Tstringlist; nullallowed: boolean ): boolean;
var i, j :integer;
begin
result := false;
try

  //tokens.clear;

  for i := 0 to list.Count - 1 do
  begin

     //Extracttokenss( list[ i ], ',', '"', false, tempstrlist );

     string2list( list[ i ], ',', tempstrlist, false );  // Berlin

     if tempstrlist.Count > 0 then
      with tokens do
       for j := 0 to tempstrlist.Count - 1 do
        if IndexOf( tempstrlist[ j ] ) = -1 then
         if nullallowed or ( tempstrlist[ j ] <> '' ) then
         add( tempstrlist[ j ] );

  end;

except
 exit
end;
result := true;
end;

function AppendStringlist2File( var tx : text; list : tstringlist ): boolean;
var i : integer;
begin
result := false;
try

  for i := 0 to list.Count-1 do
  begin
   writeln( tx, list[ i ] );
  end;

except
 exit
end;
result := true;
end;

function CommonList( a, b, common : tstrings ): boolean;
var i : integer;
begin
result := false;
try

    common.Clear;

    for i := 0 to a.Count-1 do
     if b.indexof( a[i] ) > -1
      then common.add( a[ i ] );

except
 exit
end;
result := true;
end;

function IsListAInListB( listA, listB : tstrings ): boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to listA.Count-1 do
   if listB.IndexOf( listA[ i ] ) = -1 then exit;

except
 exit
end;
result := true;
end;

function ListOfAnotB( A, B : tstrings ): Tstringlist;
var i :integer;
begin
result := Tstringlist.Create;
try

  if a.Count <= 0 then exit;

  for i := 0 to A.Count-1 do
   if B.IndexOf( A[ i ] ) = -1 then
     result.Add( A[ i ] );

except
 exit
end;
end;

function FixVarNames( list : tstrings; var errortarget : string{; firstchar : char} ): boolean;
var i, k : integer; s : string;
begin
 result := false;
   for i := 0 to list.count-1 do
   begin
    s := trim( list[i] );
    for k := 1 to length(s) do
     if not MyIsAlphanumeric( s[k], myalphabet, '0123456789_')
      then s[k] := '_';

    {if s[1] = '_' then
    begin
     if firstchar = #0
     then delete( s, 1, 1 )
     else s[ 1 ] := firstchar
    end; }

   end;
 result := IsListalphanumeric( list, '0123456789_', errortarget );
end;

procedure AdjustListboxWidth( listbox : tlistbox );
var i, mx, k : integer;
begin
mx := -1;
with listbox.Canvas do
for i := 0 to listbox.Count -1 do
begin
 k := textwidth( listbox.items[i] );
 if k > mx then mx := k;
end;
if mx > -1
 then listbox.Width := mx + 30;
end;

function IdenticalLists( list1, list2 : tstrings ) : boolean;
var i : integer;
begin
result := false;
 if (not assigned( list1 )) or ( not assigned( list2 )) then exit;
 if list1.Count <> list2.Count then exit;
 for i := 0 to list1.count-1 do
  if list1[ i ] <> list2[ i ] then exit;
result := true;
end;

function GetListMaxStringWidth( list : tchecklistbox) : integer;
var i, maxwidth : integer;
begin
maxwidth := 4;
with list do
 with canvas do
  for i := 0 to count-1 do
   if textwidth( items[i] ) > maxwidth then maxwidth := textwidth( items[ i ] );

 result := maxwidth;
end;

procedure MergeListsAwithB( A, B : Tstrings );
var i : integer;
begin
with B do
for i := 0 to A.count-1 do
 if indexof( A[i] ) = -1 then B.add( A[i] );

end;

procedure List2delimString( strlist : Tstrings; delim : char; var s : string );
var i : longint;
begin

 s := '';
 for i := 0 to strlist.count-1 do
 if strlist[i] <> '' then
 begin
  s := s + strlist[i];
  if (i < strlist.count-1) then s := s + delim;
 end;

 if s = '' then exit;

 while ( s <> '' ) and (s[ length(s) ] = delim ) do
   delete( s, length( s ), 1 );

 while ( s <> '' ) and ( pos( delim + delim, s ) > 0 ) do
  delete( s, pos( delim + delim, s ), 1 );

 if s = delim then s := '';

end;

procedure Instring2List( instring : string; delimiter : char;
                         var list : Tlistbox; add : boolean );
var x, firstpart, lastpart : string; found : boolean;
begin
if not add then list.clear;

x := instring;
x := trim( x );

if length( trim( x ) ) > 0 then
begin

 if x[ length(x) ] <> delimiter then x := x  + delimiter ;

   while length( x ) > 0 do
   begin
    SplitD( x, delimiter, firstpart, lastpart, found );
    deleteallcharoccs( delimiter, firstpart );
    if found then
    begin
     if firstpart <> '' then list.items.add( trim(firstpart) );
     x := lastpart
    end else x := '' ;
   end;

 end;
end;

procedure String2List( instring : string; delimiter : char;
                         var list : Tstringlist; add : boolean );
var x, firstpart, lastpart : string; found : boolean;
begin
if not add then list.clear;

x := instring;
x := trim( x );

if length( trim( x ) ) > 0 then
begin

 if x[ length(x) ] <> delimiter then x := x  + delimiter ;

   while length( x ) > 0 do
   begin
    SplitD( x, delimiter, firstpart, lastpart, found );
    deleteallcharoccs( delimiter, firstpart );
    if found then
    begin
     if firstpart <> '' then list.add( trim(firstpart) );
     x := lastpart
    end else x := '' ;
   end;

 end;
end;

function fString2List( Instring : string;  delimiter : char )  : tstringlist;
var x, firstpart, lastpart : string; found : boolean;
begin
result := TStringList.Create;

x := instring;
x := trim( x );

if length( trim( x ) ) > 0 then
begin

 if x[ length(x) ] <> delimiter then x := x  + delimiter ;

   while length( x ) > 0 do
   begin
    SplitD( x, delimiter, firstpart, lastpart, found );
    deleteallcharoccs( delimiter, firstpart );
    if found then
    begin
     if firstpart <> '' then result.add( trim(firstpart) );
     x := lastpart
    end else x := '' ;
   end;

 end;
end;



function List2CharListAdd( InList: tstrings; charlist : Tstringlist; add : boolean ) : boolean;
var i : integer;
begin
result := false;
try

if not add then charlist.clear;

for i := 0 to InList.Count - 1 do
 if not String2charlistAdd( inlist[ i ], charlist, true ) then exit;

except
 exit;
end;
result := true;
end;

function IsListAlphaNumeric( list : tstrings; numerics : string; var hurt : string ) : boolean;
var i : integer;
begin
   hurt := '';
   result := false;
   for i := 0 to list.count-1 do
   begin
      if not MyIsAlphanumeric( trim( list[ i ]), myalphabet, numerics {'0123456789_'} ) then
      begin
       hurt := list[i];
       result := false;
       exit;
      end;
    end;
    result := true;
end;

function IsStringInList( list : tstrings; str : string ): boolean ;
var i : integer; s : string;
begin
 result := false;
 for i := 0 to list.count-1 do
 begin
  s := list[i];
  if pos( str, s ) > 0 then
  begin
   result := true;
   exit;
  end;
 end;
end;

function GetMarkedValues( inlist, outlist : tstringlist; marker : string ): boolean;
var i : integer;
begin
result := false;
try
 outlist.Clear;
 if not assigned( inlist ) then exit;
 if inlist.count < 1 then exit;
 for i := 0 to inlist.count-1 do
   if pos( marker, inlist[ i ] ) > 0 then
   begin
    outlist.add( inlist[ i ] );
   end;
except
 exit;
end;
result := true;
end;


function ReplaceCharInList( list : tstrings; old, new : char; recurrence : boolean ): boolean ;
var i, j : integer; s : string;
begin
result := false;
try
 for i := 0 to list.count-1 do
 begin
   s := list[i];
   for j := 1 to length( list[ i ] ) do
   begin

     if s[j] = old then
     begin
      s[ j ] := new;
     end;

   end;
   //if list.IndexOf( s ) > -1 then
    list[ i ] := s;
 end;
except
 exit
end;
result := true;
end;

function DeleteListItem( list : tstrings; w : string ): boolean ;
var i : integer;
begin
result := false;
try

with list do
begin
  i := IndexOf( w );
  if i > -1 then
   delete( i );
end;

except
 exit
end;
result := true;
end;

function DeleteStringInList( list : tstrings; w : string ): boolean ;
var i, len : integer; s : string;
begin
result := false;
try

 len := length( w );

 for i := 0 to list.count-1 do
 begin
   s := list[ i ];

   while pos( w, s ) > 0 do
    delete( s, pos( w, s ), len );

   list[ i ] := s;
 end;
except
 exit
end;
result := true;
end;

function ReplaceNonalphaNumericsInList( var list : tstringlist; numeric : string; newchar : char ): boolean ;
var i, j : integer; s : string;
begin
result := false;
if list.sorted then
begin
  showmessage('Warning: List is sorted');
  exit;
end;

try
 for i := 0 to list.count-1 do
 begin
   s := list[i];
   for j := 1 to length( s ) do
   begin

   if not MyIsAlphanumeric( s[ j ], myalphabet, numeric )
     then s[ j ] := newchar;

   end;
   list[ i ] := s;
 end;
except
 exit
end;
result := true;
end;

function PrefixLeadingNumericsInList( list : tstrings; prefix : char ): boolean ;
var i : integer; s : string;
begin
result := false;
try

 for i := 0 to list.count-1 do
 begin

    s := list[ i ];

    if s = '' then
    begin
     showmessage('PrefixLeadingNumericsInList error list[i] is null' );
    end;

    if s[ 1 ] in [ '0'..'9' ]
     then s := prefix + s;

    list[ i ] := s;

  end;

except
 exit
end;
result := true;
end;


procedure ReplaceStringInList( list : tstrings; strold, strnew : string );
var i : integer;
begin
//untested or used

 for i := 0 to list.count-1 do
  if list[i] = strold then list[ i ] := strnew;

end;

procedure ToDiffStringList( var list : Tstringlist; item : string );
begin

 if list.indexof( item ) < 0 then list.add( item );

end;

procedure UppercaseList( list : tstrings );
var i : integer;
begin

for i := 0 to list.count-1 do list[i] := uppercase( list[i] );

end;

procedure LowercaseList( list : tstrings );
var i : integer;
begin

for i := 0 to list.count-1 do list[i] := Lowercase( list[i] );

end;

initialization

 tempstrlist := tstringlist.Create;

finalization

 tempstrlist.Free;

end.
