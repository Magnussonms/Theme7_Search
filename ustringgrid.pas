unit ustringgrid;
// independent

interface

uses Grids, Classes;

procedure ClearStringGrid2012( sg : tstringgrid );
procedure FillRandomSG( sg : tstringgrid; firstrow, firstcol: integer; s: string );

function CheckSGisComplete( sg : tstringgrid ) : boolean;
function StringGridHeadings2List( sg : tstringgrid; list : tstrings ): boolean;

procedure SGremovestring( sg : tstringgrid; target : string );
procedure SgColLowerCase( sg : tstringgrid; col : integer );
function  SgMarkSignificant( sg : tstringgrid; p : extended; i, j : integer) : boolean;
function  GetmarkerString( s : string; markerchar : string ) : string;
procedure DeleteMarkerString( var s : string; markerchar : string );

function GetStringGridDataTypes( sg : tstringgrid; varnames, typelist : tstringlist ): boolean;

function SaveStringGridToDelimited( sg : tstringgrid; filnam : string; delim : char ) : boolean;
function LoadStringGridFromDelimited( sg : tstringgrid; filnam : string; delim : char ) : boolean;

procedure SaveStringGridToFile(   sg : tstringgrid; filnam : string );
procedure LoadStringGridFromFile( sg : tstringgrid; filnam : string );

//procedure SaveStringGrid2DelimText(   sg : tstringgrid; filnam : string; delim : char );
function SaveStringGrid2DelimText( sg : tstringgrid; filnam : string; delim : char ) : boolean;

function SaveStringGrid2DelimList( sg : tstringgrid; delim : char; list : tstringlist ) : boolean;

function SaveAdvStringGrid2DelimList( sg : tstringgrid; delim : char; list : tstringlist ) : boolean;

procedure LoadStringGridFromDelimFile( sg : tstringgrid; filnam : string; delim : char );

function GetMaxStringWidth( sg : tstringgrid; icol : integer ) : integer;
function AdjustColWidths( var sg : tstringgrid; extrapixels, minwidth : integer ): boolean ;

function AdvGetMaxStringWidth( sg : tstringgrid; icol : integer ) : integer;
function AdvAdjustSingleColWidth( var sg : tstringgrid; extrapixels, minwidth, icol : integer ): boolean ; overload;
function AdvAdjustColWidths( var sg : tstringgrid; startcol, extrapixels, minwidth : integer ): boolean ; overload;

function AdvDBAdjustColPixels( var sg : tstringgrid; startcol, extrapixels, minwidth : integer ): boolean ;

function AdjustTableAndColWidth( var sg : tstringgrid; extrapixels, widthlimit : integer ): boolean ;
function AdvAdjustTableAndColWidth( var sg : tstringgrid; extrapixels, widthlimit : integer ): boolean ; overload;

implementation
uses umystatsandstrings, SysUtils, udstring,  ustringlist, dialogs, Clipbrd;


function GetMaxStringWidth( sg : tstringgrid; icol : integer ) : integer;
var i, maxwidth : integer;
begin
maxwidth := 8;
with sg do
with canvas do
begin
 //fontwidth := TextWidth('w') ;
 for i := 0 to rowcount-1 do
 begin
    cells[ icol, i ] := trim( cells[ icol, i ] );
    if textwidth( cells[ icol, i ] ) > maxwidth
     then maxwidth := textwidth( cells[ icol, i ] );
  end;
 end;
 result := maxwidth;
end;

function AdvGetMaxStringWidth( sg : tstringgrid; icol : integer ) : integer;
var i, maxwidth : integer; s : string; //r : trect;
begin
try
result := 8;
with sg do
 // with canvas do
  begin
   //fontwidth := TextWidth('w') ;
   for i := 0 to rowcount-1 do
   begin
      cells[ icol, i ] := trim( cells[ icol, i ] );
      s := cells[ icol, i ];
       if s <> '' then
       if sg.Canvas.textwidth( uppercase( s ) ) > result
        then result := sg.Canvas.TextWidth( uppercase( s ) );
    end;
   end;
except
 exit;
end;
end;

