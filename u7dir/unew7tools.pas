unit unew7tools;

interface

uses types, utypes, u7fastarrays, u7const, u7types, u7vars, u7mpptools,
 FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, classes, Graphics;

function InNsamples( const x : tintegerdynarray; nsamps : integer ): integer;

function CountsToSegs( var segs : tintegerdynarray; n : integer ): boolean;

function SectionIsOrdered( x : tintegerdynarray; n : integer ) : boolean;

function xIsOrderedOrEqual( x : tintegerdynarray ) : boolean;

function MastCheckserlengths : boolean;

function DoubleSerRepeats( const x : tcirecs; const n : integer ): integer;

function getMaxLevel( ): integer;


function SpreadCPULoads( ncpus : integer; var rlen : integer ): boolean;

function getrepeats( x : tstringlist; var y : tstringlist ): boolean;

function InitBitmap( var bm : TBitmap; xysize : integer ): boolean;

function GetPatPrimList( x : integer; var k :integer; var y : tintegerdynarray ): boolean;

function GetPatPrimString( x : integer; var str : string ): boolean;

function GetPatString( x : integer; var str : string ): boolean;

function GetPatCIString( x : integer; var str : string ): boolean;

function fGetPatCIString( x : integer; expand, paran : boolean  ): string;

Function SwapRandIntarr( var x : tmpp ) : boolean;

Function SwapRandIntSection( var x : tmpp; ifrom : Integer ) : boolean;

function StartYserseg( const idyser, nsamps : integer ): integer;

function IdentDynSer( const x, y : tintegerdynarray; const n : integer ): boolean;

function IdentSegmentAndSer( const xsegment, z : tintegerdynarray; const i1, n : integer ): boolean;

function YSumOneSeg( const x : tintegerdynarray; yidser, nsamps : integer ): integer;

function YSumsegs( const x : tintegerdynarray; nsers, nsamps : integer ): integer;

function Segment2Intdynarr( const a : tintegerdynarray; i1, n : integer; var b : tintegerdynarray ): boolean;

function CopyDynArray2Segment( const a : tintegerdynarray; var b : tintegerdynarray; var i1 : integer ): boolean;

function CopyArraySegment( const a : tintegerdynarray; var b : tintegerdynarray; const i1, n : integer ): boolean;

function CopyDynArray( const a : tintegerdynarray; var b : tintegerdynarray ): boolean;

//function CountNodes : integer;

function initcounters( normal : boolean ) : boolean;

function XXdistdynser( const leftser, rightser, oleftser, orightser, leftsegs, rightsegs : tintegerdynarray; mindist : integer;
                        var ds : tmpp; var q : tintegerdynarray; var n : integer ) : boolean;

function xxList2Freq( var z : tintegerdynarray; nz : integer; var x : tmpp; var ndiff : integer ) : boolean;

Function xxGendouble( const d1, d2 : integer; var ds : tmpp; var dssegs : Tintegerdynarray; var n : integer ): Boolean;

function Sort( order : byte; var intarr : tmyintarr; count : integer ) : boolean;

function  gNewFreeExhaustive( const scrit : extended; const na, nb, ptminab : integer;
    const bdens : extended; const fre : tmyfx ; const nf, xkind : integer; var d1, d2, nab : integer; var xp : extended ) : boolean;


{function gMPdistdynser( const kid1, kid2, gmindist : integer; var tot : integer; var y : tmyintarr;
                        var n : integer ) : boolean; }

function List2Freqtable( y : tmyintarr; ny : integer; var x : tmyfx; var diffvals : integer ) : boolean;

function NofMpSeg( serid, iseg : integer ) : integer;

function SumofMPSegs( serid, nsamp : integer ) : integer;

function ArraySumsegs( const x : tintegerdynarray; nsers, nsamps : integer ): integer;

function Sumsegs( const x : tintegerdynarray; n : integer ): integer;

function SumOfSegI( segs : tintegerdynarray; i : integer ) : integer;

function MastMpsamleCheck : boolean;

function CountToInd( var x : tintegerdynarray; n : integer ): boolean;

function Counts2Ind( const x : tintegerdynarray; var z : tintegerdynarray; n : integer ): boolean;

//function R2Segs( const rr : tintegerdynarray; var xsegs : tintegerdynarray; const nsamps : integer ): boolean;

function ToMppDir( const i, v : integer; var x : tmpp ): boolean;

var

 patlen : integer;
 patarr : tintegerdynarray;
 patstr : string;
 patlabelstring : string;

{Debugging:} wnl, wnr, xwnl, xwnr : integer;

var nXXdistdynser : integer;

