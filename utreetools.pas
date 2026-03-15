unit utreetools;
// independent

interface

uses utypes, types, vcl.graphics, VCLTee.Chart;

const EOD = -98765;                       { End-of-Data value }

type BTT  = ^NODE;                      { define pointer type }
     NODE = record                   { template for tree node }
       NUM    : integer;                         { node value }
       LP, RP : BTT                                { pointers }
     end;

var  CURR : integer;                    { current input value }
     TREE : BTT;                           { pointer variable }
     MORE : boolean;                     { input data control }

(*type BTT2  = ^NODE2;                      { define pointer type }
     NODE2 = record                   { template for tree node }
       intpair  : tintpair;                         { node value }
       LP, RP : BTT2                                { pointers }
     end; *)

var  currpair : tintpair;                    { current input value }
     Intpairtree : BTT2;                           { pointer variable }
 //    MORE : boolean;
     found : boolean;


{IntPair = record
  a : tintpair;
  left, right : tpintpair;
end;
Tpintpair = ^Tintpair; }

function FirstInPat( ptop, pa, pb : branch ) : boolean;

function UpDictorsDir : boolean;

function UpIdsInPatsDir : boolean;

function IdsInPats2MarkersinPatsDir( crit : integer ) : boolean;

Function IsMarkerOf( ida, idb : integer; crit : integer ) : boolean;

function InitPatternFocMarkPred( p : branch ) : boolean;

Function IsPreRetrodictorOf( ptop, pa, ptarg : branch; pre : boolean) : boolean;

//Function IsRetrodictorOf( ptop, pa, ptarg : branch ) : boolean;

//function Markers2PredictorsDir( targid : integer ) : boolean;

//function Markers2RetrodictorsDir( targid : integer ) : boolean;

//function Markers2DictorsDir( targid : integer; var x : tmpp; pre : boolean ) : boolean;

//function UpPredictorsInPatsDir : boolean;

function SelectAllIdsInArr( x : Tintegerdynarray ): boolean;

function SelectAllIdsInDir( x : tmpp ): boolean;

function AllIdsInDir2Arr( x : tmpp; var y : tintegerdynarray ): boolean;

Procedure SetNodeMarkers( p : branch; nref, crit : integer );

function SerialPosinPat( p : branch; ida : integer ) : integer;

Procedure SetConnectionsBorderColor( p : branch; colo : integer; overridecolors : boolean );
Procedure SetConnectionsBorderWidth( p : branch; xwidth : integer; overridevalues : boolean );

function SetPatternFormat( p : branch; xfr : Tfr ) : boolean;

Procedure GetMinMaxTerminal( p : branch; var qmin, qmax : integer; var pmin, pmax : branch );

function SetTerminalnumbers( p : branch; var etno : integer ) : boolean;

function SetDynTreeNodeX( p : branch; scaleparam : double ) : boolean;

function SetNonTerm_Y( p : branch; lev, k : integer; var termno : integer; labelposyincrement : integer  ) : boolean;

function SetRepeats( p : branch ) : boolean;

//Procedure SetMinMaxTermNo( p : branch );

procedure FindIdInTree( p : branch; xid : integer; var found : boolean );

procedure FindPointerInTree( p, px : branch; var found : boolean );

procedure FindFirstIdPointer( p : branch; xid : integer; var pw : branch );

function MutuallyExclusiveNodes( ida, idb : integer ): boolean;

function MutuallyExclusiveBranches( pa, pb : branch ): boolean;

Function ComesFirst( ptop, pa, pb : branch ) : boolean;

Procedure ClearTextAspects( p : branch );
Procedure SetTextAspcets( p : branch; nodefontcolo : integer; uppercas : byte; styl : tfontstyles );

Procedure ClearNodeColor( p : branch );
Procedure SetNodeColor( p : branch; colo : integer; overridecolors : boolean );
Procedure SetNodeLinePointColor( p : branch; lincolo, poicolo : integer  );
Procedure SetNodeLinePointWidthSize( p : branch; linwidth, poisize : integer );

Procedure SetNodePointsColor( p : branch; colo : integer; overridecolors : boolean );

Procedure ClearNodeFontColor( p : branch );
Procedure ClearNodeStyle( p : branch );
Procedure ClearCase( p : branch );


procedure CopyNode( a, b : branch );

Procedure GetFirstTermNo( idhigher, xid : integer; var firsttermno : integer );

function GetIdPointerInTree( pt : branch; xid : integer; firstlast : boolean ) : branch;

function CopyAddTerminalNumbers( id : integer; var pnew : branch ): boolean; // not tested

function GetLongestTerminal( id : integer; var longeststr : string ): boolean;

function GetDendogramWidth( canvas : tcanvas; level : integer; str : string; var dendogramwidth : integer  ): boolean;
//function GetTerminalMaxWidth( id : integer; canvas : tcanvas; var terminalmaxwidth : integer ): boolean;

function IsParentNode( idparent, idsub : integer ) : boolean;


function GetNparentNodes( id : integer ): integer;

procedure SelectChildNodes( p : branch );

function CopyBPtree( pold : branch; var pnew : branch {; var etno : integer} ) : boolean;
function CopyBPtreeF( pold : branch ) : branch;

function TerminalNumbering( p : branch; var etno : integer; incre : integer ) : boolean;
function CheckTerminalNumbering( p : branch; var etno : integer ) : boolean;

function UpTreeOccTiming( p : branch; var ok : boolean ) : boolean;

function Times2TreeOcc( p : branch; var etno : integer; occtimes : array of integer ) : boolean;

