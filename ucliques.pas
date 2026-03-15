unit ucliques;

interface

uses utypes, types, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, classes;

function CliqueBaseUpDate( xtable : TFDTable; directed : boolean; hyper : boolean ) : boolean;

function CliqueStatsToBase( xtable : TFDTable; cliquename : string; xn, xave, xmedian, xmode, xstd, xminval, xmaxval : extended ) : boolean;

function CliqueSizeStats( C : tmpp; var xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended ) : boolean;

function CliquesToIdList( B : tintegerdynarray; C : tmpp ) : boolean;

function UpBooleanMatrix( B : tintegerdynarray; var A : T2Dbooleandynarr ): boolean;
function UpBooleanHyperMatrix( B : tintegerdynarray; var A : T2Dbooleandynarr; levmin, levmax : integer ): boolean;

function FindCliques( A : T2Dbooleandynarr; var C : tmpp; var maxcliquesize : integer; directed : boolean ) : boolean;

function CliqueExists( X : tintegerdynarray; C : tmpp ): boolean;

implementation
uses urawdata, ubpfunctions, utruth, uvariables,
umhstools, udynlists, umathlog, math,  udynstats;

function ContainsInt(const Values: tintegerdynarray; Item: Integer): Boolean;
var
  i: Integer;
begin
  Result := False;
  for i := 0 to High(Values) do
    if Values[i] = Item then
      Exit(True);
end;

function IdentSets(const A, B: tintegerdynarray): Boolean;
var
  i: Integer;
begin
  Result := False;
  if Length(A) <> Length(B) then
    Exit;

  for i := 0 to High(A) do
    if not ContainsInt(B, A[i]) then
      Exit;

  for i := 0 to High(B) do
    if not ContainsInt(A, B[i]) then
      Exit;

  Result := True;
end;

function CliqueBaseUpDate( xtable : TFDTable; directed : boolean; hyper : boolean ) : boolean;
var i, j, maxlevel : integer;
  B : Tintegerdynarray;
  A : T2Dbooleandynarr;
  C : tmpp;
  maxcliquesize : integer;
  xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended;
  s : string;
begin
result := false;
try

 s := 'clique';
 
 if hyper then s := 'component';

 if directed then s := 'R' + s ;//else s := 'D' + s ;

 if hyper then maxlevel := 9999 else maxlevel := 1;

 if PrimitivesInMhsSelection( B, 1, maxlevel ) < 1 then exit;
 if not UpBooleanHyperMatrix( B, A, 1, maxlevel ) then exit;
 if not FindCliques( A, C, maxcliquesize, directed ) then exit; // Ucliques
 if not CliqueSizeStats( C, xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval ) then exit;
 if not CliqueStatsToBase( xtable, s, xn, xave, xmedian, xmode, xstd, xminval, xmaxval ) then exit;

except
  exit;
end;
result := true;
end;

function CliqueStatsToBase( xtable : TFDTable; cliquename : string; xn, xave, xmedian, xmode, xstd, xminval, xmaxval : extended ) : boolean;
var i, j : integer; w : tstringlist; s : string;
begin
result := false;
try
 w := tstringlist.Create;
 with xtable do
 begin
   if not active then exit;
   edit;
   getfieldnames( w );
   if w.IndexOf( cliquename + 's' ) > -1 then
   begin
      fieldbyname( cliquename+ 's' ).Value := xn;
      for j := 0 to high(statnames) do
      begin

         fieldbyname( cliquename + 'size' + '_' + 'mean' ).Value   := xave;
         fieldbyname( cliquename + 'size' + '_' + 'median' ).Value := xmedian;
         fieldbyname( cliquename + 'size' + '_' + 'mode' ).Value   := xmode;

         fieldbyname( cliquename + 'size' + '_' + 'std' ).Value    := xstd;
         fieldbyname( cliquename + 'size' + '_' + 'min' ).Value    := xminval;
         fieldbyname( cliquename + 'size' + '_' + 'max' ).Value    := xmaxval;

      end;
   end;

 end;
except
  exit;
end;
w.free;
result := true;
end;

function CliqueSizeStats( C : tmpp; var xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended ) : boolean;
var i, j : integer; x : tdoubledynarray;
begin
result := true;
try

  xn      := -1;
  xsum    := -1;
  xave    := -1;
  xmedian := -1;
  xmode   := -1;
  xstd    := -1;
  xminval := -1;
  xmaxval := -1;

  finalize( x );
  if length( C ) < 1 then exit;

  for i := 0 to high( C ) do
   adddouble( x, length( C[ i ] ));

 xn := length( c );  
 if length( x ) < 2 then exit;

 if not DynArrayStats( x, xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval ) then exit;

