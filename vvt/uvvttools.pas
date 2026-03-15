unit uvvttools;
// independent

interface

uses Classes, tdbdataset, utypes, types;

function VarVal2ItemsList( list : tstrings ): boolean;

function VvtSetLetterStart : boolean;

function CheckVVT_VVT( inlist : tstrings; var outlist : tstringlist ): boolean;

function CheckVvtFile : boolean;

//function UpItemsIdsDir: boolean;

//function HasExtendedValues : boolean;

//function GetExtendedVvtFirstLast( firstlist, lastlist : tstringlist ) : boolean;

//function GetExtendedVvtValues( outlist : tstringlist ) : boolean;

//function IsBeginEndVVT : boolean;

//function CreateRDT : boolean;

//function IsCompatibleRdtAndVvt : boolean;

//function VVTtableExists : boolean;

//function CheckVVTclassNames : boolean;

//function upVVTvarvaldir : boolean;

function Get_b_e_index : integer;

//procedure UseSubstitutes;
//procedure UseInitial;

function GetVVTItem( icol, irow : integer ): string;

function NClassesAndItemsOfEventTypesList( dname : string; var nclasses, nitems, nnevents : integer ): boolean;

implementation
uses uio24, umystatsandstrings, db, utabletoolsmixed, dialogs, ustringlist, udatamodule, uvariables,
uxbintree,
SysUtils, umictoolsnew, urawdata, udynlists, udirectorytools, idglobal,
udstring;

function VvtSetLetterStart : boolean;
var list : tstringlist;
begin
result := false;
try
 try

  list := tstringlist.create;

  list.loadfromfile( 'vvt.vvt' );

  if not VVT_NumberStartFix( list ) then exit;

  list.savetofile( 'vvt.vvt' );

 finally
  freeandnil( list );
 end;
except
 exit
end;
result := true;
end;


function CheckVVT_VVT( inlist : tstrings; var outlist : tstringlist ): boolean;
var i, j :integer; s, w : string; errlist : tstringlist; ch : char;
begin
result := false;
try
 try

   for i := 0 to inList.Count - 1 do
    if length( trim( inlist[i] ) ) > maxitemlength then
    begin
      showmessage('Fatal Error: String ' + trim( inlist[i] ) + ' in vvt.vvt is too long. Maximum length is ' + inttostr( maxitemlength ) + ' characters.');
      exit;
    end;

   errlist := tstringlist.Create;
   for i := 0 to inList.Count - 1 do
    begin
     s := inlist[ i ];

     errlist.Clear;
     if s <> '' then
     begin

      //isvar := ( s[1] = ' ' ) or ( s[ 1 ] = tab );

      w := trim( s );

      if not ( w[1] in [ 'a'..'z', 'A'..'Z' ] ) then
       errlist.add('Error in: "' + s + '" a string must begin with a letter -- not a special character.');

      for j := 1 to length( s ) do
        if not ( s[ j ] in [ ' ', tab, '0'..'9', 'a'..'z', 'A'..'Z', '_' ] ) then
          errlist.Add( s[ j ] );

      if errlist.Count > 0 then
        begin
         outlist.Add( 'Error(s) in Line: ' + s + ' :');
         for j := 0 to errList.Count - 1 do
         begin
          ch := errlist[j][1];
          outlist.Add( 'Illegal character: "' + errlist[ j ] + '"  ANSI number code=' + inttostr( ord( ch )));
         end;
        end;

      end;
    end;

  if outlist.Count > 0 then exit;

 finally
  freeandnil( errlist );
 end;
except
 exit
end;
result := true;
end;


function CheckVvtFile : boolean;
var xlist, outlist : tstringlist; found : boolean; xpath, olddir : string;
begin
result := false;
try
  try

    olddir := getcurrentdir;
    setprojectdir;
    if not fileexists( 'vvt.vvt' ) then
    begin
     showmessage('Note: The VVT.VVT file must be stored in the project directory.');
     exit;
    end;

   xlist   := tstringlist.create;
   outlist := tstringlist.create;

   xlist.loadfromfile( 'vvt.vvt' );

   outlist.clear;
   if not CheckVVT_VVT( xlist, outlist ) then
   begin
    outlist.savetofile( addbackslashs( xpath ) + 'illegalcharsinvvtvvt.txt' );
    showmessage('Fatal Error in vvt.vvt.');
    showmessage('See file nonalphanumerical.txt stored in file ' + addbackslashs( xpath ) + 'nonalphanumerical.txt');
   end ;

finally
  freeandnil( xlist );
  freeandnil( outlist );
  setcurrentdir( olddir );
end;
except
 exit
end;
result := true;
end;