implementation
uses uio24, urawdata, math, sysutils, dialogs, ufastroutines2020, u2020Generaltest;



function xIsOrderedorEqual( x : tintegerdynarray ) : boolean;
var i, q :integer;
begin
result := false;
try

   for I := 0 to High(x)-1 do
     if x[ i ] > x[ i+1 ] then
     begin
      q := q * 1;
      exit;
     end;

except
  exit
end;
result := true;
end;

function SectionIsOrdered( x : tintegerdynarray; n : integer ) : boolean;
var i :integer;
begin
result := false;
try

  if n > 1 then
   for I := 0 to n-2 do
     if x[ i ] >= x[ i+1 ] then
     begin
      exit;
     end;

except
  exit
end;
result := true;
end;

function MastCheckserlengths : boolean;
var i, j, qq : integer;
begin
result := false;
try

(*  TEMP 2020 Oct
for I := 0 to nmast-1 do
  if mastarr[ i, cid ] <> -9 then
  for j := cbser to ceser do
   if not inrange( mastarr[ i, j ], 0, nseries-1 ) then
   begin
     qq := qq * 1;
     exit;
   end;
   *)

 for I := 1 to nmast do
  for j := cbser to ceser do
  if mastarr[ i, j ] <> -9 then
  begin

     qq := mastarr[ i, j ];

     if ( length( mpsample[ qq ] ) < 0 ) then
     begin
       qq := qq * 1;
       exit;
     end;

     if ( mastarr[ i, cn ] <> length( mpsample[ qq ] )) then
     begin
       qq := qq * 1;
       exit;
     end;

  end;

except
 exit
end;
result := true;
end;

function SpreadCPULoads( ncpus : integer; var rlen : integer ): boolean;
var i, j, j1, j2, k, nn, ix, jx , q :integer;
checkarr : tmpp;
// Note that x (i.e., mastarr) can first be randomized
// Note: one row per cpu
begin
result := false;
nn := 0;
try

// for debugging
   setlength( checkarr, lastnmast, lastnmast );
   if not InitMpp( checkarr, nseries, 0 ) then exit;
// end for debugging

 // k := nmast * nmast; //  length( masterrecs )

  { or: }
  k := round( intpower( lastnmast, 2 ));

  rlen := k div ncpus; // ncpus = nrows.

  q := k mod rlen;

 // j1 := 0;
 // j2 := j1 + rlen-1;

  for I := 0 to ncpus do
  begin

    j1 := i * rlen;
    j2 := (j1 + rlen) -1;

    nn := j1;

    for j := j1 to j2 do
    begin

      ix := nn div lastnmast;
      jx := nn mod lastnmast;

      if ( ix <= lastnmast-1 ) and ( jx <= lastnmast-1 ) then
      begin

        inc( nn );

        if ix > lastnmast-1  then
        begin
          nn := nn * 1;
        end;

        if jx > lastnmast-1 then
        begin
          nn := nn * 1;
        end;

        inc( checkarr[ ix, jx ] );  // count visits for each pair

      // processing starts  (similar as row-by-row with wtable, but without it)


       // end;

      end;
    end;
  end;

  // for debugging ---------------------------
    if nn <> k then
    begin
     // should be equal
      nn := nn * 1;
    end;

   // all pairs must each be considered exactly once:

    for i := 0 to lastnmast-1 do
     for j := 0 to lastnmast-1 do
      if checkarr[ i, j ] <> 1 then
      begin
       nn := nn * 1;
      end;
  // end debugging -----------------------------

except
 exit
end;
result := true;
end;


Function SwapRandIntarr( var x : tmpp ) : boolean;
var i, j : integer; v : tintegerdynarray;
begin
result := false;
try

 if length( x ) > 1 then
  For i := 0 to high( x ) do
   begin
    v := x[  i ];
    j := random( high( x ) );
    x[ i ] := x[ j ];
    x[ j ] := v;
   end;

except
  exit
end;
result := true;
End;

Function SwapRandIntSection( var x : tmpp; ifrom : Integer ) : boolean;
var i, j : integer; v : tintegerdynarray;
begin
result := false;
try

 if length( x ) > 1 then
  For i := ifrom to high( x ) do
   begin

      v := x[  i ];

      j := ifrom + random( high( x ) - ifrom );

      x[ i ] := x[ j ];

      x[ j ] := v;

   end;

except
  exit
end;
result := true;
End;

function CopyArraySegment( const a : tintegerdynarray; var b : tintegerdynarray; const i1, n : integer ): boolean;
var i :integer;
begin
result := false;
try

 if n > length( a ) then exit;

 if i1 + ( n -1 ) > high( b ) then exit;

 if n > 0 then
  for i := 0 to n - 1 do
   b[ i1 + i ] := a[ i ];

