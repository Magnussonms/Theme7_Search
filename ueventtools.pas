unit ueventtools;
// independent

interface
uses utypes, classes, types, db;

function TogglelEventtypetableBorE( val : integer ): boolean;

function IsSingleLetterETs: boolean;

function EventTypeStateName2ids( statename : string; var idb, ide : integer ): boolean;

function StateNameofBorE( estr : string ): string;

function IsBeginDelimiter( s : string ): boolean;

function VarselTranslate( s : string ): string;

function EventTypelistSubset2Blist( x : tintegerdynarray; A, B : tstrings ): boolean;

function DiffItemsOfIdslist( x : tintegerdynarray; firstid : integer; list : tstringlist ): boolean;

function PatsOfPosAndClass( ipos, iclass : integer; var x : tintegerdynarray ): boolean;

function IsVarValInPos( a : tintegerdynarray; ipos, qvar, qval : integer ): boolean;

function EventItems2eventarr( list : tstrings; var e : tintegerdynarray  ): boolean;

function dynarr2eventtype( arr : TIntegerDynArray ): string;
function EventType2DynArr( event : string; var eventarr : TIntegerDynArray ): boolean;

function EventTypeListFromFileETcountsTable( list : tstringlist; dname : string ) : boolean;

function GetFirstFileOccTime( filterstr, eventtypename: string; var firstocctime : integer ): boolean;

//function EventTypeTable2List( alist : tstringlist ): boolean;

function UpProIdsDir : boolean;
function GetProIdOfId( id : integer ): integer;  //result simply = ProIdsDir[ id-1 ]
function Ids2ProIds( var x : tintegerdynarray ): boolean;

//function UpItemETdir( etslist, etslistlist : tstringlist; itemslist : tstrings; var itemETdir : tmpp ): boolean;
//function UpItemProETdir( itemslist : tstrings; var itemETdir : tmpp ): boolean;
function UpItemETdir2010( listlist : tlistlist; itemslist : tstrings; var itemETdir : tmpp ): boolean;

function PatternString2Ids( etlist : tstrings; w : string; var idsarr : tintegerdynarray ): boolean;

function EventTypeList2DynArr: boolean;

function NClassesandItemsofETlist( etl : tstringlist; var nclasses, nitems : integer ): boolean;

function EventTypesInMhsSelection( list : tstringlist ) : integer;

function EventTypeNameToFieldName( eventtypename : string; commasubstitute : char ) : string;
//function FieldnameToEventTypeName( str : string ) : string;

function OpenCreateAlterETcountTable: boolean;
function CountsForFile( patterns : tintegerdynarray ): integer;

function UpCanBeLumpedArr : boolean;

function SetProjectETselection : boolean;

function GetSelectedETnames : boolean;

function DeleteEventTypeTable: boolean;

function UpDurationEventList( var etarr : TdynVVTsortArr) : boolean;

function GetDurationIds( etarr : TdynVVTsortArr; b_e_index : integer; var id1, id2 : integer; var name : string ) : boolean;

var xetarr : TdynVVTsortArr;

  ylist : tstringlist;

  zwlist : tstringlist;


implementation
uses urawdata, idglobal, utabletools, ubpfunctions, uxbintree,
dialogs, uvvttools, {udexclud,} uobsperiods, uio24,
utruth, uvariables, utablestats, tdbdataset, udynsort, uvvtopening,
udstring, udatamodule, ustringlist, sysutils, udmictoo, udynlists;

var

  templist : tstringlist;

