unit uvarianttools;

interface

uses utypes, Classes, SysUtils  ;

function TextToVariantArray( var tx : text; var varr : Tvarr )  : boolean;

function FileToVariantArray( filnam : string; var varr : Tvarr ): boolean;

function VariantArrayToFile( filnam : string; varr : Tvarr )    : boolean;

implementation
uses dialogs, db,  TdbDataSet, TdbTypes;

function TextToVariantArray( var tx : text; var varr : Tvarr ): boolean;
var i : integer;  s : string;
begin
result := false;

 i := 0;
 while not eof( tx ) do
 begin
  if i > high( varr ) then setlength( varr, length( varr ) +1 );
  try
   readln( s );
   except
    exit;
   end;
  varr[ i ] := s;
 end;

result := true;
end;

function FileToVariantArray( filnam : string; var varr : Tvarr ): boolean;
var i : integer;
list : Tstringlist;
begin
result := false;

try

 list := tstringlist.Create;
 list.loadfromFile( filnam );

 finalize( varr );
 setlength( varr, list.count );

 for i := 0 to list.count-1 do
   varr[ i ] := list[ i ];

finally

 freeandnil( list );

end;

result := true;
end;

function VariantArrayToFile( filnam : string; varr : Tvarr ): boolean;
var i : integer;
list : Tstringlist;
begin
result := false;

try

 list := tstringlist.Create;

 for i := 0 to list.count-1 do
   list.Add( varr[ i ] );

 list.SaveToFile( filnam );

finally

 freeandnil( list );

end;

result := true;
end;


function VariantArrayToFields( varr : Tvarr; table : Ttdbtable; istart : integer ): boolean;
var i : integer;
begin
result := false;

try

 with table do
 begin
  if not active then exit;
  edit;
  for i := 0 to high( varr ) do
  begin
    fields[ istart + i ].value :=  varr[ i ];
  end;
 end;

except

 showmessage('VariantArrayToFields: exception error');
 exit;

end;

result := true;
end;



end.
