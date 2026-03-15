unit udistandtest;

interface

uses utypes, types, ubintest2011;

function GeneralTestESBPCSDaniel( NTrials, Nsuccess: longint; ptrial: extended ): extended;

function  FreeExhaustive2010( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; minab : integer;
                 mindistance, maxdistance : integer; var qd1, qd2, qnab : integer; var p : extended ) : boolean;

function  Fast_CIinward( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; mindistance, maxdistance : integer;
                         var qd1, qd2, qnab : integer; var p : extended ) : boolean;

function Free_Heuristic( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; mindistance, maxdistance : integer;
                         var qd1, qd2, qnab : integer; var p : extended ) : boolean;

function GetExcludedDists( qFx : T2Dintegerdynarr; od1, od2 : integer; var outFx : T2Dintegerdynarr ) : boolean;
function SecondaryInward( Fre : T2Dintegerdynarr; crit : extended; var p : extended; var suggestd2 : integer ) : boolean;


function DistAndTest150206( density : double; {totobstime : integer;} univariate : boolean; A, B : Tintegerdynarray; cialg : integer;
   mind, maxd : integer; crit : extended; minab: integer; var p: extended;
   var qxdab : tdab; var qFx : T2Dintegerdynarr; var qd1, qd2, qnab : integer ) : boolean;

//Function GeneralTest2017( N, K: longint; p: extended ) : extended;

implementation
uses ESBPCSStatistics, uintervals2, uvariables,
math,  dialogs;

function GeneralTestESBPCSDaniel( NTrials, Nsuccess: longint; ptrial: extended ): extended;
var freq, mean, std, z, probability, dummy : extended;
// uses ESBPCSstatistics routines
begin
result := 99.;

  if (NTrials <= 0) or (nsuccess <= 0) or ( nsuccess > ntrials) or
  ( ptrial <= 0) or ( ptrial > 1 ) then exit;

  inc( ngeneral );

  if Nsuccess <= (ptrial * NTrials) then exit;

  if ( Nsuccess > NTrials ) then exit;

// Daniel:
  if ntrials >= 100 then
  begin
    mean := ptrial * NTrials;
    std := sqrt( mean * (1-ptrial));
    z   := ( nsuccess - mean ) / std;
    if z < 1.5 then
    begin
     dummy := z;
     exit
    end
    else if z > 4.5 then
         begin
           result := 0;
           exit;
         end;
  end;
// end Daniel

 try

  if ( ptrial <= 0.1 ) and ( ptrial * NTrials <= 5. )
   then result := POISSacc( NTrials, Nsuccess, ptrial )
   else
   begin
     mean := ptrial * Ntrials;
     if ( mean >= 10 ) and ( (ntrials * (1-ptrial)) >= 10) and ( abs( ptrial - 0.5 ) < 0.2 ) then
     begin
      std  := sqrt( mean * ( 1 - ptrial ));
      result := NormalDistGreater ( mean, std, Nsuccess )
     end
     else
     begin

        dummy  :=  BinomialLess(ptrial, NTrials, Nsuccess); //check remove!

        if dummy > 1.  then
         dummy := 1.;

        result := 1.0 - dummy;

     end;
   end;

except
 exit
end;
end;


{Function GeneralTest2017( N, K: longint; p: extended ) : extended;
var mean, stdv, st_dist : extended;
begin
 //result := GeneralTestESBPCS( NTrials, Nsuccess, ptrial );

result := 99;

  if ( p < 0 ) or ( p > 1 )  then exit;

  if N < 1 then exit;
  if K > N then exit;

  mean := p * N ;

  if K <= mean then exit;

  stdv    := sqrt( mean * ( 1. - p ));

  st_dist := ( K - mean ) / stdv;

  if st_dist <= 1.5 then exit;

  if st_dist >= 4.5
   then result := 0
   else result := 1. - BinomialLess ( p, N, K );

end;
}

function AdjustMinMaxDist( fre : T2Dintegerdynarr; mindist, maxdist : integer; var qlow, qhigh : integer ): boolean;
var i :integer;
begin
result := false;
try

 qlow  := 0;
 qhigh := high( fre );

 if mindist > 0 then
 begin
  i := 0;
  while ( i + 1 <= high( fre ) ) and ( fre[ i + 1, 0 ] < mindist ) do
  begin
    inc( i );
    inc( qlow );
  end;
 end;

 if maxdist < maxint then
 begin;

    i := high( fre );

    while ( i - 1 >= 0 ) and ( fre[ i - 1, 0 ] > maxdist ) do
    begin
      dec( i );
      dec( qhigh );
    end;

 end;