function DeleteTree( var p : treepointer ) : boolean;
function CheckTree(  var p : treepointer ) : boolean;

//----------------------------2022

procedure INSERT (var WORK : BTT);
procedure PRINTTREE (FILLED : BTT);

procedure INSERTIntPair(var WORK : BTT2);
function FindIntPair(var WORK : BTT2 ) : boolean;

var
 noxx : integer;

implementation
uses udcommon, ucurrentnode, dialogs, utruth, urawdata, uvariables, sysutils, udynlists, ubpfunctions, math,
{udiagramparameters, } udatamodule, ucreatetables;

//---------------------------------------------------------
(*Wed, 18 Jun 1902 08:00:00 GMT
//Re:Binary Tree

//Quote
//> im in the same boat :o)
//> > Does anyone know where I can get some simple code to create a binary tree
//> > structure in PASCAL? Thanks in advance.

//   This may help both of you:
//program BINARY_TREE;  //    { Binary Tree with Pointers Example }
*)

procedure INSERT (var WORK : BTT);{ insert value(s) into tree }
var  NEWP : BTT;                      { local working pointer }
begin
  if WORK = Nil then
    begin                          { insert element into tree }
      New (NEWP);               { obtain new pointer location }
      with NEWP^ do
        begin
          NUM := CURR;                { add value to new node }
          LP  := Nil;        { set new node pointers to "Nil" }
          RP  := Nil; RP  := Nil
        end;
      WORK := NEWP                { move local node into tree }
    end
  else   if CURR < WORK^.NUM then      { belongs on left side }
           INSERT (WORK^.LP)              { walk left node(s) }
         else                         { belongs on right side }
           INSERT (WORK^.RP)             { walk right node(s) }
end;                                           { of procedure }

procedure PRINTTREE (FILLED : BTT);         { print tree data }
begin
  if FILLED <> nil then                   { process some data }
    begin
      PRINTTREE (FILLED^.LP);          { process left node(s) }
      write (FILLED^.NUM:5);   { write out current node value }
      PRINTTREE (FILLED^.RP)          { process right node(s) }
    end
end;                                           { of procedure }
(*begin                                             { Main Line }
  MORE := true; TREE := Nil;                     { initialize }
  writeln ('Enter random integers; terminate with -98765');
  while MORE do
    begin                             { read data & load tree }
      read (CURR);                        { read a data value }
      if CURR = EOD then MORE := false          { end of data }
      else INSERT (TREE)                       { process data }
    end;                                           { of while }
  writeln ('Sorted input numbers:');                { heading }
  PRINTTREE (TREE);                  { walk & print tree data }
  writeln; writeln ('Finis...')
end.

function buildtree: boolean;
var i :integer;
begin
result := false;
try

 tree := nil;

 for i := 0 to 99 do
 begin
    curr := random( 100 );
    insert( tree );
 end;

except
 exit
end;
result := true;
end;
*)


procedure INSERTIntPair(var WORK : BTT2);{ insert value(s) into tree }
var  NEWP : BTT2;                      { local working pointer }
begin
  if WORK = Nil then
    begin                          { insert element into tree }
      New (NEWP);               { obtain new pointer location }
      with NEWP^ do
        begin
          intpair[1] := currpair[1];                { add value to new node }
          intpair[2] := currpair[2];
          LP  := Nil;        { set new node pointers to "Nil" }
          RP  := Nil; //RP  := Nil
        end;
      WORK := NEWP                { move local node into tree }
    end
  else   if currpair[1] < WORK^.intpair[1] then      { belongs on left side }
           INSERTIntPair (WORK^.LP)              { walk left node(s) }
         else                         { belongs on right side }
           INSERTIntPair(WORK^.RP)             { walk right node(s) }
end;                                           { of procedure }


function FindIntPair(var WORK : BTT2 ) : boolean;
begin
  if WORK <> Nil then
  if (WORK^.intpair[1] = currpair[1]) and
     (WORK^.intpair[2] = currpair[2]) then
  begin
    found := true;
    result := true;
    exit
   end
   else
   if found = false then
   begin
     if currpair[1] < WORK^.intpair[1] then
       FindIntPair (WORK^.LP )
     else
       FindIntPair(WORK^.RP )
   end;
result := found;
end;



//-------------------------------------------------------------------

function SetDynTreeNodeX( p : branch; scaleparam : double ) : boolean;
begin
result := false;
try
 if p <> nil then
   with p^ do
   begin

       node_X := level * scaleparam;

       if (left <> nil) then
         SetDynTreeNodeX( left, scaleparam );

       if (right <> nil) then
         SetDynTreeNodeX( right, scaleparam );

 end;
except
   exit
end;
result := true;
end;

Procedure SetNodeMarkers( p : branch; nref, crit : integer );
var v : integer;
begin
try
 if p <> nil then
 with p^ do
 begin

     v := round( ( nref / n ) * 100 );

     marker := v >= crit;

     if (left <> nil) then
       SetNodeMarkers( left, nref, crit );

     if (right <> nil) then
       SetNodeMarkers( right, nref, crit );

 end;
except
 exit
end;
end;

Function GetMarkerValueIDainIdb( ida, idb : integer ) : integer;
begin
result := -1;
try
 if nofnode( ida )  > 0 then
   result := round( ( nofnode( idb ) / nofnode( ida ) ) * 100 );
except
  exit;
end;
end;

Function IsMarkerOf( ida, idb : integer; crit : integer ) : boolean;
begin
result := false;
try

  result := GetMarkerValueIDainIdb( ida, idb ) >= crit;

