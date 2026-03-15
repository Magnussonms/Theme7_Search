UNIT  udsmall;

INTERFACE

uses utypes, {dialogs,} udmictoo, umathlog, Classes, types,
db, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, TdbTypes, udynlists;

function GetLengthFreqTable(table : TFDTable; ind : integer; var x : tintegerdynarray ): boolean;

//PROCEDURE PatTermList( nodeid : longint; var  termlist : tptermlist; var nterm : longint);

//Procedure GetIdsInPat( idpat : integer; var list : tptermlist ; var n :integer );

// Function N_SelectedActors : longint;

// 17.01.01 Function EvenPrim( x : longint ) : boolean;

//Procedure ReduceTimeResolution( divfact : integer );

//Procedure GetMinMaxTime;

Function InTile( a, L1, L2, tiles : real ) : real;

Function N_of_LinkList( plink : Tplinkrec ) : longint;

function AllListAItemsInListb( a, b : tstrings ): boolean;

Function ListInList( Alist : ttermlist; start, na : longint;
                     Blist : ttermlist; nb : longint;
                     var m : longint ) : boolean;

// 13.11.01 Procedure ChkAbdifMat( p : tpABdif; mes : string );

Procedure CopyTextFile( var tx, ty : text );

Procedure RangeErrHalt( x, L1, L2 : longint; mess : string );

Procedure OutTPatTab( buf  : Tpidsarray; n : longint );


(*
Procedure AbSection( asec   : tpattab; na     : longint;
                     bsec   : tpattab; nb     : longint;
                 var comsec : tpattab; var  k : longint );

Function nTermSection( aterml, bterml, cterml : TpTermlist;
                     na, nb : longint; var nc : longint   )  : longint ;

Procedure AbOrdSection( asec   : tidlist;      na  : longint;
                        bsec   : tidlist;      nb  : longint;
                    var comsec : tidlist; var  nc  : longint );
*)



Procedure Show_Diff;
Procedure WriteAt(var channel : text;  x, y : longint; str : string );

FUNCTION FindChar( buf : string ; ch : char ; VAR ind : longint) : boolean;

{FUNCTION Units_of_HMSD : longint ;}

function nextpair( var i, j : longint ;  n : longint ) : boolean;

Procedure RemDoubleBlanck( var x : string ) ;

//Function N_NonZeroSeries : longint;

IMPLEMENTATION
uses  sysutils, math, udstring, udatamodule, udyncounters;

