unit udstring;
// independent

interface

uses
 types, SysUtils, StdCtrls, Classes, Grids, utypes;

const myalphabet = 'abcdefghijklmnoprstquvwxyz';

myalphabetplus = myalphabet + ' ' + '_';

function RemveOtherChars( var x : string; alpha : string ): boolean;

function MyAddBackSlashS(const DirName : ShortString) : ShortString;

function leftpadded( s : string; len : integer ) : string;

Function AllStringCharsInSet( s, charset : string ) : boolean;

function ReplaceFirstSubString( var s : string; old, new : string; var xcount : integer ): boolean;

function CheckFileAndDataNames( list : tstrings; var errorfilenames : tstringlist ): boolean;

function VVT_NumberStartFix( var inlist : tstringlist ): boolean;
function TXT_NumberStartFix( var inlist : tstringlist ): boolean;

function TXT_RemoveDataNameColumn( var inlist : tstringlist; var dname : string ): boolean;

//function List1InList2( List1, List2 : Tlistbox ) : boolean;

function IsListThemeAlphaNumerical( filnam : string; inlist : tstrings; var outlist : tstringlist ): boolean;

procedure DelFirstChar( var x : string );

function MyIsStrOfSet( s : string; ch : tsyscharset ): boolean;
function MyIsStrAlpha( s : string ): boolean;
function MyIsStrNumeric( s : string ): boolean;
function MyIsStrAlphaNumeric( s : string ): boolean;

function LastCharPosBefore( s : string; chset : string; crit : integer ): integer;

function StringToCritList( s : string; crit : integer; var list : tstringlist ): boolean;

Function GetAllPairs( s : string; var xarr : Tdynintpair ) : boolean;

function MyPadding( s : string; len : integer; ch : char; right : boolean ) : string;

function String2CharlistAdd( s : string; var list : tstringlist; add : boolean ): boolean;

function MyExtractTokens(        s, delim : string; var list : tstringlist ): boolean;
function MyExtractTokensStrings( s, delim : string; var list : tstrings ): boolean;

function MyExtractTokensAdd( s, delim : string; var list : tstringlist ): boolean;

function StringListHasSampleMarkers( list : Tstrings ) : boolean; //untested

function MyIsAlphanumeric( s : string; alpha, numeric : string ) : boolean ;

procedure ReplaceChar( var x : string; chold, chnew : char );

function MakeExtFileName( filename , xextension : string ) : string ;
function MakeExtTableName( filename , xextension : string ) : string ;

function ExtractDataName( filename : string ) : string;
Function SetNewExtension( filename : string; ext : string ) : string;

procedure DeleteFirstCharOcc( ch : char; var str : string );

procedure DeleteAllCharOccs( ch : char; var str : string );

//procedure DeleteSetFromString( reverse : boolean;  charset : DelimSetType; var str : string );
function DeleteSetFromString( reverse : boolean; charset : DelimSetType; var str : string ) : integer;

procedure ReplaceSetby( reverse : boolean; charset : DelimSetType;
                        replacechar : char; var str : string );

procedure ReplaceChars( reverse : boolean; chars : string; replacechar : char; var str : string );

procedure SplitCh(SourceStr: string; DelimSet: DelimSetType;
                  var LeftPart, RightPart: string;
                  var DelimChar: char; var Found: boolean);

Procedure ClearStringGrid( var grid : TstringGrid );

procedure SplitD(SourceStr: string; Delimiter: string;
                 var LeftPart, RightPart: string;
                 var Found: boolean);

function TimeOffStr( var s : string; delimspec : integer; var x : string ) : longint;
procedure xTimeOffStr( x : integer; s : string );

function Int2Str( I : longint ) : string;
function Double2Str( R : double; width , decimals : integer) : string;

Function DeleteTrail( var x : string ) : string;
{Function UpCaseString( x : string ) : string;}
Function DeleteSpaces( var x : string ) : string;

function identstrings( a, b : string ) : boolean;

implementation
uses dialogs, idglobal, umystatsandstrings, ustringlist;