except
 exit
end;
result := true;
end;

function Fdynoccs( Fz : T2Dintegerdynarr;  i1, i2 : integer ) : integer;
var i, mx : integer;
begin
result := -1;
try
if length( fz ) < 1 then exit;
if i1 > i2 then exit;

 mx := 0;
 for i := i1 to i2 do
  inc( mx, Fz[ i, 1 ] );

result := mx
except
 exit;
end;
end;

function Fdynlen( f : T2Dintegerdynarr; i1, i2 : integer ) : integer;
begin
result := -1;
if length( f ) < 1 then exit;
if i1 < 0 then exit;
if i2 < i1 then exit;
if i2 > high( f ) then exit;

result := F[ i2, 0 ] - F[ i1, 0 ] +1;
end;

function Free_Heuristic( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; mindistance, maxdistance : integer;
                         var qd1, qd2, qnab : integer; var p : extended ) : boolean;
var i1, i2 : integer; p1, p2 : extended;
begin
result := false;
try

  if ( bdens > 1 ) or ( bdens < 0 ) then exit;

  qnab := 0; p1 := 999; p2 := 999; p := 999; qd1 := -1; qd2 := -1;

  i1 := 0;
  i2 := high( fre );

  if ( mindistance > 0 ) or ( maxdistance < maxint ) then
   if not AdjustMinMaxDist( fre, mindistance, maxdistance, i1, i2 ) then exit;

 // inc( nfreeTests );

 { if speedmem
   then p := MatTest2011(     na, Fdynoccs( fre, i1, i2 ), 1. - intpower( 1.- bdens, Fdynlen( fre, i1, i2 ) ), crit )
   else} p := GeneralTestESBPCSDaniel( na, Fdynoccs( fre, i1, i2 ), 1. - IntPower( 1. - Bdens, Fdynlen( fre, i1, i2 ) ));

 // p := 1 - BinomialLess ( 1. - IntPower( 1. - Bdens, Fdynlen( fre, i1, i2 ) ), na, Fdynoccs( fre, i1, i2 ) );

  while ( i1 < i2  ) and ( p > crit ) do
  begin

    p1 := GeneralTestESBPCSDaniel( na, Fdynoccs( fre, i1+1, i2 ),
          1. - IntPower(1. - Bdens, Fdynlen( fre, i1+1, i2 ) ));

    p2 := GeneralTestESBPCSDaniel( na, Fdynoccs( fre, i1, i2-1 ),
          1. - IntPower(1. - Bdens, Fdynlen( fre, i1, i2-1 ) ));

//    if inrange( Fdynlen( fre, i1+1, i2 ), mindistance, maxdistance  ) then
//    begin
      if (p1 < p2) then
      begin
       p := p1;
       inc( i1 )
      end
      else
      begin
       p := p2;
       dec( i2 )
      end;
//    end;

 end;

 if p > crit then exit;

 qnab := Fdynoccs( fre, i1, i2 );
 qd1  := Fre[ i1, 0 ];
 qd2  := Fre[ i2, 0 ];

except
 exit
end;
result := true
end;

function  Fast_CIinward( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; mindistance, maxdistance : integer;
                         var qd1, qd2, qnab : integer; var p : extended ) : boolean;
var i, Nabtemp, Lentemp, xhigh, xlow : integer; ptemp : double;
begin
result := false;
try

 ptemp := 999;
 p := 888;
 qd1 := -1;
 qd2 := -1;
 qnab := -1;

 if ( na < 2 ) or ( nb < 2 ) then exit;

