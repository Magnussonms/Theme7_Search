unit ubpfunctions;
// independent

interface

uses utypes, types, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, graphics, ucurrentnode, vcltee.chart;

//function disposeBp : boolean;

function NilBranchinPat( p : branch ): boolean;

function PatUpTabs22( NodeID : longint ) : boolean;

function GetBpMarked : integer;

Function ColorofNode( id : integer ) : integer;

//function UpSummaryChart( chart : tchart ): boolean;

function GetSide2Side: boolean;
function Side2SideToGrid: boolean;

function SetDependentAndBurried : boolean;

function CountIndepBurriedetc : boolean;

function SelectDefaultPatterns : boolean;

function UnselectBurriedPatterns : boolean;

Procedure OffPatLevLen( r : branch );
Procedure UpPatLevLen( r : branch; var fini : boolean );

function xxyyxx( p : branch ) : boolean;


function  GetAllLoopIdsInPat( px : branch; var x : tintegerdynarray ) : boolean;

Procedure  SetAllLoopIdsInPat( px : branch; var arr : tintegerdynarray );

Procedure SetNodeMarkerDictorParameters( p, ptop : branch; loopids : tintegerdynarray; var repeats : tintegerdynarray );

Function InitFocpredtarg : boolean;

Procedure SetMarker2PreRetrodictor( p, ptop : branch );

Procedure SetMarkers( p : branch; topN, crit : integer );

function SetFRforall: boolean;

function ClearRelationalParameters: boolean;

function ClearParameter( paraname : string ) : boolean;
function ClearMarkers: boolean;

function GetMaxLength : integer;

function GetCooccurrenceTable( u : tintegerdynarray; var q : tmpp; var nn : integer ): boolean;

function SetDependenceForSelection : boolean;

function SelUnselBpIds( i1, i2 : integer; v : boolean ) : boolean;

function SelUnselBpIdsList( x : tintegerdynarray; v : boolean ): boolean;

function AbsTab2DynRows( n, len : integer; var x : tmpp ) : boolean;

function AbsTab2DynColumns( n, len : integer; var x : tmpp ) : boolean;

Function PCincluded(  A, B : TpPatTab ; ida, idb : longint;
                      var common, fcom, lcom : longint ) : longint ;

function CopyDynTerms( x : T2dintegerdynarr; var y : tmpp ): boolean;

function SelectAllMHSpats ( s : string; independentonly : boolean ): boolean;

//function ReverseSelection( start, stop : integer ): boolean;

//function DatReverseSelection( table : TFDTable; dname : string ) : boolean;

function iseventtype( id : integer ) : boolean;
function ispattern( id : integer ) : boolean;
function ispacket( id : integer ) : boolean;

function IdInPat( p : branch; idx : integer ): boolean;

function SelTopPatternsOnly: boolean;
function SelSubPatternsOnly: boolean;

function SelectTopSubPatterns( ATable : TFDTable; allfiles : boolean; topsub : byte ): boolean;


//function SelAndSaveTopPatternsOnly: boolean;
//function SelAndSaveSubPatternsOnly: boolean;

function IsTopPattern( idx : integer; var yes : boolean ): boolean;

function SetLengthOfNode( p : branch ) : boolean;

function AddAllBossNodes( var z : tintegerdynarray ): boolean;

function UpLevLenLeftRightPointers : boolean;

function UpLevLenOfIdsList( z : tintegerdynarray ): boolean;

function FreeBp( first : integer ) : boolean;

function GetOcctrees( id : integer; var occtrees : tbp ): boolean;

function Getmaxlevel : integer;

function GetmaxSelectionLevel : integer;

function GetLeavesToLevel( tolevel : integer; var levaeslist : tintegerdynarray ) : boolean;

function NActorsInPat( id : integer; var nactors, naswitches : integer ) : boolean;

function UpActorsAndSwitches : boolean;

function CheckBp: boolean;

function CheckBpMpMt( R : branch ) : boolean;

function GetMaxMhsLevel : integer;

Procedure PatBranchList( nodeid : longint; var  termlist : tptermlist; var nterm : longint);

Function BranchCommon( p : branch ) : boolean;

Function IsBurst( id : longint ) : boolean;
function HasBurst( id : integer ) : boolean;
function HasOrIsBurst( id : integer ) : boolean;

Procedure Lumper( p : branch;  idl, idr : longint; thelumpfactor : extended );

function AddInitializedBranch : boolean;
function SetInitializedBranch( i : integer ) : boolean;

function AddToBp( i : integer ): boolean;

//function disposeBpFrom( patternsonly : boolean ) : boolean;

function PatternsFound : boolean;

Procedure IncluDrop( ida, idb , crit : longint; occarr : tppattab;var count : longint  );

Function N_eloccs( id : longint ) : longint;

Function CheckLeftRightPointers : boolean;

function InitPrimNode( newid : longint; pnode : branch; nxx : longint; xx : tintpair ) : boolean;

//function PatUpTabs( NodeID : longint ) : boolean;

Function AssociatesOfId( id : longint ) : Integer;
Function nposassoc( id : longint ) : longint;
Function nnegassoc( id : longint ) : longint;

function Elimredund: boolean;

//function ResetAllOKPatterns : boolean;

function CountIndependentNodes : longint;
function CountDependentNodes : longint;
function CountErrorNodes : longint;
function CountRedundantNodes : longint;
function UnSelectDependRedundErr : boolean;
function UnSelectDepend : boolean;
function UnSelectRedund : boolean;
function UnSelectError : boolean;
function UnSelectAllBp : boolean;

Procedure  GetAllIdsInPat( idx : integer; var arr : tintegerdynarray );

Procedure  GetAllIdsExceptTop( idx : integer; var arr : tintegerdynarray );

function GetDiffIdsInPatDyn( idx : integer; var arr : tintegerdynarray ) : boolean;

function NewGetDiffIdsInPatDyn22( idx : integer ) : tintegerdynarray;

Procedure  GetIdsInPat( idx : integer; var xlist : tptermlist ; var n : integer);

procedure  GetDiffPrimIdsInPatDyn( idx : integer; var qqarr : tintegerdynarray );
procedure  GetPatIdsInPatDyn( idx : integer; var arr : tintegerdynarray );
function   GetPrimIdsInSelectedPats( var x : tintegerdynarray ): boolean;

procedure GetTerminalStringList( idx : integer );
Procedure GetTerminalIdsList( idx : integer; var arr : tintegerdynarray );

function GetNindep( var nn : integer ): boolean;

//function UnselectDependentBranches : boolean;

function  NPatPrimIdsBeforeX( idx, X : integer ) : integer;

Procedure GetTermList( Root : branch; var Termlist : Tptermlist; var nterm    : longint );

Procedure PatTermList( nodeid : longint; var  termlist : tptermlist; var nterm : longint);

function PatDynTermList( nodeid : longint; var  dyntermlist : tintegerdynarray ) : boolean;

function GetDynTermList( p : branch; var x : tintegerdynarray) : boolean;

function GetDynBranchList( p : branch; var dynbranchlist : Tbp ) : boolean;

Function LevelOfNode( id : longint ) : longint;

//procedure Upbp_N;

Function NofNode( id : longint ) : longint;

Function ActorsofNode( id : longint ) : longint;

Function LengthOfNode( id : longint ) : longint;

Function SwitchesOfNode( id : integer ) : integer;

FUNCTION FreqLenOfNode( id : longint ) : longint;

Function CommonTerminal( idl, idr : longint ) : boolean;

function TestCommon( var list : tintegerdynarray ) : boolean;

var xxmaxy, xxmaxx : integer;

mpplist : TMppArr;

implementation
uses uio24, u7fastarrays, utabletools, DB, ueventtools, math, urawdata, udcommon, sysutils, udynlists, umpmtfunctions, utruth, dialogs, uvariables,
uobspertools, usertools, udynsertools, udatamodule, uvarioustools, utreetools, umhstools, udyntools,
usearchparameters, variants, ubasestats, ushowprogress, forms;

var dynabs : array of Tintpair2;

function xxx( ): boolean;
var i :integer;
begin
result := false;
try

for I := nprim+1 to nnodes do
  with bp[ i ]^ do
  begin

    e_ser := rtupserid;

  end;

except
 exit
end;
result := true;
end;


function GetSide2Side: boolean;
var i :integer;
begin
result := false;
try

setlength( left2rightarr, nnodes+1, 0 );
setlength( right2leftarr, nnodes+1, 0 );

for I := nprim+1 to nnodes do
  with bp[ i ]^ do
  begin
    addint( left2rightarr[ idleft  ], idright );
    addint( right2leftarr[ idright ], idleft );
  end;

if not Side2SideToGrid then exit;


except
 exit
end;
result := true;
end;

function Side2SideToGrid: boolean;
var i, j, k :integer;
begin
result := false;
try

finalize( left2rightmat );
k := 0;
for I := nprim+1 to nnodes do
  with bp[ i ]^ do
  begin
    for j := 0 to high( left2rightarr[ i  ] ) do
    begin
     setlength( left2rightmat, length( left2rightmat ) + 1, 2 );

     left2rightmat[ k, 0 ] := i;
     left2rightmat[ k, 1 ] := left2rightarr[ i, j ];

     inc( k );
    end;
  end;

except
 exit
end;
result := true;
end;

function CopyDynTerms( x : T2dintegerdynarr; var y : tmpp ): boolean;
var i, j : integer;
begin
result := false;
try

  finalize( y );
  setlength( y, length( x[ 0 ] ));

  for i := 0 to high( x ) do
   for j := 0 to high( x[ 0 ] ) do
     if not addint( y[ j ], x[ i, j ] ) then exit;

