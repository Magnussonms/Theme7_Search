Unit Udallcom;

INTERFACE

uses dialogs, udiotool, {udconst,} utypes, udstring;

CONST

 MaxCombLength = 100;

TYPE

 Tcomb = array[ 1..MaxCombLength+2 ] of integer;
 TpComb = ^Tcomb;

 Ty  = array[ 1..MaxCombLength*20 ] of longint;
 TpY = ^Ty;

TimExArray= array[ 1..MaxIds2017 div 2 ] of Longint ;
TpTimExArray = ^TimExArray;



TcAllComb = class

 Constructor create;
 Destructor  destroy; override;

 Procedure FindBestComb( dx, fdx : TpTimExArray; var ne : longint;
                         X : TDynSmallIntArray;
                         var BestComb, fBestComb : Tcomb;
                         Var BestLen : longint );

 Procedure WriteComb( comb : tcomb;  n : longint );

 procedure SetMinMaxIds( min, max : longint );

 Private

   dy, fdy   : Tpcomb;
        y    : Tpy;

   minfound  : boolean;
   minids, maxids : longint;

end;

var voAllComb : TcAllComb;
IMPLEMENTATION
uses uobspertools, ugroups, SysUtils, utsp, uio24;

procedure TcAllComb.SetMinMaxIds( min, max : longint );
begin
  minids := min ;
  maxids := max
end;

Constructor TcAllComb.create;
begin
{showmessage('TcAllComb.init');}
   new( dy );
   new( fdy );
   new( y );
   minids := 0;
end;

Destructor  TcAllComb.destroy;
begin
{showmessage('TcAllComb.done');} 

   dispose( dy );
   dispose( fdy );
   dispose( y );

  inherited destroy;   

end;

Procedure TcAllComb.WriteComb( comb : tcomb;  n : longint );
var i : longint;  z : string;
begin

  for i := 1 to n do z := z + int2str(Comb[i]) + '  ' ;

  fgroups.Edit2.text := z;

end;

