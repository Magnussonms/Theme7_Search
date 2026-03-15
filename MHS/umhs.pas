Unit umhs;
// independent

Interface

uses

 SysUtils, Dialogs, Classes,
 uobsperiods, math, utypes, udpdirec, udcommon, types,
 graphics, {DBTables,} FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, DB;

TYPE

Tmhs = class( Tobsperiods )

  constructor create;
  destructor  destroy; override;

//  function EventTypeList2DynArr: boolean;

  function  EventTypesInSeletedIds( i1, i2 : integer; var list : tintegerdynarray ): boolean;

  procedure CPpats( idpat : longint );
  Procedure GetPgETofPat( idpat : integer; var list : Trealshortarr ; var nvalues : integer);

  Function leftid(  i : longint ) : longint;
  Function rightid(  i : longint ) : longint;

  Function IsFast( id : longint ) : boolean;
  Function IsFastAndIdentSides( id : longint ) : boolean;

  Function ColorofNode( id : longint ) : integer;
  Function SetColorofNode( id : longint; colo : integer ) : boolean;

  Function SampleNofNode( id : longint ) : longint;

  function  GetT( id, be, i : longint ) : longint;

  Procedure MinMaxLength(var min, max : longint ) ;
  Procedure MinMaxLevel(var min, max : longint ) ;

//  Function  GetpIdbossDir : TpLLnode;

  Procedure PatDependDrop;

  Function  MaxSerFreq( n : longint ) : longint;
  Function  MHSmaxSeries( k : longint ) : longint;

  Function  StructuralErrorDrop : longint;
  Procedure CountLevLenFreq( accumulate : boolean );

  Procedure NodeN2Array( prealarray : Tprealarray; start, stop : integer; var nn : integer; dropzeros : boolean );

  Procedure GetPvaluesOfPat( idpat : integer; var list : TpRealArray ; var n : integer);

  function GetPatTotOccs : integer;

  function GetN_NonTerminals : integer;

  function GetMaxMhsLength : integer;

  function GetMonoDiff( var monofreq : integer ) : integer;
  function SumIdFreqs( i1, i2 : integer) : integer;

  function IdenticalLeftAndRight( idl, idr : integer ): boolean;

  private

   public

     levlenfreqs : Tlevlenfreqs;

     patcount : longint;

     currentnode : integer;

     dummy : longint;

     zfnlist : tstringlist;

  end;

var vmhs : Tmhs;

IMPLEMENTATION
uses urawdata, ubpfunctions, umpmtfunctions, uobspertools, uvvttools, ubasestats, uxbintree,
uvariables, idglobal, udatamodule, uvarioustools,
udexclud, utruth, umictoolsnew, udynlists, udmictoo,
 ustats, Controls, udirectorytools, udsort, udstring, ustringlist;

var qpx : branch ; // local work pointer

constructor Tmhs.create;
var i : integer;
begin

  inherited create;

  FreqElimin  := false;
  nfreqelimin := 0;

  nnodes := 0;
  if not freebp( nprim+1 ) then
  begin
   showmessage('disposebpFrom: Error disposing of bp');
   exit;
  end;

  new( qpx );

end;

destructor  Tmhs.destroy;
begin

  try
    if not freebp( nprim+1 ) then
       showmessage('Tmhs: error disposing of Bp');
  except
   exit
  end;

  inherited destroy;

end;


function Tmhs.EventTypesInSeletedIds( i1, i2 : integer; var list : tintegerdynarray ): boolean;
var i, j :integer; temp : tintegerdynarray;
begin
result := false;
try

  finalize( list );
  finalize( temp );

  for i := i1 to i2 do
  begin

   if not PatDynTermList( i, temp ) then exit;

   for j := 0 to high( temp ) do
   begin
    AddIntIfNew( list, temp[ j ] )
   end;

   finalize( temp );
  end;

except
 exit
end;
result := true;
end;

procedure Tmhs.CPpats( idpat : longint );
var nx : integer;
procedure xx( var px : branch );
begin
if px <> nil then with px^ do begin
  if left <> nil then begin
   left^.cppat  := nx / left^.n;
   xx( left );
  end;
  if right<> nil then begin
   right^.cppat := nofnode( idpat ) / right^.n;
   xx( right );
  end;
end;
end;
begin
  nx := nofnode( idpat );
  xx( bp[idpat] );
end;

Function Tmhs.leftid(  i : longint ) : longint;
begin
 qpx := bp[ i ]^.left ;
 if qpx^.id < 1 then
   writeln('Error in LeftID: id < 1  : ' + inttostr(qpx^.id));
 leftid  := qpx^.id ;
end;

Function Tmhs.rightid( i : longint ) : longint;
begin
 qpx := bp[ i ]^.right ;
 if qpx^.id < 1 then
   writeln('Error in RightID: id < 1  : ' + inttostr(qpx^.id));
 rightid  := qpx^.id ;
end;

