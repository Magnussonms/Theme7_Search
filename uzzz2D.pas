unit uzzz2D;

interface

uses utypes, types;

type

Tarr = array[ 0..1 ] of integer;

//procedure run;

function  Initzzz2D: boolean;

function StoreMat( i, j : integer; v : single ) : boolean;

Function  GetMat( i, j : integer ) : single;

//------------------------------------------------------

function ExtendedToSingle( v : extended ) : double;
{function PtoInt( v : extended ) : integer;
function InttoP( v : integer ) : extended;
function fij( i, j : integer; var fi, fj : integer ) : boolean;}

var

  nStoreMat, ngetMat : integer;

  xM  : T2Dsingledynarr; //T2ddoubledynarr;

  cxy, fcxy : tmpp;

implementation
uses udirectorytools, udatamodule, dialogs, sysutils, math, udyntools,
ubintest2011, udynlists, uvariables, usearchparameters, tdbdataset, classes, FireDAC.Comp.Client, Data.DB;

function ConnectionTableExists(const Conn: TFDCustomConnection; const TableName: string): Boolean;
var
  names: TStringList;
begin
  names := TStringList.Create;
  try
    Conn.GetTableNames('', '', TableName, names);
    Result := names.Count > 0;
  finally
    names.Free;
  end;
end;

Function GetMat( i, j : integer ) : single;
var fi, fj : integer;
begin
result := 0;
try

// inc( ngetmat );

 if i > high( fcxy[ 0 ] ) then exit;
 if j > high( fcxy[ 1 ] ) then exit;

 if fcxy[ 0, i ] = -1 then exit;
 if fcxy[ 1, j ] = -1 then exit;

 if ( fcxy[ 0, i ] > high( xM )) or ( fcxy[ 1, j ] > high( xM[ 0 ] )) then exit;

 result := xM[ fcxy[ 0, i ], fcxy[ 1, j ] ];

except
 {showmessage('GetMat: Error  i, j, ngetmat =' + inttostr( i ) +
             ', ' + inttostr( j ) + ', ' + inttostr( ngetmat ));}
 exit;
end;
end;

function StoreMat( i, j : integer; v : single ) : boolean;
var fi, fj : integer; new : boolean; dummy : double;
begin
result := false;
try

 inc( nStoreMat );

 if not AddIfNewInd( cxy[ 0 ], i, fi, new )   then exit;
      if new then
      begin
       if not setintegerlist( fcxy[ 0 ], i, fi ) then exit;
       setlength( xm, length( xm ) + 1, length( xm[ 0 ] ));
      end;

    if not AddIfNewInd( cxy[ 1 ], j, fj, new )   then exit;
      if new then
      begin
       if not setintegerlist( fcxy[ 1 ], j, fj ) then exit;
       setlength( xm, length( xm ), length( xm[ 0 ] ) + 1 );
      end;

 xm[ fcxy[ 0, i ], fcxy[ 1, j ] ] := v;

 if GetMat( i, j ) <> v then
 begin
  showmessage('StoreMat: GetMat( i, j ) <> v');
  exit;
 end;

except
 showmessage('StoreMat error');
 exit;
end;
result := true;
end;

//-----------------------------------------------------------

function ExtendedToSingle( v : extended ) : double;
begin
  if v < minsingle
  then result := minsingle
  else
   if v > maxsingle then
    result := maxsingle
    else result := v;
end;

{

function fij( i, j : integer; var fi, fj : integer ) : boolean;
begin
result := false;

 fi := -1;
 fj := -1;

 if i > high( y[ 0 ] ) then exit;
 if j > high( y[ 1 ] ) then exit;

 fi := y[ 0, i ];
 fj := y[ 1, j ];

result := true;
end; }

function PtoWord( v : extended ) : word;
begin
 if v >= mindouble
  then result := round( v * maxword )
  else result := 0;
end;

function WordtoP( v : word ) : extended;
begin
 result := v / maxword;
end;

function Initzzz2D: boolean;
var
  i: Integer;
  j: Integer;
begin
result := false;
try