function NClassesandItemsofETlist( etl : tstringlist; var nclasses, nitems : integer ): boolean;
var i, j :integer; eventarr, countarr : TIntegerDynArray; itemcounts : Tmpp; s : string;
begin
result := false;
try
  try
   nclasses := 0;
   nitems   := 0;

   finalize( countarr );

   for i := 0 to etl.Count-1 do
   begin

     s := etl[ i ];

     if not EventType2DynArr( s, eventarr  ) then exit;

       if length( countarr ) = 0 then
       begin

          setlength( countarr, length( eventarr ) );

          for j := 0 to high( countarr ) do
           countarr[ j ] := 0;

          setlength( itemcounts, length( eventarr ));
          for j := 0 to high( itemcounts ) do
            finalize( itemcounts[ j ] );

       end;

     for j := 0 to high( eventarr ) do
       inc( countarr[ j ], eventarr[ j ] );

     for j := 0 to high( eventarr ) do
        AddIntIfNew( itemcounts[ j ], eventarr[ j ] );

   end;

   for j := 0 to high( itemcounts ) do
    if length( itemcounts[ j ] ) > 0 then
     begin
       inc( nclasses );
       inc( nitems, length( itemcounts[ j ] ));
     end;

  finally
     finalize( eventarr );
     finalize( countarr );
     finalize( itemcounts );
  end;

except
 exit
end;
result := true;
end;


function TogglelEventtypetableBorE( val : integer ): boolean;
var i : integer; s : string; e : tintegerdynarray;
begin
result := false;
try

  i := get_b_e_index;

  with dm.eventtypetable do
  begin
    disablecontrols;

    first;
    while not eof do
    begin

       s := fieldbyname( 'EventType' ).AsString;

       if not EventType2DynArr( s, e ) then exit;

       if e[ i+1 ] = val then
       begin
         edit;
         if fieldbyname('selected').value = 'N'
          then fieldbyname('selected').value := 'Y'
          else fieldbyname('selected').value := 'N';
       end;

     next
    end;
    if state in [dsedit]
     then post;

    enablecontrols;
    close;
    open;
  end;

except
 exit
end;
result := true;
end;

function IsSingleLetterETs: boolean;
var i :integer;
begin
result := false;
try

  for I := 0 to eventtypelist.Count-1 do
    if length( eventtypelist[ i ] ) > 1 then exit;

except
 exit
end;
result := true;
end;


function EventTypeStateName2ids( statename : string; var idb, ide : integer ): boolean;
var k :integer; estr : string; eventarr : tintegerdynarray;
begin
result := false;
try

   idb := -1;
   ide := -1;

   estr := statename;

   EventType2DynArr( estr, eventarr );

   eventarr[ 2 ] := 1;
   estr := dynarr2eventtype( eventarr );
   k := eventtypelist.indexof( estr );
   if k > -1 then
   idb := k+1;


   eventarr[ 2 ] := 2;
   estr := dynarr2eventtype( eventarr );
   k := eventtypelist.indexof( estr );
   if k > -1 then
   ide := k+1;

except
 exit
end;
result := ( idb > 0 ) and ( ide > 0 );
end;


function IsBeginDelimiter( s : string ): boolean;
var x : tintegerdynarray;
begin
result := false;
try

   if not EventType2DynArr( s, x ) then exit;

except
 exit
end;
result := x[2] = 1;
end;

function VarselTranslate( s : string ): string;
var j :integer; e : tintegerdynarray; w : string;
begin
result := '';
try

  w := trim( s );

  setlength( e, length( varvaldir ));

  if not Code2EventArr( w, e ) then exit;

  for j := 0 to high( e ) do
     if ( classselectionarr[ j ] = false )
      then e[ j ] := 0;

   result := dynarr2eventtype( e );

except
 exit
end;
end;

function EventTypelistSubset2Blist( x : tintegerdynarray; A, B : tstrings ): boolean;
var i :integer;
begin
result := false;
try

 B.Clear;

 for i := 0 to High( x ) do
   B.Add( A[ x[ i ] -1 ] );

except
 exit
end;
result := true;
end;


function EventItems2eventarr( list : tstrings; var e : tintegerdynarray  ): boolean;
var i, k, v :integer;
begin
result := false;
try