function SwitchesInList( list : Tstrings; var difflist : Tstringlist ) : integer;
var i, nas : integer; slast : string;
begin
  result := 0;
  difflist.Clear;
  nas:= 0;
  if list.count > 0 then
  begin
   slast := list[0];
   for i := 0 to list.Count-1 do
   begin
     if difflist.IndexOf( list[i] ) = -1 then difflist.add( list[i] );
     if list[i] <> slast then inc( nas );
     slast := list[i];
   end;
 end;
 result := nas;

end;

(*
function  Tmhs.GetActorSequence( id : integer; var list : Tstringlist ) : boolean;
var i, j, nn, icol, irowdummy, ixx : integer; valuelist, actorsinpat : tstringlist;
s, substitute : string;
begin
result := false;
list.clear;
if not assigned( vvvt ) then exit;

if id <= nprim then exit;

valuelist   := Tstringlist.create;
actorsinpat := Tstringlist.create;

PatTermList( id, idslist, nn );

if nn > 0 then
  for i := 1 to nn do
  if idslist[i] <= nprim then
  begin
   s := Eventtypelist[ idslist[i]-1 ];
   string2list( s, ',', valuelist, false );

   for j := 0 to valuelist.count-1 do
   begin
     if not vvvt.vbinVVT.DoubleGetIndexes( vvvt.B_treeroot, valuelist[j], icol, irowdummy, ixx, substitute ) then
     begin
      if MessageDlg('Error in data: Value ' + valuelist[j] + ' not found in category table.  Stop now?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then exit;
     // showmessage('Error in data: value not found in category table:' + valuelist[j] );
      exit
     end
     else
     if ( icol = 0 ) then
     begin

      list.add( valuelist[j]);
      if (actorsinpat.IndexOf(valuelist[j]) = -1 ) then actorsinpat.Add( valuelist[j] )

     end;
   end;
  end;
freeandnil( valuelist );
result := true;
end;
*)


function  Tmhs.GetN_NonTerminals : integer;
var i : integer; list : tstringlist;
Procedure GetIds( R : branch );
var dummy : string;
begin
 if r = nil then exit;

   if (r^.left  <> nil) and ( r^.ID > nprim ) then GetIds( r^.left );

      if  list.IndexOf( inttostr( r^.id )) = -1 then list.add( inttostr( r^.id ) );

   if ( r^.left  <> nil ) and ( r^.ID > nprim ) then GetIds( r^.right ); //showmessage('ups-right');

end;

begin
  list := tstringlist.create;

  for i := nprim+1 to nnodes do
   if IsSelected(i) then GetIds( bp[i] );
   
  result := list.count;

  freeandnil( list );
  {showmessage('GetIdsInPat: idpat, n = ' + int2str(idpat) + '  ' + int2str(n));}
end;



Procedure  Tmhs.GetPvaluesOfPat( idpat : integer; var list : TpRealArray ; var n : integer);
var m : integer;
 Procedure GetPvalues( Root : branch );
 begin
 if root <> nil then
 WITH Root^ do
 begin

  if left  <> nil then GetPvalues( left );

  if id > nprim then
  begin
   inc( m );
   list^[m] := node_p ;
  end;

  if right <> nil then GetPvalues( right );
  end;
 end;
begin
  m := 0;
  if list <> nil then GetPvalues( bp[idpat] );
  n := m;
  {writeln('GetIdsInPat: idpat, n = ' + int2str(idpat) + '  ' + int2str(n));}
end;

Procedure  Tmhs.GetPgETofPat( idpat : integer; var list : Trealshortarr ; var nvalues : integer);
var m, nn, nq : integer;
 Procedure GetPgET( p : branch );
 begin
 if p <> nil then
 WITH p^ do
 begin
  if left  <> nil then GetPgET( left );
  nq := n;
  if id <= nprim then
  begin
   inc( m );
   list[m] := nn / nq ;
  end;
  if right <> nil then GetPgET( right );
  end;
 end;
begin
  m := 0;
  nn := nofnode( idpat );
  GetPgET( bp[ idpat ] );
  nvalues := m;
end;

function Tmhs.GetT( id, be, i : longint ) : longint;
begin
  GetT := -999999;
  if not ( be in [1..2] ) then begin
    writeln( 'Error ONE in umhs');
    exit;
  end;
  if be = 1 then gett := sert( bp[ id ]^.b_ser, i );
  if be = 2 then gett := sert( bp[ id ]^.e_ser, i );
end;

function Tmhs.GetMaxMhsLength : integer;
var i, mxlen : integer;
begin
mxlen := -99999;
for i := 1 to nnodes do
 if bp[i]^.len > mxlen then mxlen := bp[i]^.len;

result := mxlen;
end;


Procedure Tmhs.MinMaxLength(var min, max : longint ) ;
var i : longint;
begin
 min := 9999;
 max := -min;
 for i := nprim+1 to nnodes do
 if isselected( i ) then
 with bp[i]^ do
 begin
   if len < min then min := len;
   if len > max then max := len;
 end
end;


{Function Tmhs.GetpIdbossDir : TpLLnode;
begin
 GetpIdbossDir := pIDBossDir;
end;}


Function Tmhs.IsFast( id : longint ) : boolean;
begin
 result := bp[id]^.qFast
end;

Function Tmhs.IsFastAndIdentSides( id : longint ) : boolean;
begin
 result := bp[id]^.qFast and ( bp[ id ]^.left = bp[ id ]^.right );
end;

Function Tmhs.ColorofNode( id : longint ) : integer;
begin
 result := bp[id]^.nodefr.nodecolor;
end;

Function Tmhs.SetColorofNode( id : longint; colo : integer ) : boolean;
begin
result := false;
try
 bp[id]^.nodefr.nodecolor := colo;
except
 exit
end;
result := true;
end;

Function Tmhs.SampleNofNode( id : longint ) : longint;
begin
 if bp[id]^.ninselectedsamples = -1
  then result := NofNode( id )
  else result := bp[id]^.ninselectedsamples;
end;

Procedure Tmhs.PatDependDrop;
var i : longint;
begin
 for i := nprim+1 to nnodes do with bp[ i ]^ do
  if not indep then unselect( i );
end;

Function Tmhs.MaxSerFreq( n : longint ) : longint;
var i, max : longint;
begin
max := 0;

for i := 1 to n do with bp[i]^ do

  if n > max then max := n ;

MaxSerFreq := max ;

end;

Function Tmhs.MHSmaxSeries( k : longint ) : longint;
var i, x : longint;
begin
x := -1;
for i := 1 to k do
begin
  if bp[i]^.b_ser > x then x := bp[i]^.b_ser;
  if bp[i]^.e_ser > x then x := bp[i]^.e_ser;
end;
result := x;
end;

Function Tmhs.StructuralErrorDrop : longint;
var i, count : longint;
begin
//writeln('In StructuralErrorDrop');

count := 0;

for i := nprim+1 to nnodes do with bp[ i ]^ do

if ( error = 0 ) and
   ( bd1 = 0 ) and ( bd2 = 0 ) and
   CommonTerminal( idleft, idright ) then
   begin
    error := 1 ;
    inc( count ) ;
   end;

  StructuralErrorDrop := count;

// writeln('Leaving StructuralErrorDrop');  
end;

Procedure Tmhs.CountLevLenFreq( accumulate : boolean );
var i : integer;
begin
 if not accumulate then fillchar( levlenfreqs, sizeof( levlenfreqs ), 0 );
 qqresmaxlen    := -99;
 qqhighestlevel := -99;
 for i := nprim+1 to nnodes do
  if isselected( i ) then
   with bp[ i ]^ do
   begin

    inc( levlenfreqs[ 1, level ] );
    inc( levlenfreqs[ 2, len   ] );

    if level > qqhighestlevel then qqhighestlevel := level;
    if len   > qqresmaxlen    then qqresmaxlen    := len;

  end;
end;

Procedure Tmhs.NodeN2Array( prealarray : Tprealarray; start, stop : integer; var nn : integer; dropzeros : boolean );
var i, j : longint;
begin
j := 0;
if prealarray <> nil then
  for i := start to stop do
   with bp[ i ]^ do
   begin
     inc( j );
     prealarray^[ j ] := n;
     if dropzeros and ( n = 0 ) then dec( j );
   end;
nn := j;
end;

Procedure Tmhs.MinMaxLevel(var min, max : longint ) ;
var i : longint;
begin
 min := 9999;
 max := -min;
 for i := nprim+1 to nnodes do
 if isselected( i ) then
  with bp[i]^ do
  begin
   if level < min then min := level;
   if level > max then max := level;
  end;
end;


function Tmhs.GetPatTotOccs : integer;
var i, sum : longint;
begin
 sum := 0;
 for i := nprim+1 to nnodes do
 if isselected( i ) then
  with bp[i]^ do
  begin
   inc( sum, n );
  end;
  result := sum;
end;

// rf 2006 jan 25


function Tmhs.GetMonoDiff( var monofreq : integer ) : integer;
var i, n : integer;
begin
 n := 0;
 monofreq := 0;
// with vtsp do
 for i := nprim+1 to nnodes do
 if IsSelected(i) and ( actorsofnode( i ) = 1 ) then
 begin
  inc( n );
  inc( monofreq, nofnode( i ) );
 end;
 GetMonoDiff := n;
end;

function Tmhs.SumIdFreqs( i1, i2 : integer) : integer;
var i : integer; sum : integer;
begin
 sum := 0;
 if i2 >= i1 then
 for i := i1 to i2 do
  if IsSelected( i ) then inc( sum, nofnode( i ) );
 SumIdFreqs := sum;
end;

function Tmhs.IdenticalLeftAndRight( idl, idr : integer ): boolean;
begin
  result := ( idl = idr ) {and ( idl <= Nprim )};
end;

end.




