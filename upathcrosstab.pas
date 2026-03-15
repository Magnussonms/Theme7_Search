unit upathcrosstab;
// independent

interface

uses types, utypes, vcltee.Chart;

type

Tpathcrosstab = class

  constructor Create( n, m : integer );
  destructor  Destroy; override;
  procedure   Increment( i, j, increment : integer );
  procedure   SetValue( i, j, value : integer );
  function    GetValue( i, j : integer ) : integer;
  procedure   GetMatMinMax;
  procedure   AddPath2CrossTab( sequence : TIntegerDynArray; incre : integer  );
  procedure   SymmetricAddPath2CrossTab( sequence : TIntegerDynArray; incre : integer );
  function    RelativeToMax( i, j : integer; base : integer ): integer;
  function    AllPaths2PathCrossMat : boolean;
  procedure   Mat2Chart( chart : tchart; base : integer ) ;

  private

   Mat : array of TIntegerDynArray;

  public

     xmin, xmax : integer;

end;

var vpathcrosstab : Tpathcrosstab;

implementation
uses uselbuftools, ubpfunctions, dialogs, uvisitcounts;

constructor Tpathcrosstab.Create( n, m : integer );
var i, j : integer;
begin
 inherited create;
 setlength( mat, n );
 for i := 0 to high( mat ) do
  setlength( mat[ i ], m );

 for i := 0 to high( mat ) do
  for j := 0 to high( mat[ i ] )do mat[ i, j ] := 0;
end;

destructor Tpathcrosstab.Destroy;
begin
 inherited destroy;
 finalize( mat );
end;

procedure  Tpathcrosstab.SetValue( i, j, value : integer );
begin
  inc( mat[ i, j ], value );
end;

procedure  Tpathcrosstab.Increment( i, j, increment : integer );
begin
  inc( mat[ i, j ], increment );
end;


function  Tpathcrosstab.GetValue( i, j : integer ) : integer;
begin
 result := mat[ i, j ];
end;


procedure Tpathcrosstab.Mat2Chart( chart : tchart; base : integer ) ;
var i, j, n, k : integer ; countarr : TIntegerDynArray;
begin
GetMatMinMax ;
chart.Series[0].Clear;
setlength( countarr, base+1 );
for i := 0 to high( countarr ) do countarr[i] := 0;

n := 0;
for i := 0 to high( mat ) do
 for j := 0 to high( mat[i] ) do
  if mat[ i, j ] > 0 then
  begin
     inc( countarr[ RelativeToMax( i, j, base ) ] );
     inc( n );
   end;

 k := 0;
 with chart do
 begin
  for i := 0 to high( countarr ) do
  begin
   series[0].AddXY( i+1, countarr[ i ] / n );
   inc( k, countarr[ i ] );
  end;
  if k <> n then
  begin
   //showmessage('k <> n');
   exit;
  end;
  update;
 end;
end;

procedure Tpathcrosstab.GetMatMinMax ;
var i, j : integer ;
begin
xmin := 9999999;
xmax := -xmin;
for i := 0 to high( mat ) do
 for j := 0 to high( mat[i] ) do
 if mat[ i, j ] > 0 then
 begin
  if mat[ i, j ] > xmax then xmax := mat[ i, j ];
  if mat[ i, j ] < xmin then xmin := mat[ i, j ];  
 end;
end;

procedure Tpathcrosstab.AddPath2CrossTab( sequence : TIntegerDynArray; incre : integer );
var i : integer;
begin
  for i := 0 to high( sequence )-1 do
   inc( mat[ sequence[i], sequence[ i+1 ] ], incre );
end;

procedure Tpathcrosstab.SymmetricAddPath2CrossTab( sequence : TIntegerDynArray; incre : integer );
var i : integer;
begin
  for i := 0 to high( sequence )-1 do
  begin
   inc( mat[ sequence[i], sequence[ i+1 ] ], incre );
   inc( mat[ sequence[ i+1 ], sequence[ i ] ], incre );   
  end;
end;

function Tpathcrosstab.RelativeToMax( i, j : integer; base : integer ): integer;
begin
  result := round( (mat[ i, j ] / xmax ) * base ) ;
end;

function Tpathcrosstab.AllPaths2PathCrossMat : boolean;
var i, id, nnn, nx : integer;  gridsequence : TIntegerDynArray;
begin
result := false;

if not assigned( vetvisits )     then exit;

 // vthegridclass.InitTheGridCounts;

 nnn := length( selectiondynintbuf );
 for i := 1 to nnn do
 begin
  id := GetPatOfIndex( i );
  vetvisits.CountSequence( id );
  vetvisits.GetIdNodeSequence( id, gridsequence );
  vpathcrosstab.AddPath2CrossTab( gridsequence, nofnode( id ) );
 end;

 vpathcrosstab.GetMatMinMax;

result := true;
end;


end.
