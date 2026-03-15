unit udynpattools;
// independent

interface

uses types, utypes, classes;

function UpDynAbsTab22( id : integer; var dynabstab : tmpp ) : boolean;

function GetTerminal_Ns( patid : integer ): Tdoubledynarray ;

function GetNodeDoubleFuncDistri( idfpat : Tfunconeint; var w : Tintegerdynarray; f : TfuncOneIntBool; reset : boolean ): boolean;

function SelectByFunction( f : tfunconeintbool ): boolean;

function GetPatFdistri( idfunc : tfunconeint; f : TdoublefuncOneInt; var w : tdoubledyndynarr ): boolean;

function AddIdTypeRec( var x : Tidtypedynarr; id, loopno : integer) : boolean;

//function UpDynAbsTab06( id : integer; var dynabstab : tmpp ) : boolean;

function GetTerminalIds( Root : branch;  var Termlist : tintegerdynarray ) : boolean;

function SetIdTypeRec( idtyperec : tidtyperec; id, loopno : integer ): boolean;

//function WriteAllRecsToTable( rantype, loopno : integer ): boolean;

var

 xmat : tdoubledyndynarr;

implementation
uses ubpfunctions, utruth, uvariables, udirectorytools, umictoolsnew,
idglobal, sysutils, udynlists, urawdata,
variants, udatamodule, math, udyntools, utcycles, dialogs, udiotool;

function AddIdTypeRec( var x : Tidtypedynarr; id, loopno : integer) : boolean;
begin
 setlength( x, length(x) + 1 );
 try
 with x[ high( x ) ] do
 begin
  iloop  := loopno;
  zid    := id;
  zn     := nofnode( id );
  zlen   := LengthOfNode( id );
  zlevel := LevelOfNode( id );
  cycle  := IsCyclicalBool( id );
  block  := idisblockbool( id );
 end;
 except
  exit;
 end;
end;

function SetIdTypeRec( idtyperec : tidtyperec; id, loopno : integer ): boolean;
begin
try
 with idtyperec do
 begin
  iloop  := loopno;
  zid    := id;
  zn     := nofnode( id );
  zlen   := LengthOfNode( id );
  zlevel := LevelOfNode( id );
  cycle  := IsCyclicalBool( id );
  block  := idisblockbool( id );
 end;
 except
  exit;
 end;
end;


function GetPatFdistri( idfunc : tfunconeint; f : TdoublefuncOneInt; var w : tdoubledyndynarr ): boolean;
var i : integer;
begin
 result := false;
 try

    for i := nprim+1 to nnodes do
     if IsSelected( i ) then
     begin

       AddToDoubleDynLists( w, idfunc(i), f( i ) );

     end;
 except
  exit
 end;
 result := true;
end;


function GetNodeDoubleFuncDistri( idfpat : Tfunconeint; var w : Tintegerdynarray; f : TfuncOneIntBool; reset : boolean ): boolean;
var i, k : integer;
begin
result := false;

 if reset then finalize( w );

  for i := nprim+1 to nnodes do
   if IsSelected( i ) then
    if f( i ) then
     addint( w, idfpat( i ) );

result := true;
end;

function SelectByFunction( f : TFuncOneIntBool ): boolean;
var i, k : integer;
begin
result := false;

  for i := nprim+1 to nnodes do
   if IsSelected( i ) then
    if not f( i  ) then unselect( i );

result := true;
end;

function GetTerminal_Ns( patid : integer ): Tdoubledynarray ;
var m : integer;
Procedure DynGetNofIds( R : branch );
var dummy : string;
begin
 if r = nil then exit;

   if (r^.left  <> nil)  then DynGetNofIds( r^.left );

    if r^.id <= nprim then
    begin
      result[ m ] := r^.n ;
      inc( m );
    end;

   if ( r^.right  <> nil ) then DynGetNofIds( r^.right );

end;
begin

     setlength( result, LengthOfNode( patid ) );
     m := 0;
     DynGetNofIds( bp[ patid ] );

end;

(*
  function UpDynAbsTab06( id : integer; var dynabstab : tmpp ) : boolean;
  var i, j : integer;
  begin
  result := false;
  try
    PatupTabs( id );
    with bp[id]^ do
    begin
    setlength( dynabstab, len, n );
    for j := 1 to len do
     for i := 1 to n do
     begin
       dynabstab[ j-1 , i-1 ] := patabstab[ ((i-1) * len ) + j ];
      end;
     end;
   except
    exit
   end;
  result := true;
  end;

*)
function UpDynAbsTab22( id : integer; var dynabstab : tmpp ) : boolean;
var i, j : integer;
begin
result := false;
try
  PatupTabs22( id );
  with bp[id]^ do
  begin
  setlength( dynabstab, len, n );
  for j := 1 to len do
   for i := 1 to n do
   begin
     dynabstab[ j-1 , i-1 ] := patabstab[ ((i-1) * len ) + j ];
    end;
   end;
 except
  exit
 end;
result := true;
end;


function GetTerminalIds( Root : branch;  var Termlist : tintegerdynarray ) : boolean;
begin
result := false;
if root = nil then exit;

with Root^ do
begin

   if id <= nprim then addint( termlist, id );

   if left <> nil then  GetTerminalIds( left, termlist );

   if right <> nil then GetTerminalIds( right, termlist );

 end;
result := true;
end;


end.