except
 exit
end;
end;

function isPointerInPattern( ptop, px : branch ) : boolean;
procedure xxx( p, px : branch );
begin
try
 if p <> nil then
 with p^ do
 begin

     if p = px then
     begin
      result := true
     end
     else
     begin

       if (left <> nil) then
         xxx( left, px );

       if (right <> nil) then
         xxx( right, px );

     end;

 end;
except
 exit
end;
end;
begin
result := false;
xxx( ptop, px );
end;

Function IsPreRetrodictorOf( ptop, pa, ptarg : branch; pre : boolean ) : boolean;
var pw : branch;
begin
result := false;
try

//  if not inlist( IdsInPatsDir[ ptarg^.ID ], ptop^.ID ) then exit; // target must be in ptop

 if not isPointerInPattern( ptop, ptarg ) then exit;

// if not inlist( markersinPatsDir[ pa^.ID ], ptop^.ID ) then exit; // pa must be marker in ptop

if not ismarkerof( pa^.ID, ptop^.ID, markerpercentcrit ) then exit;

 if isPointerInPattern( pa, ptarg ) then exit;
 if isPointerInPattern( ptarg, pa ) then exit; //mutual exclusivity

 if pre
  then result := FirstInPat( ptop, pa, ptarg )
  else result := FirstInPat( ptop, ptarg, GetIdPointerInTree( ptop, pa^.id, false ) );

except
 exit
end;
end;

(*
Function IsRetrodictorOf( ptop, pa, ptarg : branch ) : boolean;
begin
result := false;
try

  if not inlist( IdsInPatsDir[ ptarg^.ID ], ptop^.ID )   then exit; // target must be in ptop

  if not inlist( markersinPatsDir[ pa^.ID ], ptop^.ID ) then exit; // pa must be marker in ptop

  if not mutuallyexclusivebranches( pa, ptarg )
   then exit;

  if comesfirst( ptop, pa, ptarg )
   then exit;

except
 exit
end;
result := true;
end;
*)


function SetRepeats( p : branch ) : boolean;
var buf, repeatsarr : tintegerdynarray;
Procedure xxx( pinner : branch );
begin
try
 if pinner <> nil then
 with pinner^ do
 begin

     if id <= nprim then
     begin

       loop := inintegerdynlist( repeatsarr, id ) > -1;

       if inintegerdynlist( buf, id ) = -1
         then addint( buf, id )
         else addint( repeatsarr, id );

     end;

     if (left <> nil) then
       xxx( left );

     if (right <> nil) then
       xxx( right );

 end;
except
 exit
end;
end;
begin
result := false;

 finalize( buf );
 finalize( repeatsarr );

 xxx( p );

result := true;
end;


Procedure GetMinMaxTerminal( p : branch; var qmin, qmax : integer; var pmin, pmax : branch );
  Procedure InnerGetMinMaxTerminal( p : branch );
  begin
  if p <> nil then
   with p^ do
   begin

    if id <= nprim then
    begin

      if terminalno < qmin then
      begin
       qmin := round( terminalno );
       pmin := p;
      end;

      if terminalno > qmax then
      begin
       qmax := round( terminalno );
       pmax := p;
      end;

    end;

    InnerGetMinMaxTerminal( left  );
    InnerGetMinMaxTerminal( right );

   end;
  end;
begin
 qmin := maxint;
 pmin := nil;

 qmax := -maxint;
 pmax := nil;

 InnerGetMinMaxTerminal( p );
end;


{Procedure SetMinMaxTermNo( p : branch; var qmin, qmax : byte; var pmin, pmax : branch );
begin
if p <> nil then
with p^ do
begin

  if ID > nprim then
  begin
    GetMinMaxTerminal( p, qmin, qmax, pmin, pmax );
   // showmessage( inttostr( xminterm ) + '  ' + inttostr( xmaxterm ));
  end
  else
  begin
    qmin := terminalno;
    qmax := terminalno;
  end;

  SetMinMaxTermNo( left );
  SetMinMaxTermNo( right );

end;
end;
}

Procedure CopyNode( a, b : branch );
begin
with a^ do
begin

    b^.ID := id ;                     (* node id *)

    b^.N := n ;                       (* number of occurrences (observations) *)

   // b^.leftnum  := leftnum;
   // b^.rightnum := rightnum;         { utility: for numbering terminals, etc }

    b^.idleft  := idleft;
    b^.idright := idright;

    b^.len    := len ;          (* number of terminals                  *)
    b^.level  := level ;        (* hierarchy level                      *)

    b^.bd1     := bd1 ;
    b^.bd2     := bd2;          (* critical interval limits             *)

    b^.b_ser  := b_ser;
    b^.e_ser  := e_ser;       (* begin-end or double series           *)

    b^.CPF    := CPF;
    b^.CPB    := CPB;         (* Conditional Probab. FORW & Backw     *)

    b^.CPpat  := CPpat;

    b^.node_p := node_p ;          (* associated p value                   *)

    b^.qcitype   := qcitype;
    b^.qfastprob := qfastprob;
    b^.nFastCI  := nFastCI;

    b^.idofalts := b^.idofalts;

    b^.nactors  := nactors;

    b^.nswitches := nswitches;

    b^.HasLoop      := hasloop;
    b^.loop := loop;

    b^.containdrop := containdrop;  (* is X% contained in an other pattern  *)

    b^.separ := separ;
    b^.indep := indep; (* Separate, Independent markers        *)

    b^.error := error;

    b^.redun := redun;

    b^.left  := right;
    b^.right := right;   (* left and right branch pointers *)

    b^.statictreeshape := statictreeshape;

    b^.RightDensity := RightDensity;

    b^.terminalno   := terminalno;

    b^.nodefr := nodefr;

    b^.lineno        := lineno;

    b^.wtime         := wtime;

    b^.node_x        := node_X;
    b^.node_Y        := node_Y;

    b^.Burst         := burst;

    b^.predictor     := predictor;

    b^.target        := target;

 end
