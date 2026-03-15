unit uaddproperties;

interface

uses Classes, SysUtils, utypes;

const

 incre = 500;

type

Taddprop = class

       function GetPropList( filename : string ) : boolean;
       procedure Data2PropData;
       function Larr2DataArr( LArr : teventdynarr ) : boolean;
       procedure AddWithProperties( rec : Trdtrec );


     private

      inlist, heads : Tstringlist;

      list : array of Tstringlist;

      data, propdata : array of TrdtRec;

      ndata, npropdata : integer;


end;

implementation

function Taddprop.GetPropList( filename : string ) : boolean;
var i, k : integer; x : string;
begin

result := false;

if not fileexists( filename ) then exit;
inlist := Tstringlist.Create;
inlist.loadfromfile( filename );

if inlist.count < 1 then exit;

for i := 0 to inlist.count-1 do
begin
 x := inlist[i];
 if trim(x) = '' then x := '';
 inlist[i] := lowercase( trim ( x ));
end;

setlength( list, incre );

k := -1;
for i := 0 to inlist.count-1 do
if inlist[i] <> '' then
 if inlist[i][1] <> ' ' then
 begin
   inc( k );
   list[ k ] := Tstringlist.create;
   if k+1 >= high( list ) then setlength( list, high(list ) + incre );
   list[ k ].Add( trim(inlist[i]));
   heads.add( trim(inlist[i]) );
 end
 else list[ k ].Add( trim( inlist[ i ]) );

result := k > 0;

end;

function Taddprop.Larr2DataArr( LArr : teventdynarr ) : boolean;
var i : integer; arec : Trdtrec;
begin

result := false;

if not assigned( Larr ) then exit;

npropdata := -1;
for i := 0 to high( larr ) do
begin
 if ndata+1 >= high( data ) then setlength( data, high( data ) + incre );
 AddWithProperties( larr[ i ] );
end;

end;

procedure Taddprop.AddWithProperties( rec : Trdtrec );
var j, m : integer;
begin
  if npropdata+1 >= high( propdata ) then setlength( propdata, high( propdata )+ incre );
  inc( npropdata );
  propdata[ npropdata ] := rec;

  j := heads.indexof( lowercase( rec.dataname ) );
  if j = -1 then  exit;

  for m := 1 to list[ j ].count-1 do
  begin
   if npropdata+1 >= high( propdata ) then setlength( propdata, high( propdata )+ incre );
   inc( npropdata );
   propdata[ npropdata ] := rec;
  end;
end;



procedure Taddprop.Data2PropData;
var i, j, m : integer;
begin

 setlength( data, incre );

//Read data into data[0..Ndata-1]

 npropdata := -1;
 for i := 0 to ndata-1 do
  AddWithProperties( data[ i ] );

end;  

end.