except
 exit
end;
result := true;
end;

function CopyDynArray2Segment( const a : tintegerdynarray; var b : tintegerdynarray; var i1 : integer ): boolean;
var i :integer;
begin
result := false;
try

 if high( a ) > high( b ) then exit;

 if length( a ) > 0 then
 begin
  for i := 0 to high( a ) do
   b[ i1 + i ] := a[ i ];

  inc( i1, length( a ));
 end;

except
 exit
end;
result := true;
end;

function CopyDynArray( const a : tintegerdynarray; var b : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

 if length( a ) > 0 then
 begin

  setlength( b, length( a ));

  for i := 0 to high( a ) do
   b[ i ] := a[ i ];

 end;

except
 exit
end;
result := true;
end;

function Segment2Intdynarr( const a : tintegerdynarray; i1, n : integer; var b : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

 if length( b ) <> n then
  setlength( b, n );

 for i := 0 to n - 1 do
   b[ i ] := a[ i1 + i ];

except
 exit
end;
result := true;
end;

{function CountNodes : integer;
var i, n : integer;
begin
try
result := -1;

 n := 0;

 for i := 0 to nmast-1 do
 begin
  inc( n, length( masterrecs[ i ] ) );
 end;

except
  exit;
end;
result := n;
end;  }

function initcounters( normal : boolean ) : boolean;
begin
result := false;
try

  //nmast := nprim;

 // dur   := 0;
  if normal then
  begin
    normmast  := 0;
    normtot   := 0;
    normtotfx := 0;

    normsign  := 0;
    normtotds := 0
  end
  else
  begin
    paramast := 0;
    paratot   := 0;
    paratotfx := 0;
    parasign  := 0;
    paratotds := 0;
  end;
except
  exit
end;

result := true;
end;

function CountsToSegs( var segs : tintegerdynarray; n : integer ): boolean;
var j : integer;
begin
result := false;
try

  for j := 0 to n-1 do
       segs[ j+1 ] := segs[ j+1 ] + segs[ j ];

except
 exit
end;
result := true;
end;

Function xxGendouble( const d1, d2 : integer; var ds : tmpp; var dssegs : Tintegerdynarray; var n : integer ): Boolean;
var i, k, j : integer;
Begin
Result := false;
Try

  for i := 0 to high( ds ) do
    if length( ds[ i ] ) < 1  then
    begin
      n := n * 1;
      exit;
    end;

  for i := 0 to nallsamples do
    dssegs[ i ] := 0;

  k := 0;
  for i := 0 to n-1 do
   if inrange( ds[ 3, i ], d1, d2 ) then
   begin
    inc( dssegs[ ds[ 2, i ] +1 ] ); // ds[ 2, . ] is the sample number, w in xxdister
    if i <> k then
     for j := 0 to high( ds ) do
       ds[ j, k ] := ds[ j, i ];
    inc( k );
   end;
   n := k;

  if n > 0 then
  begin
    if not countsTosegs( dssegs, nallsamples ) then
    begin
      n := n * 1;
      exit;
    end;

  if sumsegs( dssegs, nallsamples ) <> n then
  begin
    n := n * 1;
    exit;
  end;

end;
except
 Exit
end;
result := n >= qxminab;
End;

function  gNewFreeExhaustive( const scrit : extended; const na, nb, ptminab : integer;
    const bdens : extended; const fre : tmpp ; const nf, xkind : integer; var d1, d2, nab : integer; var xp : extended ) : boolean;
var k, i, im, Nabtemp, Lentemp, xstart, xstop : integer; xcrit, ptemp : extended;
begin
result := false;
try

 xcrit := scrit; //0.05;

 ptemp  := 999;

 xp     := 888;
 d1    := -88;
 d2    := -88;
 nab   := -1;

 if ( na < 2 ) or ( nb < 2 ) then exit;

 xstart := 0;
 xstop  := nf-1;

 if ( xstart <= xstop ) and ( xstop >= 0 ) then
 for k := xstart to xstop do
  for i := xstop downto k do
  begin

    nabtemp := 0;
    for im := k to i do
     nabtemp := nabtemp + fre[ 1, i ];

    if nabtemp >= ptminab then
    begin

      lentemp := fre[ 0, i ] - fre[ 0, k ] + 1;

      { if speedmem
        then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
        else}
      ptemp := GeneralTestESBPCSDaniel2020( na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), qxdaniel );

      if ( ptemp <= xcrit ) and ( nabtemp >= ptminab ) then
      begin

        xp     := ptemp;
        d1    := fre[ 0, k ];
        d2    := fre[ 0, i ];
        nab   := nabtemp;

        result := true;

        if xkind > 0
        then xcrit := ptemp
        else exit;

      end
    end;

 end;

 if not result then
 begin
   ptemp  := 999;
   xp     := 888;
   d1    := -1;
   d2    := -1;
   nab   := -1;
 end

except
   exit
end;
end;


function myIsLT( x : tmyintarr; n : integer ) : boolean;
var i :integer;
begin
result := false;
try
 if n >= 2 then
   for I := 0 to n-2 do
     if x[ i ] > x[ i+1 ] then
     begin
      showmessage( 'myIsOrdered: x[ i ] >= x[ i+1 ]' );
      exit;
     end;

except
  exit
end;
result := true;
end;
function myIsGT( x : tmyintarr; n : integer ) : boolean;
var i :integer;
begin
result := false;
try
 if n >= 2 then
   for I := 0 to n-2 do
     if x[ i ] < x[ i+1 ] then
     begin
      showmessage( 'myIsOrdered: x[ i ] >= x[ i+1 ]' );
      exit;
     end;

except
  exit
end;
result := true;
end;

function Sort( order : byte; var intarr : tmyintarr; count : integer ) : boolean;
var
 i, K     : integer;
 ThisValue : integer;
 {Mod. #1}
 function LOrG( a, b : integer; order : byte ) : boolean;
 begin
   if order = 0 then result := a < b;
   if order = 1 then result := a > b;
 end;
 begin
 result := false;
 try

    if not order in [0..1] then exit;
          //   if order = 0 then fx := less;
          //   if order = 1 then fx := greater;

    if count < 0 then
    begin
      //showmessage( 'SorTIntegerDynArray: Count <= 1');
      exit;                             {Mod. #2}
    end;

    // sorting starts
    if count > 1 then
    begin
      for i := 0 to count-1 do
      begin
        ThisValue := intarr[i];
        K := i - 1;
        while (K > -1) and {(ThisValue > Arr[K])} LorG( ThisValue, intarr[K], order ) do            {Mod. #4}
        begin
         intarr[K + 1] := intarr[K];
         K := K - 1
        end;
        intarr[K + 1] := ThisValue
      end;

      for I := 1 to count-1 do
       if LorG( intarr[ i ], intarr[ i-1 ], order ) then exit;

    end;

 except
   exit
 end;

 if order = 0
  then result := myIsLT( intarr, count )
  else result := myIsGT( intarr, count );

 if not result then
 begin
   showmessage('not sort( 0, y, n )');
 end;
end;

function xxSort( order : byte; var intarr : tintegerdynarray; count : integer ) : boolean;
var
 i, K     : integer;
 ThisValue : integer;
 {Mod. #1}
 function LOrG( a, b : integer; order : byte ) : boolean;
 begin
   if order = 0 then result := a < b;
   if order = 1 then result := a > b;
 end;
 begin
 result := false;
 try

    if not order in [0..1] then exit;
          //   if order = 0 then fx := less;
          //   if order = 1 then fx := greater;

    if count < 2 then
    begin
      //showmessage( 'SorTIntegerDynArray: Count <= 1');
      result := true;
      exit;                             {Mod. #2}
    end;

    // sorting starts
    if count > 1 then
    begin
      for i := 0 to count-1 do
      begin
        ThisValue := intarr[i];
        K := i - 1;
        while (K > -1) and {(ThisValue > Arr[K])} LorG( ThisValue, intarr[K], order ) do            {Mod. #4}
        begin
         intarr[K + 1] := intarr[K];
         K := K - 1
        end;
        intarr[K + 1] := ThisValue
      end;

      for I := 1 to count-1 do
       if LorG( intarr[ i ], intarr[ i-1 ], order ) then exit;

    end;

 except
   exit
 end;

{ if order = 0
  then result := myIsLT( intarr, count )
  else result := myIsGT( intarr, count ); }

result := true;
end;

function xxList2Freq( var z : tintegerdynarray; nz : integer; var x : tmpp; var ndiff : integer ) : boolean;
var i, j : integer;
begin
result := false;
try

  if nz > 1 then
   if not xxsort( 0, z, nz ) then
   begin
    //showmessage('In xxList2Freq');
    exit;
   end;

 j := 0;
 ndiff := 0;

 x[ 0, j ] := z[ 0 ];
 x[ 1, j ] := 0;

 if nz > 0 then
 begin

   for i := 0 to nz-1 do
    if x[ 0, j ] = z[ i ] then
      inc( x[ 1, j ] )
     else
     begin
      inc( j );
      x[ 0, j ] := z[ i ];
      x[ 1, j ] := 1;
     end;

   ndiff := j+1;

 end;

except
  exit;
end;
result := true;
end;

function StartYserseg( const idyser, nsamps : integer ): integer;
begin
result := -1;
try

 result := idyser * ( nsamps + 1 );

except
 exit
end;
end;

function XXdistdynser( const leftser, rightser, oleftser, orightser, leftsegs, rightsegs : tintegerdynarray; mindist : integer;
                        var ds : tmpp; var q : tintegerdynarray; var n : integer ) : boolean;
Var i, j, k, diff : integer;
begin
result := false;
try

   inc( nXXdistdynser );

    n := 0;

    for k := 0 to high( mpsegs[0] )-1 do // sample-by-sample
    begin

      i := leftsegs[  k ];
      J := rightsegs[ k ];

    //debug  
      inc( wnl, length( leftser ));
      inc( wnr, length( rightser ));

      inc( xwnl, leftsegs[  k+1 ] - leftsegs[  k ] );
      inc( xwnr, rightsegs[ k+1 ] - rightsegs[ k ]);       // end
     
    
      while ( i <= leftsegs[ k+1 ] - 1 ) and ( j <= rightsegs[ k+1 ] - 1 ) do
      begin

         diff := rightser[ j ] - leftser[ i ];

         if ( i < leftsegs[ k+1 ] - 1 ) and ( rightser[ j ] - leftser[ i+1 ] >= mindist ) then
            inc( i )
          else
          if diff >= mindist then
          begin

            q[ n ] := diff;

            //Making gendouble to nearly nothing:
            //here store oleftser[ i ], orightser[ j ], w and diff in a x[ n, 0..3 ]
            // gendouble only filters x by inrange( x[ ., 3 ], xd1, dx2 ) and sorts x by x[ 0 ]

            ds[ 0, n ] := oleftser[ i ];
            ds[ 1, n ] := orightser[ j ];
            ds[ 2, n ] := k;
            ds[ 3, n ] := diff;
            
            Inc( n );

            inc( i );
            inc( j );

          end
          else inc( j );                    

      end; // i and j

    end; // k  samples
  
    for i := 0 to n-1 do
       if not inrange( ds[ 2, i ], 0, high( mpsegs[0] )-1 {nallsamples -1}) then
       begin
         n := n * 1;
         exit;
       end;

  { for i := 0 to 1 do
    if not SectionIsOrdered( ds[ i ], n ) then
    begin
      n := n * 1;
      exit;
    end; }

except
 exit;
end;

// sort( Y ):

result := true;
end;

(*

  function gMPdistdynser( const kid1, kid2, gmindist : integer; var tot : integer; var y : tmyintarr;
                          var n : integer ) : boolean;
  Var ix, jx, na, nb, diff, serid1, serid2, diffmin : integer;  {x : array[ 0..3 ] of tmyintarr;} //var a, b : tmyintarr;
  // Here all series over all samples are also stored somewhat as in MP, MT
  // but the value intervals (segments) of series j in sample i are stored in MPperiods[ ]
   procedure mpdistsers;
    var i, j, w, a_offset, na, b_offset, nb : integer;
    begin
     try

      // next: to get rid of extra work array that fill up memory space
      // segment of samples[ serid1 ] are a series
      // segemnt of samples[ serid2 ] are b series

      //
      // each serid has its values in each sample stored within intervals in MPperiods[ serid, 0..nsamples ] :

      n := 0;

      for w := 0 to High( MPsegs[ 0 ] )-1 do // sample-by-sample (here periods)
      begin

          na := NofMpSeg( serid1, w );
          nb := NofMpSeg( serid2, w );

          if ( na > 0 ) and ( nb > 0 ) then
          begin

            a_offset := MPsegs[ serid1, w ]; //is the zero for a

            b_offset := MPsegs[ serid2, w ]; //is the zero for b

           // i refers to a_offset + i
           // j refers to b_offset + j

           i := a_offset;
           J := b_offset;

  //         if serid2 = 73 then
    //        na := na * 1;

           while i <= a_offset + (na-1) do
           begin

              while j <= b_offset + (nb - 1) do
              begin

                try

                 diff := mpsample[ serid2, j ] - mpsample[ serid1, i ];

                except
                  exit
                end;

                 if diff < diffmin then
                 begin
                   inc( j );
                 end
                 else
                  if ( i < a_offset + (na-1) ) and
                     ( mpsample[ serid2, j ] - mpsample[ serid1, i+1 ] >= diffmin )then
                     inc( i )
                  else
                   if diff >= diffmin then
                   begin

                       y[ n ] := diff;

                       Inc( n );

                       inc( i );
                       inc( j );

                       break;

                   end;

              end; // j

              if j > b_offset + (nb - 1) then break

           end; // i

          End; // ( na > 0 ) and ( nb > 0 )

      end; //segs

      if n > 0 then
        if not sort( 0, y, n ) then
         begin
           showmessage('In MPdistsers');
           exit;
         end;

     except
       exit;
     end;
   end;
  begin
  result := false;
  try

    n  := 0;

    serid1 := masterrecs[ kid1, 0, ceser ];
    serid2 := masterrecs[ kid2, 0, cbser ];

    diffmin := gmindist;
    if serid1 = serid2 then
      diffmin := 1;

    if ( length( mpsample[ serid1 ] ) > 0 ) and
       ( length( mpsample[ serid2 ] ) > 0 )
       then Mpdistsers; // processing

    inc( tot, n );

  except
   exit;
  end;

  // sort( Y ):

  result := true;
  end;

*)
function List2Freqtable( y : tmyintarr; ny : integer; var x : tmyfx; var diffvals : integer ) : boolean;
var i, j : integer;
begin
result := false;
try

 j := 0;
 diffvals := 0;

 x[ 1, j ] := y[ 0 ];
 x[ 2, j ] := 0;

 if ny > 0 then
 begin

   for i := 0 to ny-1 do
    if x[ 1, j ] = y[ i ] then
      inc( x[ 2, j ] )
     else
     begin
      inc( j );
      x[ 1, j ] := y[ i ];
      x[ 2, j ] := 1;
     end;

   diffvals := j+1;

 end;

except
  exit;
end;
result := true;
end;


function NofMpSeg( serid, iseg : integer ) : integer;
begin
result := 0;
try
  result := MPsegs[ serid, iseg + 1 ] - MPsegs[ serid, iseg ];
except
  exit
end;
end;

function SumOfSegI( segs : tintegerdynarray; i : integer ) : integer;
begin
result := 0;
try
  result := segs[ i + 1 ] - segs[ i ];
except
  exit
end;
end;

function SumofMPSegs( serid, nsamp : integer ) : integer;
var i : integer;
begin
result := 0;
try

 for i := 0 to nsamp-1 do
   result := result + NofMpSeg( serid, i );

except
  exit
end;
end;

function FindIdentPairs( const bser, eser : integer; const x : tcirecs; const n : integer ): tintegerdynarray;
var i : integer;
begin
finalize( result );
try

 for I := 0 to n-1 do
 if x[ i, cn ] > 0 then
 
 begin
   if ( x[ i, cbser ] = bser ) and
      ( x[ i, ceser ] = eser ) then
      begin
        setlength( result, length( result ) + 1 );
        result[ high( result ) ] := i;
      end;

 end;
except
 exit
end;
end;

function DoubleSerRepeats( const x : tcirecs; const n : integer ): integer;
var i, k :integer;
begin
result := 0;
try

 for I := 0 to n-1 do
 if x[ i, cn ] > 0 then  
  begin

   k := length( FindIdentPairs( x[ i, cbser ], x[ i, ceser ], x, n ));

   if k > 1 then
    inc( result );

  end;

except
 exit
end;
end;

function MastMpsamleCheck : boolean;
begin
result := false;
try

(* TEMP 2020 oct for I := 0 to nmast-1 do
  if mastarr[ i, cid ] <> -9 then  // violates subrange bounds
   for j := cbser to ceser do
   begin

       if mastarr[ i, j ] < 0 then
       begin
        h := h * 1;
       end;

       if not inrange( mastarr[ i, j ], 0, nseries-1 ) then
       begin
         h := h * 1;
       end;

       h := mastarr[ i, j ];
       if mastarr[ i, cn ] <> length( mpsample[ h ] ) then
       begin
        h := h * 1;
       end;
     end;

     *)

except
 exit
end;
result := true;
end;

function Sumsegs( const x : tintegerdynarray; n : integer ): integer;
var i, tot : integer;
begin
result := 0;
try
tot := 0;

if n > 0 then
 for I := 0 to n-1 do
   tot := tot + ( x[ i+1 ] - x[ i ] );

except
 exit
end;
result := tot;
end;

function kSumsegs( const x : tintegerdynarray; k : integer ): integer;
begin
result := 0;
try

 result := x[ k+1 ] - x[ k ];

except
 exit
end;
end;

function ArraySumsegs( const x : tintegerdynarray; nsers, nsamps : integer ): integer;
var i, j, i1, tot : integer;
begin
result := 0;
tot    := 0;
try
if ( nsers > 0 ) and ( nsamps > 0 )  then
begin

 for I := 0 to nsers-1 do
 begin

    i1 := i * ( nsamps +1 );

    if x[ i1 ] <> 0 then
    begin
      i1 := i1 * 1;
      exit;
    end;

    for j := 0 to nsamps-1 do
      inc( tot, ( x[ i1 + j + 1 ] - x[ i1 + j ] ));

   end;

end;
except
 exit
end;
result := tot;
end;

function YSumsegs( const x : tintegerdynarray; nsers, nsamps : integer ): integer;
var i, jrr, i1, tot : integer;
begin
result := 0;
tot    := 0;
try
if ( nsers > 0 ) and ( nsamps > 0 )  then
begin

 for I := 0 to nsers-1 do
 begin

    i1 := i * ( nsamps +1 );

    if x[ i1 ] <> 0 then
    begin
      i1 := i1 * 1;
      exit;
    end;

    for jrr := 0 to nsamps-1 do
      inc( tot, ( x[ i1 + jrr + 1 ] - x[ i1 + jrr ] ));

   end;

end;
except
 exit
end;
result := tot;
end;

function YSumOneSeg( const x : tintegerdynarray; yidser, nsamps : integer ): integer;
var j, i1, tot : integer;
begin
result := 0;
tot    := 0;
try

    i1 := yidser * ( nsamps +1 );

    if x[ i1 ] <> 0 then
    begin
      i1 := i1 * 1;
      exit;
    end;

    for j := 0 to nsamps-1 do
      inc( tot, ( x[ i1 + j + 1 ] - x[ i1 + j ] ));

except
 exit
end;
result := tot;
end;

function InNsamples( const x : tintegerdynarray; nsamps : integer ): integer;
var i : integer;
begin
try

 result := 0;

 for i := 0 to nsamps-1 do
   if x[ i+1 ] > x[ i ] then
       inc( result );

except
 exit
end;
end;

function Counts2Ind( const x : tintegerdynarray; var z : tintegerdynarray; n : integer ): boolean;
var i : integer;
begin
result := false;
try

 for I := 0 to n do
     z[ i ] := 0;

 for I := 0 to n-1 do
   z[ i+1 ] := z[ i ] + x[ i ];

except
 exit
end;
result := true;
end;

function CountToInd( var x : tintegerdynarray; n : integer ): boolean;
var i, k : integer;
begin
result := false;
try

k := 0;
for I := 0 to n-1 do
  inc( k, x[ i ] );

 for I := n+1 downto 1 do
     x[ i ] := x[ i-1 ];

 x[ 0 ] := 0;

 for I := 1 to n do
   x[ i ] := x[ i-1 ] + x[ i ];

 if k <> x[ n ] then
 begin
   k := k *1;
   exit;
 end;
 if sumsegs( x, n ) <> k then
 begin
   k := k *1;
   exit;
 end;
except
 exit
end;
result := true;
end;

function R2Segs( const rr : tintegerdynarray; var xsegs : tintegerdynarray; const nsamps : integer ): boolean;
var i :integer; q : tintegerdynarray;
begin
result := false;
try

 finalize( xsegs );

 setlength( xsegs, nsamps+1 );
 setlength( q, length( xsegs ));

 finalize( xsegs );
 finalize( q );

 for I := 0 to High( rr ) do
    inc( q[ rr[ i ] ] );

 for I := 1 to High( q ) do
    xsegs[ i ] := xsegs[ i ] + q[ i ];

except
 exit
end;
result := true;
end;

function idstring( id : integer ) : string;
 begin
 result := '';
   if id <= matets.Count-1
    then result := matets[ id ]
    else result := inttostr( id );
 end;


function InitBitmap( var bm : TBitmap; xysize : integer ): boolean;
begin
result := false;
try

 bm := tbitmap.Create;
 with bm do
 begin

    Height := xysize;
    Width  := bm.Height;

   { for I := 0 to Height-1 do
     for j := 0 to width-1 do
      bm.canvas.Pixels[ i, j ] := 0; }

 end;


except
 exit
end;
result := true;
end;

function getrepeats( x : tstringlist; var y : tstringlist ): boolean;
var i, j :integer;
begin
result := false;
try

  if y = nil then
   y := tstringlist.Create
   else y.Clear;

   y.clear;
   with x do
   for I := 0 to Count-1 do
   begin
     for j := 0 to count -1 do
      if y.indexof( x[ i ] ) = -1 then
       if ( i <> j ) and ( x[ i ] = x[ j ] ) then
     begin
      y.Add( x[ i ] );
     end;
   end;

except
 exit
end;
result := true;
end;

function getMaxLevel( ): integer;
var i :integer;
begin
result := -1;
try

 result := 0;
 for I := nprim+1 to nmast-1 do
     if mastarr[ i, clev ] > result then
       result := mastarr[ i, clev ];

except
 exit
end;
end;


function GetPatPrimList( x : integer; var k :integer; var y : tintegerdynarray ): boolean;
  function qst( x : integer ): boolean;
  begin
  result := false;
  try

     if x <= nprim then
     begin
       setlength( y, length( y ) + 1 );
       y[ k ] := x;
       inc( k );
     end
     else
     begin
       qst( mastarr[ x, cidleft  ] );
       qst( mastarr[ x, cidright ] );
     end;

  except
   exit
  end;
  result := true;
  end;
begin
result := false;
try

  k := 0;
  finalize( y );

  qst( x );


except
 exit
end;
result := true;
end;

function GetPatPrimString( x : integer; var str : string ): boolean;
  function qst( x : integer ): boolean;
  begin
  result := false;
  try

     if x <= nprim then
     begin
       str := str + inttostr( x ) + ' ';
     end
     else
     begin
      str := str + '(';
      qst( mastarr[ x, cidleft  ] );
      qst( mastarr[ x, cidright ] );
      str := str + ')';
     end;

  except
   exit
  end;
  result := true;
  end;
begin
result := false;
try

  str := '';

  qst( x );


except
 exit
end;
result := true;
end;

function GetPatString( x : integer; var str : string ): boolean;
  function qst( x : integer ): boolean;
  begin
  result := false;
  try

     if x <= matets.Count-1 then
     begin
       str := str + matets[ x ] + ' ';
     end
     else
     begin
      str := str + '(';
      qst( mastarr[ x, cidleft  ] );
      qst( mastarr[ x, cidright ] );
      str := str + ') ';
     end;

  except
   exit
  end;
  result := true;
  end;
begin
result := false;
try

  str := '';

  qst( x );


except
 exit
end;
result := true;
end;

function GetPatCIString( x : integer; var str : string ): boolean;
  function qst( x : integer ): boolean;
  begin
  result := false;
  try

     if x <= nprim then
     begin
       str := str + matets[ x ] + ' ';
     end
     else
     begin
      str := str + '(';
      if mastarr[ x, cidleft  ] < 0 then
       showmessage( 'mastarr[ x, cidleft  ] < 0');
      qst( mastarr[ x, cidleft  ] );
      str := str + ' [' + inttostr( mastarr[ x, cd1 ] ) + ', ' + inttostr( mastarr[ x, cd2 ] ) + '] ';
      qst( mastarr[ x, cidright ] );
      str := str + ') ';
     end;

  except
   exit
  end;
  result := true;
  end;
begin
result := false;
try

  str := '';

  qst( x );


except
 exit
end;
result := true;
end;

function fGetPatCIString( x : integer; expand, paran : boolean ): string;
  procedure qst( x : integer );
  begin
  try

     if x <= eventtypelist.Count then
     begin
       result := result + eventtypelist[ x-1 ] + ' ';
     end
     else
     begin
      if paran then result := result + '(';
      qst( mastarr[ x, cidleft  ] );

      if expand then result := result + ' [' + inttostr( mastarr[ x, cd1 ] ) + ', ' + inttostr( mastarr[ x, cd2 ] ) + '] ';

      qst( mastarr[ x, cidright ] );

      if result[ length( result ) ] = ' ' then
       delete( result, length( result ), 1);

      if paran then result := result + ') ';
     end;

  except
   exit
  end;
  end;
begin
result := '';
try

  qst( x );

except
 exit
end;
end;

function ToMppDir( const i, v : integer; var x : tmpp ): boolean;
begin
result := false;
try

 if i > high( x )
  then setlength( x, i+1 );

  setlength( x[ i ], length( x[ i ] ) + 1 );

  x[ i, high( x[ i ] ) ] := v;

except
 exit
end;
result := true;
end;

function IdentDynSer( const x, y : tintegerdynarray; const n : integer ): boolean;
var i : integer;
begin
result := false;

if length( x ) < n then exit;

for i := 0 to n-1 do
   if x[ i ] <> y[ i ]then exit;

result := true;
end;

function IdentSegmentAndSer( const xsegment, z : tintegerdynarray; const i1, n : integer ): boolean;
var i : integer;
begin
result := false;

if length( z ) < n then exit;

for i := 0 to n-1 do
   if xsegment[ i1 + i ] <> z[ i ]then exit;

result := true;
end;



end.