except
  result := false;
  exit;
end;
end;

function CliquesToIdList( B : tintegerdynarray; C : tmpp ) : boolean;
var i, j : integer;
begin
result := false;
try
  for i := 0 to high( C ) do
   for j := 0 to high( C[ i ] ) do
    C[ i, j ] := B[ C[ i, j ] ]; 
except
  exit;
end;
result := true;
end;


function UpBooleanMatrix( B : tintegerdynarray; var A : T2Dbooleandynarr ): boolean;
var i, j, k : integer;
// B: list of all primitives in MHS upto last
begin
result := false;
try

  finalize( A );
  setlength( A, length( B ), length( B ));

//  with vtsp do
  for k := 1 to nnodes do
   if IsSelected( k ) then
   with bp[ k ]^ do
   if level = 1 then
   begin
     i := InIntegerDynList( B, idleft );
     j := InIntegerDynList( B, idright );
     A[ i, j ] := true;
   end;

except

end;
result := true;
end;

function UpBooleanHyperMatrix( B : tintegerdynarray; var A : T2Dbooleandynarr; levmin, levmax : integer ): boolean;
var i, j, k, h, m : integer; q, w : tintegerdynarray;
// B: list of all primitives in MHS upto last
begin
result := false;
try

  finalize( A );
  setlength( A, length( B ), length( B ));

  finalize( q );
  finalize( w );

//  with vtsp do
  for k := 1 to nnodes do
   if IsSelected( k ) then
   with bp[ k ]^ do
   if inrange( level, levmin, levmax ) then
   begin
   
     if not PatDynTermList( idleft,  q ) then exit;
     if not PatDynTermList( idright, w ) then exit;
     
     for i := 0 to high( q ) do
      for j := 0 to high( w ) do
      begin  

       h := InIntegerDynList( B, q[ i ] );
       m := InIntegerDynList( B, w[ j ] );

       A[ h, m ] := true;

      end;

   end;     
except
 exit;
end;
finalize( q );
finalize( w );
result := true;
end;


function FitsInClique( A : T2Dbooleandynarr; m : integer; q : tintegerdynarray; directed : boolean ) : boolean;
var k : integer;
begin
result := false;

  for k := 0 to high( q ) do
  if directed then
  begin
   if not ( A[ m, q[ k ] ] and A[ q[ k ], m ]  ) then exit
  end
  else
  begin
   if not ( A[ m, q[ k ] ] or A[ q[ k ], m ]  ) then exit
  end;

result := true;
end;

function CliqueExists( X : tintegerdynarray; C : tmpp ): boolean;
var i, j : integer;
begin
result := false;
if not assigned( x ) then exit;

for i := 0 to high( C ) do
  if identsets( C[ i ], x ) then
  begin
   result := true;
   exit;
  end;
  
end;


function FindCliques( A : T2Dbooleandynarr; var C : tmpp; var maxcliquesize : integer; directed : boolean ) : boolean;
var i, j, k : integer; isin : boolean;
G : tintegerdynarray;
begin
result := false;

maxcliquesize := -1;

try

 finalize( C );

 for i := 0 to high( A ) do
 begin

  setlength( G, 1 );
  G[ 0 ] := i;

  for j := 0 to high( A[ i ] ) do
  if j <> i then
  begin

    if FitsInClique( A, j, G, directed ) then
    begin
     setlength( G, length( G ) +1 );
     G[ high( G ) ] := j;
    end;

  end;

  if ( length( G ) > 1 ) and ( not CliqueExists( G, C )) then
  begin
   setlength( C, length( C ) +1 );
   C[ high( C ) ] := G;
  end;

  if maxcliquesize < length( G ) then maxcliquesize := length( G );

 end;

except
 exit
end;

for i := 0 to high( C ) do
 for j := i+1 to high( C ) do
  if ( length( C[ i ] ) > 0 ) and ( length( C[ j ])  > 0 ) then
  if identsets( C[ i ], C[ j ] ) then
  begin
    finalize( C[j] );
  end;

 if length( c ) < 1 then maxcliquesize := -1;

result := true;
end;




initialization


finalization


end.