except
 exit
end;
result := true;
end;

function IsAburriedB( a, b : Tintegerdynarray; Ats, Bts : tmpp ): boolean;
var i, j :integer; found : boolean;
begin
//NB: the same eventtype may occur more than once in either or both terminal strings!
result := false;
try

if not IntListinList( a, b ) then exit;

{if length( Atimes ) * length( Atimes[ 0 ] ) >
   length( Btimes ) * length( Btimes[ 0 ] )then exit;}

for i := 0 to high( a ) do
begin

 found := false;

 for j := 0 to high( b ) do
   if a[ i ] = b[ j ] then
   begin

     if IntListInList( Ats[ i ], Bts[ j ] ) then
     begin
      found := true;
      break;
     end;

   end;
   if not found then exit;

end;

except
 exit
end;
result := true;
end;

function UnselectBurriedPatterns : boolean;
var i : integer;
begin
result := false;
try

  for I := nprim+1 to High(bp) do
    with bp[i]^ do
     if isburried then selected := False;

except
 exit
end;
result := true
end;

function SelectDefaultPatterns : boolean;
var i : integer;
begin
result := false;
try

  N_patterns := CountSelectedIDs( nprim+1, nnodes );

  for i := nprim+1 to nnodes do
  with bp[i]^ do
  begin

     selected := ( indep = seldefaults[0] ) and
                 ( (not isburried) = seldefaults[1] );

  end;

  N_patterns := CountSelectedIDs( nprim+1, nnodes );

except
  exit
end;
result := true;
end;

function CountIndepBurriedetc : boolean;
var i : integer;
begin
result := false;
try

  nindep    := 0;
  nburried  := 0;
  nbranch   := 0;
  ntopnodes := 0;

  for i := nprim+1 to nnodes do
  with bp[i]^ do
  begin

     if indep   then inc( nindep   );

     if isburried then inc( nburried );

     if isbranch  then inc( nbranch );

     if isleftnode  > 0 then inc( nisleftnode );

     if isrightnode > 0 then inc( nisrightnode );

     if ( isleftnode  > 0 ) and ( isrightnode > 0 )
                       then inc( nisleftandrightnode );


     if (( isleftnode  > 0 ) or ( isrightnode > 0 )) and
     (not (( isleftnode  > 0 ) and ( isrightnode > 0 ) ))
                       then inc( nisleftorrightnode );

  end;

  ntopnodes := nnodes - nprim - nbranch;

  N_patterns := CountSelectedIDs( nprim+1, nnodes );

except
  exit
end;
result := true;
end;

function SetDependentAndBurried : boolean;
var i, ix, k :integer; xxx, yyy : tmpp;
begin
result := false;
try

  setlength( mpplist, nnodes - nprim +1 );
  setlength( xxx, length( mpplist ));
  setlength( yyy, length( mpplist ));

  for i := nprim+1 to nnodes do
  with bp[i]^ do
  begin

     selected := true;

     isburried := false;

     indep     := true;

     isbranch  := false;

     isleftnode  := 0;
     isrightnode := 0;

     error   := 0;

     PatDynTermList( i, xxx[ i-nprim-1 ] );

     GetAllIdsInPat( i, yyy[ i-nprim-1 ] );

//     patuptabs( i );
//     CopyDynTerms( dynterms, mpplist[ i - nprim -1 ]  );

  end;

  for ix := nprim+1 to nnodes do
  with bp[ ix ]^ do
  begin
     bp[ left^.id  ]^.isbranch := true;
     bp[ right^.id ]^.isbranch := true;

     inc( bp[ left^.id  ]^.isleftnode );
     inc( bp[ right^.id ]^.isrightnode );

     i := ix - nprim -1 ;

     indep := true;
     for k := 0 to High( yyy[ i ] ) do
        if ( yyy[ i, k ] <> ix ) and ( n = bp[ yyy[ i, k ] ]^.N ) then
          bp[ yyy[ i, k ] ]^.indep := false;

  end;

(*
  // burriedness (only for independent nodes):
  for ix := nprim+1 to nnodes do
  with bp[ ix ]^ do
  if indep then
  begin

     i := ix - nprim -1 ;

     isburried := false;

     for jx := nprim+1 to nnodes do
     if ( ix <> jx ) and
        ( n = bp[ jx ]^.N )then
      begin

         j := jx - nprim-1;

         if (not inlist( yyy[ j ], ix )) then  //ix not a branch of jx
           if IsAburriedB( xxx[ i ], xxx[ j ], mpplist[i], mpplist[j] ) then
           begin

             isburried := true;
             break;

           end;

      end;
  end;

  if not GetSide2Side then exit;
*)

  N_patterns := CountSelectedIDs( nprim+1, nnodes );

  finalize( mpplist );
  finalize( xxx );
  finalize( yyy );

except
 exit
end;
result := true;
end;


Procedure SetMarkers( p : branch; topN, crit : integer );
begin
if p <> nil then
 begin

    p^.markerval := round(( topn / p^.n ) * 100 );
    p^.marker    := p^.markerval >= crit;

  SetMarkers( p^.left, topn, crit );
  SetMarkers( p^.right, topn, crit );

 end;
end;

Procedure SetNodeMarkerDictorParameters( p, ptop : branch; loopids : tintegerdynarray; var repeats : tintegerdynarray );
begin
 if p <> nil then
 with p^ do
 begin

try

   marker := inlist( markersInPatsdir[ id ],      ptop^.ID );

except
 exit;
end;

   if focalid < 1 then
   begin

      predictor   := inlist( predictorinpatsdir[ id ],   ptop^.ID );
      if predictor then
       if inlist( loopids, id ) then
        if GetIdPointerInTree( ptop, id, false ) = p
         then predictor := false;

      //---

      retrodictor := inlist( retrodictorinpatsdir[ id ], ptop^.ID );

     if retrodictor then
       if inlist( loopids, id ) then
        if GetIdPointerInTree( ptop, id, true ) = p
         then retrodictor := false

   end
   else
   begin
    predictor     := inlist( predictorandtargetdir[   id, focalid ], ptop^.ID );
    retrodictor   := inlist( retrodictorandtargetdir[ id, focalid ], ptop^.ID )
   end;

   SetNodeMarkerDictorParameters( left,  ptop, loopids, repeats );
   SetNodeMarkerDictorParameters( right, ptop, loopids, repeats );
 end;
end;

Procedure SetMarker2PreRetrodictor( p, ptop : branch );
begin
if focalid > 0 then
 if p <> nil then
 begin

   if p^.marker then
   begin
     if mutuallyexclusivebranches( p, ptarget ) then
     begin

       if ComesFirst( ptop, p, ptarget )
        then p^.predictor := true;

       if ComesFirst( ptop, ptarget, p )
        then p^.retrodictor := true;

     end;
    end;

  SetMarker2PreRetrodictor( p^.left,  ptop );
  SetMarker2PreRetrodictor( p^.right, ptop );

 end;
end;


function SetFRforall: boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to high( bp ) do
   if bp[ i ] <> nil then
    with bp[ i ]^ do
      nodefr := frcurrent;

except
 exit
end;
result := true;
end;

function ClearRelationalParameters: boolean;
var i :integer;
begin
result := false;
try
  for i := 0 to High( bp ) do
  if bp[ i ] <> nil then
   with bp[ i ]^ do
   begin
     marker := false;

     marked := false;

     markerval := -1;

     loop := false;

     predictor := false;

     target := false;
   end;
except
 exit
end;
result := true;
end;


function ClearParameter( paraname : string ) : boolean;
var i, ix :integer;
begin
result := false;
try
ix := -1;

for i := 0 to high( bpParameterNames ) do
  if bpParameterNames[ i ] = lowercase( trim(paraname) ) then
  begin
   ix := i;
   break;
  end;

for i := 1 to nnodes do
  with bp[ i ]^ do
   case ix of

    0 : begin   //marker

      marker := false;

    end;

    1 : begin  //marked

      marked := false;

    end;

    2 : begin  //markerval

      markerval := -1;

    end;

    3 : begin // burst

      burst := false;

    end;

    4 : begin // hasburst

      hasbursts := false;

    end;

    5 : begin // loop

      loop := false;

    end;

    6 : begin // packet

      packet := false;

    end;

    7 : begin //predictor

      predictor := false;

    end;

    8 : begin //target

      target := false;

    end;

  end;

except
 exit
end;
result := true;
end;


function ClearMarkers: boolean;
var i :integer;
begin
result := false;
try

for I := 1 to High( bp ) do
  with bp[ i ]^ do
  begin
   marker    := false;
   marked    := false;
   markerval := -1;
  end;

except
 exit
end;
result := true;
end;