Procedure TcAllComb.FindBestComb( dx, fdx : TpTimExArray; var ne : longint;
                         X : TDynSmallIntArray;
                         var BestComb, fBestComb : Tcomb;
                         Var BestLen : longint );

 { Purpose: searches through all compatible combinations
           of the 1..ne entries in dx,x to find the one with
           the maximum sum of f(x), stored in fdx over its 1..m components.

  Input:   compatability directory dx,X sorted by fdx
           the sub-list X[ dx[i]..dx[i+1]-1 ] of X contains
           all j compatible with i and is sorted by f(j) }

 VAR

  FSumMax : longint;

 c, fc : Tcomb;

  Countcomb : longint;

 { Procedures: }

 Procedure InAll;
 var tx : text;
      m : longint;
 Procedure ReadTpTimExArray( var tx : text;  pa : TpTimExArray; var n : longint );
 var i, ix : longint;
 begin
 ix := 0;
 {showmessage('ReadTpTimExArray  n=' + int2str(n));}
  Readln( tx, n );
  for i := 1 to n do begin
    ix := i;
    read( tx, pa^[i] );
   if ix mod 10 = 0 then readln(tx);
 end;
 if ix mod 10 <> 0 then readln(tx);
 end;

 Procedure ReadTDynSmallIntArray( var tx : text;  pa : TDynSmallIntArray; var n : longint );
 var i, ix : longint;
 begin
 {showmessage('ReadTDynSmallIntArray   n=' + int2str(n));}
   ix := 0;
  Readln( tx, n );
  for i := 1 to n do begin
    ix := i;
    Read( tx, pa[i]  );
    if ix mod 10 = 0 then Readln(tx);
  end;
  if ix mod 10 <> 0 then Readln(tx);
 end;

 begin
 {showmessage('InALL');}

 OpTextRead( tx, 'dx.x' );

  ReadTpTimExArray( tx, fdx, Ne );

  ReadTpTimExArray( tx, dx, m );
  dx^[ Ne+1 ] := m;

  ReadTDynSmallIntArray( tx, x, dx^[ Ne+1 ] );

 close( tx );

 end;


 Procedure UpDy;
 var i : longint;
 begin
 { showmessage('UpDy'); } 

   for i := 1 to ne  do
   begin
     y^[i] := i;
   end;

   dy^[1] := 1;
   dy^[2] := ne+1;

 end;

 Procedure InitBestComb;
 var i : longint;
 begin
 { showmessage('InitBestComb'); }

   for i := 1 to MaxCombLength do
   begin
    BestComb[i] := 0;
    fBestComb[i] := 0;
   end;
 end;

 Function SumCombGT( len : longint ) : boolean;
 var i, s : longint;
 begin
 SumCombGT := false;
   s := 0;
   if len > 0 then
   for i := 1 to len do
   begin
    s := s + fc[i] ;
   end;

   if S > FSumMax then begin
    FSumMAX := S;
    SumCombGT := true;
    fgroups.groupgrid.cells[ 1, 3 ] := int2str( countcomb );
   end;

   countcomb := countcomb + 1;

 end;

 Procedure UpDateMaxComb( le : longint);
 Var i : longint;
     s : longint;
     z : string;
 begin

    BestLen := le;

    fgroups.groupgrid.cells[ 1, 0 ] := int2str( le ); { number of patterns in group }
    fgroups.groupgrid.cells[ 1, 1 ] := int2str( fsummax ) ;  {factor sum over group}
    fgroups.groupgrid.cells[ 1, 2 ] := int2str( round(( fsummax / fgetobstime ) * 100 ));  {factor sum over group}

    z := '';
    for i := 1 to le do begin
      Bestcomb[ i ] :=  c[i];
     fBestComb[ i ] := fc[i];
     z := z + '  ' + int2str( bestcomb[i] );
    end;
    fgroups.edit2.text := z;

   {test}

   s:= 0;
   for i := 1 to bestlen do s := s + fbestcomb[i];

   if s <> FSUMmax then begin
    showmessage('SUM <> s error:' + int2str(FSumMax) + ' <> ' + int2str(s) );
    halt;
   end;
 end;

 Procedure Common( i1, i2, j1, j2, k1 : integer ; var k2 : integer );
 var i, j : longint;
 begin

      j := j1;

      k2 := k1 ;

     if j2 > j1 then
      for i := i1 to i2 do begin
        while ( j < j2 ) and ( x[ j ] < y^[ i ] ) do inc( j );

       if ( y^[ i ] = x[ j ] ) {and ( y[i] > lim )} then begin

                                  y^[ k2 ] := x[ j ];

                                  inc( k2 );

                                end;

  end;
 end;


 Procedure Sg( i : longint );
 var w: longint;
 {i = position in the combination dx[ 1..i ] .
   The resulting set is stored in dy[i]
   The routine is normally called : Sg( 2 );
   !!! dy[ 1 ] is initialized as E indexs }
 begin
 if countcomb mod 100000 = 0 then
  fgroups.groupgrid.cells[ 1, 3 ] := int2str( countcomb );

 fgroups.JustCheckStop;
 
 if fgroups.stopsearch then exit;

 if i < 2 then exit;

     { dy[1]= the indexes 1..ne to E !!! }

  For w := dy^[ i-1 ] to dy^[ i ]-1 do
  begin

    c[ i-1 ] := Y^[w];
    fc[ i-1 ]  := fdx^[ Y^[w] ] ;

    Common( dy^[ i-1 ], dy^[i]-1,             { Y }
            DX^[ Y^[ w ] ], DX^[ y^[ w ] + 1 ]-1, { X }
            dy^[ i ], dy^[i+1] );              { Y }

                         { Finds the COMMON subset
                           of lists dY[ i-1 ],Y and dX[ Y[w] ],X
                           (which is the dx section of its currently
                            considered element = Y[w] )
                           and stores it as dY[ i ],Y }

           If ( dy^[ i+1 ] - dy^[i] > 0 ) and ( i <= maxids )
           then Sg( i+1 )
           else
           If SumCombGT( i-1 ) then
                               if not minfound then
                               begin
                                 UpDateMaxComb( i-1 );
                                 if i >= minids then minfound := true
                               end
                               else
                               if i >= minids then UpDateMaxComb( i-1 );
          end; 
 end;

 Procedure Initfc;
 var i : longint;
 begin
{ writeln('InitFc'); readln;}

  for i := 1 to maxcomblength do fc[i] := 0;

 end;

 BEGIN {FindBestComb}

  InAll;

  UpDy; { !!! dy[1] initialized as the 1..ne indexes to E }

  FsumMax := -maxint;
  fgroups.stopsearch := false;

  InitBestComb;
  InitFc;

  CountComb := 0;

  minfound := false;

  with fgroups do
   SetMinMaxIds( strtoint( edit1.text ), strtoint( edit3.text ));

  Sg( 2 ); { considers all possible combinations of 2 or more }

  fgroups.groupgrid.cells[ 1, 3 ] := int2str( countcomb ) ;

 END;

