unit ufasta;
// independent

interface

uses Classes, SysUtils, TdbDataSet;

function Fasta2ThemeTxt( fn : string; xstartpos, xstoppos : integer; var vvt : tstringlist ) : boolean;

function Fasta2VVTtable( filename : string; vvttable : ttdbtable ): boolean;

function Fasta2Larr( filename : string; delim : char ) : boolean;

procedure Fasta2SDF( filename : string );

implementation
uses dialogs, math, ustringlist, umystatsandstrings, udynsort, udynlists, uvariables, usortprocs,
db, utypes, TdbTypes;

function Fasta2ThemeTxt( fn : string; xstartpos, xstoppos : integer; var vvt : tstringlist ) : boolean;
var i, j, k, n : integer; f, q : tstringlist; s : string;
begin
result := false;
try

  f := tstringlist.Create;
  q := tstringlist.Create;

  if lowercase( extractfileext( fn ) ) <> '.fasta' then
  begin
    showmessage( 'Error: input file extension must be .fasta');
    exit;
  end;

  if not fileexists( fn ) then exit;

  f.LoadFromFile( fn );

  if f.Count = 0 then exit;

  q.Add( 'time' + #9 + 'event');
  q.Add( inttostr( xstartpos ) + #9 + ':' );
  k := 0;
  n := xstartpos-1;
  for I := 1 to f.count-1 do
  begin
    s := f[i];
    s := trim( s );
    for j := 1 to length( s ) do
    begin
      inc( k );

      if inrange( k, xstartpos, xstoppos ) then
      begin

        inc( n );
        q.Add( inttostr( n ) + #9 + s[ j ] );

        if vvt.indexof(  ' ' + s[ j ] ) = -1 then vvt.Add( ' ' + s[ j ]);

      end;

    end;

  end;
  q.Add( inttostr( n ) + #9 + '&' );

  q.savetofile( changefileext( fn, '.txt' ) );

except
 exit;
end;
result := true;
end;

function Fasta2VVTList( filename : string; w : Tstringlist; new : boolean ) : boolean;
var i, j, k, m : integer;  s, dirnam, dname : string; q : Tstringlist;
begin
result := false;
try
  if not fileexists( filename ) then exit;

  if not assigned( w ) then exit;

//  dirnam := extractfilepath( filename );

  q := Tstringlist.create;

  if new then
   w := Tstringlist.create;

  q.LoadFromFile( filename );

  if q.count < 1 then exit;

  k := 0;
  m := 0;

  w.add('Elements');

  for i := 0 to q.count-1 do
   if trim( q[i] ) <> '' then
   begin
    s := q[i];
    s := trim( s );
    if s[1] <> '>' then
    begin
     for j := 1 to length(s) do
     with w do
      if indexof( s[ j ] ) = -1 then add( s[ j ]);
    end;
   end;

//   w.SaveToFile( addbackslashs( dirnam) + 'vvt.vvt' );

except
 exit
end;
result := true;
end;

function Fasta2VVTtable( filename : string; vvttable : ttdbtable ): boolean;
var i : integer; outlist : tstringlist;
begin
result := false;
outlist := tstringlist.create;
Fasta2VVTlist( filename, outlist, true );
if outlist.count < 2 then exit;
with vvttable do
begin
  close;
  databasename := extractfilepath( filename );
  tablename    := 'vvt';
  if exists then delete;
  with fielddefstdb do
  begin
    clear;
    add( outlist[0], dtstring, 10, false );
  end;
  createtable;
  open;
  edit;
  for i := 1 to outlist.count-1 do appendrecord( [ outlist[i] ] );
  if state in [dsedit, dsinsert] then post;
end;
 freeandnil( outlist );
 result := true;
end;


procedure Fasta2List( filename : string; list_out : Tstrings );
var i, j, k, m : integer;  s, dname : string;
list_in : Tstringlist;
begin

dname   := justnameS( filename );

list_in := Tstringlist.create;

list_in.LoadFromFile( filename );

k := 0;
m := 0;
list_out.clear;
for i := 0 to list_in.count-1 do
if trim( list_in[i] ) <> '' then
begin
  s := list_in[i];
  if s[1] = '>' then
  begin
    if m > 0 then
    list_out.add( dname + ';' + inttostr(m-1) + ';' + '&');
    list_out.add( dname + ';' + inttostr(m) + ';' + ':')
   end
   else
   begin
     for j := 1 to length(s) do
     begin
        list_out.add( dname + ';' + inttostr(m) + ';' + s[j]);
        inc( m );
     end;
   end;
 end;
 list_out.add( dname + ';' + inttostr( m-1 ) + ';' + '&');
 list_in.Free;
end;

procedure Fasta2SDF( filename : string );
var list_out : tstringlist;
begin

 list_out := Tstringlist.create;

 Fasta2List( filename, list_out );

 list_out.SaveToFile( changefileext( filename, '.sdf' ) );

 list_out.Free;

end;

function List2FileLarr( dname : string; list : tstrings; delim : char ) : boolean;
var k, i, m : integer; arec : trdtrec;
lx : tstringlist;
begin
result := false;
try
 try

  lx := tstringlist.create;

  if Assigned( filedynrdt ) then finalize( filedynrdt );

  with arec do
  begin
   dataname := dname;
   event := '';
   Tim := -1;
  end;

  for i := 0 to high( filedynrdt ) do
     filedynrdt[ i ] := arec;

  k := -1;
  for i := 0 to list.count-1 do
  with arec do
  begin

    //ExtractTokensS( list[i], delim, '"', false, Lx );
    string2list( list[i], delim, Lx, false ); // Berlin
    event := ' ' + lx[2];
    if pos( ':', event ) > 0 then event := '  ' + trim( event );
    if pos( '&', event ) > 0 then event := trim( event );
    tim   := strtoint( lx[1] );

    addrdtrec( filedynrdt, arec );

  end;

  sortEventdynarr( filedynrdt, SortDname_T_Event );
//  if not LarrEvents2Columns( filelarr ) then exit;

finally
 lx.Free;
end;
except
 exit
end;
result := true;
end;


function Fasta2Larr( filename : string; delim : char ) : boolean;
var  s, dname : string;
list : Tstringlist;
begin

result := false;

  list := tstringlist.create;

  Fasta2List( filename, list );

//Add to RdtLarr

result :=  List2FileLarr( justnameS( filename ), list, delim );

  list.Free;

end;


end.