// inc( nfasttests );

 xlow := 0;
 xhigh := high( fre );

 if ( mindistance > 0 ) or ( maxdistance < maxint ) then
  if not AdjustMinMaxDist( fre, mindistance, maxdistance, xlow, xhigh ) then exit;

 if not inrange( xlow, 0,  high( fre )) then
 begin
  showmessage('Fast_CIinward Error: not inrange( xlow, 0,  high( fre )) ');
  exit;
 end;

 if not inrange( xhigh, 0,  high( fre )) then
 begin
  showmessage('Fast_CIinward Error: not inrange( xhigh, 0,  high( fre )) ');
  exit;
 end;

 if xhigh < xlow then
 begin
   showmessage('Fast_CIinward Error: xhigh > xlow ');
   exit;
 end;

 //start CI search:
 for i := xhigh downto xlow do
 begin

    nabtemp := Fdynoccs( fre, xlow, i );

    if not inrange( Fre[ i, 0 ], mindistance, maxdistance ) then
    begin
     showmessage('Fast_CIinward error: if not inrange( lentemp, mindistance, maxdistance )');
     exit;
    end;

    lentemp := Fre[ i, 0 ] - mindistance;

    {if speedmem
     then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp+1 ), crit )
     else} ptemp := GeneralTestESBPCSDaniel( na, nabtemp, 1. - intpower( 1.- bdens, lentemp+1 )  );

    if ptemp <= crit then
      begin
        p := ptemp;
        qd1  := mindistance;
        qd2  := Fre[ i, 0 ];
        qnab   := nabtemp;
        result := true;
        exit;
      end;

 end;
 result := false;
 exit;
except
 exit
end;
end;