end;

function InitializeNodeFr( var x : TFR ) : boolean;
begin
result := false;

  x := FRcurrent;



result := true;
end;


function GetLongestTerminal( id : integer; var longeststr : string ): boolean;
var i, k :integer; a : tintegerdynarray;
begin
result := false;
try
 try

  GetDiffPrimIdsInPatDyn( id, a );

  if length( a ) < 1
   then exit;

  longeststr := '';

  for i := 0 to high( a ) do
   if not inrange( a[ i ], 1, eventtypelist.count ) then
   begin
     //showmessage( 'GetMaxTerminalLength error 1: ');
     exit;
   end;

  for i := 0 to high( a ) do
    if length( eventtypelist[ a[ i ] - 1 ] ) > length( longeststr )
       then longeststr := eventtypelist[ a[ i ] - 1 ];

 finally
   finalize( a );
 end;
except
 exit
end;
result := true;
end;

Procedure ClearNodeColor( p : branch );
begin
if p <> nil then
 with p^, nodefr do
 begin

   ClearNodeColor( left );

   nodecolor      := 0;
   nodelinecolor  := 0;
   nodepointcolor := 0;

   ClearNodeColor( right );

 end;
end;

Procedure SetNodeColor( p : branch; colo : integer; overridecolors : boolean );
begin
if p <> nil then
 with p^, nodefr do
 begin

  if ( nodecolor = 0 ) or overridecolors then
    nodecolor := colo;

  if left <> nil then
    SetNodeColor( left, colo, overridecolors );

  if right <> nil then
    SetNodeColor( right, colo, overridecolors );

 end;
end;

Procedure SetConnectionsBorderColor( p : branch; colo : integer; overridecolors : boolean );
begin
  // TeeTree connections removed.
end;

Procedure SetConnectionsBorderWidth( p : branch; xwidth : integer; overridevalues : boolean );
begin
  // TeeTree connections removed.
end;



Procedure SetNodePointsColor( p : branch; colo : integer; overridecolors : boolean );
begin
if p <> nil then
 with p^, nodefr do
 begin

  if ( nodecolor = 0 ) or overridecolors then
    nodepointcolor := colo;

  if left <> nil then
    SetNodePointsColor( left, colo, overridecolors );

  if right <> nil then
    SetNodePointsColor( right, colo, overridecolors );

 end;
end;


Procedure SetNodeLinePointColor( p : branch; lincolo, poicolo : integer );
begin
if p <> nil then
 with p^, nodefr do
 begin
   if nodelinecolor = 0 then
    nodelinecolor  := lincolo;

   if nodepointcolor = 0 then
    nodepointcolor := poicolo;

    if left <> nil then
     SetNodeLinePointColor( left, lincolo, poicolo );

    if right <> nil then
     SetNodeLinePointColor( right, lincolo, poicolo );

 end;
end;

Procedure SetNodeLinePointWidthSize( p : branch; linwidth, poisize : integer );
begin
if p <> nil then
 with p^, nodefr do
 begin

   if nodelinewidth = 1 then
    nodelinewidth  := linwidth;

   if nodepointsize = 1 then
    nodepointsize :=  poisize;

   if left <> nil then
     SetNodeLinePointColor( left, linwidth, poisize );

   if right <> nil then
     SetNodeLinePointColor( right, linwidth, poisize );

 end;
end;


Procedure ClearCase( p : branch );
begin
if p <> nil then
 with p^, nodefr do
 begin

   ClearCase( left );

   upper_case := 0;

   ClearCase( right );

 end;
end;

Procedure ClearNodeStyle( p : branch );
begin
if p <> nil then
 with p^, nodefr do
 begin

   ClearNodeStyle( left );

   nodestyles := [];

   ClearNodeStyle( right );

 end;
end;

Procedure ClearNodeFontColor( p : branch );
begin
if p <> nil then
 with p^, nodefr do
 begin

   ClearNodeFontColor( left );

   nodefont.Color := 0;

   ClearNodeFontColor( right );

 end;
end;

Procedure ClearTextAspects( p : branch );
begin
if p <> nil then
 with p^, nodefr do
 begin

  ClearTextAspects( left );

   nodefont.Color := 0;
   nodestyles     := [];
   upper_case     := 0;

  ClearTextAspects( right );

 end;
end;


procedure FindFirstIdPointer( p : branch; xid : integer; var pw : branch );
begin
if ( pw = nil ) and ( p <> nil ) then
 begin

  if p^.ID = xid then
  begin
    pw := p;
    exit;
  end
  else
  begin

   FindFirstIdPointer( p^.left,  xid, pw );
   FindFirstIdPointer( p^.right, xid, pw );

  end;

 end;
end;

procedure FindIdInTree( p : branch; xid : integer; var found : boolean );
begin
if ( found = false ) and ( p <> nil ) then
 begin

  if p^.ID = xid then
  begin
    found := true;
    exit;
  end
  else
  begin

   FindIdInTree( p^.left,  xid, found );
   FindIdInTree( p^.right, xid, found );

  end;

 end;
end;

