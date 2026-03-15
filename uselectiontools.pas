unit uselectiontools;
// INdependent

interface

uses types, utypes, controls, TdbDataSet, udirtools, classes, DB;

//function SelectMHSids( datnam : string; x : tintegerdynarray ) : boolean;

function AddIdToSelection( id : integer ) : boolean;

function SelectETsOfPatternExclusively( id : integer ): boolean;

function GetEventTypesOfId( id : integer; var E : tstringlist ): boolean;

function GetSelection( var selectedids : tintegerdynarray ): boolean;

function RawDataOfSectedPatternsOnly2Txt( e : tstringlist; newdname : string ): boolean;

function StringList2OrAndString( e : tstringlist; orand : string; var filter : string ): boolean;

function GetEventTypesInSelectedPats( var E : tstringlist ): boolean;

function SelectPatETsExclusively: boolean;

function GetSelectedPrimData( var w : tstringlist ): boolean;

function AddCurrPatsPrims2Buf( var X :tintegerdynarray ): boolean;

function SelExclInEventTypeTable( x : tintegerdynarray ): boolean;

Procedure SelectPatAndAllItsBranches( p : branch );

function SelAllBranchesInSelectedPats: boolean;

function StartStopSelect( startorstop : byte ): boolean;

function SelectListedIdsExclusively( table : ttdbtable; dname : string; idsarr : tintegerdynarray ): boolean; overload;
function SelectListedIdsExclusively( table : TDataSet; dname : string; idsarr : tintegerdynarray ): boolean; overload;

function Handler2010( scope : byte; F : TFuncBoolNoParam; datasel : byte; updateMHS, savemhs : boolean;  indatatype : integer ) : boolean;

function SelectedIds2Intarr(  var arr : tintegerdynarray; i1, i2 : integer ): boolean;
function RestoreIntarrSelection( arr : tintegerdynarray ): boolean;

//function CountDependentOrRedundantBranches( var count : integer; xdependent  : boolean ): boolean;
//function SelectDependentOrRedundantBranches( xdependent : boolean ): boolean;

//function EventTypeTable2TruPerm: boolean;

implementation
uses ubasestats, main, math, sysutils, ushowprogress, uselbuftools, udataiotools, uforalltsps, forms,
urawdata, udexclud, uvariables, utruth, udatamodule, udynlists, umhstools, utspstatstools, utspstats, udynsertools,
ubpfunctions, umpmtfunctions, uobspertools, udstring, ueventtools;

//var xrdt : Teventdynarr;


function AddIdToSelection( id : integer ) : boolean;
begin
result := false;
try

 select( id );

 if not UpdateMHSselection( dm.MHStable, dm.BaseTable.fieldbyname('dataname').asstring, true ) then exit;

 //UpdateBpSelection( dm.mhstable, dm.BaseTable.FieldByName('dataname').asstring, false );

 BPselection2SortedArr( nprim+1, nnodes );

except
  exit;
end;
result := true;
end;


function GetEventTypesInSelectedPats( var E : tstringlist ): boolean;
var i, j :integer; x : tintegerdynarray;
begin
result := false;
try

 finalize( x );

 if not AddCurrPatsPrims2Buf( x ) then exit;

 if length( x ) > 0 then
 begin
   e.Clear;
   for i := 0 to High( x ) do
    e.Add( eventtypelist[ x[ i ] - 1 ]);
 end;

except
 exit
end;
result := true;
end;

function GetEventTypesOfId( id : integer; var E : tstringlist ): boolean;
var i, j :integer; x : tintegerdynarray;
begin
result := false;
try

 finalize( x );

 GetDiffPrimIdsInPatDyn( id, x );

 if length( x ) > 0 then
 begin
   e.Clear;
   for i := 0 to High( x ) do
    e.Add( eventtypelist[ x[ i ] - 1 ]);
 end;

except
 exit
end;
result := true;
end;

function StringList2OrAndString( e : tstringlist; orand : string; var filter : string ): boolean;
var i, j :integer;
begin
result := false;
try

 filter := '';

 if e.Count > 0 then
 begin

  filter := '( ' + e[ 0 ];

  for i := 1 to e.Count-1 do
    filter := filter + ' ' + orand + ' ' + e[ i ];

 end;

 filter := filter + ' )';