function xxAddDouble( var x : Tdoubledynarray; v : double ) : boolean;
begin
result := false;
try

 setlength( x, length(x) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;

function  FreeExhaustive2010( na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; minab : integer;
                 mindistance, maxdistance : integer; var qd1, qd2, qnab : integer; var p : extended ) : boolean;
var k, i, Nabtemp, Lentemp, xstart, xstop : integer; ptemp, ptemp2, lastp : extended;
begin
result := false;
try
 ptemp  := 999;

 p := 888;
 qd1 := -1;
 qd2 := -1;
 qnab := -1;

 if ( na < 2 ) or ( nb < 2 ) then exit;

// inc( nfree2010 );

 xstart := 0;
 xstop := high( fre );

 lastp := -1;

 if ( mindistance > 0 ) or ( maxdistance < maxint ) then
  if not AdjustMinMaxDist( fre, mindistance, maxdistance, xstart, xstop ) then exit;

 if ( xstart <= high( fre )) and ( xstop >= 0 ) then
 for k := xstart to xstop do
   for i := xstop downto k do
   begin

      nabtemp := Fdynoccs( fre, k, i );

      if nabtemp < minab
       then break;

      lentemp := Fre[ i, 0 ] - Fre[ k, 0 ] +1;

    //  if lentemp > 9000 then
      // showmessage('>9000');

     { if speedmem
       then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
       else} ptemp := GeneralTestESBPCSDaniel( na, nabtemp, 1. - intpower( 1.- bdens, lentemp ) );

      if inrange( lentemp, mindistance, maxdistance ) then
      if ptemp <= crit then
      begin

        p := ptemp;
        qd1  := Fre[ k, 0 ]; //{0} {F[ 1, ivalcol ]};  //!!!!!!!
        qd2  := Fre[ i, 0 ];
        qnab   := nabtemp;
        result := true;

{        //Next-in cost ------------------------------
        if not randomdata then
         if lastp > crit then
          if ( p > 0.000001 ) and inrange( lastp, 0, 1 ) and inrange( lastp - p, 0, 1 ) then
          begin
            //setlength( nextincostarr, length( nextincostarr ) + 1 );

            xxadddouble( nextinarr[  0 ], p );

            xxadddouble( nextinarr[  1 ], lastp );

            xxadddouble( nextinarr[  2 ], crit );

          end;

        if  randomdata then
        if lastp > crit then
          if ( p > 0.000001 ) and inrange( lastp, 0, 1 ) and inrange( lastp - p, 0, 1 ) then
          begin

            xxadddouble( rannextinarr[  0 ], p );

            xxadddouble( rannextinarr[  1 ], lastp );

            xxadddouble( rannextinarr[  2 ], crit );

          end;  }
       //-------

        exit;
      end;

      lastp := ptemp;

   end;

except
 exit
end;
end;

function GetExcludedDists( qFx : T2Dintegerdynarr; od1, od2 : integer; var outFx : T2Dintegerdynarr ) : boolean;
var i : integer; a, b : tintegerdynarray;
begin
result := false;
try

  finalize( outFx );

  for i := 0 to high( qFx ) do
   if  not inrange( qFx[ i, 0 ], od1, od2 ) then
   begin
     setlength( outFx, length( outFx ) + 1, 2 );

     outFx[ high( outFx ), 0 ] := qFx[ i, 0 ];
     outFx[ high( outFx ), 1 ] := qFx[ i, 1 ];
   end;

except
 exit
end;
result := true;
end;


function  SecondaryInward( Fre : T2Dintegerdynarr; crit : extended; var p : extended; var suggestd2 : integer ) : boolean;
var i, n, Nabtemp, Lentemp, xhigh, xlow, T : integer; ptemp : double;
begin
result := false;
try

 ptemp := 999;
 p := 888;

 n := Fdynoccs( fre, 0, high( fre ));

 if ( n < 1 ) then exit;

 xlow := 0;
 xhigh := high( fre );

 T := fre[ xhigh, 0 ];

 //start CI search:
 for i := xhigh downto xlow do
 begin

    nabtemp := Fdynoccs( fre, xlow, i );

    lentemp := Fre[ i, 0 ];

    if T > 0 then
     ptemp := GeneralTestESBPCSDaniel( n, nabtemp, 1. - intpower( 1.- ( n / T ), lentemp+1 ));

    if ptemp <= crit then
      begin

        p         := ptemp;

        suggestd2 := lentemp;

        result    := true;
        exit;
      end;

 end;
 result := false;
 exit;
except
 exit
end;
end;

function Extend_CI( zqfx : T2Dintegerdynarr; na : integer; var zqd1, zqd2, zqnab : integer; zdensity : double; var zp : extended ): boolean;
var betterlimit :integer; pxpx, pdummy : extended; wwFx : T2Dintegerdynarr;
begin
result := false;
try

 GetExcludedDists( zqFx, zqd1, zqd2, wwFx );
 if length( wwfx ) > 0 then
 begin

  if SecondaryInward( wwFx, 0.5, pxpx, betterlimit ) then
  begin

   // fshowprogress.Hide;

    pdummy := GeneralTestESBPCSDaniel( na, zqnab + 1, 1. - intpower( 1.- zdensity, ( max( betterlimit, zqd2 ) - min( zqd1, betterlimit ) ) +1 ));
    if pdummy < 0.05 then
    begin
     zqd1 := min( zqd1, betterlimit );
     zqd2 := max( betterlimit, zqd2 );
     zp := pdummy;
     GetExcludedDists( zqFx, zqd1, zqd2, wwFx );
     zqnab := Fdynoccs( zqfx, 0, high( zqfx )) - Fdynoccs( wwfx, 0, high( wwfx ));
//     showmessage('new nab=' + inttostr( zqnab ));
    end;

  end;

 // fshowprogress.show;
 end;

except
 exit
end;
result := true;
end;


function DistAndTest150206( density : double; univariate : boolean; A, B : Tintegerdynarray; cialg : integer;
   mind, maxd : integer; crit : extended; minab: integer; var p: extended;
   var qxdab : tdab; var qFx : T2Dintegerdynarr; var qd1, qd2, qnab : integer ) : boolean;
var Lx : tintegerdynarray;  i, x, sum, zindex  : integer; {density : double;} W : tdoubledynarray; //qdab : tdab;
xxp : extended;  xxd1, xxd2, xxnab, addedNab : integer; wwFx : T2Dintegerdynarr;
begin

result := false;
try

// inc( ndistandtest );

 qnab := -1;

 x := 0;
 if univariate then x := 1;
 if length(A)-x < minab then exit;
 if length(B)-x < minab then exit;

 finalize( qxdab );

 if not GetABIntervals( A, B, mind, maxd, Lx, periodsdynarr, qxdab ) then exit;

 if not DynInt2Fre( Lx, qFx ) then exit;
 finalize( Lx );

 except
  showmessage('DistAndTest150206 error 3');
 end;


 //density := SerDensity( B, currsearchparam[ idensestimtype ] );

 //T := fgetobstime;

 //T := totobstime;

 //inc( zntests );

 //inc( nnkk );

 x := 0;  // defensive re-initialization before second try block
 try

 case cialg of

   0 : begin
         if not FreeExhaustive2010( length(A)-x, length(B)-x, qFx,
                    density, crit, minab, mind, maxd, qd1, qd2, qnab, p ) then exit;
       end;

   1 : if not Fast_CIinward( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd,  qd1, qd2, qnab, p ) then exit;

   2 : if not Free_Heuristic( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd, qd1, qd2, qnab, p ) then exit;

 end;

//31. May 2013:
{ if cialg <= 1 then
  if not Extend_CI( qfx, length( a ) - x, qd1, qd2, qnab, density, p  ) then exit;  }

//end 31. May 2013

 if ( qnab < minab ) then exit;

 // inc( xnsign );


except
  exit;
end;
result := true;
end;


end.