function GetLengthFreqTable(table : TFDTable; ind : integer; var x : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        if ind = 0 then
        begin
         filtered := false;
         filter := 'dataname =' + quotedstr( dm.basetable.fieldbyname('dataname').asstring );
         filtered := true;
        end;

        first;

        finalize( x );
        while not eof do
        begin

         if fieldbyname( 'selected' ).asboolean then
          if not incintegerdynlist( x, fieldbyname('length').asinteger, fieldbyname('n').asinteger ) then exit ;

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



Function InTile( a, L1, L2, tiles : real ) : real ;
begin

 if a > L2 then begin
                 writeln( 'InTile error : a, L1, L2  =', A :5:1, L1 :5:1, L2 :5:1 );
                 InTile := -9999.0;
                 exit;
                end;


 InTile :=  int( ( ( A-L1 ) / ( L2 - L1  +0.01 ) ) * tiles ) + 1 ;


end;

function AllListAItemsInListb( a, b : tstrings ): boolean;
var i : integer;
begin
result := false;
 for i := 0 to a.count-1 do if b.IndexOf( a[i] ) = -1 then exit;
result := true;
end;

Function ListInList( Alist : ttermlist; start, na : longint;
                     Blist : ttermlist; nb : longint;
                     var m : longint ) : boolean;
var i , j : longint;
match : boolean;
begin
ListInList := false;

  for i := start to na do
  begin

    m := i;

    match := true;

    j := 0;

    while match and ( j < nb ) and ( m-1 +j  < na )  do begin

      inc( j );

      if alist[ m-1 + j ] <> blist[ j ] then match := false;

    end;

    if match then begin

      ListInList := true;
      exit;

    end;

end;end;






{Procedure UpPrimFreqTab( var p : tppatsecrec );
var i : longint;
begin

  if p = nil then new( p );
  with p^ do for i := 1 to nprim do  begin

       PatSecTab[ i, 1 ] := i ;
       PatSecTab[ i, 2 ] := nofnode( i ) ;

  end;
  p^.nsecprim := nprim;
end; }




Procedure CopyTextFile( var tx, ty : text );
var  buf : string;
begin

 reset( tx );

 repeat

    readln(  tx );

    writeln( buf );

    writeln( ty );

 until eof( tx );

 flush( ty );

end;


Procedure RemDoubleBlanck( var x : string ) ;
var i, k  : longint;

begin

 k := 0;

 if length( x ) < 2 then exit;

 x := x + '';

 for i := 1 to length( x )  do

 if ( x[ i ] <> ' ' ) or  (( x[ i ] = ' ' ) and ( x[ i+1 ] <> ' ' ) ) then
 begin

   inc( k );

   x[ k ] := x[ i ] ;


 end;

 setlength( x,  k );

end;



Procedure RangeErrHalt( x, L1, L2 : longint; mess : string );
begin
 if not inrange( x, l1, l2 ) then
 begin
   writeln( mess );
   halt(0);
 end;
end;



Procedure OutTPatTab( buf  : Tpidsarray; n : longint );
var i, k : longint;
begin
if buf = nil then begin
 writeln('OutTpattab:  buf=nil'); readln;
end;


 k := 0;

 for i :=  1 to n do begin

   inc( k );

   write( buf^[ k ] :8 );
   if k mod 10 = 0 then writeln;

 end;
 if k mod 10 <> 0 then writeln;

end;


{Procedure OutTidlist( buf  : Tidlist; n : longint );
var i, k : longint;
begin

 k := 0;

 for i :=  1 to n do begin

   inc( k );

   write( buf[ k ] :8 );
   if k mod 10 = 0 then writeln;

 end;
 if k mod 10 <> 0 then writeln;

end;}
 

function nextpair( var i, j : longint; n : longint ) : boolean;
begin
nextpair := true;

   if i = 0 then i := 1 ;

   inc( i, ( j div n ) );

   if ( j div n ) > 0 then j := 1 else inc( j );

   if ( i div n ) > 0 then begin
                            i := 0;
                            j := 0;
                            nextpair := false;
                           end;
end;


Procedure Show_Diff;
begin {WINDOW( 70, 3, 78, 3 ); ClrScr; SetErg_Window;}
end;


Procedure WriteAt(var channel : text; x, y : longint; str : string );
begin
 write( channel, str );
end;


FUNCTION FindChar( buf : string ; ch : char ; VAR ind : longint) : boolean;

VAR i : longint ;

begin

FindChar := false ;

ind := 0 ;

for i := 1 to length( buf )  do if  buf[ i ] = ch  then
begin ind := i ; FindChar := true ;  exit;  end;
end;






{FUNCTION Units_of_HMSD( time_res : double ) : longint ;
begin

Units_of_HMSd := round( Secs_of_HMSd / Time_Res ) + HMSd[ 4 ] ;

end;}


(*
Procedure AbSection( asec : tpattab; na : longint; bsec : tpattab; nb : longint;
                     var comsec : tpattab; var  k     : longint );
var i : longint;
{ returns the section of two UN-ORDERED sets }
begin
with pefr do begin

   k := 0;

if ( na = 0 ) or ( nb = 0 ) then exit;

 for i := 1 to na do

  if inbuf( bsec, nb, asec[i] ) and not inbuf( comsec, k , asec[i] ) then
  begin
   inc( k );
   comsec[ k ] := asec[ i ];
  end;

end;

if k > 0 then
begin
 writeln(' ABSection: ');
 for i := 1 to k do write( comsec[ i ], ' ' );
 readln;
end;
end;

*)

(* 13.11.01
Procedure ChkAbdifMat( p : tpABdif; mes : string );
var i , j : longint;
begin
with p^ do begin
if nabdifmat > 1 then
for j := 1 to 2 do
 for i := 1 to nabdifmat-1 do

   if abdifmat[ i, j ] >= abdifmat[ i+1, j ] then
   begin
    showmessage( 'ChkAbdifmat err');
    showmessage( mes );
    showmessage(' j=' + inttostr(j) + '   i=' + inttostr( i ) );
    showmessage( inttostr( abdifmat[ i, j ] ) + '  ' + inttostr( abdifmat[ i+1,j ] ));
   end;

end;end;

*)


Function N_of_LinkList( plink : Tplinkrec ) : longint;
var n : longint;
var px : Tplinkrec;
begin
n := 0;
px := plink;

if px <> nil then

repeat
   inc( n );
   if n > maxpatoccs then begin
                            JobTooBig( 'N_ofLinkLIst - n > maxpatoccs ' );
                            halt;
                          end;
   px := px^.nextp;
until  px = nil;

N_of_linklist := n;
end;

(*
Procedure OutVarAtomdir;
var i , j, nn : longint;
begin
writeln('OutVarAtomDir:');
for i := 1 to pdirvvt^.nv do  begin

   getlinklist( varatomdir[ i ], xxsection, nn );

   writeln( 'variable ', i );
   for j := 1 to nn do write( xxsection^[j], ' '); writeln;
end;
readln;
end;
*)

(*
Procedure GetVarAtoms( varnumero : longint; var list : tpidsarray; var n : longint );
var j : longint;
begin
writeln('OutVarAtomDir:');
if varatomdir[varnumero] <> nil then begin

   getlinklist( varatomdir[ varnumero ], list, n );

   writeln( 'variable ', varnumero, '    its atoms = ' );

   for j := 1 to n do write( list^[j], ' '); writeln;

end;end;
*)

(*
Function N_in_VarAtomDir( var1 , var2 : longint ) : longint;
var i , sum : longint;
begin
N_in_varatomdir := 0 ;
sum := 0 ;
for i := var1 to var2 do Inc( Sum, N_of_linklist( varatomdir[ i ] ) ) ;
N_in_VarAtomDir := sum ;
end;
*)



end.