//  finalize( e );

  for i := 0 to list.Count-1 do
  begin

    if not getvarval( list[ i ], k, v ) then
    begin
     showmessage('Error. Not found:' + list[i] );
     exit;
    end;

    if not SetIntegerList( e, k, v ) then exit;

  end;

except
 exit
end;
result := true;
end;

function DiffItemsOfIdslist( x : tintegerdynarray; firstid : integer; list : tstringlist ): boolean;
var i, j : integer;
begin
result := false;
try

 list.clear;
 for i := 0 to high( x ) do
  if x[ i ] < firstid then
  begin
   string2list( eventtypelist[ x[ i ] - 1 ], ',', ylist, false );
   for j  := 0 to ylist.Count - 1 do
    if list.indexof( ylist[ j ] ) = -1 then list.add( ylist[ j ] );
   end;

except
 exit
end;
result := true;
end;

function EventTypeListFromFileETcountsTable( list : tstringlist; dname : string ) : boolean;
begin
result := false;
try

  //showmessage( 'eventtypelist.Count=' + inttostr( eventtypelist.Count ));

  list.clear;
  if not opentable( dm.ETcountsTable, syspath, 'fileetcounts' ) then exit;
  with dm.ETcountsTable do
  begin

    if not exists  then exit;

    filtered := false;

    if dname <> '' then
    begin
     filter := 'dataname = ' + quotedstr( dm.basetable.fieldbyname('dataname').asstring );
     filtered := true;
    end;

    first;

    while not eof do
    begin

       list.add( fieldbyname('eventtype').asstring );

      next;
    end;

    filtered := false;
  end;

 // showmessage( 'eventtypelist.Count=' + inttostr( eventtypelist.Count ));

except
 exit
end;
result := true;
end;

function GetFirstFileOccTime( filterstr, eventtypename: string; var firstocctime : integer ): boolean;
begin
result := false;
try

  firstocctime := -1;
  with dm.rawdatatable do
  begin

     if not active then exit;

     indexname := '';

     indexfieldnames := 'dataname;time;eventtype';

     try

        disablecontrols;

        filtered := false;
        filter := filterstr;
        filtered := true;

        first;

         while not eof do
         begin
           if fieldbyname('eventtype').AsString =  eventtypename then
           begin
             firstocctime := fieldbyname('time').asinteger;
             result := true;
             exit;
           end;

          next;
         end;


     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

{
function EventTypeTable2List( alist : tstringlist ): boolean;
begin
result := false;
try

 if not assigned( alist ) then exit;

 alist.clear;

 with dm.EventTypeTable do
 begin
   if (not active) then exit;

   try
     disablecontrols;

     first;
     while not eof do
     begin
      alist.Add( lowercase( fields[1].asstring ));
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
}

function GetProIdOfId( id : integer ): integer;
begin
result := -1;
try

 if ( id < 1 ) or (( id -1 ) > high( ProIdsDir )) then exit;

 result := ProIdsDir[ id-1 ];

except
 exit
end;
end;