(*
  function UpItemsIdsDir: boolean;
  var i, j, k, w :integer; list : tstringlist;
  begin
  result := false;
  try
   try

    finalize( itemsidsdir );

    list := tstringlist.create;

    setlength( itemsidsdir, nprim+1 );

    for i := 1 to nprim do
    begin

     //extracttokenss( eventtypelist[ i-1 ], ',', '"', false, list );

     String2list( eventtypelist[ i-1 ], ',', list, false); // Berlin

     for j := 0 to List.Count - 1 do
      begin

        k := vvtitemslist.indexof( list[ j ] );

        if k = -1 then exit;

        if not AddToIntegerDynLists( itemsidsdir, k, i, true ) then exit;

        for w := 0 to high( IdsInPatsDir[ i ] ) do
           if not AddToIntegerDynLists( itemsidsdir, k, IdsInPatsDir[ i, w ], true ) then exit;

      end;

    end;

   finally
     freeandnil( list );
   end;
  except
   exit
  end;
  result := true;
  end;

*)
{function HasExtendedValues : boolean;
var outlist : tstringlist;
begin
result := false;
try
try

 outlist := tstringlist.Create;

 if not GetExtendedVvtValues( outlist ) then exit;

result := outlist.Count > 0;
finally
 freeandnil( outlist );
end;
except
 exit;
 result := false;
end;
end;}
{
function GetExtendedVvtFirstLast( firstlist, lastlist : tstringlist ) : boolean;
var i : integer; outlist : tstringlist; a, b : string;
begin
 result := false;
 firstlist.clear;
 lastlist.clear;
 outlist := tstringlist.Create;
 if not GetExtendedVvtValues( outlist ) then exit;

 if outlist.count > 0 then
 for i := 0 to outlist.count-1 do
 begin
  GetOtherString( outlist[i], '=', a, b );
  firstlist.Add( a );
  lastlist.Add( b );
 end;
 freeandnil( outlist );
 result := true;
end;

function GetExtendedVvtValues( outlist : tstringlist ) : boolean;
var i : integer; list : tstringlist;
begin
result := false;
try
  try
   list := tstringlist.Create;
   if not TableStringValues2List( dm.VVT, list ) then exit;
   if not GetMarkedValues( list, outlist, '=' )  then exit;
  finally
   freeandnil( list );
  end;
except
 exit;
end;
result := outlist.Count > 0;
end;
}

{function IsBeginEndVVT : boolean;
var list : tstringlist;
begin
try
  result := vvtclassnames.IndexOf( 'b_e' ) > -1;
except
 exit
end;
end;}

(*function CreateRDTfielddefs( rdtfielddefs : Ttdbfielddefs ):  boolean;
var i : integer ;
begin
result := false;
//if not dm.vvt.Active then exit;
try
  with rdtfielddefs do
  begin
   clear;
   add( 'DataName',   dtString,  maxdatanamelength, false );
   add( 'Time',       dtInteger,  0, false );
   add( 'Event',      dtString,  maxeventlength, false );
  end;

  // No variable in vvt can have any of the above reserved rdt field names:
//  if not CheckVVTclassNames then exit;

  for i := 0 to vvtclassnames.count-1 do
   begin
    rdtfielddefs.add( vvtclassnames[ i ], dtstring, 80 {fields[i].size}, false );
   end;

  setlength( rdtfieldsarr, rdtfielddefs.count );

except
 exit;
end;
 result := true;
end;
*)

{
function CreateRDT : boolean;
var i : longint; s : string; list : tstringlist;
begin
result := false;

  if fileexists( 'vvt.net' ) then deletefile( 'vvt.net' );
  if fileexists( 'rdt.net' ) then deletefile( 'rdt.net' );
  if fileexists( addbackslashs( projectpath )      + SelectedVarsFileName )
     then deletefile( addbackslashs( projectpath ) + SelectedVarsFileName );

if not dm.vvt.active then exit;

try

  with dm.rdt do
  begin

    close;

    databasename := syspath;
    tablename    := 'Rdt';

    if exists
      then deletetable;

    if not CreateRDTfielddefs( FieldDefstdb ) then exit;

    indexname := '';

    with indexdefs do
    begin

     Clear;
     add('rdt_index', 'dataname;time;event', [ ixcaseinsensitive, ixprimary ] );

    end;

    createtable;

    indexname := 'rdt_index';

    open;

   end;

except
  exit;
end;

result := true;
end;


function IsCompatibleRdtAndVvt : boolean;
var i : integer;
begin
result := false;
try
 if dm.VVT.active and dm.RDT.active then
 begin
  for i := 0 to dm.vvt.FieldCount-1 do
   if dm.VVT.Fields[i].FieldName <> dm.RDT.Fields[i+3].FieldName then exit;
 end;
except
 exit
end;
result := true;
end;
}
(*

function CheckVVTclassNames : boolean;
var i : integer; rdtnames, fnames : tstringlist; hurtname : string;
begin
result := false;
try

  if not dm.vvt.Active then exit;

  fnames := Tstringlist.create;
  dm.VVT.GetFieldNames( fnames );
  if fnames.count < 1 then exit;

  lowercaselist( fnames );

  rdtnames := Tstringlist.create;
  with rdtnames do
  begin
   add('DataName');
   add('Time');
   add('Event');
  end;

  for i := 0 to rdtnames.Count-1 do
  if fnames.IndexOf( rdtnames[i] ) <> -1 then
  begin
   showmessage('Fatal Error: Illegal variable (class) name in category table=' + rdtnames[i]);
   showmessage('Fatal Error: Class names: Dataname, Time and Event are reserved for the Raw Data Table');
   exit;
  end;

{ if not FirstCharsAreAlphaNumeric(  dm.vvt, hurtname )then
 begin
   Showmessage('Fatal Error: variable names in category table must begin with a letter. Error name=' + hurtname );
   exit;
 end;}

except
  exit
end;
result := true;
end;


function VVTtableExists : boolean;
begin
with dm.VVT do
begin
result := true;
if active then exit;

   if not active then
   begin
    databasename :=  projectpath;
    tablename    := 'vvt.dat';
    if exists then exit;
   end;

result := false;

 end;
end;
*)

