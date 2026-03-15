unit uvideotools;
// independent

interface

function SetSourceTablePath( sourcepath : string ): boolean;

function GetSourceTablePath( var sourcepath : string ) : boolean;

function SetBaseSourceName( filename : string ): boolean;

function GetBaseSourcePath( var sourcepath : string ) : boolean;

function BasicUnits2Frames( framespersec, timeinbasicunits, timecoderes : extended ) : integer;

function SourceTable2Base : boolean;

implementation
uses Data.DB, Classes, dialogs, udatamodule, SysUtils, utypes;

function SourceTable2Base : boolean;
var i : integer;  s : string; saveplace : tbookmark;
begin
result := false;
//showmessage('Start of SourceTable2Base');
with dm.sourcetable do
begin
  Close;
  Connection := dm.FDConnection1;
  TableName  := 'sourcetable';
  if not ConnectionTableExists(dm.FDConnection1, TableName) then Exit;
  Open;
  if IsEmpty then Exit;
 try
   if (not dm.basetable.active) or dm.basetable.IsEmpty then exit;
   dm.basetable.DisableControls;
   saveplace := dm.BaseTable.GetBookmark;
   while not eof do
    begin
     s := fieldbyname( 'dataname' ).AsString;
     s := trim( lowercase( s ));
     if dm.BaseTable.locate( 'DATANAME', s, [locaseinsensitive] ) then
     begin
      dm.basetable.Edit;
      dm.basetable.FieldByName('source').AsString := fieldbyname( 'source' ).AsString
     end;
     next;
   end;
  finally
   with dm.basetable do
    if not isempty then gotobookmark( saveplace );
   dm.basetable.EnableControls;
  end;
//showmessage('End of SourceTable2Base');  
end;

with dm.basetable do
if state in [dsedit, dsinsert] then
begin
 post;
 edit;
end; 

result := true;
end;


function GetSourceTablePath( var sourcepath : string ) : boolean;
var dname : string;
begin
result := false;

if not dm.basetable.active then exit;
if dm.BaseTable.IsEmpty then exit;

dname := dm.basetable.Fieldbyname('dataname').AsString;

with dm.sourcetable do
begin
  Connection := dm.FDConnection1;
  TableName  := 'sourcetable';
  if not ConnectionTableExists(dm.FDConnection1, TableName) then Exit;
  if not Active then Open;

 if locate( 'dataname', dname, [ locaseinsensitive ] ) then
 begin
   sourcepath := fieldbyname('source').AsString ;
   result     := fileexists( sourcepath ) ;
 end;

end;  
end;

function SetSourceTablePath( sourcepath : string ): boolean;
var dname : string;
begin

result := false;

if not dm.basetable.active then exit;

dname := dm.basetable.Fieldbyname('dataname').AsString;

with dm.sourcetable do
begin
  Connection := dm.FDConnection1;
  TableName  := 'sourcetable';
  if not ConnectionTableExists(dm.FDConnection1, TableName) then
 begin
  with fielddefs do
  begin
    add( 'dataname', ftstring, 128, false );
    add( 'source',   ftstring, 255, false );
  end;
  CreateTable;
 end;

  if not Active then Open;

 if locate( 'dataname', dname, [ locaseinsensitive ] ) then
 begin
   edit;
   fieldbyname('source').AsString := sourcepath;
 end
 else appendrecord([ dname, sourcepath ]);

 if state in [ dsedit, dsinsert] then post;

result := true;

end;
end;

function BasicUnits2Frames( framespersec, timeinbasicunits, timecoderes :  extended ) : integer;
var t, sec, d, f : integer;
begin
 t   :=  round( timeinbasicunits ) ;
 sec := round( t * timecodeRes );
 d   := t - round( sec / timecodeRes );
 f   := round( framesPerSec * sec );
 f   := f + round( framesPerSec * ( d * timecodeRes ));
 result :=f;
end;

function SetBaseSourceName( filename : string ): boolean;
var i : integer; list : tstringlist;
begin
result := false;
with dm.basetable do
 if active and ( not isempty ) then
 begin
     list := tstringlist.create;
     getfieldnames( list );
     if list.indexof( 'Source' ) > -1 then
      if length( name ) > fieldbyname('source').Size
      then showmessage( filename + ' This File Name/Path is Too Long, Maximum is ' + inttostr( fieldbyname('source').Size))
      else
      begin
       edit;
       fieldbyname( 'Source' ).AsString :=  filename;
       result := true;
      end;
      freeandnil( list );
 end;
end;


function GetBaseSourcePath( var sourcepath : string ) : boolean;
var s : string; list : tstringlist;
begin
result := false;

try
 try

   list := tstringlist.create;

   with dm.BaseTable do
   begin
     if not active then open;

     getfieldnames( list );

     if list.indexof( 'Source' ) > -1
      then s := fieldbyname( 'Source').AsString;

     sourcepath := trim(s);
     if fileexists( s ) then result := true;

  end;
  finally
   freeandnil( list );
  end;

except
  exit;
end;
result := true;
end;


end.