function PairInList( a, b : integer; x, y : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to High( x ) do
    if ( a = x[ i ] ) and ( b = y[ i ] ) then
    begin
      result := true;
      exit;
    end;

except
 exit
end;
end;

function GetCooccurrenceTable( u : tintegerdynarray; var q : tmpp; var nn : integer ): boolean;
var i, j, k, jj, kk : integer; x, w, z : tintegerdynarray;
begin
result := false;
try

  setlength( q, length( u ), length( u ));

  for i := 0 to High( q ) do
    for j := 0 to High( q[ 0 ] ) do
     q[ i, j ] := 0;

  nn := 0;
  for i := nprim+1 to nnodes do
  with bp[ i ]^ do
    if selected then
    begin

       inc( nn );

       GetDiffPrimIdsInPatDyn( i, x );

       finalize( w );
       finalize( z );

       for j := 0 to high( x ) do
        for k := 0 to High( x ) do
         if j <> k then
           if not PairInList( j, k, w, z ) then //count only once for each pattern
           begin

             jj := IndexInList( u, x[ j ] );
             kk := IndexInList( u, x[ k ] );

             inc( q[ jj, kk ] );

             addint( w, j );
             addint( z, k );

           end;
      end;

except
 exit
end;
result := true;
end;

function GetPrimIdsInSelectedPats( var x : tintegerdynarray ): boolean;
var i, j :integer; z : tintegerdynarray;
begin
result := false;
try

 finalize( x );

 if nnodes > nprim then
  for i := nprim+1 to nnodes do
  with bp[ i ]^ do
    if selected then
    begin
     GetDiffPrimIdsInPatDyn( i, z );
     for j := 0 to high( z ) do
        addintifnew( x, z[ j] );
    end;

except
 exit
end;
result := true;
end;

function iseventtype( id : integer ) : boolean;
begin
 result := id <= nprim;
end;

function ispattern( id : integer ) : boolean;
begin
 result := id > nprim;
end;

function ispacket( id : integer ) : boolean;
begin
  result := inrange(  id, 1, nnodes ) and bp[ id ]^.packet
end;

function IsTopPattern( idx : integer; var yes : boolean ): boolean;
var i :integer;
begin
result := false;
try

  yes := true;
  if nnodes > nprim then
  for i := nprim+1 to nnodes do
  with bp[ i ]^ do
    if ( idx = left^.id ) or ( idx = right^.id  ) then
    begin
      yes := false;
      result := true;
      exit;
    end;

except
 exit
end;
result := true;
end;

function SelTopPatternsOnly: boolean;
var i :integer;
begin
result := false;
try

  if nnodes > nprim then
  for i := nprim+1 to nnodes do
  with bp[ i ]^ do
  begin
   if left^.id  > nprim then unselect( left^.id );
   if right^.id > nprim then unselect( right^.id );
  end;

except
 exit
end;
result := true;
end;

function MHSselTopSubPatterns( table : TFDTable; kind : byte ): boolean;
var startid : integer; x : Tintegerdynarray;
begin
result := false;
try

   with table do
   begin

      finalize( x );

      first;
      startid := fieldbyname('id').AsInteger;

      while not eof do
      begin

         if fieldbyname('selected').AsBoolean then
         begin

           if ( fieldbyname('idleft').AsInteger  >= startid ) then
               addint( x, fieldbyname('idleft').AsInteger );

           if ( fieldbyname('idright').AsInteger  >= startid ) then
               addint( x, fieldbyname('idright').AsInteger );

         end;

       next;
      end;

      first;
      while not eof do
      begin
         if fieldbyname('selected').AsBoolean then
           if inlist( x, fieldbyname('id').AsInteger ) then
           begin
             edit;
             case kind of
               0 : fieldbyname('selected').AsBoolean := false;
               1 : fieldbyname('selected').AsBoolean := false;
             end;
           end;
        next;
      end;
   end;

except
 exit
end;
result := true;
end;

Function InitFocpredtarg : boolean;
var i : integer;
begin
result := false;
try

  for I := 1 to High(bp) do
    with bp[ i ]^ do
     begin
       marker      := false;
       focalmarker := false;
       predictor   := false;
       retrodictor := false;
       target      := false;
     end;

except
 exit;
end;
result := true;
end;

function SelectTopSubPatterns( ATable : TFDTable; allfiles : boolean; topsub : byte ): boolean;
var q : tbookmark;
begin
result := false;
try

  with dm.basetable do
  begin

    if (not active) then exit;

    if isempty then
    begin
     result:= true;
     exit;
    end;

    if allfiles then
    begin
     first;
     q := getbookmark;
    end;

    while not eof do
    begin

      ATable.Filtered := false;
      ATable.Filter := 'dataname = ' + QuotedStr(fieldbyname('dataname').asstring);
      ATable.Filtered := true;

      if not MHSselTopSubPatterns( ATable, topsub ) then exit;

       //if not MHSstats2Base( fieldbyname('dataname').asstring ) then continue;

       if not allfiles then break;

      next;
    end;

    if allfiles then gotobookmark( q );

    ATable.Filtered := false;

  end;

except
 exit;
end;
result := true;
end;


function SelSubPatternsOnly: boolean;
var i :integer; yes : boolean;
begin
result := false;
try

  if nnodes > nprim then
  for i := nprim+1 to nnodes do
  if IsSelected( i ) then
  begin
    if not istoppattern( i, yes ) then exit;
    if yes then unselect( i );
  end;

except
 exit
end;
result := true;
end;

function SelUnselBpIds( i1, i2 : integer; v : boolean ) : boolean;
var i : integer;
begin
result := false;
try

 for i := i1 to i2 do
  bp[ i ]^.selected := v;

except
 exit
end;
result := true;
end;

function SelUnselBpIdsList( x : tintegerdynarray; v : boolean ): boolean;
var i :integer;
begin
result := false;
try

  SelUnselBPIds( 1, nnodes, false );

  for i := 0 to high( x ) do
   if inrange( x[ i ], 1, nnodes ) then
    bp[ x[ i ] ]^.selected := v;

except
 exit
end;
result := true;
end;


function SelectAllMHSpats ( s : string; independentonly : boolean ): boolean;
begin
result := false;
try

   if not ResetMHSselection( dm.MHStable, s, independentonly ) then exit;

   if not dm.MHSrandomtable.isempty then
    if not ResetMHSselection( dm.MHSrandomtable, s, independentonly ) then exit;

except
 exit
end;
result := true;
end;
(*
function DatReverseSelection( table : TFDTable; dname : string ) : boolean;
var i, k :integer; yes : boolean; oldfilter : string; bmlist : Tdynbmarray;
begin
result := false;
try

 finalize( bmlist );

   if not GetSelectionBookMarks( table, dname, bmlist ) then exit;

   if not ResetToAllPats( dname ) then exit;

   if not BookMarkSelection( table, false, bmlist ) then exit;

 finalize( bmlist );

except
 exit
end;
result := true;
end;
*)

function ReverseSelection( start, stop : integer ): boolean;
var i, k :integer;
begin
result := false;
try

 if not ( ( start <= stop ) and
    inrange( start, 1, nnodes ) and inrange( stop, 1, nnodes ) ) then exit;

 k := 0;
 for i := start to stop do
   with bp[ i ]^ do
    if indep then inc( k );
  showmessage('k=' + inttostr( k ));

 for i := start to stop do
   with bp[ i ]^ do
    if indep then
     selected := not selected;

except
 exit
end;
result := true;
end;


{
function SelAndSaveTopPatternsOnly: boolean;
begin
result := false;
try

  if not SelTopPatternsOnly then exit;

  with dm.basetable do
     if not updatemhsselection( dm.mhstable, fieldbyname('dataname').asstring ) then exit;

except
 exit
end;
result := true;
end;

function SelAndSaveSubPatternsOnly: boolean;
begin
result := false;
try

  if not SelSubPatternsOnly then exit;

  with dm.basetable do
     if not updatemhsselection( dm.mhstable, fieldbyname('dataname').asstring ) then exit;

except
 exit
end;
result := true;
end;
}

function FreeBp( first : integer ): boolean;
var i, k :integer;
begin
result := false;
try


  k := high( bp );
  if (k >= first ) then
   for i := first to k do
   if assigned( bp[ i ] ) then
   begin
    dispose( bp[ i ] );
    bp[ i ] := nil;
   end;

  if first > 0 then
   setlength( bp, first )
   else finalize( bp );

except
 exit
end;
result := true;
end;

function GetOccTrees( id : integer; var occtrees : tbp ): boolean;
var  i, etn : integer;
begin
result := false;
try

 PatUpTabs22( id );
 finalize( occtrees );

 with bp[ id ]^ do
  for i := 0 to n-1 do
  begin

    etn  := 0;
    setlength( occtrees, length( occtrees ) + 1 );
    if not CopyBPtree( bp[ id ], occtrees[ high( occtrees ) ] {, etn} ) then exit;

    etn  := 0;
    if not Times2TreeOcc( occtrees[ high( occtrees ) ], etn, dynterms[ i ] ) then exit;

  end;

except
 exit
end;
result := true;
end;

function Getmaxlevel : integer;
var i : integer;
begin
 result := 0;
 for i := 1 to high( bp ) do
  with bp[ i ]^ do
   if level > result then result := level;
end;

function GetmaxSelectionLevel : integer;
var i : integer;
begin
 result := 0;
 for i := 1 to high( bp ) do
  with bp[ i ]^ do
   if selected then
    if level > result then result := level;
end;


function GetLeavesToLevel( tolevel : integer; var levaeslist : tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try

 finalize( levaeslist );
 if high( bp ) < nprim+1 then exit;

 for i := nprim+1 to high( bp ) do
 with bp[ i ]^ do
  if isselected( i ) and ( level <= tolevel ) then
  begin
   if idleft  <= nprim then addintifnew( levaeslist, idleft  );
   if idright <= nprim then addintifnew( levaeslist, idright );
  end;

except
  showmessage( 'GetLeavesToLevel exception' );
  exit;
end;

result := true;
end;

function NActorsInPat( id : integer; var nactors, naswitches : integer ) : boolean;
var i, last : longint;  x, y, e : tintegerdynarray;
begin
result := false;
try
 try

  finalize( x );
  finalize( y );

  if nprim <> eventtypelist.Count then
  begin
    showmessage('NActorsInPat (1): nprim <> eventtypelist.Count');
    exit;
  end;

  GetDiffPrimIdsInPatDyn( id, x );

  if nprim <> eventtypelist.Count then
  begin
    showmessage('NActorsInPat (2): nprim <> eventtypelist.Count');
    exit;
  end;

  nactors    := 0;
  naswitches := -1;
  last := -1;

 try
  for i := 0 to high( x ) do
  begin

    if not inrange( x[ i ]-1, 0, eventtypelist.Count-1 ) then
    begin
      showmessage( 'NActorsInPat error i=' + inttostr( i ));
      exit;
    end;

    if not EventType2DynArr( eventtypelist[ x[ i ]-1 ], e ) then exit;

    if not addintifnew( y, e[ 1 ] ) then exit;

    if e[ 1 ] <> last then inc( naswitches );

    last := e[ 1 ];

  end;
 except
   exit;
 end;

  nactors := length( y );

finally
 finalize( x );
 finalize( y );
end;
except
 exit;
end;
result := true;
end;

function UpActorsAndSwitches : boolean;
var i, nn : integer;
begin
result := false;
try

 if nnodes > nprim then 
  for i := nprim+1 to nnodes do
   if bp[ i ] <> nil then
    if not nActorsInpat( i, bp[i]^.nactors, bp[i].nswitches ) then exit;

except
 exit
end;
 result := true;
end;

Procedure InitPrimLengthsOfNode( p : branch );
begin
if p <> nil then
 with p^ do
 begin

    if id <= nprim
     then len := 1
     else len := 0;

    if left  <> nil then InitPrimLengthsOfNode( left );

    if right <> nil then InitPrimLengthsOfNode( right );

 end;
end;


function SetLengthOfNode( p : branch ) : boolean;
var finished : boolean;
Procedure xxx( p : branch );
begin
if p <> nil then
 with p^ do
 begin

  finished := true;

  if id > nprim then
  if ( left^.len > 0 ) and ( right^.len > 0 )
   then len := left^.len + right^.len;

  if len < 1 then finished := false;

  if left  <> nil then xxx( left );
  if right <> nil then xxx( right );

 end;
end;
begin
result := false;
try

 InitPrimLengthsOfNode( p );
 finished := false;

 while not finished do
  xxx( p );

except
  exit
end;
result := true;
end;

function UpLevLenLeftRightPointers : boolean;
var i  : longint;
begin
result := false;
try

  for i := 1 to nprim do
  if bp[ i ] <> nil then
  with bp[i]^ do
  begin
   level := 0;
   len   := 1;
   idleft  := -1;
   idright := -1;
   left  := nil;
   right := nil;
  // freeandnil( left );
  // freeandnil( right );
  end;

  if nnodes > nprim then
  begin

      // set left and right pointers:

      for i := nprim+1 to nnodes do
      if bp[ i ] <> nil then
      with bp[ i ]^ do
      begin

//        level :=  -1 ;
//        len   :=  -1 ;

        if inrange( idleft, 1, high( bp ))
         then left := bp[ idleft  ] ;

        if inrange( idright, 1, high( bp ))
         then right := bp[ idright  ] ;

      end;

  {    fini := false;
      while not fini do
      begin

         fini := true;
         for i := nprim+1 to nnodes do
         with bp[ i ]^ do
          if (( left^.level <> -1 ) and ( right^.level <> -1 )) then
          begin
            level := max( right^.level, left^.level ) + 1 ;
            len   := right^.len + left^.len
          end
          else fini := false;

      end;
      }

  end;

 // if not CondProb then exit;

  //if not UpActorsAndSwitches then exit;

except
 exit
end;
result := true;
end;

Procedure OffPatLevLen( r : branch );
begin
 if r = nil then exit;
 with r^ do
 begin

   if (left  <> nil) then OffPatLevLen( left );

   if r^.ID <=nprim then
   begin
     len   := 1;
     level := 0
   end
   else
   begin
     len   := -1;
     level := -1;
   end;

   if ( right  <> nil ) then OffPatLevLen( right ); //showmessage('ups-right');
 end;

end;

Procedure UpPatLevLen( r : branch; var fini : boolean );
begin
 if r = nil then exit;
 with r^ do
 begin

   if ( left  <> nil )  then UpPatLevLen( left, fini );

   if ID > nprim then
    if (( left^.len > 0 ) and ( right^.len > 0 )) then
     begin
        level := max( right^.level, left^.level ) + 1 ;
        len   := right^.len + left^.len
     end
     else fini := false;

   if ( right  <> nil ) then UpPatLevLen( right, fini );

 end;
end;

function AddAllBossNodes( var z : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try
  if length( z ) > 0 then
  begin

    i := 0;
    while i <= high( z ) do
    begin
     if ( z[ i ] > nprim ) then
      if z[ i ] <= high( Bossids ) then
       with bp[ z[ i ] ]^ do
        begin

          AddIntList( z, Bossids[ z[ i ] ], true );

        end;
      inc( i );
    end;
  end;
except
 exit
end;
result := true;
end;

function UpLevLenOfIdsList( z : tintegerdynarray ): boolean;
var i, j :integer; fini : boolean;
begin
result := false;
try

if length( z ) > 0 then
begin

   for i := 0 to high( z ) do
    if z[ i ] > nprim then
     if bp[ z[ i ] ] <> nil then
      with bp[ z[ i ] ]^do
      begin

        OffPatLevLen( bp[ z[ i ] ] );

        fini := false;
        while not fini do
        begin
          fini := true;
          UpPatLevLen( bp[ z[ i ] ], fini );
        end;

      end;

 if not CheckLeftRightPointers and CheckBp then
 begin
  showmessage('InitNonTermNode: not CheckLeftRightPointers and CheckBp: error') ;
  exit;
 end;

end;

except
 exit
end;
result := true;
end;



function CheckBp: boolean;
var i : integer; dyntermlist : tintegerdynarray;
begin
result := false;
try

  for i := nprim+1 to nnodes do
    if not PatDynTermList( i, dyntermlist ) then
    begin
     showmessage('CheckBp: PatDynTermList error in bp');
     exit;
    end;

  for i := nprim+1 to nnodes do
    if not CheckBpMpMt( bp[ i ] ) then
    begin
     showmessage('CheckBp: CheckBpMpMt errors in bp');
     exit;
    end;

  for i := nprim+1 to nnodes do
    if not PatUpTabs22( i ) then
    begin
     showmessage('CheckBp: PatUpTabs errors in bp');
     exit;
    end;

except
 exit
end;
result := true;
end;

function AddToBp( i : integer ): boolean;
begin
result := false;
try
  if i > high( bp ) then
  begin
    setlength( bp, i+1 );
    //new( bp[ i ] )
  end;
except
  exit
end;
result := true;
end;

function GetMaxLength : integer;
var i : integer;
begin
result := -1;
try

 for i := 0 to high( bp ) do
   if bp[ i ]^.len > result then
     result := bp[ i ]^.len;

except
   exit
end;
end;


function RemoveLastBpBranch : boolean;
begin
result := false;
try

 if length( bp ) <= 0 then exit;

  finalize( bp[ high( bp ) ] );

except
  exit
end;
result := true;
end;

function GetMaxMhsLevel : integer;
var i, mxlev : integer;
begin
mxlev := -99999;
for i := 1 to nnodes do
 if bp[i]^.level > mxlev then mxlev := bp[i]^.level;

result := mxlev;
end;

function GetBranchList( Root : branch; var list : Tptermlist; var nx : longint ) : boolean;
begin
result := false;
if root <> nil then
with Root^ do
begin

  inc( nx );
  if nx > maxterminals then
  begin
     exit
  end;
  List^[ nx ] := id ;

 if left <> nil then
 begin
   if left = root then exit;
   GetBranchList( left, list, nx );
 end;

 if right <> nil then
 begin
   if right = root then exit;
   GetBranchList( right, list, nx );
 end;
end;
result := true;
end;

Procedure PatBranchList( nodeid : longint; var  termlist : tptermlist; var nterm : longint);
begin
nterm := 0;
   GetBranchList( bp[ nodeid ], termlist, nterm );
end;

Function BranchCommon( p : branch ) : boolean;
begin
result := ( p^.bd1 = 0 ) and
     CommonTerminal( p^.idleft, p^.idright ) ;
end;

Function IsBurst( id : longint ) : boolean;
begin
 result := bp[id]^.burst;
end;

function HasBurst( id : integer ) : boolean;
var found : boolean; topid : integer;
  procedure xx( px : branch  );
  begin
  if px <> nil then
  with px^ do
  begin

    if ( not found ) and ( id > nprim ) then
    begin
     if (id <> topid) and burst then
     begin
      found := true;
      exit;
     end;
    end;

    if left <> nil then xx( left );

    if right<> nil then xx( right );

  end;
 end;
begin
 found := false;
 topid := id;
 xx( bp[ id ] );
 result := found;
end;

function hasorisburst( id : integer  ) : boolean;
begin
 result := bp[ id ]^.Burst or hasburst( id );
end;

Procedure Lumper( p : branch;  idl, idr : longint; thelumpfactor : extended );
begin
if thelumpfactor > 1 then exit;
with p^ do begin

  if (idl <= nprim ) and  bp[ idl ]^.canlumped and ( cpb > thelumpfactor )
   then SetLeftLumped( idl );

  if (idr <= nprim ) and  bp[ idr ]^.canlumped and ( cpf > thelumpfactor )
   then SetRightLumped( idr );

 end;
end;

function InitializeBranch( var p : branch ) : boolean;
begin
result := false;
try

 p^.left  := nil;
 p^.right := nil;

except
 exit
end;
result := true;
end;

function AddInitializedBranch : boolean;
begin
result := false;
try

 setlength( bp, length( bp ) + 1 );

 new( bp[ high( bp ) ] );

 bp[ high( bp ) ]^.ID := high( bp );

 if not InitializeBranch( bp[ high( bp ) ] ) then exit;

except
 exit
end;
result := true;
end;

function SetInitializedBranch( i : integer ) : boolean;
begin
result := false;
try

 if i > high( bp ) then
  setlength( bp, i + 1 );

 if bp[ i ] = nil
  then new( bp[ i ] );

 with bp[ i ]^ do
 begin
   ID := i;
   left  := nil;
   right := nil;
 end;

except
 exit
end;
result := true;
end;

{
function disposeBpFrom( patternsonly : boolean ) : boolean;
var i, j, m, kx : longint;
begin
result := false;
try

 if length( bp ) <= 1 then
 begin
  result := true;
  exit;
 end;

 if patternsonly then
  if length( bp ) = nprim+1 then
  begin
   result := true;
   exit;
  end;

 //showmessage(inttostr( high( bp ) ));

 if patternsonly then m := nprim+1 else m := 1;

 kx := high( bp );

if high( bp ) >= m then 
 for i := m to kx do
 if bp[ i ] <> nil then
 begin
  freeandnil( bp[i]^.left );
  freeandnil( bp[i]^.right );
 end;

 for i := m to high( bp ) do
  if bp[ i ] <> nil
   then freeandnil( bp[ i ] );

 setlength(  bp, m );   //08-May-09
except
 exit
end;

result := true;
end;
}


Function CommonTerminal( idl, idr : longint ) : boolean;
var a, b, c : tintegerdynarray;
begin
result := false;
try
 try

  if not GetDynTermList( bp[ idl ], a ) then exit;

  if not GetDynTermList( bp[ idr ], b ) then exit;

  if not GetABsection( a, b, c ) then exit;

  result := length( c ) > 0;

  {if result then
    showmessage('length( c ) > 0 '); }

finally
  finalize( a );
  finalize( b );
  finalize( c );
 end;
except
  exit
end;
end;

function TestCommon( var list : tintegerdynarray ) : boolean;
var i : longint;
begin
result := false;
try

 finalize( list );
 For i := nprim+1 to nnodes do
 with bp[ i ]^ do
 begin

  if ( bd1 = 0 ) and CommonTerminal( idleft, idright ) then
   addint( list, i ) ;

 end;
except
 exit;
end;
result := true;
end;

Function PCincluded(  A, B : TpPatTab ; ida, idb : longint;
                      var common, fcom, lcom : longint ) : longint ;

var i , j ,  na , nb , ilen , jlen , irow , jrow  : longint ;
    fA , fB , fAB , pro    : real ;
begin

 na := n_eloccs( ida );
 nb := n_eloccs( idb );

 ilen := bp[ ida ]^.len;
 jlen := bp[ idb ]^.len;

 common := 0;
 fcom := 0;
 lcom := 0;

 i := 1;
 j := 1;

while (i <= na ) and ( j <= nb ) do
begin

    irow := (i div ilen) + 1;
    jrow := (j div jlen) + 1;

    if A^[ i ] = B^[ j ] then
    begin
      inc( common );
      if ( irow = jrow ) then
      begin
       if ( i mod ilen = 1 ) and ( j mod jlen = 1 )  then inc( fcom );
       if ( i mod ilen = 0 ) and ( j mod jlen = 0 )  then inc( lcom );
      end;
      inc( i );
    end;

    if A^[ i ] < B^[ j ] then inc( i );
    if B^[ j ] < A^[ i ] then inc( j );

end;

   fA := NA;  fB := NB; fAB := common ;

   Pro := fAB / fA ;

   If NB < NA then Pro := fAB / fA ;

   result := round( Pro * 100. );

{  if round( Pro * 100. ) > 0 then writeln('PcIncluded=', round( Pro * 100. )); readln;}

end;

Procedure IncluDrop( ida, idb , crit : longint; occarr : tppattab;var count : longint  );
var PCI, common , fcom , lcom, idx : longint;
begin

 PatUpTabs22( idb ); { --> PatAbsTab and Dynterms }

 if not AbsTab2DynColumns( nofnode(idb), lengthofnode(idb), ycolumns ) then exit;

 PCI := PCincluded( Occarr, PatAbsTab, ida, idb, common, fcom, lcom );

 If PCI < Crit then exit;

 if n_eloccs( ida ) < n_eloccs( idb )
  then idx := ida
  else idx := idb;

 if pci >= crit then
    with bp[ idx ]^ do
    begin
     indep := false;
     redun := true;
     unselect( idx );
    end;

  inc( count );

end;


Function N_eloccs( id : longint ) : longint;
begin
 with bp[ id ]^ do N_eloccs := n * len;
end;


(*
  procedure Upbp_N;
  var i : integer;
  begin
    for i := 1 to nnodes do with bp[i]^ do
     n := mp[ b_ser+1 ] - mp[ b_ser ];
  end;
*)


Function CheckLeftRightPointers : boolean;
var i : longint;
begin
result := false;
try

  if nnodes <= nprim then
  begin
   result := true;
   exit;
  end;
  
  for i := nprim+1 to nnodes do
    with bp[ i ]^  do
     if ( left  <> bp[ idleft ] ) or  ( right <> bp[ idright ] ) then
     begin
      showmessage('CheckLeftRightPointers: error id, idleft, idright ='+ inttostr(id)
                                + ' ' + inttostr(idleft) + ' ' + inttostr(idright) );
      exit;
     end;

except
  showmessage('CheckLeftRightPointers: exception');
  exit;
end;
result  := true;
end;

function InitPrimNode( newid : longint; pnode : branch; nxx : longint; xx : tintpair ) : boolean;
begin
result := false;
try
  if pnode = nil then
  begin
   showmessage('InitPrimNode  pnode = nil');
   halt;
  end;

  with pnode^ do
  begin

     id := newid ;

     selected  := true;

     primitive := true;

     idleft  := -1;
     idright := -1;

     left  := nil;
     right := nil;

     redun := false; { has no meaning for primitives }

     canlumped   := true;
     leftlumped  := false;
     rightlumped := false;
     lumped      := false;

     n := nxx ;
     if n < 0 then
     begin
       showmessage('InitPrimNode: n < 0;  n=' + inttostr( n ));
     end;

     ninselectedsamples := -1;

     b_ser  := xx[ 1 ];
     e_ser  := xx[ 2 ];

     len    := 1;
     level  := 0;
     left   := nil;
     right  := nil;
     bd1     := 0 ;
     bd2     := 0 ;
     node_p := 0.0 ;

     qFast  := false;

     Burst  := false;

     isposassociate := false;
     isnegassociate := false;

     npositive := 0;
     nnegative := 0;

//     freeandnil( left  );
     if left <> nil then
     begin
      dispose( left );
      left := nil;
     end;

//     freeandnil( right );
     if right <> nil then
     begin
      dispose( right );
      right := nil;
     end;

     terminalno := -1;

{     nodecolo  := 0;
     nodestyles  := [];
     upper_case := 0;
     nodefontcolor := 0;
 }

     nodefr := frcurrent;

     marked    := false;

     if length( currsearchparam ) < 1 then
      if not SearchParamTable2Arr( currsearchparam ) then exit;

    { if getnperiods > 0 then
      percentsamples := round(( NodeInPeriods( id ) / getnperiods ) * 100. )
      else
      begin
       showmessage('Number of observation periods = ' + inttostr( getnperiods ));
       exit;
     end; }

   end;
except
 exit
end;
result := true;
end;


function PatternsFound : boolean;
begin
result := false;
try

 if nnodes <= nprim then exit;

except
 exit
end;
result := true;
end;

function CheckBpMpMt( R : branch ) : boolean;
var SubSer : TIntegerDynArray;
begin
result := false;
try

   if r = nil then exit;

   if (r^.left <> nil) then CheckBpMpMt( r^.left );

   if not SerId2DynIntarr( r^.b_ser, SubSer ) then exit;

   if not CheckOrder( subser, 0 )then
   begin
    exit;
   end;

   if not SerId2DynIntarr( r^.e_ser, SubSer ) then exit;

   if not CheckOrder( subser, 0 )then
   begin
    exit;
   end;

   if ( r^.right <> nil ) then CheckBpMpMt( r^.right );

   finalize( subser );

except
 exit;
end;
result := true;
end;

Procedure  GetIdsInPat( idx : integer; var xlist : tptermlist ; var n : integer);
var m : integer;
Procedure GetIds( R : branch );
begin
 if r = nil then exit;

   if (r^.left  <> nil) {and ( r^.ID > nprim )} then getids( r^.left );

      inc( m );
      xlist^[m] := r^.id ;

   if ( r^.right  <> nil ) {and ( r^.ID > nprim )} then getids( r^.right ); //showmessage('ups-right');

end;

begin
  m := 0;
  if xlist <> nil then getids( bp[idx] );
  n := m;
  {showmessage('GetIdsInPat: idpat, n = ' + int2str(idpat) + '  ' + int2str(n));}
end;

function GetDiffIdsInPatDyn( idx : integer; var arr : tintegerdynarray ) : boolean;
Procedure GetIds( R : branch );
begin
try
 if r = nil then exit;

   if (r^.left  <> nil ) {and ( r^.ID > nprim )}
     then getids( r^.left );

   addintifnew( arr, r^.id );

   if ( r^.right <> nil ) {and ( r^.ID > nprim )}
     then getids( r^.right ); //showmessage('ups-right');

except
  showmessage('idx=' + inttostr( idx ) + ' nnodes=' + inttostr( nnodes ));
  exit
end;
end;
begin
result := false;
try
  finalize( arr );

  if ( idx <= high( bp )) and ( bp[ idx ] <> nil )then
  begin
    getids( bp[ idx ] );
  end
  else exit;
except
 exit
end;
result := true;
end;

function NewGetDiffIdsInPatDyn22( idx : integer ) : tintegerdynarray;
  Procedure GetIds( R : branch );
  begin
  try
   if r = nil then exit;

     if (r^.left  <> nil ) {and ( r^.ID > nprim )}
       then getids( r^.left );

     addintifnew( result, r^.id );

     if ( r^.right <> nil ) {and ( r^.ID > nprim )}
       then getids( r^.right ); //showmessage('ups-right');

  except
    exit
  end;
  end;
begin
finalize( result );
try
  if idx <= high( bp ) then
    getids( bp[ idx ] );
except
 exit
end;
end;

function NilBranchinPat( p : branch ): boolean;
var found : boolean;
Procedure xxx( R : branch );
begin
 if r = nil then exit;
 with r^ do
 begin

   if ( ID > nprim ) and ( left = nil ) then
   begin
      found := true;
      exit
   end;

   if ( ID > nprim ) and ( right = nil ) then
   begin
      found := true;
      exit
   end;

   if ( left  <> nil ) then xxx( left );

   if ( right <> nil ) then xxx( right ); //showmessage('ups-right');

  end;
end;
begin
result := false;
try

 found := false;
 xxx( p );

except
 exit
end;
result := found;
end;


function IdInPat( p : branch; idx : integer ): boolean;
var found : boolean;
Procedure InPat( R : branch );
begin
 if r = nil then exit;

   if (r^.left  <> nil) then InPat( r^.left );

   if r^.id = idx then
    found := true;

   if ( r^.left  <> nil ) then InPat( r^.right ); //showmessage('ups-right');

end;
begin
result := false;
try

 found := false;
 inpat( p );

except
 exit
end;
result := found;
end;

Procedure  GetPatIdsInPatDyn( idx : integer; var arr : tintegerdynarray );
Procedure GetIds( R : branch );
begin
 if r = nil then exit;

   if (r^.left  <> nil) and ( r^.ID > nprim ) then getids( r^.left );

   if r^.id > nprim then
    addintifnew( arr, r^.id );

   if ( r^.left  <> nil ) and ( r^.ID > nprim ) then getids( r^.right ); //showmessage('ups-right');

end;

begin
  finalize( arr );
  getids( bp[ idx ] );
end;


Procedure  GetPrimIdsInPatDyn( idx : integer; var arr : tintegerdynarray );
Procedure GetIds( R : branch );
begin
 if r = nil then exit;

   if (r^.left  <> nil) {and ( r^.ID > nprim )} then getids( r^.left );

   if r^.id <= nprim then
    addintifnew( arr, r^.id );

   if ( r^.left  <> nil ) {and ( r^.ID > nprim )} then getids( r^.right ); //showmessage('ups-right');

end;

begin
  finalize( arr );
  getids( bp[idx ] );
  {showmessage('GetIdsInPatDyn: idpat, n = ' + int2str(idpat) + '  ' + int2str(length(xlist)));}
end;

Procedure  GetDiffPrimIdsInPatDyn( idx : integer; var qqarr : tintegerdynarray );
var i : integer;
Procedure qqGetIds( R : branch );
begin
 if r = nil then exit;

   if (r^.left  <> nil) {and ( r^.ID > nprim )} then qqgetids( r^.left );

   if r^.id <= nprim then
    addintifnew( qqarr, r^.id );

   if ( r^.left  <> nil ) {and ( r^.ID > nprim )} then qqgetids( r^.right ); //showmessage('ups-right');

end;
begin
try
  finalize( qqarr );
  qqgetids( bp[idx ] );

  for I := 0 to High(qqarr) do
   if qqarr[ i ] > eventtypelist.count then
   begin
     showmessage('GetDiffPrimIdsInPatDyn error');
     exit;
   end;
except
 showmessage('GetDiffPrimIdsInPatDyn exception');
 exit;
end;
end;

Procedure  GetTerminalIdsList( idx : integer; var arr : tintegerdynarray );

  Procedure GetIds( p : branch );
  begin
   if p = nil then exit;

     if (p^.left  <> nil) {and ( r^.ID > nprim )}
       then getids( p^.left );

     if p^.id <= nprim then
      addint( arr, p^.id );

     if ( p^.right  <> nil ) {and ( r^.ID > nprim )}
       then getids( p^.right ); //showmessage('ups-right');

  end;

begin
  finalize( arr );
  getids( bp[idx ] );
  {showmessage('GetIdsInPatDyn: idpat, n = ' + int2str(idpat) + '  ' + int2str(length(xlist)));}
end;


Procedure  GetAllIdsExceptTop( idx : integer; var arr : tintegerdynarray );
Procedure GetIds( R : branch );
begin
 if r = nil then exit;

   if (r^.left  <> nil) {and ( r^.ID > nprim )} then getids( r^.left );

   if r^.ID <> idx
    then addint( arr, r^.id );

   if ( r^.left  <> nil ) {and ( r^.ID > nprim )} then getids( r^.right ); //showmessage('ups-right');

end;

begin
  finalize( arr );
  getids( bp[idx ] );
  {showmessage('GetIdsInPatDyn: idpat, n = ' + int2str(idpat) + '  ' + int2str(length(xlist)));}
end;

Procedure  GetAllIdsInPat( idx : integer; var arr : tintegerdynarray );
  Procedure GetIds( R : branch );
  begin
   if r = nil then exit;

     addint( arr, r^.id );

      if (r^.left  <> nil) {and ( r^.ID > nprim )} then getids( r^.left );

     if ( r^.right  <> nil ) {and ( r^.ID > nprim )} then getids( r^.right ); //showmessage('ups-right');

  end;

begin
  finalize( arr );
  getids( bp[idx ] );
  {showmessage('GetIdsInPatDyn: idpat, n = ' + int2str(idpat) + '  ' + int2str(length(xlist)));}
end;

function  NPatPrimIdsBeforeX( idx, X : integer ) : integer;
 var found : boolean;

  Procedure GetIds( R : branch );
  begin

     if found then exit;

     if r = nil then exit;

     if r^.id = x then
     begin
      found := true;
      exit;
     end;

     if (r^.left  <> nil) and ( not found ) then getids( r^.left );

     if r^.ID  <= nprim
       then inc(  result );

     if ( r^.right  <> nil ) and ( not found ) then getids( r^.right ); //showmessage('ups-right');

  end;

begin
try

 result := 0;

 found := false;

 getids( bp[ idx ] );


except
  exit;
end;
end;

Procedure  GetAllBranchIdsInPat( px : branch; var arr : tintegerdynarray );
Procedure GetIds( p : branch );
begin
 if p <> nil then
 with p^ do
 begin

   addint( arr, id );

   if ( left  <> nil) {and ( r^.ID > nprim )}   then getids( left );

   if ( right  <> nil ) {and ( r^.ID > nprim )} then getids( right );

 end;
end;
begin
  finalize( arr );
  getids( px );
end;

Procedure setloops( p : branch; w : tintegerdynarray );
begin
 if p <> nil then
 with p^ do
 begin

   loop := inlist( w, id );

   if ( left  <> nil) {and ( r^.ID > nprim )}   then setloops( left, w );

   if ( right  <> nil ) {and ( r^.ID > nprim )} then setloops( right, w );

 end;
end;

function  GetAllLoopIdsInPat( px : branch; var x : tintegerdynarray ) : boolean;
var i : integer; arr : tintegerdynarray;
begin
result := false;
try

  GetAllBranchIdsInPat( px, arr );

  finalize( x );

  for i := 0 to High( arr )-1 do
    if indexinlistfrom( arr, i+1, arr[ i ] ) > -1 then
      addintifnew( x, arr[ i ] );

except
 exit;
end;
result := true;
end;

Procedure  SetAllLoopIdsInPat( px : branch; var arr : tintegerdynarray );
begin

  GetAllLoopIdsInPat( px, arr );

  SetLoops( px, arr );

end;

FUNCTION FreqLenOfNode( id : longint ) : longint;
begin
 FreqLenOfNode := bp[ id ]^.len * nofnode( id );
end;


Procedure PatOneOcc22( r : branch; first, last : longint; ut : boolean; var elepos :longint);

{ elepos  >   must be 0 at each PatOneOcc external calls
  ut      >   dicides output/no output                         }

begin
try

  if r <> nil then
  begin

  with r^ do
   begin

   if  ( left <> nil ) and  ( left^.id > nprim ) then
       begin
         {  writeln( Chan, 'left, id= ', left^.id,' ');  }
         if ut then write( '(' );
         PatOneOcc22( left, first, Other_End22('f', left, first ), ut, elepos );
        end
        else
        begin
          elepos := Succ(  elepos );
          PatAbsRow^[ elepos ] := first ;
          if ut then write( '( ', first : 6,' ' );
        end;

   if  ( right <> nil )  and  ( right^.id > nprim ) then
       begin
          {  writeln(sk,'right,  id= ', right^.id,' '); }
         PatOneOcc22( right, Other_End22('e', right, last ) , last,  ut, elepos);
         if ut then write( ')');
       end
       else
       begin
         elepos := Succ( elepos );
         PatAbsRow^[ elepos ] := last ;
         if ut then write( last : 6, ' )' ) ;
       end;

    end;
   end;
except
  exit
end;
end;

(*
function PatOneOcc( r : branch; first, last : longint; ut : boolean; var elepos :longint) : boolean;
var t : integer;
{ elepos  >   must be 0 at each PatOneOcc external calls
  ut      >   dicides output/no output                     }
begin
result := false;
try

  if r <> nil then
  with r^ do
  begin

   if  ( left <> nil ) and  ( left^.id > nprim ) then
       begin
         if ut then write( '(' );

         t := Other_End('f', left, first );
         if t < 0 then
         begin
          showmessage('PatOneOcc f: error');
          exit;
         end;

         if not PatOneOcc( left, first, t, ut, elepos ) then exit
        end
        else
        begin
          elepos := Succ(  elepos );
          PatAbsRow^[ elepos ] := first ;
          if ut then write( '( ', first : 6,' ' );
        end;

   if  ( right <> nil )  and  ( right^.id > nprim ) then
       begin

         t :=  Other_End('e', right, last );
         if t < 0 then
         begin
          showmessage('PatOneOcc e: error');
          exit;
         end;

         if not PatOneOcc( right, t, last,  ut, elepos) then exit;
         if ut then write( ')');
       end
       else
       begin
         elepos := Succ( elepos );
         PatAbsRow^[ elepos ] := last ;
         if ut then write( last : 6, ' )' ) ;
       end;

    end;
except
exit;
end;
result := true;
end;
*)

function AbsTab2DynArr( id : integer; var x : T2dintegerdynarr ) : boolean;
var i, j : integer;
begin
result := false;
//PatupTabs( id );
 with bp[id]^ do
 begin

 setlength( dynabs, n * len );
 setlength( x, n, len );

 for i := 1 to n do
  for j := 1 to len do
  begin

   dynabs[ i-1, 0 ] := i;
   dynabs[ i-1, 1 ] := patabstab[ ((i-1) * len ) + j ];

   x[ i-1, j-1 ]    := patabstab[ (( i-1 ) * len ) + j ];

  end;
 end;
result := true;
end;

function AbsTab2DynRows( n, len : integer; var x : tmpp ) : boolean;
var i, j : integer;
begin
result := false;
try

 finalize( x );
 setlength( x, n, len );

 for i := 1 to n do
 begin
  for j := 1 to len do
   x[ i-1, j-1 ] := patabstab[ (( i-1 ) * len ) + j ];

  if not isordered( x[ i-1 ] ) then
  begin
   showmessage('AbsTab2DynRows: isordered failed');
   exit;
  end;
 end;


except
 exit;
end;
result := true;
end;

function AbsTab2DynColumns( n, len : integer; var x : tmpp ) : boolean;
var i, j : integer;
begin
result := false;
try

   finalize( x );
   setlength( x, len, n );

   for i := 1 to n do
    for j := 1 to len do
     x[ j-1, i-1 ] := patabstab[ (( i-1 ) * len ) + j ];

except
 exit;
end;
result := true;
end;

function GetBpMarked : integer;
var i :integer;
begin
result := 0;
try

  for i := nprim + 1 to nnodes do
    if ismarked( i )
     then inc( result );

except
 exit
end;
end;

(*
  function PatUpTabs( NodeID : longint ) : boolean;
  Var i, j, elep : longint ; d : double;
  begin
   result := false;
   try

    with bp[ NodeID ]^ do
    if ( n * (len+1) ) > maxpatoccs then
    begin
     showmessage('PatUpTabs: dimension overflow; ( n * len ) > maxpatoccs');
     showmessage('Program will be halted');
     halt;
    end;

    with bp[ NodeID ]^ do
    for i := 0 to N-1 do
    begin

       elep := 0;

       PatOneOcc( bp[ nodeid ],
                  xtimes[ mp[ b_ser ] + i ],
                  xtimes[ mp[ e_ser ] + i ], false, elep  );

       for j := 1 to elep do PatAbsTab^[ ( i * elep ) + j ] := PatAbsRow^[ j ] ;

       for j := 1 to elep-1 do PatIntTab^[ ( i * (elep-1) ) + j ] :=
                            PatAbsRow^[ j+1 ] - PatAbsRow^[ j ] ;

       d := PatAbsRow^[ elep ] - PatAbsRow^[ 1 ] + 1;

       for j := 1 to elep-1 do
        PatPropTab^[ ( i * (elep-1) ) + j ] :=
            round((( PatAbsRow^[ j+1 ] - PatAbsRow^[ j ] + (1/(elep-1)) ) / d ) * 100.0 );

     end;

     AbsTab2DynArr( nodeid, dynterms );

   except
    exit
   end;
  result := true;
  end;

*)
function PatUpTabs22( NodeID : longint ) : boolean;
Var i, j, elep : longint ; d : double;
begin
 result := false;
 try

  with bp[ NodeID ]^ do
  if ( n * (len+1) ) > maxpatoccs then
  begin
   showmessage('PatUpTabs: dimension overflow; ( n * len ) > maxpatoccs');
   showmessage('Program will be halted');
   halt;
  end;

  with bp[ NodeID ]^ do
  for i := 0 to N-1 do
  begin

     elep := 0;

     PatOneOcc22( bp[ nodeid ],
                mpsample[ b_ser, i ],
                mpsample[ e_ser, i ], false, elep  );

     for j := 1 to elep do PatAbsTab^[ ( i * elep ) + j ] := PatAbsRow^[ j ] ;

     for j := 1 to elep-1 do PatIntTab^[ ( i * (elep-1) ) + j ] :=
                          PatAbsRow^[ j+1 ] - PatAbsRow^[ j ] ;

     d := PatAbsRow^[ elep ] - PatAbsRow^[ 1 ] + 1;

    { for j := 1 to elep-1 do
      PatPropTab^[ ( i * (elep-1) ) + j ] :=
          round((( PatAbsRow^[ j+1 ] - PatAbsRow^[ j ] + (1/(elep-1)) ) / d ) * 100.0 );}

   end;

   AbsTab2DynArr( nodeid, dynterms );

 except
  exit
 end;
result := true;
end;
//---------
Function AssociatesOfId( id : longint ) : Integer;
begin
 result := bp[id]^.npositive + bp[id]^.nnegative;
end;

Function nposassoc( id : longint ) : longint;
begin
result := 0;
try
 result := bp[ id ]^.npositive;
except
 exit
end;
end;

Function nnegassoc( id : longint ) : longint;
begin
result := 0;
try
 result := bp[ id ]^.nnegative;
except
 exit
end;
end;

//---------------------------

Function LengthOfNode( id : longint ) : longint;
begin
 LengthOfNode := bp[ id ]^.len;
end;

Function SwitchesOfNode( id : integer ) : integer;
begin
 result := bp[ id ]^.nswitches;
end;


function CountIndependentNodes : longint;
var i , count : longint;
begin
 count := 0;
 for i := nprim+1 to nnodes do
  if bp[i]^.indep then inc( count );

 result := count;
end;

function GetNindep( var nn : integer ): boolean;
begin
result := false;
try
  nn := CountIndependentNodes;
except
 exit
end;
result := true;
end;

function SetDependenceForSelection : boolean;
var i : integer; z : tmpp;
begin
result := false;
try

  finalize( z );
  setlength( z, length( bp ) );
  for I := nprim+1 to nnodes do
    GetAllIdsInPat( i, z[ i ] );

  for i := nprim+1 to nnodes do
   if bp[ i ]^.selected then
   begin

      bp[ i ]^.indep := true;
      bp[ i ]^.redun := false;

(*

        for j := nprim+1 to nnodes do
        if i <> j then
           if bp[ j ]^.selected and inlist( z[ j ], i ) then
           begin
            sub := true;
            if bp[ i ]^.N > bp[ j ]^.n then
            begin
              ok := true;
              break;
            end;
           end;

        if sub and (not ok ) then
        begin
         bp[ i ]^.indep := false;
         bp[ i ]^.redun := true;
        end;

*)
   end;

except
 exit;
end;
result := true;
end;

(*
function UnselectDependentBranches : boolean;
var i, xcount : longint ;
begin
result := false;
try
if nnodes > nprim then
begin

  for i := 1 to nnodes do
    bp[i]^.indep := false;

 // xcount := CountSelectedIDs( nprim+1, nnodes );

  For i := nprim+1 to Nnodes do
    with bp[ i ]^ do
    begin

     if (left^.id > nprim ) and ( left^.N > N ) then
     begin
       left^.indep := true ;
       left^.redun := true
     end;

     if ( right^.id > nprim ) and ( right^.N > N ) then
     begin
      right^.indep := true;
      right^.redun := true
     end;

  end;
end;

except
 exit
end;

xcount := CountSelectedIDs( nprim+1, nnodes );

result := true;
end;
*)

Function LevelOfNode( id : integer ) : integer;
begin
 result := bp[ id ]^.level;
end;

Function NofNode( id : integer ) : integer;
begin
result := 0;
try
 if inrange( id, 1, nnodes )
  then result := bp[ id ]^.n
  else showmessage('error in nofnode; not inrange( id, 1, nnodes )');
except
 exit
end;
end;

Function ColorofNode( id : integer ) : integer;
begin
result := 0;
try
 if inrange( id, 1, nnodes )
  then result := bp[ id ]^.color
  {else showmessage('error in nofnode; not inrange( id, 1, nnodes )')};
except
 exit
end;
end;
Function ActorsofNode( id : integer ) : integer;
begin
 result := bp[ id ]^.nactors;
end;

Function nnnDiffIdsofNode( id : integer ) : integer;
var x : tintegerdynarray;
begin
 result := bp[ id ]^.nactors;
end;

procedure GetTerminalStringList( idx : integer );
var s : string;
  PROCEDURE Getnext( Root : branch );
  begin
  if root = nil then exit ;

     if Root^.id <= nprim then
     begin
      terminalstringlist.add( trim( EventTypeList[ Root^.id-1 ] ) );
      s := trim( EventTypeList[ Root^.id-1 ] );
     end;

     if Root^.left <> nil then   Getnext( Root^.left );

     if Root^.right <> nil then  Getnext( Root^.right );

   end;
begin

 terminalstringlist.clear;
 getnext( bp[ idx ] );

end;

Procedure GetTermList( Root : branch;var Termlist : Tptermlist; var nterm    : integer );
begin
if Termlist = nil then
begin
 showmessage('GetTermList:  Termlist=nil');
 halt;
end;

if root = nil then exit ;

WITH Root^ do  begin

 if left <> nil then  begin
                           if left = root then
                           begin
                            showmessage('left=root');
                            halt(0);
                           end;
                           GetTermList( left, termlist, nterm );
                          end;

 if id <= nprim then  begin
                         Inc( nterm );
                         TermList^[ nterm ] := id ;
                       end;

 if right <> nil then begin
                           if right = root then
                           begin
                            showmessage('right=root');
                            halt(0);
                           end;
                           GetTermList( right, termlist, nterm );
                          end;

end;
END;

Procedure PatTermList( nodeid : integer; var  termlist : tptermlist; var nterm : integer);
begin
nterm := 0;
if nodeid <= nprim then
begin
 termlist[1] := nodeid;
 nterm := 1;
end
else GetTermList( bp[ nodeid ], termlist, nterm );
{   for i := 1 to nterm do write( termlist[i] , ' ' );}
end;

function CountDependentNodes : integer;
var i , count : integer;
begin
 count := 0;
 for i := nprim+1 to nnodes do
  if bp[i]^.indep = false then inc( count );

 result := count;
end;

function CountErrorNodes : integer;
var i , count : integer;
begin
 count := 0;
 for i := nprim+1 to nnodes do
  if bp[i]^.error <> 0 then inc( count );

 result := count;
end;

function CountRedundantNodes : integer;
var i , count : integer;
begin
 count := 0;
 for i := nprim+1 to nnodes do
  if bp[i]^.redun then inc( count );

 result := count;
end;

function UnSelectDepend : boolean;
var i, nindep : integer;
begin
result := false;
try
   for i := nprim+1 to nnodes do
    with bp[i ]^ do
     if not indep then
      unselect( i );

 nindep := CountIndependentNodes;
// showmessage('nindep=' + inttostr( nindep ));
except
 exit
end;
result := true;
end;

function UnSelectRedund : boolean;
var i : integer;
begin
result := false;
try
   for i := nprim+1 to nnodes do
    with bp[i ]^ do
     if redun then
      unselect( i );

except
 exit
end;
result := true;
end;


function UnSelectError : boolean;
var i : integer;
begin
result := false;
try
   for i := nprim+1 to nnodes do
    with bp[i ]^ do
     if error <> 0 then
      unselect( i );

 //showmessage('nerror=' + inttostr( CountErrorNodes ));
except
 exit
end;
result := true;
end;

function UnSelectAllBp : boolean;
var i : integer;
begin
result := false;
try

   for i := nprim+1 to nnodes do
     bp[i ]^.selected := false;

except
 exit
end;
result := true;
end;

function Elimredund: boolean;
var
  i, j, k, m, m1, counter : integer;
  termdir : tmpp; ok : boolean;
begin
result := true;
try

    counter := 0;
    RedunDrops := 0;

    InitNodeSelection( nnodes, true ); // sets all nodes true

{    for I := 1 to nprim do
    with bp[i]^ do
    begin
      left  := nil;
      right := nil;
    end;}

    if not SetDependenceForSelection then exit;

    // unselect dependent patterns
    for I := nprim+1 to nnodes do
     if not bp[i]^.indep then
       bp[ i ]^.selected := false;

    setlength( termdir, nnodes+1 );
    for i := nprim + 1 to nnodes do
      GetTerminalIdsList( i, termdir[ i ] );

    with fshowprogress do
    begin
       label5.caption := 'Redundancy Reduction';
       label3.caption := 'Progress';
       label4.hide;
       //if i mod (((nnodes - nprim) div 10) + 1) = 1 then
       progressbar1.show;
       progressbar1.max      := maxint;
       progressbar1.min      := nprim;
       progressbar1.max      := nnodes;

       progressbar2.hide;
    end;

    for i := nprim + 1 to nnodes do
    begin

       if stopprocessing then exit;

       with fshowprogress do
       begin
        progressbar1.position := i;
        application.ProcessMessages;
       end;

       if isselected( i ) then
       begin

         PatUpTABs22( i );

         if not AbsTab2DynColumns( bp[ i ]^.n, bp[ i ]^.len, xcolumns ) then exit;

         for j := nprim + 1 to nnodes do
           if ( i <> j ) and isselected( j ) and  ( bp[ i ]^.n = bp[ j ]^.n ) and
              ( bp[ i ]^.len <= bp[ j ]^.len ) then
               if SeriesInSeries( termdir[ i ], termdir[ j ] ) then
               begin

                  PatUpTABs22( j );

                  if not AbsTab2DynColumns( bp[ j ]^.n, bp[ j ]^.len, ycolumns ) then exit;

                  ok := false;
                  m1 := 0;
                  for k := 0 to High( termdir[ i ] ) do
                  begin

                    if m1 <= high( termdir[ j ] ) then
                      for m := m1 to High( termdir[ j ] ) do
                       if termdir[ k ] = termdir[ m ] then
                        if IdentDynLists( xcolumns[ k ], ycolumns[ m ] ) then
                        begin
                          ok := true;
                          m1 := m+1;
                          break;
                        end;

                    if not ok then break; // no match for this coulumn in i

                  end;

                  if ok then
                   begin
                    unselect( i );
                    inc( counter );
                   end;

                end;
         end;
    end;

    if not CheckLeftRightPointers then exit;

    with fshowprogress do
    begin
       label5.caption := 'Finished Redundancy Reduction';
       label3.caption := '';
       label4.hide;
       //if i mod (((nnodes - nprim) div 10) + 1) = 1 then
       progressbar1.show;
       progressbar1.max      := maxint;
       progressbar1.min      := nprim;
       progressbar1.max      := nnodes;

       progressbar2.hide;
       application.ProcessMessages;

    end;


except
  exit;
end;
result := true;
end;


function UnSelectDependRedundErr : boolean;
var i, nx : integer;
begin
result := false;
try

 //nx := CountN_selectedpatterns;
 //showmessage('N selected before=' + inttostr( nx ));

// if not Elimredund(100) then exit;

 if not UnselectDepend then exit;
 if not UnselectRedund  then exit;
 if not UnselectError  then exit;

 //nx := CountN_selectedpatterns;
 //showmessage('N selected after=' + inttostr( nx ));

except
 exit
end;
result := true;
end;


function GetDynTermList( p : branch; var x : tintegerdynarray ) : boolean;
begin
result := false;

if p = nil then
begin
 result := true;
 exit;
end;

with p^ do
begin

   if left <> nil then
    if not GetDynTermList( left, x ) then exit ;

   if id <= nprim then
   begin
    setlength( x, length( x ) +1 );
    x[ high( x ) ] := id;
    //addint( dyntermlist, id );
   end;

   if right <> nil then
     if not GetDynTermList( right, x ) then exit;

  end;

result := true;
end;

function xxyyxx( p : branch ) : boolean;
begin
result := false;

if p = nil then
begin
 result := true;
 exit;
end;

with p^ do
begin

   if left <> nil then
    if not xxyyxx( left ) then exit ;

   if id <= nprim then
   begin
   // setlength( x, length( x ) +1 );
   // x[ high( x ) ] := id;
    //addint( dyntermlist, id );
   end;

   if right <> nil then
     if not xxyyxx( right ) then exit;

  end;

result := true;
end;


function GetDynBranchList( p : branch; var dynbranchlist : Tbp ) : boolean;
begin
result := false;
try
if p <> nil then
with p^ do
begin

   if left <> nil then
    if not GetDynBranchList( left, dynbranchlist ) then exit;

   if id <= nprim then
   begin
    addbranch( dynbranchlist, p );
   end;

   if right <> nil then
     if not GetDynBranchList( right, dynbranchlist ) then exit;

 end;
except
 showmessage('GetDynTermList: id =' + inttostr( p^.ID ));
 exit;
end;
result := true;
end;

function PatDynTermList( nodeid : integer; var dyntermlist : tintegerdynarray ) : boolean;
begin
result := false;
try
  finalize( dyntermlist );
  if nodeid <= nprim
   then addint( dyntermlist, nodeid )
   else
    GetdynTermList( bp[ nodeid ], dyntermlist );
except
 exit;
end;
result := true;
end;

initialization

 finalize( dynabs );


finalization

 if assigned( dynabs ) then finalize( dynabs );

end.