function VarVal2ItemsList( list : tstrings ): boolean;
var i, j :integer;
begin
result := false;
try

  list.Clear;

  for i := 0 to High( varvaldir ) do
   if varvaldir[ i ].count > 0  then
    for j := 0 to varvaldir[ i ].count-1 do
     if pos( varvaldir[ i ][ j ], ':&*' ) = 0 then
      list.add( varvaldir[ i ][ j ] );

except
 exit
end;
result := true;
end;

(*
function upVVTvarvaldir : boolean;
var i, ix : integer;  s : string;
begin
result := false;
try

if not dm.vvt.active then exit;
if dm.vvt.IsEmpty then
begin
 result := true;
 exit;
end;

if assigned( varvaldir ) then
begin
 for i := 0 to high( varvaldir ) do freeandnil( varvaldir[ i ] );
 finalize( varvaldir );
end;

setlength( varvaldir, dm.vvt.FieldCount );
for i := 0 to high( varvaldir ) do varvaldir[i] := tstringlist.create;

with dm.vvt do
begin
 try
  disablecontrols;
  first;
  while not eof do
  begin

    for i := 0 to fieldcount-1 do
    begin
     s := fields[i].AsString;
     ix := pos('=', s );
     if ix > 0 then s := copy( s, 1, ix-1 );
     if trim( s ) <> '' then varvaldir[ i ].add( s );
    end;

    next;
  end;

 finally
  enablecontrols;
 end;
end;
except
 exit
end;
result := true;
end;
*)

function Get_b_e_index : integer;
begin
result := vvtclassnames.IndexOf( 'b_e' );
end;

{
procedure UseSubstitutes;
begin
 showmessage('In usesubstitutes; should never be activated');

 b_treeroot  := p_substitutes;

 substitutesonly := true;

 upVVTvarvaldir;

end;
}

function GetVVTItem( icol, irow : integer ): string;
var i : integer;
begin
 result := varvaldir[ icol{-1} ] [ irow -1 ] ;
end;

function NClassesAndItemsOfEventTypesList( dname : string; var nclasses, nitems, nnevents : integer ): boolean;
var i, j, ix, jx, indx : integer;  s, substitute : string;
wlist : Tstringlist;
classlist, itemslist : tintegerdynarray;
begin
result := false;

if not assigned( vbinVVT ) then exit;

finalize( classlist );
finalize( itemslist );
wlist := tstringlist.Create;

nclasses := 0;
nitems   := 0;

with dm.ETcountsTable do
begin
 try

  if not active then exit;
  if isempty then exit; //... //regarding concatenation error: the table is empty

  filtered := false;
  filter := 'dataname = ' + quotedstr( dname );
  filtered := true;

  if recordcount < 1 then exit;

  nnevents := 0;
  first;
  while not eof do
  begin

      inc( nnevents, fieldbyname('n').AsInteger );

      with vbinVVT do
      begin
       s := trim( fieldbyname('eventtype').AsString );

       //extracttokenss( s, ',' , '"', true, wlist );

       string2list( s, ',' , wlist, false); // Berlin

       for j := 0 to wlist.count-1 do
         if DoubleGetIndexes( B_treeroot, wlist[j], ix, jx, indx, substitute ) then
         begin
           addintifnew( classlist, ix );
           addintifnew( itemslist, indx );
         end;

      end;

     next;

  end;

 finally
  filtered := false;
 end;

end;

nclasses := length( classlist );
nitems   := length( itemslist );

finalize( classlist );
finalize( itemslist );
freeandnil( wlist );

result := true;
end;


initialization

finalization

   if assigned( varvaldir )
     then finalize( varvaldir );

end.
