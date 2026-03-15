unit ucnf;
// independent

interface

uses Classes, Dialogs, utypes;

//function Cnf2VVT( cnffilename : string ) : boolean;

implementation
uses upromeminifile, Variants, DB, SysUtils,
udatamodule, ustates, udstring, uindepvars, uvvtopening;

var N_subjects : integer;

procedure GetAllValues( cnflist : TStrings; sectionname, valuename : string; valuelist : tstrings);
var treat : boolean; i, j, k : integer; s, w, val, classname, state : string;
begin
classname := '_A';
treat := false;
//valuelist.clear;
i := 0;
while i <= cnflist.count-1 do
begin

  s := trim(lowercase( cnflist[i] ));

  if ( length(s) > 0 ) and treat then
  begin

    if (s[1] = '[') then exit;

    j := pos( 'class=', s );
    if j > 0 then
     classname := copy( s, pos( '=', s )+1, length( s ));

    if sectionname = 'behavioral elements' then
    begin
     j := pos( 'type=', s );
     if j > 0 then
     begin
      state := copy( s, pos( '=', s )+1, length( s ));
      w := val + '=' + state; //for debugging only      
      if state = 'state' then statelist.add( val );
     end;
    end; 

    j := pos( lowercase( valuename ) + '=', s );
    if j > 0 then
    begin
     val := copy( s, pos( '=', s )+1, length( s ));
     for k := 1 to length(val) do if val[k] = ' ' then val[k] := '_';

     valuelist.add( classname + '=' + val );
    end;
    //val := '';

  end;

  if lowercase( s ) = '[' + lowercase( sectionname ) + ']' then treat := true;

  inc(i);

end;
end;

procedure GetVVTClassNames( inlist, outlist : Tstrings );
var i : integer; s : string;
begin
outlist.clear;
for i := 0 to inlist.count-1 do
begin

  s := copy( inlist[i], 1, pos('=', inlist[i] ) -1 );

  if outlist.indexof( s ) = -1 then outlist.add( s );

end;
end;

function GetMaxRows( list : tstrings ) : integer;
var s : string; maxr, i, j : integer;
begin
 // result := -99;

  j := 1;
  s := copy( list[0], 1 , pos('=', list[0] )-1);
  maxr := -1;
  for i := 1 to list.count-1 do
    if copy( list[i], 1 , pos('=', list[i] )-1) = s then inc( j )
    else
    begin
      if j > maxr then maxr := j;
      j := 1 ;
      s := copy( list[i], 1 , pos('=', list[i] )-1)
    end;

  if maxr > j then result := maxr else result := j;
end;

(*
procedure AddB_Evalues2VVT;
var i, indx : integer;
begin
with dm.vvt do
 begin

  indx := -1;
  for i := 0 to fieldcount-1 do
   if lowercase( fields[i].FieldName ) = 'b_e' then indx := i;

   if indx > -1 then
   begin

    first;
    edit;
    fieldbyname( 'b_e' ).asstring := 'b';
    next;
    edit;
    fieldbyname( 'b_e' ).asstring := 'e';
  end;
 end;
end;


procedure AddValuesToVVT( vvlist : tstrings );
var i, j : integer; classnam, s2, val : string;
begin
//add in the values (items)
with dm.vvt do
begin
   first;
   classnam := copy( vvlist[0], 1, pos('=', vvlist[0])-1 ) + 'asdf';
   edit;
   for i := 0 to vvlist.Count-1 do
   begin
     s2 := copy( vvlist[i], 1, pos('=', vvlist[i])-1 );
     for j := 1 to length(s2) do if s2[j] = ' ' then s2[j] := '_';

     if classnam <> s2
      then first
      else next;

     classnam := copy( vvlist[i], 1, pos('=', vvlist[i])-1 );
     for j := 1 to length(classnam) do if classnam[j] = ' ' then classnam[j] := '_';

     val := copy( vvlist[i], pos('=', vvlist[i]) +1, length(vvlist[i]) );
     ReplaceChar( val, ' ', '_' );
     //for j := 1 to length(val) do if val[j] = ' ' then val[j] := '_';

     edit;
     if statelist.IndexOf( val ) > -1 then val := '*' + val;
     fieldbyname( classnam ).asstring := val;
     post;
   end;
   if state in [dsedit, dsinsert]
    then post;
  end;
end;

*)

function GetIndepVarNames3( inlist : tstrings; var vlist : tstringlist ) : boolean;
var i, k : integer; s : string;
begin

// result := false;

 vList.Clear;
 GetAllValues( inlist, 'Independent variables', 'Name', vList );
 for i := 0 to vList.count-1 do
 begin

  vList[i] := trim( copy( vList[i], pos('=', vlist[i])+1, 999));

  s := vlist[i];
  for k := 1 to length(s) do
   if not MyIsAlphanumeric( s[k], myalphabet, '0123456789_')
     then s[k] := '_';

  vlist[i] := s;

 end;

 result := vlist.count > 0;
end;

(*
function Cnf2VVT( cnffilename : string ) : boolean;
var maxrows, i, j : integer; s: string;
cnflist, list2, list3, datatypelist : Tstringlist;
begin
  result := false;

  cnflist := Tstringlist.create;
  list2 := Tstringlist.create;
  list3 := Tstringlist.create;
  datatypelist := Tstringlist.create; // here dummy 18.05.04

  statelist.Clear;

  cnflist.LoadFromFile( cnffilename );

  list2.sorted := true;

  GetAllValues( cnflist, 'subjects', 'Name', list2 );
  N_subjects := list2.count;

  GetAllValues( cnflist, 'behavioral elements', 'Name', list2 );

  GetAllValues( cnflist, 'modifiers', 'Name', list2 );

  if list2.count = 0 then exit; // STOPS

  GetVVTClassNames( list2, list3 );
  if list3.count < 1 then exit;

  if (statelist.Count > 0 ) and ( list3.IndexOf( 'b_e' ) = -1 ) then
  begin
   if N_subjects = 0 then list3.Insert( 0, 'b_e') else list3.Insert( 1, 'b_e') ;
  end;

  // how many rows are needed in VVT:
  maxrows := GetMaxRows( list2 );
  if maxrows < 1 then exit;  // STOPS

  //create VVT
  for i := 0 to list3.count-1 do
  begin
   s := list3[i];
   for j := 1 to length(s) do if s[j] = ' ' then s[j] := '_';
   list3[i] := trim(s);
  end;
  with dm.vvt do
  begin
    close;
    databasename := projectpath;
    with fielddefs do
    begin
      clear;
      for i := 0 to list3.count-1 do
        add( list3[i], ftstring, 16, false );
    end;
    createtable;
    open;
    disablecontrols;
    for i := 1 to maxrows do appendrecord([null]);


   AddValuesToVVT( list2 );  //!

   AddB_Evalues2VVT;

   if state in [dsedit, dsinsert ] then post;

   enablecontrols;
   close;

//   if not OpenVVT then exit;
 end;

 result := true;

 if GetIndepVarNames3( cnflist, IndepVarList ) then
begin
   result := CreateIndepVarsDatTable( indepvarlist, datatypelist );
end;

 freeandnil( cnflist );
 freeandnil( list2 );
 freeandnil( list3 );
 freeandnil( datatypelist );

end;
*)

initialization

 indepvarlist    := Tstringlist.create;
 indepvalueslist := Tstringlist.create;

finalization

 freeandnil( indepvarlist );
 freeandnil( indepvalueslist );

end.