procedure FindPointerInTree( p, px : branch; var found : boolean );
begin
if ( found = false ) and ( p <> nil ) then
 begin

  if p = px then
  begin
    found := true;
    exit;
  end
  else
  begin

   FindPointerInTree( p^.left,  px, found );
   FindPointerInTree( p^.right, px, found );

  end;

 end;
end;

function GetIdPointerInTree( pt : branch; xid : integer; firstlast : boolean ) : branch;
procedure zzz( px : branch );
begin

  if px <> nil then
  begin

    if px^.ID = xid then
    begin
     if firstlast then
     begin
      if ( result = nil ) then result := px
     end
     else
     begin
      result := px
     end;
    end;


    zzz( px^.left );
    zzz( px^.right );

  end;
end;
begin
  result := nil;
  zzz( pt );
end;

function MutuallyExclusiveNodes( ida, idb : integer ): boolean;
var found : boolean;
begin
result := false;
if ida = idb then exit;

try

  found := false;
  FindIdInTree( bp[ ida ], idb, found );
  if found then exit;

  found := false;
  FindIdInTree( bp[ idb ], ida, found );
  if found then exit;

except
 exit
end;
result := true;
end;

function MutuallyExclusiveBranches( pa, pb : branch ): boolean;
var found : boolean;
begin
result := false;
if pa = pb then exit;

try

  found := false;
  FindPointerInTree( pa, pb, found );
  if found then exit;

  found := false;
  FindPointerInTree( pb, pa, found );
  if found then exit;

except
 exit
end;
result := true;
end;

function FirstInPat( ptop, pa, pb : branch ) : boolean;
var x : Tbp; // both ids must be in p
procedure xxx( p : branch );
begin
if ( p <> nil ) then
with p^ do
 begin

   xxx( left );

   if ( p = pa ) or ( p = pb ) then
   begin
    addbranch( x, p );
   end;

   xxx( right );

 end;
end;
begin
result := false;
finalize( x );

xxx( ptop );

if length( x ) < 2 then
begin
 showmessage('FirstInPat error');
end;

result := x[0] = pa;
finalize( x );
end;

function SerialPosinPat( p : branch; ida : integer ) : integer;
// both ids must be in p
begin
result := -1;
if ( p <> nil ) then
with p^ do
 begin

   if ID <= nprim then
   begin
     inc( noxx );
   end;

   if id = ida then
   begin
    result := noxx;
    exit
   end;

     SerialPosinPat( left, ida );

     SerialPosinPat( right,ida );

 end;
end;



Function ComesFirst( ptop, pa, pb : branch ) : boolean;
var noxx, idpos, idposa, idposb :  integer;// both ids must be in p
  procedure xxx( p, px : branch );
  begin
  if ( p <> nil ) then
  with p^ do
   begin

     inc( noxx );

     xxx( left, px );

     if p = px then
     begin
       idpos := noxx;
     end;

     xxx( right, px );

   end;
  end;
begin
  noxx := 0;
  xxx( ptop, pa );
  idposa := idpos;
  noxx := 0;
  xxx( ptop, pb );
  idposb := idpos;
  result := idposa < idposb;
end;


Procedure SetTextAspcets( p : branch; nodefontcolo : integer; uppercas : byte; styl : tfontstyles );
begin
if p <> nil then
 with p^, nodefr do
 begin

  SetTextAspcets( left, nodefontcolo, uppercas, styl );

  nodefont.color := nodefontcolo;

  nodestyles    := styl;

  upper_case    := uppercas;

  SetTextAspcets( right, nodefontcolo, uppercas, styl );

 end;
end;

(*
function GetTerminalMaxWidth( id : integer; canvas : tcanvas; var terminalmaxwidth : integer ): boolean;
var longeststring : string;
begin
result := false;
try

   if not GetMaxTerminalLength( id, longeststring ) then exit;

   terminalmaxwidth := Canvas.TextWidth( longeststring ) ;

except
 exit
end;
result := true;
end;
*)
function GetDendogramWidth( canvas : tcanvas; level : integer; str : string; var dendogramwidth : integer  ): boolean;
var i, j :integer;
begin
result := false;
try

  dendogramwidth := Canvas.TextWidth( str ) * ( level + 1 );

except
 exit
end;
result := true;
end;



(*
function IntPair2Tree( var p : TpIntPairTree; b : tintpair ) : boolean;
begin
result := false;
try

 if p = nil then
 begin
   new( p );
   p^.pair := b;
 end
 else
 with p^ do
 begin

    if left <> nil then
     if b < pair
      then IntPair2Tree( left, b )
      else


    if ( b[1] < p^. ) then
    if ( a[ 1 ]  = b[ 1 ] ) and ( a[ 2 ] < b[ 2 ] ) then
    begin



    end;

    if right <> nil then
     IntPair2Tree( right, b );

 end;
except
 exit
end;
result := true;
end;
*)

function DeleteTree( var p : treepointer ) : boolean;
begin
result := false;
try
if p <> nil then
begin

  if p^.left  <> nil then
   if not DeleteTree( p^.left )
    then exit;

  if p^.right <> nil then
   if not DeleteTree( p^.right )
    then exit;

  dispose( p );
  p := nil;

 end;
except
 exit;
end;
result := true;
end;

function CheckTree( var p : treepointer ) : boolean;
begin
result := false;
try
if p <> nil then
begin

  if p^.left <> nil then
   if not CheckTree( p^.left )
    then exit;

  if p^.right <> nil then
   if not CheckTree( p^.right )
    then exit;

end;
except
 exit;
end;
result := true;
end;