function AdjustColWidths( var sg : tstringgrid; extrapixels, minwidth : integer ): boolean ;
var i : integer;
begin
result := false;
try
with sg do
 for i := 0 to colcount-1 do
  sg.ColWidths[i] := round( GetMaxStringWidth( sg, i ) * ((extrapixels + 100) / 100));
except
 exit;
end;
result := true;
end;

function AdvAdjustSingleColWidth( var sg : tstringgrid; extrapixels, minwidth, icol : integer ): boolean ; overload;
var i : integer;
begin
result := false;
try
with sg do
  sg.ColWidths[ icol ] := round( AdvGetMaxStringWidth( sg, icol ) + extrapixels );
except
 exit;
end;
result := true;
end;

function AdvAdjustColWidths( var sg : tstringgrid; startcol, extrapixels, minwidth : integer ): boolean ; overload;
var i, w : integer;
begin
result := false;
try
with sg do
 for i := startcol to colcount-1 do
 begin
  w := AdvGetMaxStringWidth( sg, i );
  w := w + extrapixels;
  if w < minwidth
   then w := minwidth;
  sg.ColWidths[i] := w + extrapixels;
 end;
except
 exit;
end;
result := true;
end;

function AdvDBAdjustColPixels( var sg : tstringgrid; startcol, extrapixels, minwidth : integer ): boolean ;
var i, w : integer;
begin
result := false;
try
with sg do
 for i := startcol to colcount-1 do
 begin
  w := AdvGetMaxStringWidth( sg, i );
  w := w + extrapixels;
  if w < minwidth
   then w := minwidth;
  sg.ColWidths[i] := w;
 end;
except
 exit;
end;
result := true;
end;

function AdjustTableAndColWidth( var sg : tstringgrid; extrapixels, widthlimit : integer ): boolean ;
var i, w : integer;  r : double;
begin
result := false;

AdjustColWidths( sg, extrapixels, 16 );

w := 0;

with sg do
 for i := 0 to colcount-1 do inc( w, ColWidths[ i ] );

r := (widthlimit- 25 - (sg.colcount*1)) / w;

with sg do
 for i := 0 to colcount-1 do ColWidths[ i ]  := round( ColWidths[ i ] * r );

result := true;

end;

function AdvAdjustTableAndColWidth( var sg : tstringgrid; extrapixels, widthlimit : integer ): boolean ; overload;
var i, w : integer;  r : double;
begin
result := false;

AdvAdjustColWidths( sg, 0, extrapixels, 16 );

w := 0;

with sg do
 for i := 0 to colcount-1 do inc( w, ColWidths[ i ] );

r := (widthlimit- 25 - (sg.colcount*1)) / w;

with sg do
 for i := 0 to colcount-1 do ColWidths[ i ]  := round( ColWidths[ i ] * r );

result := true;

end;

procedure FillRandomSG( sg : tstringgrid; firstrow, firstcol: integer; s: string );
var i, j, k : integer;
begin
k := length( s );
with sg do
  for i := firstrow to rowcount-1 do
   for j := firstcol to colcount-1 do cells[ j, i ] := s[ random( k-1 ) + 1 ] ;
end;

procedure ClearStringGrid2012( sg : tstringgrid );
var i, j : integer;
begin
 with sg do
  for i := 0 to rowcount-1 do
   for j := 0 to colcount-1 do
    cells[ j, i ] := '';
end;

procedure SaveStringGridToFile( sg : tstringgrid; filnam : string );
var list : tstringlist; i, j : integer;
begin
list := tstringlist.create;

with sg, list do
begin

 add( inttostr( colcount ) );
 add( inttostr( rowcount ) );

 for i := 0 to rowcount-1 do
   for j := 0 to colcount-1 do add( cells[ j, i ] );

end;

list.savetofile( filnam );
freeandnil( list );

end;


procedure LoadStringGridFromFile( sg : tstringgrid; filnam : string );
var list : tstringlist; i,j, k : integer;
begin
list := tstringlist.create;

list.loadfromfile( filnam );

if list.count < 1 then exit;

with sg do
begin

 colcount := strtoint( list[0] );
 rowcount := strtoint( list[1] );

 k := 1;
 for i := 0 to rowcount-1 do
   for j := 0 to colcount-1 do
   begin
    inc( k );
    cells[ j, i ] := list[k];
   end;