function MyAddBackSlashS(const DirName : ShortString) : ShortString;
  {-Add a default backslash to a directory name}
begin
  Result := DirName;
  if (Length(Result) = 0) then
    Exit;
  if ((Length(Result) = 2) and (Result[2] = ':')) or
     ((Length(Result) > 2) and (Result[Length(Result)] <> '\')) then
    Result := Result + '\';
end;

function RemveOtherChars( var x : string; alpha : string ): boolean;
var i, j :integer;
begin
result := false;
try

  j := 0;
  for i := 1 to length( x ) do
  begin

    if pos( x[ i ], alpha ) > 0 then inc( j );

    x[ j ] := x[ i ];

  end;

  setlength( x, j );

except
 exit
end;
result := true;
end;

function leftpadded( s : string; len : integer ) : string;
var i, k : integer;  q : string;
begin
result := '';
q := '';
for I := 1 to len do
 q := q + ' ';

 k := len;
 for I := length( s ) downto 1 do
 begin
  q[ k ] := s[ i ];
  dec( k );
 end;
result := q;
end;


Function AllStringCharsInSet( s, charset : string ) : boolean;
var i : integer;
begin
result := true;

 for i := 1 to length( s ) do
   if pos( s[ i ], charset ) < 1 then exit;

result := true;
end;


function ReplaceFirstSubString( var s : string; old, new : string; var xcount : integer ): boolean;
var i : integer; w : string;
begin
result := false;
try

  xcount := 0;
  if pos( old, s ) > 0 then
    begin
      w := copy( s, 1, pos(old, s )-1 );
      w := w + new;
      w := w + copy( s, pos( old, s ) + length( old ), 10000);
      s := w;
      inc ( xcount );
     end;

except
 exit
end;
result := true;
end;


function CheckFileAndDataNames( list : tstrings; var errorfilenames : tstringlist ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

 errorfilenames.Clear;

 for i := 0 to list.Count - 1 do


  begin

   s := trim( justnames( list[ i ] ) );

   if s <> '' then
   begin

     if not ( s[ 1 ] in ['a'..'z', 'A'..'Z' ] ) then
        errorfilenames.Add('Name does not begin with a letter : ' + s );

     for j := 1 to length( s ) do
     begin

       if not ( s[ j ] in ['a'..'z', 'A'..'Z', '_', '0'..'9' ] ) then
        errorfilenames.Add('Illegal character in : ' + s );

     end;
   end;
  end;

except
 exit
end;
result := errorfilenames.Count = 0;
end;


{
function List1InList2( List1, List2 : Tlistbox ) : boolean;
var i : longint;
begin

 result := false;

 for i := 0 to list1.items.count-1 do
   if ( list2.items.indexof( list1.items[i] ) = -1 ) then exit;

 result := true;
end;
}

procedure DelFirstChar( var x : string );
begin
 if length(x) > 0 then  delete( x, 1, 1 );
end;

function MyIsStrOfSet( s : string; ch : tsyscharset ): boolean;
var i : integer;
begin
result := false;
  for I := 1 to length( s ) do
  begin
   if not charinset( ansichar( s[ i ] ), ch  ) then exit;
  end;
result := true;
end;

function MyIsStrAlpha( s : string ): boolean;
var ch : tsyscharset; //c : AnsiChar;
begin
result := false;
  ch := [ 'a'..'z', 'A'..'Z' ];
  if not MyIsStrOfSet( s, ch ) then exit;
result := true;
end;

function MyIsStrNumeric( s : string ): boolean;
var ch : tsyscharset; //c : AnsiChar;
begin
result := false;
  ch := [ '0'..'9', '.' ];
  if not MyIsStrOfSet( s, ch ) then exit;
result := true;
end;

function MyIsStrAlphaNumeric( s : string ): boolean;
var ch : tsyscharset; //c : AnsiChar;
begin
result := false;
  ch := [ '0'..'9', 'a'..'z', 'A'..'Z' ];
  if not MyIsStrOfSet( s, ch ) then exit;
result := true;
end;


function LastCharPosBefore( s : string; chset : string; crit : integer ): integer;
var i :integer;
begin
result := -1;
try

  for i := 1 to length( s ) do
  begin
    if ( i < crit ) and ( pos( s[i], chset ) > 0 ) then
    begin
     result := i;
    end;
  end;

except
 exit
end;
end;

function StringToCritList( s : string; crit : integer; var list : tstringlist ): boolean;
var j :integer;
begin
result := false;
try

  if not assigned( list ) then exit;

  list.clear;

  while length(  s ) > 0 do
  begin
   j := LastCharPosBefore( s, '()', crit );
   if s[j] = '(' then dec( j );
   if j > -1 then
   begin
    list.add( copy( s, 1, j ));
    delete( s, 1, j );
   end;
  end;

except
 exit
end;
result := true;
end;

Function getNextpair( var s : string; var pair : tintpair ) : boolean;
//this is a parser for strings of the type "a" or "a-b" where a and be are integer numbers
// the result is a pair of vailes in pair[1..2]: [ a, b ]  or [ a, a ]
var  w, q : string;
begin
 result := false;
 if s = '' then exit;
 s := trimleft( s ) + ' ';
 w := trimleft((copy( s, 1, pos( ' ', s ) -1 )));
 delete( s, 1, length( w ));
 if pos( '-', w ) <= 0 then
 begin
    pair[1] := strtoint( trim( w ));
    pair[2] := pair[1];
    result := true
  end
  else
  begin
    q := copy( w, 1, pos( '-', w )-1 );
    pair[1] := strtoint( q );
    q := trim( copy( w, pos( '-', w )+1, length( w )));
    pair[2] := strtoint( q );
    result := true
  end;
  s := trim( s );
end;


Function GetAllPairs( s : string; var xarr : Tdynintpair ) : boolean;
var i : integer; xx : tintpair;
begin
 result := false;
 finalize( xarr );
 i := 0;
 while getNextpair( s, xx ) do
 begin
  if high( xarr ) <= i
   then setlength( xarr, i + 1, 2 );
  xarr[ i, 0 ] := xx[ 1 ];
  xarr[ i, 1 ] := xx[ 2 ];
  inc( i );
  result := true
 end;
end;

function MyPadding( s : string; len : integer; ch : char; right : boolean ) : string;
var i, k : integer;  w : string;
begin

  setlength( w, len );
  
  for i :=  1 to len do w[i] := ch;
  if right then
  begin

   for i := 1 to length( s ) do
    w[ i ] := s[ i ];

  end
  else
  begin

   k := len - length(s);
   for i := 1 to length( s ) do
    w[ k + i ] := s[ i ];

  end;

result :=  w;
end;

function MyExtractTokens( s, delim : string; var list : tstringlist ): boolean;
var w : string;
begin
result := false;

  w := trim( s );
  w := w + delim;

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


function MyExtractTokensAdd( s, delim : string; var list : tstringlist ): boolean;
var w : string;
begin
result := true;
if length( s ) = 0 then exit;
result := false;

  w := s;
  if w[ length( w ) ] <> delim then w := w + delim;

  if not assigned( list )
   then list := tstringlist.create;
                      
  while pos( delim, w ) > 0 do
  begin
   list.Add( copy( w, 1, pos( delim, w )-1 ));
   delete( w, 1, pos( delim, w ));
  end;
  //showmessage('count=' + inttostr( list.count ));

result := true;
end;

function String2CharlistAdd( s : string; var list : tstringlist; add : boolean ): boolean;
var w : string;
  I: Integer;
begin
result := false;
try

  if not assigned( list )
   then list := tstringlist.create;

  if not add then list.Clear;

  if length( s ) = 0 then
  begin
   result := true;
   exit;
  end;

  for i := 1 to length( s ) do
   list.Add( s[ i ] );

except
 exit;
end;
result := true;
end;


function MyExtractTokensStrings( s, delim : string; var list : tstrings ): boolean;
var w : string;
begin
result := false;

  w := s;
  if w[ length( w ) ] <> delim then w := w + delim;

  if assigned( list ) then list.Clear
                      else list := tstringlist.create; // modified 19.10.07
                      
  while pos( delim, w ) > 0 do
  begin
   list.Add( copy( w, 1, pos( delim, w )-1 ));
   delete( w, 1, pos( delim, w ));
  end;
  //showmessage('count=' + inttostr( list.count ));

result := true;
end;

function StringListHasSampleMarkers( list : Tstrings ) : boolean;
var i : integer; s : string;
begin
 result := false;
 for i := 0 to list.count-1 do
 begin
  s := list[i];
  if ( trim(s) = ':' ) or ( trim(s) = '&' ) then
  begin
   result := true;
   exit;
  end;
 end;
end;     

function MyIsAlphanumeric( s : string; alpha, numeric : string ) : boolean ;
var i : integer;
begin
  result := false;
  for i := 1 to length(s) do
   if not (( pos( lowercase(s[i]), alpha ) > 0 ) or
          ( pos( s[i], numeric ) > 0 )) then exit;

  result := true;
end;

function MakeExtFileName( filename , xextension : string ) : string ;
begin

MakeExtFileName := extractfilepath( filename ) +
                   extractdataname(filename ) +
                   xextension +
                   extractfileext( filename );
end;

function MakeExtTableName( filename , xextension : string ) : string ;
begin

{if length( datanam + xextension ) > }

 MakeExtTableName := extractdataname( filename ) + xextension;

end;

function ExtractDataName( filename : string ) : string;
var x : string;
begin
x := filename;
while pos( '\', x  ) > 0 do x:= copy( x, pos( '\', x  )+1, length(x));

if length(x) > 0 then
if pos( '.', x  ) > 0 then
  x := copy( x, 1, pos('.', x)-1);

ExtractDataName := x;

end;

Function SetNewExtension( filename : string; ext : string ) : string;
var ext2 : string;
begin

 ext2 := ext;
 if pos( '.' , ext2 ) < 0 then ext2 := '.' + ext2;

 SetNewExtension :=  extractdataname( extractfilename( filename ) )  + ext ;

end;

procedure ReplaceChar( var x : string; chold, chnew : char );
var i : longint;
begin
 for i := 1 to length( x ) do if x[i] = chold then x[i] := chnew;
end;

procedure DeleteFirstCharOcc( ch : char; var str : string );
begin
  if pos( ch, str ) > 0 then delete( str, pos( ch,str), 1 );
end;

procedure DeleteAllCharOccs( ch : char; var str : string );
begin
 while pos( ch, str ) > 0 do delete( str, pos( ch,str), 1 )
end;

function DeleteSetFromString( reverse : boolean; charset : DelimSetType; var str : string ) : integer;
var i, deletecount : integer;
begin
result := 0;
deletecount := 0;
i := 1;
if str = '' then exit;
if not reverse then
begin
  While i <= length( str ) do
  begin
  if str[ i ] in charset then
   begin
     delete( str, i, 1 );
     inc( deletecount );
     //dec( i )
   end
   else inc( i )
  end
end
else
  While i <= length( str ) do
  begin
  if ( not ( str[ i ] in charset )) then
   begin
     showmessage('Illegal character ' + str[i] + ' in : ' + str );
     showmessage('no non-alphanumerical or special characters can be used (except the underscore: "_").');
     delete( str, i, 1 );
     inc( deletecount );
     //dec( i )
   end
   else inc( i )
 end;
 result := deletecount;
end;

function IsListThemeAlphaNumerical( filnam : string; inlist : tstrings; var outlist : tstringlist ): boolean;
var i, j :integer; s : string; errlist : tstringlist; ch : char; firstinlist : boolean;
begin
result := false;
try
 try

  errlist := tstringlist.Create;
  firstinlist := true;
  for i := 0 to inList.Count - 1 do
  begin

    s := inlist[ i ];

    errlist.Clear;

    if s <> '' then
    begin

      for j := 1 to length( s ) do
        if not ( s[ j ] in [ ' ', tab, '0'..'9', 'a'..'z', 'A'..'Z',
          '!', '?', ';', '{', '}', '-', '.', ',', '=', '>', '<', '_', '&', ':', '*', '/', '"' ] ) then
         begin
          errlist.Add( s[ j ] );
         end;

      if firstinlist and ( errlist.count > 0 ) then
      begin
       outlist.add('File Name = ' +  filnam );
       firstinlist := false;
      end;


      if errlist.Count > 0 then
        begin
         outlist.Add( 'Line: ' + s + ' error(s):');
         for j := 0 to errList.Count - 1 do
         begin
          ch := errlist[j][1];
          outlist.Add( errlist[ j ] + '  ANSI number=' + inttostr( ord( ch )));
         end;
        end;

   end;
  end;

  if outlist.Count > 0 then exit;

 finally
  freeandnil( errlist );
 end;
except
 exit
end;
result := true;
end;




function VVT_NumberStartFix( var inlist : tstringlist ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  for i := 0 to inList.Count - 1 do
    if trim( inlist[ i ] ) <> '' then
    begin

       s := inlist[ i ];

       if ( s[ 1 ] <> ' ' ) then
       begin
         if s[ 1 ] in [ '0'..'9' ] then
          s := 'i' + s
       end
       else
         if trim( s )[1] in [ '0'..'9' ] then
          s := ' i' + trim( s );

       inlist[ i ] := s;

    end;

except
 exit
end;
result := true;
end;

function TXT_NumberStartFix( var inlist : tstringlist ): boolean;
var i, j :integer; s, q : string; w : tstringlist;
begin
result := false;
try
 try

  w := tstringlist.Create;

  for i := 1 to inList.Count - 1 do
    if trim( inlist[ i ] ) <> '' then
    begin

       s := inlist[ i ];
       q := copy( s, 1, pos( tab, s ) - 1);
       s := copy( s, pos( tab, s ) + 1, length( s ));

       //extracttokenss( s, ',' , '"', false, w );
       string2list( s, ',', w, false );  // Berlin

       s := '';
       for j := 0 to w.Count - 1 do
       begin

         w[ j ] := trim( w[ j ] );

         if w[ j ][ 1 ] in [ '0'..'9' ] then
          w[ j ] := 'i' + w[ j ];

         s := s + w[ j ];
         if j < w.Count -1 then
          s := s + ',';

       end;

       inlist[ i ] := q + tab + s;

    end;

 finally
  freeandnil( w );
 end;

except
 exit
end;
result := true;
end;

function TXT_RemoveDataNameColumn( var inlist : tstringlist; var dname : string ): boolean;
var i, j :integer; s, q : string; w : tstringlist;
begin
result := false;
try
 try

  dname := '';

  w := tstringlist.Create;

  if inlist.count < 2 then exit;

  s := inlist[ 0 ];

  //extracttokenss( s, tab , '"', false, w );

  string2list( s, tab , w, false ); // Berlin

  if w.count = 3 then
  begin

   for i := 0 to inList.Count - 1 do
    if trim( inlist[ i ] ) <> '' then
    begin

       s := inlist[ i ];

       if i = 1 then
        dname := copy( s, 1, pos( tab, s ) -1 );

       s := copy( s, pos( tab, s ) + 1, length( s ));

       inlist[ i ] := s;

    end;
  end;

 finally
  freeandnil( w );
 end;

except
 exit
end;
result := true;
end;

procedure ReplaceSetby( reverse : boolean; charset : DelimSetType; replacechar : char; var str : string );
var i : integer;
begin
i := 1;
if str = '' then exit;
While i <= length( str ) do
begin
 if reverse and ( not (str[ i ] in charset)) then str[i] := replacechar;
 if (reverse=false) and (str[ i ] in charset) then str[i] := replacechar;
 inc( i );
end;
end;

procedure ReplaceChars( reverse : boolean; chars : string; replacechar : char; var str : string );
var i : integer;
begin
i := 1;
if str = '' then exit;
While i <= length( str ) do
begin
 if reverse and ( pos( str[i], str ) < 1) then str[i] := replacechar;
 if (reverse=false) and ( pos( str[i], str ) > 0 ) then str[i] := replacechar;
 inc( i );
end;
end;



Procedure ClearStringGrid( var grid : TstringGrid );
var
  I, J: Integer;
begin
  with Grid do
    for I := 0 to ColCount - 1 do
      for J:= 0 to RowCount - 1 do
        Cells[I,J] := '';
end;

Function TimeOffStr( var s : string; delimspec : integer; var x : string ) : longint;
var
    I : longint;
    code : integer;
    d : char;
    xs : string;
begin

  xs := s;

  d := ' ';
  if delimspec = 1 then d := ',';
  if delimspec = 2 then d := char(9);

  x := copy( xS, 1, pos( d , s )-1 );

  val( x, I, code );

  delete( S, 1,  pos( d , s ));

  timeoffstr := I;

end;

procedure xTimeOffStr( x : integer; s : string );
{var
    I : longint;
    code : integer;
    d : char;}
begin

  write('xTimeOffStr: s=', s ); readln;

 { d := ' ';
  if delimspec = 1 then d := ',';
  if delimspec = 2 then d := char(9);

  x := copy( xS, 1, pos( d , s )-1 );
  write('s, xs, x=',s, '  ', xs, '   ', x ); readln;

  val( x, I, code );

  delete( S, 1,  pos( d , s ));

  xtimeoffstr := I;}

end;



function Int2Str( I : longint ) : string;
begin
 Int2Str :=  FloatToStr( I );
end;


function Double2Str( R : double; width , decimals : integer) : string;
{convert any integer type to a string}
var
 S : string;
begin
 Str( R : width : decimals, S );
 Double2Str := S;
end;


function identstrings( a, b : string ) : boolean;
var i : integer;
begin

   identstrings := false;

   if length(a) <> length(b) then exit;

   for i := 1 to length(a) do if a[i] <> b[i] then exit;

   identstrings := true;

end;


{Function UpCaseString( x : string ) : string;
var i : integer;
    y : string;
begin

  y := x;

  for i := 1 to length( x ) do y[i] := upcase( y[i] );

  UpCaseString := y;

end;}

Function DeleteSpaces( var x : string ) : string;
begin
if length(x) > 0 then begin

   while x[1] = ' ' do delete( x, 1, 1);
   while x[length(x)] = ' ' do delete( x, length(x), 1 );

 end;
end;

Function DeleteTrail( var x : string ) : string;
begin

   while x[length(x)] = ' ' do delete( x, length(x), 1 );

end;



procedure SplitD(SourceStr: string; Delimiter: string;
                 var LeftPart, RightPart: string;
                 var Found: boolean);
var
   SourceLen, DelimLen, Position: byte;
begin
   SourceLen := length(SourceStr);
   DelimLen  := length(Delimiter);
   LeftPart  := '';
   RightPart := '';
   Found     := false;
   if (SourceLen = 0) or (DelimLen = 0) then
      exit;
   Position := pos(Delimiter, SourceStr);
   if Position > 0 then
      begin
         LeftPart  := copy(SourceStr, 1, Position - 1);
         RightPart := copy(SourceStr, Position + DelimLen,
                           SourceLen - Position - DelimLen + 1);
         Found     := true
      end
end;

procedure SplitCh(SourceStr: string; DelimSet: DelimSetType;
                  var LeftPart, RightPart: string;
                  var DelimChar: char; var Found: boolean);
var
   SourceLen, Position: integer;
begin
   SourceLen := length(SourceStr);
   LeftPart  := '';
   RightPart := '';
   DelimChar := chr(0);
   Found     := false;
   if (SourceLen = 0) then
      exit;
   Position := 0;
   repeat
      Position := Position + 1;
      if SourceStr[Position] in DelimSet then
         begin
            Found     := true;
            LeftPart  := copy(SourceStr, 1, Position - 1);
            DelimChar := SourceStr[Position];
            if Position < SourceLen then
               RightPart := copy(SourceStr, Position + 1,
                                 SourceLen - Position)
         end
   until
      Found or (Position = SourceLen)
end;


end.

