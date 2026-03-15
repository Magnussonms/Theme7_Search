unit udirtools;

interface

uses types, utypes, TdbDataSet, DB;

function UpIDsOfBpSers( be : byte; var x : tmpp ): boolean;

function UpIDsOfMHSsers( dname : string; table : ttdbtable; be : byte; var x : tmpp ): boolean; overload;
function UpIDsOfMHSsers( dname : string; table : TDataSet; be : byte; var x : tmpp ): boolean; overload;


implementation
uses ubpfunctions, urawdata, udynlists, uvariables, math, sysutils;

function UpIDsOfBpSers( be : byte; var x : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

 finalize( x );

 for I := 1 to nnodes do
  with bp[ i ]^ do
  begin

     if be = 0
      then j := b_ser
      else j := e_ser;

     if j >= length( x ) then
       setlength( x, j + 1 );

     if not addint( x[ j ], i )  then exit;

  end;

except
 exit
end;
result := true;
end;

function UpIDsOfMHSsers( dname : string; table : ttdbtable; be : byte; var x : tmpp ): boolean; overload;
var i, j :integer;
begin
result := false;
try

 finalize( x );

with table do
begin
 if not active then exit;
 try

   disablecontrols;
   filtered := false;
   filter   := 'dataname = ' + quotedstr( dname );
   filtered := true;

   while not eof do
   begin

      if fieldbyname('selected').AsBoolean then
      begin

        if be = 0
          then j := fieldbyname('b_ser').AsInteger
          else j := fieldbyname('e_ser').AsInteger;

        if j >= length( x ) then
           setlength( x, j + 1 );

        if not addint( x[ j ], fieldbyname('id').AsInteger ) then exit;

    end;

    next;

   end;
 finally
   enablecontrols;
   filtered := false;
 end;
end;

except
 exit
end;
result := true;
end;

function UpIDsOfMHSsers( dname : string; table : TDataSet; be : byte; var x : tmpp ): boolean; overload;
var j :integer;
begin
result := false;
try

 finalize( x );

with table do
begin
 if (table = nil) or (not Active) then exit;
 try

   DisableControls;
   Filtered := false;
   Filter   := 'dataname = ' + quotedstr( dname );
   Filtered := true;

   First;
   while not Eof do
   begin

      if FieldByName('selected').AsBoolean then
      begin

        if be = 0
          then j := FieldByName('b_ser').AsInteger
          else j := FieldByName('e_ser').AsInteger;

        if j >= length( x ) then
           setlength( x, j + 1 );

        if not addint( x[ j ], FieldByName('id').AsInteger ) then exit;

      end;

      Next;

   end;
 finally
   EnableControls;
   Filtered := false;
 end;
end;

except
 exit
end;
result := true;
end;



end.
