unit utreetemplates;
// independent

interface

uses utypes, types, vcltee.Chart;

type

 Ttemplate         = array of array of integer;

 Ttemplates        = array of Ttemplate;

 Tparentchild      = array of Tintegerdynarray;

 Toccsmat          = array of Tintegerdynarray;

 Tterminalsmatched = array of Tbooleandynarray;

//function MakeTemplate(  nodeid : integer ) : boolean;

function MatchAllTemplateTerminals( var ncomparisons : integer ) : integer;
function MatchAlld1d2Templates( var ncomparisons : integer ) : integer;

function Matchd1d2Templates( a, b : ttemplate; var matched : Tbooleandynarray ) : boolean;
function MatchTemplateTerminals( a, b : ttemplate ) : boolean;

function SelectOnly( x : Tparentchild) : boolean;
function UnSelectAll( x : Tparentchild ) : boolean;

function MatchAndSelect( k : byte ) : boolean;

Function TemplateSeriesToMPP( A : ttemplate; var MPP : tmpp ) : boolean;

function TemplatePointMatcher( A : ttemplate; var s : Toccsmat ) : boolean;

procedure MakeTemplate( Root : branch; var template : ttemplate; var k :integer );

function DoubleDynStatsToChart( f : TextendedOfConst; chart : tchart; x : tdoubledyndynarr ) : boolean;

var

templates : Ttemplates;
//k : integer;

terminalsmatched : tterminalsmatched;

HasParents, HasChildren : Tparentchild;

StatsArray : array of array of double;

ncomparisons : integer;

implementation
uses urawdata, ubpfunctions, umpmtfunctions, uvarioustools, utruth, uvariables, udynlists,
 math, udyntools, udynpattools, dialogs, SysUtils, umictoolsnew, utest2011, uddura ;

function findNext( var k : integer; v : integer; x : ttemplate ): boolean;
var i : integer;
begin
 result := false;
 if k > high( x ) then exit;
 for i := k to high( x ) do
  if x[ i, 0 ] = v then
  begin
   k := i;
   result := true;
   break;
   exit;
  end;
end;

function findNextd1d2( var k : integer; v : integer; x : ttemplate; xd1, xd2 : integer): boolean;
var i, sd1, sd2 : integer;
begin
 result := false;
 
 if k > high( x ) then exit;

 sd1 := 0;
 sd2 := 0;
 
 for i := k to high( x ) do
 begin
  inc( sd1, x[ i, 1 ] );
  inc( sd2, x[ i, 2 ] );
  if ( x[ i, 0 ] = v ) and overlap( xd1, xd2, sd1, sd2 ) then
  begin
   k := i;
   result := true;
  // break;
   exit;
  end;
 end;
end;

function MatchTemplateTerminals( a, b : ttemplate ) : boolean;
var i, m : integer;
begin
 result := false;
 m := 0;
 for i := 0 to high( a ) do
 begin
  if not findnext( m, a[ i, 0 ], b ) then exit;

  inc( m );
 end;
 result := true;
end;

function Matchd1d2Templates( a, b : ttemplate; var matched : Tbooleandynarray ) : boolean;
var i, m : integer;
begin
 result := false;
 m := 0;
 for i := 0 to high( a ) do
 begin
  if not findnextd1d2( m, a[ i, 0 ], b, a[ i, 1 ], a[ i, 2 ] ) then exit;
  matched[ m ] := true;
  inc( m );
 end;
 result := true;
end;

function MatchAllTemplateTerminals( var ncomparisons : integer ) : integer;
var i, j, n : integer;
begin
 result := 0;
 n := 0;
 ncomparisons := 0;
 if not assigned( templates ) then exit;
 for i := 0 to high( templates ) do
  for j := i+1 to high( templates ) do
  begin
    inc( ncomparisons );
    if MatchTemplateTerminals( templates[ i ], templates[ j ] ) then
    begin
     inc( n );
    end;
  end;
  result := n;
end;

function MatchAlld1d2Templates( var ncomparisons : integer ) : integer;
var i, j, n : integer;
begin
 result := 0;
 n := 0;
 ncomparisons := 0;
 if not assigned( templates ) then exit;

 finalize( hasparents );
 finalize( haschildren );
 
 setlength( HasParents,  length( templates ) );
 setlength( HasChildren, length( templates ) );
 
 setlength( terminalsmatched, length( templates ));

 for i := 0 to high( templates ) do
  for j := 0 to high( templates ) do
  if i <> j then
  begin
    inc( ncomparisons );
    setlength( terminalsmatched[ j ], length( templates[ j ] ));
    if Matchd1d2Templates( templates[ i ], templates[ j ], terminalsmatched[ j ] ) then
    begin
     inc( n );
     addint( HasChildren[ j ], i+1 );
     addint( HasParents[ i ], j+1 );
    end;
  end;
  result := n;
end;

function SelectOnly( x : Tparentchild ) : boolean;
var i, j : integer;
begin
 result := false;
 if not assigned( x ) then exit;

// if not assigned( vtsp ) then exit;
// with vtsp do
// begin
   for i := nprim+1 to nnodes do unselect( i );
   for i := 0 to high( x ) do
    for j := 0 to high( x[ i ] ) do
     select( nprim + x[ i, j ] );
//end;
 result := true;
end;

function UnSelectAll( x : Tparentchild ) : boolean;
var i, j : integer;
begin
 result := false;

 if not assigned( x ) then exit;
   for i := 0 to high( x ) do
    for j := 0 to high( x[ i ] ) do
     unselect( nprim + x[ i, j ] );

 result := true;
end;