function CopyAddTerminalNumbers( id : integer; var pnew : branch ): boolean;
var etn :integer;
begin
result := false;
try

  pnew := nil;
  if not CopyBPtree( bp[id], pnew ) then exit;

  etn := 0;
  if not Terminalnumbering( pnew, etn, 100 ) then exit;

except
 exit
end;
result := true;
end;

Procedure GetFirstTermNo( idhigher, xid : integer; var firsttermno : integer  );
var found : boolean; nx : integer;
  Procedure Traverse( p : branch; xid : integer  );
  begin
  if ( p <> nil) and ( firsttermno < 0 ) then
   with p^ do
   begin

      if id = xid then
        found := true;

      if ( id <= nprim ) then
       inc( nx );

      if ( found and ( id <= nprim )) then
      begin
        firsttermno := nx;
        exit;
      end;

      Traverse( left,  xid );

      Traverse( right, xid );

    end;

  end;
begin
  found := false;
  firsttermno := -1;
  nx    := 0;
  traverse( bp[ idhigher], xid );
end;

function SetPatternFormat( p : branch; xfr : Tfr ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

   nodefr := xfr;

   if left <> nil then
    SetPatternFormat( left, xfr );

   if right <> nil then
    SetPatternFormat( right, xfr );

 end;
except
 exit
end;
result := true;
end;

function InitPatternFocMarkPred( p : branch) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

   marker      := false;
   focalmarker := false;
   predictor   := false;
   retrodictor := false;
   loop        := false;

   if left <> nil then
    InitPatternFocMarkPred( left );

   if right <> nil then
    InitPatternFocMarkPred( right );

 end;
except
 exit
end;
result := true;
end;

function GetLoopList( x : tmpp ) : boolean;
 procedure xxx( p : branch);
 begin
  try
   if p <> nil then
   with p^ do
   begin

     if left <> nil then
      xxx( left );

     setlength( x, length( x ) + 1 );
     addint( x[ high( x ) ], id );

     if right <> nil then
      xxx( right );

   end;
  except
   exit
  end;
 end;
begin
result := false;

 finalize( x );

result := true;
end;

function CopyBPtree( pold : branch; var pnew : branch ) : boolean;
begin
result := false;
try
 if pold <> nil then
 with pold^ do
 begin

   if pnew = nil then
    new( pnew );

    copynode( pold, pnew );

    pnew^.left  := nil;
    pnew^.right := nil;

    pnew^.wtime := -1;
    node_y    := -1;

   if left <> nil then
    CopyBPtree( left,  pnew^.left );

   if right <> nil then
    CopyBPtree( right, pnew^.right );

 end;
except
 exit
end;
result := true;
end;

function CopyBPtreeF( pold : branch ) : branch;
begin
try
new( result );

 if CopyBPtree( pold, result ) then exit;

except
 exit
end;
end;

function Times2TreeOcc( p : branch; var etno : integer; occtimes : array of integer ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

    if id <= Nprim then
    begin
     terminalno := etno;
     wtime      := occtimes[ etno ];
     inc( etno );
    end;

   if left <> nil then
    Times2TreeOcc( left,  etno, occtimes );

   if right <> nil then
    Times2TreeOcc( right, etno, occtimes );

 end;
except
 exit
end;
result := true;
end;


function SetTerminalnumbers( p : branch; var etno : integer ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

   if id <= Nprim then
   begin
     terminalno := etno;
     inc( etno );
   end;

   if left <> nil then
    SetTerminalnumbers( left, etno  );

   if right <> nil then
    SetTerminalnumbers( right, etno );

 end;
except
 exit
end;
result := true;
end;


function TerminalNumbering( p : branch; var etno : integer; incre : integer ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

   if id <= Nprim then
   begin
     terminalno := etno;
     wtime      := etno * incre;
     inc( etno );
   end;

   if left <> nil then
    TerminalNumbering( left,  etno, incre );

   if right <> nil then
    TerminalNumbering( right, etno, incre );

 end;
except
 exit
end;
result := true;
end;

function CheckTerminalNumbering( p : branch; var etno : integer ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

   if id <= Nprim then
   begin
     if  round( terminalno ) <> etno then
     begin
      showmessage('CheckTerminalNumbering: ' + inttostr( round(terminalno)) +' <> ' + inttostr( etno ));
      exit;
     end;
     inc( etno );
   end;

   if left <> nil then
    CheckTerminalNumbering( left,  etno );

   if right <> nil then
    CheckTerminalNumbering( right, etno );

 end;
except
 exit
end;
result := true;
end;

function GetNparentNodes( id : integer ): integer;
var i :integer;
begin
result := -1;
try

 if high( IdsInPatsDir ) >= id then
   result := length( IdsInPatsDir[ id ] );

except
 exit
end;
end;


function UpIdsInPatsDir : boolean;
var i, j :integer; buf : tintegerdynarray;
Procedure xxx( r : branch );
  begin
   if r <> nil then
   begin

     if ( r^.left  <> nil ) {and ( r^.ID > nprim )}
       then xxx( r^.left );

     if r^.id > nnodes then
      showmessage('r^.id > nnodes');

     addintifnew( buf, r^.id );

     if ( r^.right <> nil ) {and ( r^.ID > nprim )}
       then xxx( r^.right ); //showmessage('ups-right');

   end;
  end;
begin
result := false;
try

  finalize( IdsInPatsDir );
  setlength( IdsInPatsDir, nnodes+1 );

  for i := nprim+1 to nnodes do
  begin

  //  if not GetDiffIdsInPatDyn( i, buf) then exit; // buf = all ids in pattern i

    finalize( buf );

    xxx( bp[ i ] );

    //buf := NewGetDiffIdsInPatDyn22( i );

   { for j := 0 to high( buf ) do
     if i <> buf[ j ] then
       AddToIntegerDynLists( IdsInPatsDir, buf[ j ], i, true ); }

  end;

except
 exit
end;
result := true;
end;

function IdsInPats2MarkersinPatsDir( crit : integer ) : boolean;
var i, j :integer;
begin
result := false;
try

 finalize( markersinpatsdir );
 setlength( markersinpatsdir, nnodes+1 );

 if nnodes > nprim then
  if length( IdsInPatsDir ) > 0 then
   for I := 0 to High( IdsInPatsDir ) do
     for j := 0 to High( IdsInPatsDir[ i ] )  do
       if ismarkerof( i, IdsInPatsDir[ i, j ], crit ) then
        addint( markersinpatsdir[ i ], IdsInPatsDir[ i, j ] );

except
 exit
end;
result := true;
end;

{
function Markers2PredictorsDir( targid : integer ) : boolean;
var i, j :integer;  cc : tintegerdynarray;
begin
result := false;
try

 finalize( singletarget_predictorsdir );

 if not inrange( targid, 1, nnodes ) then exit;

 for I := 0 to High( markersinpatsdir ) do
 begin

   setlength( singletarget_predictorsdir, length( singletarget_predictorsdir ) + 1 );
   finalize( singletarget_predictorsdir[ high( singletarget_predictorsdir )] );

   GetABsection( markersinpatsdir[ i ], IdInPatsDir[ targid ], cc );

   for j := 0 to High( cc ) do
     if ispredictorof( bp[ cc[ j ]], bp[i], bp[ targid ] ) then
      addint( singletarget_predictorsdir[ i ], cc[ j ] );

 end;
except
 exit
end;
result := true;
end;


function Markers2RetrodictorsDir( targid : integer ) : boolean;
var i, j :integer;  cc : tintegerdynarray;
begin
result := false;
try

 if not inrange( targid, 1, nnodes ) then exit;

 finalize( singletarget_retrodictorsdir );

 for I := 0 to High( markersinpatsdir ) do
 begin

   setlength( singletarget_retrodictorsdir, length( singletarget_retrodictorsdir ) + 1 );
   finalize( singletarget_retrodictorsdir[ high( singletarget_retrodictorsdir )] );

   GetABsection( markersinpatsdir[ i ], IdInPatsDir[ targid ], cc );

   for j := 0 to High( cc ) do
     if isretrodictorof( bp[ cc[ j ] ], bp[i], bp[ targid ] ) then
       addint( singletarget_retrodictorsdir[ i ], cc[ j ] );

 end;
except
 exit
end;
result := true;
end;


function Markers2DictorsDir( targid : integer; var x : tmpp; pre : boolean ) : boolean;
var i, j :integer;  cc : tintegerdynarray;
begin
result := false;
try

 if not inrange( targid, 1, nnodes ) then exit;

 finalize( x );

 for I := 0 to High( markersinpatsdir ) do
 begin

   setlength( x, length( x ) + 1 );
   finalize( x[ high( x )] );

   GetABsection( markersinpatsdir[ i ], IdsInPatsDir[ targid ], cc );

   for j := 0 to High( cc ) do
   begin
     if pre and ispredictorof( bp[ cc[ j ] ], bp[i], bp[ targid ] ) then
       addint( x[ i ], cc[ j ] );
     if ( not pre ) and isretrodictorof( bp[ cc[ j ] ], bp[i], bp[ targid ] ) then
       addint( x[ i ], cc[ j ] );
   end;

 end;
except
 exit
end;
result := true;
end;
}

function UpDictorsDir : boolean;
var i, j, k :integer;  cc : tintegerdynarray; pdisam, pi, pk : branch;
begin
//Note: presupposes IdInPatsDir and MarkersInPatsDir
result := false;
if nnodes <= nprim then
begin
 result := true;
 exit;
end;
try

 finalize( predictorandtargetdir );
 setlength( predictorandtargetdir, nnodes+1, nnodes+1 );

 finalize( retrodictorandtargetdir );
 setlength( retrodictorandtargetdir, nnodes+1, nnodes+1 );

 finalize( predictedinpatsdir );
 finalize( retrodictedinpatsdir );

 finalize( predictorinpatsdir );
 finalize( retrodictorinpatsdir );

 finalize( predictsdir );
 finalize( predictedbydir );

 finalize( retrodictsdir );
 finalize( retrodictedbydir );

 finalize( predictionpatslist );
 finalize( retrodictionpatslist );

 finalize( predictorslist );
 finalize( retrodictorslist );

 finalize( predictortargetslist );
 finalize( retrodictortargetslist );

//----------------------------------------

 setlength( predictedinpatsdir,   nnodes+1 );
 setlength( retrodictedinpatsdir, nnodes+1 );

 setlength( predictorinpatsdir,   nnodes+1 );
 setlength( retrodictorinpatsdir, nnodes+1 );

 setlength( predictsdir, nnodes+1 );

 setlength( predictedbydir, nnodes+1 );

 setlength( retrodictsdir, nnodes+1 );

 setlength( retrodictedbydir, nnodes+1 );

// if not CreatePreRetroTable then exit;

 for I := 0 to nnodes do // all possible dictors in pats
 begin

   for k := 1 to nnodes do  // all posible targets
   if i <> k then
   begin

      GetABsection( markersinpatsdir[ i ], IdsInPatsDir[ k ], cc );

      for j := 0 to High( cc ) do
      if cc[ j ] > nprim then
      begin

        { if cc[ j ] = 964 then
          showmessage( 'ascxfasdf');  }

         //copybptree( bp[ cc[ j ] ], pdisam ) ;

        // pi := GetIdPointerInTree( pdisam, i, true );
        // pk := GetIdPointerInTree( pdisam, k, false );
         //if ( pi <> nil ) and ( pk <> nil ) then

          if IsPreRetrodictorOf( bp[ cc[j] ], bp[ i ], bp[ k ], true  ) then // pre
          begin

            addintifnew( predictionpatslist, cc[ j ] );              // all patterns involving prediction
            addintifnew( predictorslist, i );                        // all predictors
            addintifnew( predictortargetslist, k );                  // all prediction targets

            addintifnew( predictedinpatsdir[ k ], cc[ j ] );         // all pats where k is a prediction target
            addintifnew( predictorinpatsdir[ i ], cc[ j ] );         // all pats where i is a predictor

            addintifnew( predictedbydir[ k ], i );                   // all i's that predict target k

            addintifnew( predictsdir[ i ], k );                      // all k's (targets) that i predicts

            addintifnew( predictorandtargetdir[ i, k ], cc[ j ] );   // all patterns where i predicts target k

            // 'pre', i, cc[ j ], k
            {
            with dm do
             preretrotable.appendrecord( [basetable.FieldByName('dataname').AsString, markerpercentcrit, 'pre', i, cc[ j ], k] );
            }
          end;

        { pi := GetIdPointerInTree( pdisam, i, false );
         pk := GetIdPointerInTree( pdisam, k, true );
         if ( pi <> nil ) and ( pk <> nil ) then  }

          if IsPreRetrodictorOf(  bp[ cc[j] ], bp[ i ], bp[ k ], false ) then  //retro
          begin

            addintifnew( retrodictionpatslist, cc[ j ] );              // all patterns involving retrodiction
            addintifnew( retrodictorslist, i );                        // all retrodictors
            addintifnew( retrodictortargetslist, k );                  // all retrodiction targets

            addintifnew( retrodictedinpatsdir[ k ], cc[ j ] );        //all pats where k is a retro-diction target

            addintifnew( retrodictedbydir[ k ], i );                  // all i's that retro-dict k
            addintifnew( retrodictorinpatsdir[ i ], cc[ j ] );        // all pats where i is a retrodictor
            addintifnew( retrodictsdir[ i ], k );                     // all k's (targets) that i retro-dicts

            addintifnew( retrodictorandtargetdir[ i, k ], cc[ j ] );  // all patterns where i retro-dicts target k

            // 'retro', i, cc[ j ], k
            {with dm, basetable do
             preretrotable.appendrecord( [ basetable.FieldByName('dataname').AsString, markerpercentcrit, 'retro', i, cc[ j ], k ] );
            }
          end;
      end;
   end;
 end;
except
 exit
end;
result := true;
end;


function SelectAllIdsInDir( x : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  for I := 0 to High( x ) do
    SelectAllIdsInArr( x[ i ] );

except
 exit
end;
result := true;
end;

function AllIdsInDir2Arr( x : tmpp; var y : tintegerdynarray ): boolean;
var i, j : integer;
begin
result := false;
try

  finalize( y );

  for I := 0 to High( x ) do
    for j := 0 to High( x[ i ] ) do
      addint( y, x[ i, j ] );

except
 exit
end;
result := true;
end;


function SelectAllIdsInArr( x : Tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  for I := 0 to High( x ) do
      select( x[ i ] );

except
 exit
end;
result := true;
end;



function IsParentNode( idparent, idsub : integer ) : boolean;
procedure traverseParentSelect( p : branch );
begin
 if p <> nil then
 with p^ do
 begin

   traverseParentSelect( left );

   if ( id = idsub ) then
   begin
    select( idparent );
    result := true;
    exit;
   end;

   traverseParentSelect( right );

 end;
end;
begin
  result := false;
  traverseParentSelect( bp[ idparent ] );
end;


procedure SelectChildNodes( p : branch );
begin
 if p <> nil then
 with p^ do
 begin

   SelectChildNodes( left );

   if ( id > nprim )
     then select( id );

  SelectChildNodes( right );

 end;
end;

function SetNonTerm_Y( p : branch; lev, k : integer; var termno : integer; labelposyincrement : integer ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

    if ( level = lev ) then
     begin
      if ( level = 0 ) then
      begin
        inc( termno );
        node_y := termno * labelposyincrement;
      end
      else
      begin
        node_y := (( left^.node_y + right^.node_y ) / 2 ) + ( k div 4 );
      end;
     end;

     if (left <> nil) then
       SetNonTerm_Y( left, lev, k, termno,  labelposyincrement );

     if (right <> nil) then
       SetNonTerm_Y( right, lev, k, termno,  labelposyincrement );

 end;
except
 exit
end;
result := true;
end;


function UpTreeOccTiming( p : branch; var ok : boolean ) : boolean;
begin
result := false;
try
 if p <> nil then
 with p^ do
 begin

     if ( wtime = -1 )
      then ok := false;

     if id > nprim then
       if ( left^.wtime <> -1 ) and ( right^.wtime <> -1 ) then
       begin
        wtime := ( left^.wtime + right^.wtime ) div 2;
       end;

     if (left <> nil) then
       UpTreeOccTiming( left, ok );

     if (right <> nil) then
       UpTreeOccTiming( right, ok );

 end;
except
 exit
end;
result := true;
end;

end.
