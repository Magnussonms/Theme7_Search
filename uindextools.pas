unit uindextools;
// independent

interface

uses tdbdataset, classes, db, windows;

function MyAddTableIndex( table : ttdbtable; nameofindex, indexfields : string ): boolean;

function GetIndexExists( table : ttdbtable; nameofindex : string; var doesexist : boolean ): boolean;

function DeleteIndexIfExists( table : ttdbtable; nameofindex : string ): boolean;     

implementation
uses sysutils, udatamodule;

function MyAddTableIndex( table : ttdbtable; nameofindex, indexfields : string ): boolean;
begin
result := false;
try

 if not DeleteIndexIfExists( table, nameofindex ) then exit;

 if table.IndexDefs.IndexOf(nameofindex) = -1 then
    table.IndexDefs.Add(nameofindex, indexfields, [ixcaseinsensitive, ixprimary]);

except
 exit
end;
result := true;
end;

function GetIndexExists( table : ttdbtable; nameofindex : string; var doesexist : boolean ): boolean;
var i :integer; list : tstringlist;
begin
result := false;
try

doesexist := false;
list := tstringlist.create;
with table do
begin

 //if not active then exit;
 if not exists then exit;

 Getindexnames( list );

 if list.count > 0 then
  for i := 0 to list.count-1 do
  begin
   if list[ i ] = nameofindex then
   begin
    doesexist := true;
    result := true;
    exit;
   end;
  end;
 end;
except
 exit
end;
result := true;
end;


function DeleteIndexIfExists( table : ttdbtable; nameofindex : string ): boolean;
var doesexist : boolean; s : string; olddir : string;
begin
result := false;

try

 olddir := getcurrentdir;

 if not GetIndexExists( table, nameofindex, doesexist ) then exit;

  with table do
  try

    indexname := '';

    if doesexist then
     deleteindex( nameofindex );

    setcurrentdir( databasename );

   { s := tablename + '!' + nameofindex + '.ind';
    if fileexists( s ) then
       deletefile( s );

    s := tablename + '!' + nameofindex + '.net';
    if fileexists( s ) then
       deletefile( s );

    s := tablename + '!' + nameofindex + '.mov';
    if fileexists( s ) then
       deletefile( s ); }

  finally
   setcurrentdir( olddir );
  end;

except
  exit
end;
result := true;
end;


end.