if not Inittmpp(  cxy,  0 )  then exit;
if not Inittmpp( fcxy, -1 ) then exit;
finalize( cxy );
finalize( fcxy );

setlength(  cxy, 2 );
setlength( fcxy, 2 );

for i := 0 to high( fcxy )do
 setlength( fcxy[ i ], 10000 );

for i := 0 to high( fcxy )do
 for j := 0 to high( fcxy[ i ] ) do
  fcxy[ i, j ] := -1;


nstoremat := 0;
zntests   := 0;
xnskip    := 0;

finalize( xm );
setlength( xm, 1, 1 );

except
 exit
end;
result := true;
end;

function SavexM : boolean;
var i, j :integer; olddir : string; xx : Tvariantdynarray;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not setsysdir then exit;

  if not SearchParamTable2Arr( xx ) then exit;

  with dm.worktable do
  begin

   close;
   Connection := dm.FDConnection1;
   tablename    := 't' + floattostr( xx[ 2 ] );

   if ConnectionTableExists(Connection, tablename) then
     Connection.ExecSQL('DROP TABLE ' + tablename);

   FieldDefs.Clear;
   IndexDefs.Clear;
   FieldDefs.Add( 'N', ftInteger, 0, true );
   FieldDefs.Add( 'k', ftInteger, 0, true );
   FieldDefs.Add( 'p', ftFloat,   0, true );

   CreateTable;
   Open;

   for I := 0 to high( xm ) do
     for j := 0 to high( xm[ 0 ] ) do
     if xm[ i, j ] < 0. then
      appendrecord( [ i, j, xM[ i, j ] ] );

   close;

  end;

 finally
  setcurrentdir( olddir );
 end;

except
 exit
end;
result := true;
end;

function ReadxM : boolean;
var i, j, v, ind :integer; olddir : string; xx : Tvariantdynarray;
values : array of tvarrec;
begin
result := false;
try
 try

  olddir := getcurrentdir;

  if not setsysdir then exit;

  if not SearchParamTable2Arr( xx ) then exit;

  setlength( values, 3 );

  with dm.worktable do
  begin

   close;
    Connection := dm.FDConnection1;
    tablename    := 't' + floattostr( xx[ 2 ] );
    if not ConnectionTableExists(Connection, tablename) then exit;

    Open;

   finalize( cxy );
   setlength( cxy, 2);

   setlength( fcxy, 2 );
   setlength( fcxy[ 0 ], 10000 );
   setlength( fcxy[ 1 ], 10000 );

   setlength( xm, 1, 1 );

   first;
   while not eof do
   begin
     storemat( fieldbyname('n').asinteger,
               fieldbyname('k').asinteger,
               fieldbyname('p').asfloat );
    next;
   end;

   close;

  end;

 finally
  setcurrentdir( olddir );
 end;

except
 exit
end;
result := true;
end;

(*
procedure Run;
var na, nb, nab, T, len : integer;
  p: extended;
  I, j, k: Integer;
  ww : Tarr;
  e : integer;
begin
randomize;

T := 100000;

if not InitZZZ2D then exit;

for i := 0 to 99999 do  //Na
begin

      na := 2 + random( 200 );

      nb := 2 + random( 200 );

      nab := random( min( na, nb ));

      len := random( T div 2 );

      MatTest2011( na, nab, 1. - intpower(( T-nb)/T, len ), 0.005 );
end;

showmessage('ntests, nretrive, nStoreMat, count = ' + inttostr( zntests ) + ',  ' +
  inttostr( nStoreMat ) + ',  ' + inttostr( xnskip ));

showmessage(inttostr( length( cxy[ 0 ] )) + ',   ' +
            inttostr( length( cxy[ 1 ] )) + ',   ' +
            inttostr( length( cxy[ 2 ] )));

showmessage(inttostr( length( fcxy[ 0 ] )) + ',   ' +
            inttostr( length( fcxy[ 1 ] )) + ',   ' +
            inttostr( length( fcxy[ 2 ] )));


finalize( xm );
end;
*)




end.