function Ids2ProIds( var x : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

for I := 0 to high( x ) do
  x[ i ] := proidsdir[ x[ i ] -1 ];


except
 exit
end;
result := true;
end;

function UpProIdsDir : boolean;
var i :integer;
begin
result := false;
try

 finalize( ProIdsDir );

 with dm.EventTypeTable do
   if ( not active ) or isempty  then exit;

 for i := 1 to nprim do
   if dm.EventTypeTable.locate( 'eventtype', eventtypelist[ i-1 ], [ locaseinsensitive ] ) then
     if not addint( ProIdsDir, dm.EventTypeTable.recno ) then exit;

except
 exit
end;
result := true;
end;

function UpItemETdir2010( listlist : tlistlist; itemslist : tstrings; var itemETdir : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  setlength( itemetdir, itemslist.Count );

  for i := 0 to itemslist.Count - 1 do
    for j := 0 to high( listlist ) do
       if listlist[ j ].indexof( itemslist[ i ] ) > -1 then
          addint( itemetdir[ i ], j );

except
 exit
end;
result := true;
end;

{
function UpItemProETdir( itemslist : tstrings; var itemETdir : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( itemetdir );
  setlength( itemproetdir, itemslist.Count );

  // The follwing gives the eventtype ids that contain each item (that is matches):
  for i := 0 to itemslist.Count - 1 do
    for j := 0 to high( eventtypeListlist ) do
        if eventtypeListlist[ j ].indexof( itemslist[ i ] ) > -1 then
          addint( itemetdir[ i ], ProIdsDir[ j ] );

except
 exit
end;
result := true;
end;}

function PatternString2Ids( etlist : tstrings; w : string; var idsarr : tintegerdynarray ): boolean;
var i :integer;  s : string;
begin
result := false;
finalize( idsarr );
s := w;
try

  ReplaceChar( s, '(', ' ' );
  ReplaceChar( s, ')', ' ' );

  s := trim( s );

  MyExtractTokens( s, ' ', templist );

  if templist.Count > 0 then
  for i := 0 to templist.Count - 1 do
  begin
   if not addint( idsarr, etlist.IndexOf( templist[ i ] ) + 1 ) then exit;
  end;

except
 exit
end;
result := true;
end;

function StateNameofBorE( estr : string ): string;
var eventarr : tintegerdynarray;
begin
result := '';
try

  EventType2DynArr( estr, eventarr );
  eventarr[ 2 ] := 0;
  result := dynarr2eventtype( eventarr );

except
 exit
end;
end;

function EventType2DynArr( event : string; var eventarr : TIntegerDynArray ): boolean;
var i : integer;
begin
result := false;
try

  finalize( eventarr );
  setlength( eventarr, length( varvaldir )+1);
  for I := 0 to High( eventarr ) do
    eventarr[ i ] := 0;

  zwlist.clear;

  Myextracttokens( event, ',', zwlist );

  if not EventItems2eventarr( zwlist, eventarr ) then exit;

except
 exit
end;
result := true;
end;

function IsVarValInPos( a : tintegerdynarray; ipos, qvar, qval : integer ): boolean;
var i, k1, k2 :integer; e : tintegerdynarray;
begin
result := false;
try

    case ipos of
     0 : begin
           k1 := 0;
           k2 := 0;
         end;
     1 : begin
           k1 := 1;
           k2 := high( a )-1;
         end;
     2 : begin
           k1 := high( a );
           k2 := high( a );
         end;
    else
      exit;
    end;

   if k2 >= k1 then
     for i := k1 to k2 do
     begin

        if not EventType2DynArr( eventtypelist[ a[ i ] -1 ], e ) then exit;

        if qvar <= high( e ) then
          if e[ qvar ] = qval then
          begin
            result := true;
            exit;
          end;

     end;

     exit;

except
 exit
end;
result := true;
end;

function PatsOfPosAndClass( ipos, iclass : integer; var x : tintegerdynarray ): boolean;
var i, j :integer; a : tintegerdynarray;
begin
result := false;
try

 if varvaldir[ iclass].count < 1 then
 begin
   result := true;
   exit;
 end;

 finalize( x );

 setlength( x, varvaldir[ iclass].count );

 for i := 0 to high( x ) do x[ i ] := 0;   

 for i := nprim + 1 to nnodes do
   if isselected( i ) then
   begin

      getterminalidslist( i, a );

      for j := 0 to varvaldir[ iclass ].count-1 do
      begin
        if IsVarValInPos( a, ipos, iclass, j+1 ) then inc( x[ j ] );

      end;

   end;

except
 exit
end;
result := true;
end;

function dynarr2eventtype( arr : TIntegerDynArray ): string;
var i : integer; s, x : string;
begin
s := '';
result := s;
if not assigned( arr ) then exit;

for i := 0 to high( arr ) do
if arr[ i ] <> 0 then  
begin
try
 x := GetVVTItem( i, arr[ i ] ) + ',';
 except
  showmessage( x );
 end;
 if length(x) > 1 then if x[1] = '*' then delete( x, 1, 1 );
 s := s + x;
end;
if length(s) > 0 then delete( s, length(s), 1 );
result := s;
end;

function EventTypeList2DynArr: boolean;
var i : integer;
begin
result := false;
try

// if not dm.vvt.Active then OpenVVT;

 if assigned( eventtypedynintarr ) then finalize( eventtypedynintarr);
 setlength( eventtypedynintarr, eventtypelist.Count );

 for i := 0 to high( eventtypedynintarr ) do
  setlength( eventtypedynintarr[i], vvtclassnames.count );

 for i := 0 to eventtypelist.count-1 do eventtypelist[i] := lowercase( eventtypelist[i] );

 for i := 0 to eventtypelist.Count-1 do
 begin
  if not EventType2DynArr( eventtypelist[i], eventtypedynintarr[i] )then
  begin
   showmessage('EventTypeList2DynArr Error in EventTypeList2DynArr: ' + eventtypelist[i] + ' some item(s) not found');
   exit;
  end;

  if not ( eventtypelist[i] = dynarr2eventtype( eventtypedynintarr[i] )) then
  begin
    showmessage('EventTypeList2DynArr Error:'+ eventtypelist[i] + ' <> ' + dynarr2eventtype( eventtypedynintarr[i] ));
    exit;
  end;
 end;

except
 exit
end;
result := true;
end;


function EventTypesInMhsSelection( list : tstringlist ) : integer;
var i, j, nx : integer; xarr : tptermlist;
begin
result := -1;

//if not assigned( vtsp ) then exit;
//if not vtsp.patternsfound then exit;
if not assigned( list ) then exit;

list.clear;

try

new( xarr );

 for i := nprim+1 to nnodes do
 if IsSelected( i ) then
 begin
  PatTermList( i, xarr, nx );
  //GetIdsInPat( i, xarr, nx);
  for j := 1 to nx do
   if xarr[j] <= nprim then
    if list.indexof( eventtypelist[ xarr[j]-1 ]) = -1
     then list.add( eventtypelist[ xarr[j]-1 ] );


 end;
finally

dispose( xarr );
end;

 result := list.count;

end;

function EventTypeNameToFieldName( eventtypename : string; commasubstitute : char ) : string;
var s : string;
begin
result := '';
try

  if trim( eventtypename ) = ''  then exit;

  s := eventtypename;
  replacechar( s, ',', commasubstitute );

  if CharInSet( s[ 1 ], [ '0'..'9', '_' ] )
   then s := 'v' + s;

  result := s;

except
 exit
end;
end;

(*
function FieldnameToEventTypeName( str : string ) : string;
var s : string;
begin
result := '';
try

  s := str;
  replacechar( s, '_', ',' );

  if length( s ) > 2 then
  if ( s[ 1 ] = 'v' ) and ( s[ 2 ] = '_' ) then
  begin
   delete( s, 1, 2 );
  end;

  result := s;

except
 exit
end;
end;
*)

function CountsForFile( patterns : tintegerdynarray ): integer;
var i :integer; flist : tstringlist;
begin
result := 1;
try

  // Create modified list from eventtypelist:
  flist := tstringlist.create;
  if not EventTypeList2FieldNames( eventtypelist, flist ) then exit;

  //Update Counts:
  with dm.TempCountTable do
  begin

    if locate( 'dataname', variant( currentdataname ), [ loCaseInsensitive ] )
    then edit
    else
    begin
     append;
     fieldbyname('dataname').AsString := currentdataname;
    end;

    if patterns[0] = 0 then
    try

     for i := 1 to fieldcount-1 do
        fields[i].AsInteger := 0;

      for i := 0 to flist.Count-1 do
      begin
        fieldbyname( flist[ i ] ).AsInteger := nofnode( i + 1 );
      end;
      
     except
      exit
     end;

    if state in [ dsedit, dsinsert ] then
    begin
     post;
     edit;
    end;

 end;

except
 exit
end;
result := 0;
end;


function OpenCreateAlterETcountTable: boolean;
var i :integer;  flist, namelist : tstringlist; s : string;
begin
result := false;
try
  // Create modified list from eventtypelist:
  flist := tstringlist.create;
  namelist := nil;
  if not EventTypeList2FieldNames( eventtypelist, flist ) then exit;

  // Alter table if needed
  with dm.TempCountTable do
  begin
   close;
   Connection := dm.FDConnection1;
   tablename    := 'EventTypeFileCounts';

  if ConnectionTableExists(dm.FDConnection1, tablename) and (not active)
    then open;

  if not ConnectionTableExists(dm.FDConnection1, tablename) then
   begin
      FieldDefs.Clear;
      FieldDefs.Add( 'dataname', ftString, 64, true );
      createtable
    end;

    if ConnectionTableExists(dm.FDConnection1, tablename) then
    begin

      if not active then open;
      namelist := tstringlist.create;
      getfieldnames( namelist );

      if not IsListAInListB( flist, namelist ) then
      begin

        //close;

        for i := 0 to flist.Count-1 do
         if namelist.IndexOf( flist[i ] ) = -1 then
         begin
          s := flist[i];
          Connection.ExecSQL('ALTER TABLE ' + tablename + ' ADD COLUMN ' + s + ' INTEGER');
         end;

      end;
     end;
   end;

   freeandnil( namelist );
   freeandnil( flist );

except
 exit
end;
result := true;
end;

function UpCanBeLumpedArr : boolean;
var j : integer;
begin
result := false;
try

 with dm.EventTypeTable do
 begin

   if not active then exit;
   if isempty then exit;

   first;
   while not eof do
   begin

     j := EventTypeList.indexof( fields[1].asstring );
     
     if j > -1 then
     begin
      bp[ j+1 ]^.canlumped := fieldbyname('canlump').asstring = 'Y';
     end;

    next;
   end;
  end;

except
 exit
end;
//showmessage('canlumped=' +inttostr( count ));
result := true;
end;

function SetProjectETselection : boolean;
var i, j :integer;
begin
result := false;
try
 try

  if not GetSelectedETnames then exit;

  for i := 0 to eventtypelist.Count-1 do
  begin
    j := selectedetslist.IndexOf( eventtypelist[ i ] );
    if j = -1 then
    begin
      unselect( i+1 );
      //setexclude( i+1, true );
    end;
  end;

 finally
//  freeandnil( selectedetslist );
 end;
except
 exit
end;
result := true;
end;

function DeleteEventTypeTable: boolean;
begin
result := false;
try
  with dm.EventTypeTable do
  begin
    close;
    Connection := dm.FDConnection1;
    tablename    := 'EventTypeTable';
    if ConnectionTableExists(dm.FDConnection1, tablename) then
    begin
     if active then close;
     Connection.ExecSQL('DROP TABLE ' + tablename);
    end;
  end;
except
 exit
end;
result := true;
end;

function GetSelectedETnames : boolean;
begin
result := false;
try

  selectedetslist.clear;

  with dm.EventTypeTable do
  begin
    if not active  then exit;

    if isempty then exit;

    first;
    while not eof do
    begin
        if fieldbyname('Selected').AsString = 'Y' then
          selectedetslist.Add( lowercase( fieldbyname('EventType').asstring ) );
      next;
    end;

  end;
except
 exit
end;
result := true;
end;


function IdentIntArrs( a, b : tintegerdynarray; n : integer ) : boolean ;
var i : integer;
begin
 result := false;

 for i := 0 to n do
  if a[ i ] <> b[ i ] then exit;

 result := true;
end;


function GetDurationIds( etarr : TdynVVTsortArr; b_e_index : integer; var id1, id2 : integer; var name : string) : boolean;
var i : integer; a, b : tvvtsort; start, stop : integer; lx : tstringlist;
begin
result := false;
try
 for i := 0 to high( etarr )-1 do
 if not etarr[ i ].check then
 begin
    a := etarr[ i ];
    b := etarr[ i +1 ];
    start := a.intarr[ b_e_index ];
    stop  := b.intarr[ b_e_index ];
    if ( start = 1 ) and ( stop = 2 ) then
    begin
     a.intarr[ b_e_index ] := 0;
     b.intarr[ b_e_index ] := 0;
     if IdentIntArrs( a.intarr, b.intarr, high( etarr[ i ].intarr ) ) then
     begin
      id1 := a.x;
      id2 := b.x;
      etarr[ i   ].check := true;
      etarr[ i+1 ].check := true;
      lx := tstringlist.create;
      myextracttokens( a.str, ',', lx );
      List2delimString( lx, ',', name );
      freeandnil( lx );
      result := true;
      exit;
    end;
   end;
 end;
except
 exit
end;
end;

function Event2B_Eversion( e : string ) : string;
var list : tstringlist; i : integer; s, be : string;
begin
result := e;

 list := tstringlist.create;
 MyExtractTokens( e, ',', list );
 lowercaselist( list );
 i := list.IndexOf( 'b');
 if i = -1 then i := list.IndexOf( 'e');

 if i = -1 then exit;

 be := list[i];
 list.delete(i);
 List2delimString( list, ',', s );

 freeandnil( list );
result := s + ',' + be;
end;

function IsEndEventOf( e1, e2 : string ): boolean;
var i :integer; ww1, ww2 : tstringlist;
begin
result := false;
try

  if not Myextracttokens( e1, ',', ww1 ) then exit;

  if not Myextracttokens( e2, ',', ww2 ) then exit;

  if not ww1.Count = ww2.count then exit;

  if ww1.count > 0 then
   for i := 0 to ww1.Count-1 do
    if ( lowercase( ww1[i] )    = 'b' ) and
       ( lowercase( ww2[i] ) = 'e' ) then
       begin
        result := true;
        exit
       end;

  //.... not fully implemented or tested!!!!!

except
 exit
end;
result := true;
end;

function UpDurationEventList( var etarr : TdynVVTsortArr ) : boolean;
var i, j, jx, icol, irow : integer; list : tstringlist;  sortbyvars : tintegerdynarray;
begin
  jx := get_b_e_index;

  finalize( sortbyvars );
  setlength( sortbyvars, vvtclassnames.count );

  j := 0;
  for i := 0 to high( sortbyvars ) do
  begin
    if i <> jx then
    begin
     sortbyvars[ j ] := i;
     inc( j );
    end;
  end;
  sortbyvars[ high( sortbyvars ) ] := jx;

  list := tstringlist.create;

  setlength( etarr, eventtypelist.Count );

  for i := 0 to high( etarr ) do
  with etarr[i] do
  begin

     str := eventtypelist[i];

     finalize( intarr );
     setlength( intarr, length( sortbyvars ));

     Myextracttokens( str, ',', list );

     for j := 0 to list.Count-1 do
      if GetVarVal( list[ j ], icol, irow ) then
       intarr[ icol-1 ] := irow;

     x := bp[ i+1 ]^.b_ser;

     check := false;

  end;

 freeandnil( list );

 SortVVTsortArr( etarr, 0, sortbyvars );

result := true;
end;

initialization

 templist := tstringlist.Create;

 ylist := tstringlist.create;

 zwlist := tstringlist.Create;

finalization

 freeandnil(templist);

 freeandnil ( ylist );




end.