(*  Plan:

 Purpose:

    For relation g and function f.

    Find maximum Sum( fE[ Xi ] ), i=1..m,

         where X is any index value of E,
         relation g is true between all E[ Xi ]
         and f[ Xi ] is the value of f( E[ Xi ] )


  I.

    a) Create E = ei = E[i] 1=1..n the enumerated ordered list of all objects.

    b) Create fE = f(ei) = fE[i] the corresponding list of the function F.

    c) Sort E and fE together by fE


    Procedure MakeEfE(


 II.

    Create a directory (xd,x) where the consecutive elements 1..ne
    of xd point to consecutive sections of the list x.

    Interpretation: x[ xd[i]..xd[i+1]-1 ] are the E indexes of objects
                    in E that have relation g with E[i] .

     Procedure MakeGFdir(...)

III. Create a directory (yd,y)

     a) Initialize yd,y :

        yd[ 1 ] := 1;
        for i := 1 to n do y[i] := i;
        yd[ 2 ] := 2;
        index[ 1 ] := 1; { index for position 1 in combination }

     b) Formula for generating next section of (yd,y)

       y[ yd[ i+1 ]..yd[ i+2 ]-1] :=

         y[ yd[ i ]..yd[ i+1 ]-1 ] common x[ xd[ index[i] ]..xd[ index[i]+1]-1 ]

         POSSIBE STOP RULE: When the new set is EMPTY then stop.
         This would allow considering all combination rather than just 1..m .

        { MakeNew( y,I,  x,index[ I ],  y,I+1 ) and stop when y,i+1 is empty }

IV.
     g= binary relation and Sg( A, B ) is the subset of values of A and B

     such that g( A(i), B(j)) = true.

     The attempted operation is to find all sub-sets of  E1..n,

     for which relation g is true. ( g is true for a sub-set of E if

     g is true for all possible pairs of elements of the sub-set }.


     Sgm(.. Sgi(..( Sg2( Sg1( X0, X1 ), X2 ),..., Xi ).. g .. Xm )

     The table of all values of g( Xi, Xj ) is previously calculated
     and stored in a directory, (d x, x), such that for each Xa all
     values V1..n for which g=true are known and stored in a list
     (array section).

     IMPLEMENTATION:

  {???   As the input is orderd by f,
     only the first index of the last NON-EMPTY set needs to be checked for
     so there is one MakeNew call pr. combination. ??}

     To Fix M as maximum combination size simply involves adding to the
     stop rule:  stop if ( yd,i+1 = empty ) OR ( i+1 > m ).

*)


end.