end;

freeandnil( list );

end;

procedure SGremovestring( sg : tstringgrid; target : string );
var i, j : integer; s : string;
begin
 with sg do
  if ( rowcount > 0 ) and ( colcount > 0 ) then
   for i := 0 to rowcount-1 do
     for j := 0 to colcount-1 do
     begin
       s := cells[ j, i ];
       while pos( target, s ) > 0 do delete( s, pos( target, s ), 1 );
       cells[ j, i ] := s;
     end;
end;

procedure SgColLowerCase( sg : tstringgrid; col : integer );
var i : integer;
begin
 with sg do
  if ( rowcount > 0 ) and ( colcount > 0 ) then
   for i := 0 to rowcount-1 do
   begin
      // s := cells[ j, i ];
       cells[ col, i ] := lowercase( cells[ col, i ] );
   end;
end;

function CheckSGisComplete( sg : tstringgrid ) : boolean;
var i, j : integer;
begin
result := false;
with sg do
  if ( rowcount > 0 ) and ( colcount > 0 ) then
   for i := 0 to rowcount-1 do
   for j := 0 to colCount - 1 do
   begin
     if trim( cells[ j, i ]) = '' then exit;
   end;
result := true;
end;


function GetmarkerString( s : string; markerchar : string ) : string;
begin
 result := '';
 if pos( markerchar, s ) > 0
  then result := copy( s, pos( markerchar, s ), 999 );
end;

procedure DeleteMarkerString( var s : string; markerchar : string );
begin
 if pos( markerchar, s ) > 0  then
  while pos( markerchar, s ) > 0 do
   delete( s, pos( markerchar, s ), 1 );
end;


function SgMarkSignificant( sg : tstringgrid; p : extended; i, j : integer) : boolean;
var s : string; w : string; marker : string;
begin
result := false;
if p <= 0.05 then marker := '*';
if p <= 0.01 then marker := '**';
with sg do
begin
 if ( i < colcount ) and ( j < rowcount ) and ( p <= 0.05 ) then
 begin
     s := cells[ i, j ];
     w := GetmarkerString( s, '*' );
     DeleteMarkerString( s, '*' );
     if length( w ) <= length( marker )
      then s := s + marker
       else s := s + w;
     cells[ i, j ] := s;

     s := cells[ i, 0 ];
     w := GetmarkerString( s, '*' );
     DeleteMarkerString( s, '*' );
     if length( w ) <= length( marker )
      then s := s + marker
       else s := s + w;
     cells[ i, 0 ] := s;

     cells[ 0, j ] := uppercase( cells[ 0, j ] );

     result := true;
  end;
end;
end;


function SaveStringGrid2DelimText( sg : tstringgrid; filnam : string; delim : char ) : boolean;
var list : tstringlist; i, j : integer;  s : string;
begin
result := false;

try

  list := tstringlist.create;

  with sg do
   for i := 0 to rowcount-1 do
   begin

     s := '';
     for j := 0 to colcount-1 do
     begin
      s := s + cells[ j, i ];
      if j < colcount-1 then s := s + delim;
     end;

     list.add( s );

   end;

   list.savetofile( filnam );

 Except
   exit;
 end;

result := true;
end;



function SaveStringGrid2DelimList( sg : tstringgrid; delim : char; list : tstringlist ) : boolean;
var i, j : integer;  s : string;
begin
result := false;
try

  list.Clear;

  with sg do
   for i := 0 to rowcount-1 do
   begin

     s := '';
     for j := 0 to colcount-1 do
     begin
      s := s + cells[ j, i ];
      if j < colcount-1 then s := s + delim;
     end;

     list.add( s );

   end;

 Except
   showmessage('Error in SaveStringGrid2DelimText');
   exit;
end;
result := true;
end;

function SaveAdvStringGrid2DelimList( sg : tstringgrid; delim : char; list : tstringlist ) : boolean;
var i, j : integer;  s : string;
begin
result := false;
try

  list.Clear;

  with sg do
   for i := 0 to rowcount-1 do
   begin

     s := '';
     for j := 0 to colcount-1 do
     begin
      s := s + cells[ j, i ];
      if j < colcount-1 then s := s + delim;
     end;

     list.add( s );

   end;

 Except
   showmessage('Error in SaveStringGrid2DelimText');
   exit;
