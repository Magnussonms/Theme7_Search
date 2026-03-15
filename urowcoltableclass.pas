unit urowcoltableclass;

interface
uses dialogs, utypes, Classes, idglobal, types, grids;

Type

Trowcolclass = class

   constructor Create;

   destructor Destroy; override;

   function SetValue( rowname, colname : string; value : integer) : boolean;
   Function AddValue( rowname, colname : string; value : integer) : boolean;

   function Table2StringGrid( sg : tstringgrid ) : boolean;

   function RotateTable : boolean;

 public

  rownames,
  colnames  : tstringlist;
  
  table    : tdoublempp;

end;

implementation
uses SysUtils;


constructor Trowcolclass.Create;
begin
 inherited create;  
 rownames := tstringlist.create;
 colnames   := tstringlist.create;    
end;

destructor Trowcolclass.Destroy;
begin
 inherited destroy;   
 freeandnil( rownames );  
 freeandnil( colnames );
 finalize( table );
end;


Function Trowcolclass.AddValue( rowname, colname : string; value : integer) : boolean;
var i, j : integer;
begin
 result := false;

 try
  i := rownames.IndexOf( rowname );
  if i < 0 then
  begin
   rownames.Add( rowname );
   i := rownames.count-1;
  end;
  j := colnames.IndexOf( colname );

  if j < 0 then
  begin
   colnames.Add( colname );
   j := colnames.count-1;
  end;

  except
  showmessage( 'AddValue failed' );
  exit;
 end;

 try

  if length( table ) < colnames.Count then setlength( table, colnames.count, rownames.Count );

 except
  showmessage( 'AddValue failed' );
  exit;
 end;

 try

  if length( table[j] ) < rownames.Count then setlength( table[ j ], rownames.Count );

  table[ j, i ] :=  table[ j, i ] + value;

 except
  showmessage( 'AddValue failed' );
  exit;
 end;

 result := true;

end;


Function Trowcolclass.SetValue( rowname, colname : string; value : integer) : boolean;
var i, j : integer;
begin
 result := false;

 try
  i := rownames.IndexOf( rowname );
  if i < 0 then
  begin
   rownames.Add( rowname );
   i := rownames.count-1;
  end;
  j := colnames.IndexOf( colname );

  if j < 0 then
  begin
   colnames.Add( colname );
   j := colnames.count-1;
  end;

  except
  showmessage( 'AddValue failed' );
  exit;
 end;

 try

  if length( table ) < colnames.Count then setlength( table, colnames.count, rownames.Count );

 except
  showmessage( 'AddValue failed' );
  exit;
 end;

 try

  if length( table[j] ) < rownames.Count then setlength( table[ j ], rownames.Count ); 

  table[ j, i ] :=  value;

 except
  showmessage( 'AddValue failed' );
  exit;
 end;

 result := true;

end;



function Trowcolclass.Table2StringGrid( sg : tstringgrid ) : boolean;
var i, j : integer;
begin
 result := false;
 
 if rownames.count < 1 then exit;
 if colnames.count < 1 then exit;
 if not assigned( table ) then exit;

 with sg do
 begin

  colcount := colnames.Count+1;
  rowcount := rownames.count+1;

  for i := 0 to colnames.count-1 do cells[ i+1, 0 ] := colnames[ i ];

  for i := 0 to rownames.count-1 do cells[ 0, i+1 ] := rownames[ i ];   

  for i := 0 to high( table ) do
   if assigned( table[ i ] ) then
    for j := 0 to high( table[ i ] ) do
    begin
      cells[ i+1, j+1 ] :=  floattostr( table[ i, j ] );
    end;

 end;   

 result := true;
end;

function Trowcolclass.RotateTable : boolean;
var i, j : integer;  x : tstringlist;
temptable : tdoublempp;
begin
 result := false;

 if rownames.count < 1 then exit;
 if colnames.count < 1 then exit;
 if not assigned( table ) then exit;
 if not length( table ) = colnames.count then exit;

 setlength( temptable, length( table ), rownames.Count );

 for i := 0 to high( table ) do
  if assigned( table[ i ] ) then
   for j := 0 to high( table[ i ] ) do
   begin
      temptable[ i, j ] :=  table[ i, j ];
   end;

 x := tstringlist.create;
 x.Assign( rownames );
 rownames.Assign(colnames);
 colnames.Assign(x);

 setlength( table, colnames.count, rownames.count );

 for i := 0 to high( temptable ) do
  if assigned( temptable[ i ] ) then
   for j := 0 to high( temptable[ i ] ) do
   begin
      table[ j, i ] :=  temptable[ i, j ];
   end;

 freeandnil( x );
 finalize( temptable );
 result := true;
end;


end.