procedure MakeTemplate( Root : branch; var template : ttemplate; var k :integer );
begin
WITH Root^ do
begin

 if left <> nil then MakeTemplate( left, template, k );

 if ( id <= nprim ) then
 begin
  template[ k, 0 ] := Root^.id;
 end
 else
 begin
  template[ k, 1 ] := bd1;
  template[ k, 2 ] := bd2;
  inc( k );
 end;

 if right <> nil then MakeTemplate( right, template, k );

 end;
end;


{function MakeTemplate(  nodeid : integer ) : boolean;
var kx : integer;

begin

 with vtsp do
 begin

  finalize( templates[ nodeid-nprim-1 ] );
  setlength( templates[ nodeid-nprim-1 ], bp[ nodeid ]^.len, 3 );

  kx := 0;
  Traverse( bp[ nodeid ], templates[ nodeid-nprim-1 ], kx );

  //testing:

  PofQ( nodeid, templates[ nodeid-nprim-1 ] );

 end;

end; }

function MatchAndSelect( k : byte ) : boolean;
var i, kz : integer;  s : toccsmat;
begin
result := false;
//if not assigned( vtsp ) then exit;
//with vtsp do
//begin

 setlength( templates, nnodes-nprim );  //templates is as two dimensional array of triplets (id, d1, d2)
 for i := nprim+1 to nnodes do
 begin
  finalize( templates[ i-nprim-1 ] );
  setlength( templates[ i-nprim-1 ], bp[ i ]^.len, 3 );
  kz := 0;
  MakeTemplate( bp[i], templates[ i-nprim-1 ], kz );
 end;

      //for source code testing only:
     for i := 0 to high( templates ) do
      if not TemplatePointMatcher( templates[ i ], s  )
       {TemplateSeriesToMPP( templates[ i ], mpp ) }
       then showmessage( 'TemplatePointMatcher failed');
     // end testing only

 if MatchAlld1d2Templates( ncomparisons ) < 1 then exit;

 case k of

    0: result := SelectOnly( hasparents );

    1: result := SelectOnly( haschildren );

    2: result := UnSelectAll( hasparents );

    3: result := UnSelectAll( haschildren );

  end;
//end;
result := true; // added 12.01.2009
end;

function AddSeriesToMPP( serid : integer; var MPP : tmpp ):  boolean;
var i : integer;
begin
result := false;
//if not assigned( vtsp ) then exit;
//with vtsp do
if n_of_ser( serid ) < 1 then exit;

//with vtsp do
//begin

 setlength( mpp, length( mpp ) +1 );

 setlength( mpp[ high( mpp ) ], n_of_ser( serid ));
 
 for i := 0 to n_of_ser( serid ) -1 do
    MPP[ high( mpp ), i ] := sert( serid, i+1 );

//end;

result := true;
end;  

Function TemplateSeriesToMPP( A : ttemplate; var MPP : tmpp ) : boolean;
var i : integer;
begin
 result := false;
 
// if not assigned( vtsp ) then exit;

 if not assigned( A )    then
 begin
  showmessage('Error in TemplateSeriesToMPP: not assigned( A )');
  exit;
 end;

 finalize( mpp );
 
//with vtsp do
 for i := 0 to high( A ) do
  AddSeriesToMPP( bp[ A[ i, 0 ]]^.b_ser, MPP );

 result := true;
end;

function TemplatePointMatcher( A : ttemplate; var s : Toccsmat ) : boolean;
var i, j, k, d1, d2, d, n : integer; mpp : tmpp; ix : tintegerdynarray;
found : boolean;
begin

result := false;

if not TemplateSeriesToMPP( A, MPP ) then exit;

finalize( ix );
finalize( s );
setlength( ix, length( mpp ));

n := 0;
try
  while ix[ 0 ] <= high( mpp[ 0 ] ) do
  begin

    setlength( s, length( s ) +1 );
    setlength( s[ high( s ) ], length( MPP ));

    for k := 0 to high( mpp )-1 do
    begin

      i := ix[ k ];
      j := ix[ k+1 ];

      d1 := A[ k,   1 ];
      d2 := A[ k, 2 ];

      // here after rather like Distan but wth a lower limit d1 also

      found := false;
      while (i <= high( mpp[ k ] )) and ( j <= high( mpp[ k+1 ])) and (found = false ) do
      begin
         d := mpp[ k+1, j ] - mpp[ k, i ];
         if d > d2
          then inc( i )
          else if d < d1
          then inc( j )
          else if ( d >= d1 ) and ( d <= d2 ) then
          begin
            s[ n, k   ] := mpp[ k,   i ];
            s[ n, k+1 ] := mpp[ k+1, j ];
            found := true;
            ix[ k   ] := i;
            ix[ k+1 ] := j;
          end;
       end;
    end;


   inc( ix[ 0 ] ); 
   inc( n );

   end;
 except
  showmessage('Error in TemplatePointMatcher');
  exit;
 end;
result := true;
end;

function Decompose( id : integer ) : integer ;
begin
result := 0;
if not assigned( haschildren ) then exit;

end;


function DoubleDynStatsToChart( f : TextendedOfConst; chart : tchart; x : tdoubledyndynarr ) : boolean;
var i, j : integer;
begin
result := false;
//if not assigned( vtsp ) then exit;

with {vtsp,} chart do
begin

 for i := 0 to seriescount-1 do series[i].Clear;

 for i := 0 to high( x ) do
  for j := 0 to {high( x[i] )} 2 do
   if j < seriescount then
   begin
    if  x[ i, j ] > 0 then series[j].addxy( i, log10( x[ i, j ] ));
   end;
   
end;
result := true;
end;

end.