end;
result := true;
end;


function StringGridHeadings2List( sg : tstringgrid; list : tstrings ): boolean;
var i :integer; s : string;
begin
result := false;
try

list.Clear;

with sg do
 if ( rowcount > 0 ) and ( colcount > 0 ) then
  for i := 0 to ColCount-1 do
  begin
    s := trim( cells[ i, 0 ] );
    if s <> ''then list.Add( s );
  end;

except
 exit
end;
result := true;
end;



procedure LoadStringGridFromDelimFile( sg : tstringgrid; filnam : string; delim : char );
var list, xlist : tstringlist; i, j : integer;
begin
list := tstringlist.create;
xlist := tstringlist.create;

list.loadfromfile( filnam );
if list.count < 1 then exit;

String2list( list[0], delim, xlist, false );

with sg do
begin

 rowcount := list.Count;
 colcount := xlist.count;

 ClearStringGrid2012( sg );

 for i := 0 to rowcount-1 do
 begin

   String2list( list[i], delim, xlist, false );

   for j := 0 to xlist.count-1 do
   begin
     cells[ j, i ] := trim( xlist[ j ] );
     if cells[ j, i ] = '.' then cells[ j, i ] := '';
   end;

 end;
end;

list.savetofile( filnam );
freeandnil( list );
freeandnil( xlist );

end;

//-------------------------------------------------

function SaveStringGridToDelimited( sg : tstringgrid; filnam : string; delim : char ) : boolean;
var list : tstringlist; i, j : integer;  s : string;
begin
result := false;

if delim = ' ' then
begin
 showmessage('Error in SaveStringGridToDelimited: delimiter must not be a space/blank');
 exit;
end;

Try

  list := tstringlist.create;

  with sg do
   for i := 0 to rowcount-1 do
   begin

     s := '';
     for j := 0 to colcount-1 do
     begin
      s := s + cells[ j, i ];
      if j < colcount-1 then s := s + delim; //??
     end;

     list.add( s );

   end;

  list.savetofile( filnam );
  if assigned( list ) then freeandnil( list );

   except
    exit;
  end;

result := true;  
end;


function LoadStringGridFromDelimited( sg : tstringgrid; filnam : string; delim : char ) : boolean;
var list, xlist : tstringlist; i, j : integer;  s : string;
begin
result := false;
if not fileexists( filnam ) then exit;

try

    list := tstringlist.create;
    xlist := tstringlist.create;

    list.loadfromfile( filnam );
    if list.count < 1 then exit;

    String2list( list[0], delim, xlist, false );
   // ExtractTokensS( list[0], delim, '"', false, xList );  // Berlin

    with sg do
    begin

     rowcount := list.Count;
     colcount := xlist.count;

     ClearStringGrid2012( sg );

     for i := 0 to rowcount-1 do
     begin

       String2list( list[i], delim, xlist, false ); // Berlin

       //ExtractTokensS( list[i], delim, '"', false, xList );

       for j := 0 to xlist.count-1 do cells[ j, i ] := xlist[ j ];

     end;
    end;

    freeandnil( list );
    freeandnil( xlist );

  except
   exit;
  end;   

result := true;
end;

function GetStringGridDataTypes( sg : tstringgrid; varnames, typelist : tstringlist ): boolean;
var i, j : integer; datatype, s : string;
begin
result := false;
try
  typelist.Clear;
  varnames.clear;
 with sg do
  for i := 0 to colcount-1 do
  begin
   varnames.add( trim( cells[ i, 0 ] ) );
   datatype := '';
   for j := 1 to rowcount-1 do
   begin
     s := trim( cells[ i, j ] );
     if s <> '' then
     begin
      if MyIsStrAlpha( S ) then datatype := 'dtstring';
      if ( datatype <> 'dtstring' ) and IsStrNumeric( S, '0123456789.') then datatype := 'dtfloat';
      if ( datatype <> 'dtfloat' ) and IsStrNumeric( S, '0123456789') then datatype := 'dtinteger';
     end;
    end;
    typelist.Add( datatype );
  end;

 except
  exit
 end;  
result := true;
end;





end.