except
 exit
end;
result := true;
end;

function AddCurrPatsPrims2Buf( var X :tintegerdynarray ): boolean;
var i, j :integer; y : tintegerdynarray;
begin
result := false;
try

 for i := nprim+1 to high( bp ) do
   if isselected( i ) then
   begin

     getprimidsinselectedpats( y );

     for j := 0 to High( y ) do
         if not AddIntIfNew( X, y[ j ] ) then exit;

   end;

   finalize( y );

except
 exit
end;
result := true;
end;

function GetSelection( var selectedids : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( selectedids );
  for i := 1 to nnodes do
  with bp[ i ]^ do
    if selected then
     if not addint( selectedids, i ) then exit;

except
 exit
end;
result := true;
end;

(*
  function xxx( k : integer; y : tmpp  ): boolean;
  var i, j, q :integer; x : tintpair;
  begin
  result := false;
  try

  ...............................

    if k > length( y ) then
     setlength( y, length( y ) + 1 );

    for i := nprim + 1 to nnodes do
     with bp[ i ]^ do
      if selected then
      begin

       x[ 1 ] := idleft;
       x[ 2 ] := idright;

       for j := 1 to 2 do
       if x[ j ] <= nprim then
       begin
        q := GetProIdOfId( x[ j ] ); // assumes that UpProIdsDir has been called
        inc( y[ k, q ] );
       end;

      end;

  except
   exit
  end;
  result := true;
  end;

*)


function RawDataOfSectedPatternsOnly2Txt( e : tstringlist; newdname : string ): boolean;
var i, j :integer;  bm : tbookmark; s : string; qq : tstringlist;
begin
result := false;
try

  with dm.RawDataTable do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter   := 'dataname = ' + quotedstr( dm.BaseTable.Fields[0].AsString );
        filtered := true;

        if e.IndexOf( ':' ) = -1 then
         e.Add( ':' );

        if e.IndexOf( '&' ) = -1 then
         e.Add( '&' );

        qq := tstringlist.Create;
        qq.Sorted := true;

        first;
        while not eof do
         begin

            if e.indexof( trim( fieldbyname('eventtype').asstring )) > -1 then
            begin

              s := LeftPadded( inttostr( fieldbyname('time').AsInteger ), 10 ) + #9 + fieldbyname('eventtype').AsString;
              qq.Add( s );

              if qq[ qq.Count-1 ] = ':' then
                qq[ qq.Count-1 ] := '  :';

            end;

            next;

         end;

        filtered := false;

        qq.sorted := false;
        qq.insert( 0, 'Time' + #9 + 'Event');

        qq.SaveToFile( projectpath + newDname + '.txt' );

     finally
       filtered := false;
       while controlsdisabled do
        enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

Procedure SelectPatAndAllItsBranches( p : branch );
begin
if p <> nil then
 with p^ do
 begin

  SelectPatAndAllItsBranches( left );

   if ( not indep ) or ( not selected ) then
   begin
    selected := true;
    indep    := true;
   end;

  SelectPatAndAllItsBranches( right );

 end;
end;

function SelAllBranchesInSelectedPats: boolean;
var i :integer;
begin
result := false;
try

  for I := nprim+1 to nnodes do
    SelectPatAndAllItsBranches( bp[ i ] );

except
 exit
end;
result := true;
end;

function SelExclInEventTypeTable( x : tintegerdynarray ): boolean;
var i : integer; w : tstringlist;  s : string;
begin
result := false;
try

   w := tstringlist.Create;

   for I := 0 to High( x ) do
    if x[ i ] <= nprim then      
     w.Add( lowercase( eventtypelist[ x[ i ] - 1 ] ) );

   with dm.EventTypeTable do
   begin
    try

     if not active then exit;

     disablecontrols;

     first;
     while not eof do
     begin

       s := fieldbyname('eventtype').AsString;

       edit;

       if w.indexof( s ) > -1
        then fieldbyname( 'selected' ).AsString := 'Y'
        else fieldbyname( 'selected' ).AsString := 'N';

      next;
     end;

    finally
     enablecontrols;
    end;
   end;

   freeandnil( w );

except
 exit
end;
result := true;
end;

function GetSelectedPrimData( var w : tstringlist ): boolean;
var i, j : integer;
begin
result := false;
try

  w        := tstringlist.Create;
  w.Sorted := false;

  {for i := 1 to getnperiods do
  begin
    w.Add( leftpadded( inttostr( getperiodstart( i )), 10 ) + #9 + '  :' );
    w.Add( leftpadded( inttostr( getperiodend(   i )), 10 ) + #9 + '&'   );
  end;}

  for i := 1 to nprim do
    with bp[ i ]^ do
     if selected then
       for j := 1 to n do
         w.Add( leftpadded( inttostr( sert( b_ser, j )), 10 ) + #9 + eventtypelist[ i-1 ] );

  w.Sorted := true;

except
 exit
end;
result := true;
end;

function SelectETsOfPatternExclusively( id : integer ): boolean;
var i : integer; nd : string;
begin
result := false;
try

  if not DeleteLT( selectiondynintbuf, nprim+1  ) then exit;

  nd := dm.BaseTable.fields[0].AsString;

  if not AddInt( selectiondynintbuf, id ) then exit;

  if not SelUnselBpIdsList( selectiondynintbuf, true ) then exit;

  if not UpdateMhsSelection( dm.MHStable, nd, true ) then exit;

  BPselection2SortedArr( 1, nnodes );

  if not SelExclInEventTypeTable( selectiondynintbuf ) then exit;

except
 exit
end;
result := true;
end;


function SelectPatETsExclusively: boolean;
var i : integer; nd : string;
begin
result := false;
try

  if not DeleteLT( selectiondynintbuf, nprim+1  ) then exit;

  nd := dm.BaseTable.fields[0].AsString;

  if not AddCurrPatsPrims2Buf( selectiondynintbuf ) then exit;

  if not SelUnselBpIdsList( selectiondynintbuf, true ) then exit;

  if not UpdateMhsSelection( dm.MHStable, nd, true ) then exit;

  BPselection2SortedArr( 1, nnodes );

  if not SelExclInEventTypeTable( selectiondynintbuf ) then exit;

except
 exit
end;
result := true;
end;

function StartStopSelect( startorstop : byte ): boolean;
var w : tmpp; y : tintegerdynarray;
begin
result := false;
try

  if not UpIDsOfMHSsers( dm.BaseTable.Fields[0].AsString, dm.MHStable, startorstop, w ) then exit;
  if not GetMaxsoftmpp( w, y )then exit;
  if not SelectListedIdsExclusively( dm.MHStable, dm.BaseTable.fields[0].AsString, y ) then exit;
  if not UpdateBpSelection( dm.MHStable, currentdataname, true ) then exit;

  if not dm.MHSRandomTable.IsEmpty then
  begin
    if not UpIDsOfMHSsers( dm.BaseTable.Fields[0].AsString, dm.MHSRandomTable, 0, w ) then exit;
    if not GetMaxsoftmpp( w, y )then exit;
    if not SelectListedIdsExclusively( dm.MHSRandomTable, dm.BaseTable.fields[0].AsString, y ) then exit;
  end;

except
 exit
end;
result := true;
end;

function GetMaxValuesOnly( x : tmpp; var y : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( y );

  for i := 0 to High( x ) do
    begin
      if length( x[ i ] ) > 0 then
        if not addint( y, maxintvalue( x[ i ] )) then exit;
    end;

except
 exit
end;
result := true;
end;

{
function SelectMHSids( datnam : string; x : tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try

  with dm.mhstable do
  begin
  try
    disablecontrols;
    if not isempty then
    begin
    try

      filtered := false;
      filter   := 'Dataname = ' + quotedstr( datnam );
      filtered := true;

      first;
      while not eof do
      begin
        edit;
        if inlist( x, fieldbyname('id').asinteger )
          then fieldbyname('selected').AsBoolean := true
          else fieldbyname('selected').AsBoolean := false;

        next;
      end;

     finally
      filtered := false;
     end;
    end;
  finally
    first;
    enablecontrols;
  end;
  end;

except
 exit
end;
result := true;
end;
}


function SelectListedIdsExclusively( table : ttdbtable; dname : string; idsarr : tintegerdynarray ): boolean; overload;
var i, j :integer;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;

        while not eof do
        begin
          edit;
          fieldbyname('selected').asboolean :=
              inlist( idsarr, fieldbyname('id').asinteger );

          next;
        end;

     finally
       if state in [dsedit]
        then post;

       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function SelectListedIdsExclusively( table : TDataSet; dname : string; idsarr : tintegerdynarray ): boolean;
begin
result := false;
try

  with table do
  begin

     if (table = nil) or (not Active) then exit;

     try

        DisableControls;

        Filtered := false;
        Filter := 'dataname =' + quotedstr( dname );
        Filtered := true;

        First;

        while not Eof do
        begin
          Edit;
          FieldByName('selected').AsBoolean :=
              inlist( idsarr, FieldByName('id').AsInteger );

          Next;
        end;

     finally
       if State in [dsedit]
        then Post;

       Filtered := false;
       EnableControls;
     end;
  end;

except
 exit
end;
result := true;
end;


function Handler2010( scope : byte; F : TFuncBoolNoParam; datasel : byte; updateMHS, savemhs : boolean; indatatype : integer  ) : boolean;
var saveplace : Tbookmark;
begin
result := false;
try

   fshowprogress.Init;

   saveplace := dm.BaseTable.GetBookmark;

   case scope of

     0 : begin

            if not F then exit;

            if updateMHS then
              if nnodes > nprim then
                if not UpDateMHSselection( dm.mhstable, currentdataname, true ) then exit;

         end;

     1 : begin
          if not ForAllBaseBool( F, datasel, updateMHS, indatatype ) then exit;
          dm.BaseTable.gotobookmark( saveplace );
         end;

   end;

   currentdataname := dm.BaseTable.fieldbyname('dataname').AsString;

except
 exit
end;
result := true;
end;

{function CountDependentOrRedundantBranches( var count : integer; xdependent : boolean ): boolean;
var i :integer;
Procedure Traverse( p : branch );
begin
if p <> nil then
 with p^ do
 begin

   if id > vtsp.nprim then
   begin
     if xdependent and ( not indep ) then inc( count );
     if ( not xdependent ) and redun then inc( count );
   end;

   if left <> nil then Traverse( left );

   if right <> nil then Traverse( right );

 end;
end;
begin
result := false;
try

 if not assigned( vtsp ) then exit;

 count := 0;
 with vtsp do
  for i := nprim+1 to nnodes do
   if selected( i ) then
    Traverse( bp[ i ] );


except
 exit
end;
result := true;
end;

function SelectDependentOrRedundantBranches( xdependent : boolean ): boolean;
var i :integer;
Procedure Traverse( p : branch );
begin
if p <> nil then
 with p^ do
 begin

   if id > vtsp.nprim then
   begin
     if xdependent and ( not indep )
      then vtsp.select( id );
     if ( not xdependent ) and redun
      then vtsp.select( id );
   end;


   if left <> nil then Traverse( left );

   if right <> nil then Traverse( right );

 end;
end;
begin
result := false;
try

 if not assigned( vtsp ) then exit;

 with vtsp do
  for i := nprim+1 to nnodes do
  if selected( i ) then
   Traverse( bp[ i ] );


except
 exit
end;
result := true;
end;
}

function SelectedIds2Intarr( var arr : tintegerdynarray; i1, i2 : integer ): boolean;
var i, j :integer;
begin
result := false;

try

  finalize( arr );

  for i := i1 to i2 do
    if IsSelected( i )
     then addint( arr, i );

except
 exit
end;

result := true;
end;

function RestoreIntarrSelection( arr : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

 if length( arr ) > 0 then
 begin

//    with vtsp do
     for i := 1 to nnodes do
      unselect( i );

     for i := 0 to high( arr ) do
      select( arr[ i ] );

  end;

except
 exit
end;
result := true;
end;

function EventTypeTable2TruPerm: boolean;
var i : integer; x: boolean;
begin
result := false;
with dm.EventTypeTable do
begin
 first;
 i := 0;
 while not eof do
 begin
 
   inc( i );

   x := fields[0].AsBoolean;
   if x then select( i ) else unselect( i );

   next;

 end;
end;
result := true;
end;


end.
 