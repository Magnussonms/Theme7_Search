unit uindepvars;
// independent

interface

uses Classes;

 function CreateIndepVarsDatTable( varnames, datatypelist : Tstrings ) : boolean;

 function GetIndepVarNames ( list : tstrings ) : boolean;

 procedure GetIndepVarValues( inlist, valuelist : tstrings );

 procedure IndValues2IndepVars( dname : string; list : tstrings );

// function CreateIndepVarsDatTable( varnames, datatypelist : Tstrings ) : boolean;
// function AdIndepFieldsToBase: boolean;

var

  IndepVarList, indepvalueslist : Tstringlist;
//  Indepvartablename : string;

implementation
uses uvariables, TdbDataSet, variants, udbgridtools, udstring, idglobal, utabletoolsMixed,
udsmall, ustringlist, upromeminifile, SysUtils, udatamodule, db, Dialogs,
utypes;

function GetIndepVarNames ( list : tstrings ) : boolean;
begin
result := false;
try

  with dm.indepvarstable do
  begin

   if not active then
   begin
    showmessage( 'Independent variables table is not open');
    exit;
   end;

   if isempty then
   begin
    showmessage('Independent variables table is empty');
    exit;
   end;

   getfieldnames( list );
   list.Delete(0);

  end;

except
 exit;
end;
result := true;
end;

procedure GetIndepVarValues( inlist, valuelist : tstrings );
var copyit : boolean; i : integer; s : string;
begin
copyit := false;
valuelist.Clear;
// showmessage( 'count=' + inttostr( inlist.count ));
with inlist do
for i := 0 to inlist.count-1 do
begin
  s := inlist[ i ] ;
  if pos( '{indvar}', s ) > 0 then copyit := true
  else
  if copyit then
  begin
    if ( length(s) > 0 ) and ( s[1] = '{'  ) then
    begin
    // showmessage( 'count=' + inttostr( indepvalueslist.count ));
     exit;
    end;
    indepvalueslist.add( trim( s )) ;
   end;
 end;
end;

procedure IndValues2IndepVars( dname : string; list : tstrings );
var i : integer;
begin
with dm.IndepVarsTable do
begin
 if not active then
 begin
  Connection := dm.FDConnection1;
  tablename    := indepvartablename;
  if not exists then exit else open;
 end;

 //showmessage( 'count=' + inttostr( list.count ));

 if active then
 begin
  if not locate( 'dataname', dname, [ loCaseInsensitive ]) then
  begin
    append;
    fieldbyname('dataname').AsString := dname
  end;

  if locate( 'dataname', dname, [ loCaseInsensitive ]) then
  begin
     edit;
     for i := 0 to list.count-1 do
       fields[ 1 + i ].asstring := list[i];
   end;

   if state in [dsedit, dsinsert] then post;
  end;

 end;
end;

function CreateIndepVarsDatTable( varnames, datatypelist : Tstrings ) : boolean;
var j : integer; errorstring : string;
begin

 result := false;

   if not FixVarnames( varnames, errorstring ) then
   begin
    showmessage('Error in Independent Variable Names:' + errorstring );
    showmessage('No special characters, spaces or punctuation can be included in variable names (except underscore)');
    exit;
   end;

//   if fileexists( indepvartablename + '.net' ) then deletefile( indepvartablename + '.net' );
   if fileexists( indepvartablename + '.txt' ) then deletefile( indepvartablename + '.txt' );

   with dm.IndepVarsTable do
   begin
     close;
    Connection := dm.FDConnection1;
     tablename    := indepvartablename;
     if exists then deletetable;
     //if exists then renametable( indepvartablename + '.old' );
     fielddefs.Clear;
     with fielddefs do
     begin
      if lowercase( varnames[0] ) <> 'dataname' then
       add( 'dataname', ftstring, 64 , false );
      for j := 0 to varnames.count-1 do
      begin
        if datatypelist.count = 0
         then add( trim( varnames[ j ]), ftstring, 128 , false )
         else
         begin
             if datatypelist[j] = 'dtstring'  then
              add( varnames[j], ftstring, 128, false );
            if datatypelist[j] = ''          then
              add( varnames[j], ftstring, 128, false );

            if datatypelist[j] = 'dtinteger' then
              add( varnames[j], ftinteger,  0, false ) ;

            if datatypelist[j] = 'dtfloat'   then
              add( varnames[j], ftfloat,    0, false ) ;
        end;
       end;
      end;

      createtable;
      open;
   end;

  result := true ; //Dat2DelimFile( dm.IndepVarsTable, tab, true, indepvartablename + '.txt' );

end;

(*
function IndepVarValues2Base: boolean;
var indepvarslist : tstringlist;
dname, s : string; i : integer;
begin

result := false;

try

  with dm.BaseTable do
  begin 
   if not active then exit;
   if not dm.IndepVarsTable.active then
   begin
    result := true;
    exit;
   end;
   
   indepvarslist := tstringlist.create;
   dm.IndepVarsTable.getfieldnames( indepvarslist );
   lowercaselist( indepvarlist );

  {basefieldnames := tstringlist.create;
   getfieldnames( basefieldslist );
   lowercaselist( basefieldslist );}

   disablecontrols;
   first;
   while not eof do
   begin
      dname := fields[0].asstring;

      if dm.IndepVarsTable.Locate( 'dataname', dname, [locaseinsensitive] ) then
      begin
       edit;
       for i := 1 to dm.IndepVarsTable.fieldcount-1 do
       begin
         edit;
         s := lowercase( dm.IndepVarsTable.fields[i].fieldname );
         if basetablefieldnames.indexof( s ) > -1 then
         begin
          fieldbyname( s ).value := dm.IndepVarsTable.fieldbyname( s ).value;
          post;
          edit;
         end;
       end;
      end;
      next;
    end;

   if state in [dsedit, dsinsert] then
   begin
    post;
    edit;
   end;

   while controlsdisabled do enablecontrols;
   refresh;
  end;

finally

// if assigned( basefieldslist ) then freeandnil( basefieldslist );
 if assigned( indepvarslist ) then freeandnil( indepvarslist );

end;

result := true;

end;


function AdIndepFieldsToBase : boolean;
var i, j, k, colw : integer; s, errorstring : string; ok : boolean;
begin
result := false;

  if not dm.Basetable.Active then exit;

  if AllBfieldsInA( dm.basetable.fielddefs, dm.IndepVarsTable.FieldDefs ) then
  begin
    result := true;
    exit;
  end;

try

   if not AddExtraBFieldDefsToA( dm.basetable.fielddefs, dm.IndepVarsTable.FieldDefs ) then exit;

   if not AllBfieldsInA( dm.basetable.fielddefs, dm.IndepVarsTable.FieldDefs ) then exit;

   dm.BaseTable.AlterTable;

except
 exit;
end;

result := true;

end;   

function CreateIndepVarTable( list : tstrings; tabname : string) : boolean;
var i : integer;
begin
result := false;
with dm.IndepVarsTable do
begin
 close;
  Connection := dm.FDConnection1;
 tablename    := tabname;
 if exists then deletetable;

 if fileexists( changefileext( tablename, '.net' ))
  then deletefile( changefileext( tablename, '.net' ) );

 with fielddefs do
 begin
  clear;
  add( 'dataname', ftstring, maxdatanamelength, true );
  for i := 0 to list.count-1 do
   add( list[i], ftstring, 50, false );
 end;

 try
  createtable;
  open;
  close;
 except
  showmessage('Error creating Independent Variable table');
  exit;
 end;
 result := true;
end;

end;
*)

end.
