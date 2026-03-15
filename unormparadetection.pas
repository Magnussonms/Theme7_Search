unit unormparadetection;

interface

uses types, utypes, u7Yroutines, u7fastarrays, u7types, u7const, u7mpptools,
     u7paratools, unew7tools,
     sysutils, ufastroutines2020, u2020generaltest,
     u7vars, math, diagnostics, dialogs,
     vcl.forms, classes, threading, urawdata;

function newnormsearch : boolean;

//function newparasearch : boolean;

//function Masttemp2mastarr: boolean;

var myproc, mygendouble : TProc;

implementation
uses udynlists, udcommon, uvariables, udyntabletools, utreetools,ucitools, ucitools2011,
ubintest2011, uio24;

var

 swn, swrow : tstopwatch;

 aserpairs, bserpairs : T2Dbytedynarr;

 vqrmtt : tmpp;

 bmarr: array of array of tbits;

 //--------------------------------------------
// create two bitmaps for all ( i, j ) pairs of series; i= 0..n, j = 0..n {n=20.000]
 { bm1 := tbits.Create; // tested = 1
  bm1.size := 400000000; // 20.000 power 2

  bm2 := tbits.Create; // CI found = 1
  bm2.size := 400000000; }



 { for iqq := 0 to 400000000-1 do
   bitmap1[iqq]:= true; }

//--------------------------------------------


function OldReplacerOf( const rz : Tptbrancharr; var id : integer ) : boolean;
var i, nh : integer;
begin
result := false;
try

id := -1;

nh := rz[ cn ];

 for I := 0 to nmast-1 do
  if mastarr[ i, cn ] > 0 then
   if ( rz[ cbser ] = mastarr[ i, cbser ] ) and
      ( rz[ ceser ] = mastarr[ i, ceser ] ) then
   begin
     id := i;
     result := true;
     break
   end;

except
 exit
end;
end;


function leave( r : boolean ): boolean;
begin
result := r;
end;

function FirstMPRepeats( var ix, jx : integer ) : boolean;
var i, j, j1 : integer;
begin
result := false;
try

ix := -1;
jx := -1;

for I := 0 to nseries-1 do
 if length( mpsample[ i ] ) > 0 then
 begin
   j1 := i+1;
   if j1 <= nseries-1 then
   for j := j1 to nseries-1 do
   if ( i <> j ) then
    if length( mpsample[ j ] ) > 0 then
         if xIdentIntegerDynArr( mpsample[ i ], mpsample[ j ] )  then
         begin
           ix := i;
           jx := j;
           result := true;
           exit;
         end;
 end;
except
 exit
end;
end;


function SearchYseriesInMpsample( var x : Tptbrancharr; const n : integer;
              const ry, ryi1arr : tintegerdynarray ): boolean;
var j, qq, ixq, jxq :integer; w : tintegerdynarray;
begin
result := false;
try

  for j := cbser to ceser do
    if ( x[ j ] > -maxint ) and ( x[ j ] < 0 ) then // is a Y series
    begin

     if not Yarr2Intdynarr( ry, ryi1arr[ -( x[ j ] + 1 ) ], n, w ) then exit;

     qq := IndexInMpsample( w );

     if qq > -1 then
      x[ j ] := qq;

    end;

 finalize( w );

  //data check
   if FirstMPRepeats( ixq, jxq ) then
   begin
     qq := qq * 1;
   end;

   if not MastCheckserlengths then exit;
   if not MastMpsamleCheck then exit;
 // end data check

except
 exit
end;
result := true;
end;

(*function Ysers2MPsample( var rcirecs : tcirecs; const rncirecs : integer; const ry, rysegs, ryi1arr : tintegerdynarray;
                         const rnsamples : integer) : boolean;
var i, j, ryserid, { iqy, } qcn, {iyserid,} idqq, abc, ixq, jxq :integer; w : tintegerdynarray;
begin
result := false;
try

if rncirecs > 0 then
 for i := 0 to rncirecs-1 do
  for j := cbser to ceser do
     if ( rcirecs[ i, j ] < 0 )then
     begin

       ryserid := - ( rcirecs[ i, j ] +1 );

       // first check if the Y series exists in MPsample:

       if not Segment2Intdynarr( ry, ryi1arr[ ryserid ], qcn, w ) then
               abc := abc * 1;

       idqq := IndexInMpsample( w );
       if (idqq > -1) and ( idqq <> nseries-1 ) then
       begin
            if rcirecs[ i, cn ] <> length( w ) then
             abc := abc * 1;

            rcirecs[ i, j ] := idqq;

            if rcirecs[ i, cn ] <> length( mpsample[ idqq ] ) then
             abc := abc * 1; // data check
       end
       else
       begin

       // first check if the Y series exists in MPsample (only posible for parallel version):

          qcn := rcirecs[ i, cn ];

          if rcirecs[ i, cn ] <> length( w ) then exit; // data check

          inc ( nseries ); //NB !!

          if nseries > maxmpsample then
            setlength( mpsample, length( mpsample ) + 5000 );

          if not CopyDynArray( w, mpsample[ nseries-1 ] ) then
          abc := abc * 1;

          idqq := IndexInMpsample( mpsample[ nseries-1 ] );
          if ( idqq <> nseries-1 ) then
           abc := abc * 1;

          if not ToMppDir( rcirecs[ i, cn ], nseries-1, serfreqdir ) then
           abc := abc * 1;

          if FirstMPRepeats( ixq, jxq ) then
             begin
               abc := abc * 1;
             end;

          setlength( mpsegs[ nseries-1 ], length( allsamples ) +1 );
          if not Segment2Intdynarr( rysegs, ryserid * (rnsamples+1), rnsamples + 1, mpsegs[ nseries-1 ] ) then
                 abc := abc * 1;

          if length( mpsample[ rcirecs[ i, j ]] ) < 1  then
                  abc := abc * 1;

            // data check
           { if rysegs[ StartYserseg( ryserid, rnsamples ) ] <> 0 then
                 abc := abc * 1; }
            // end check

          if not MastCheckserlengths then exit;
          if not MastMpsamleCheck then exit;
           // end data check

        end;

       end;

except
 exit
end;
result := true;
end;


function ReplacerOf( const rz : Tptbrancharr; var id : integer ) : boolean;
var i, nh : integer;
begin
result := false;
try

id := -1;

nh := rz[ cn ];

if length( mastfreqdir[ nh ] ) > 0 then
 for I := 0 to High( mastfreqdir[ nh ] ) do
  if mastarr[ mastfreqdir[ nh, i ], cbser ] <> -9 then
   if ( rz[ cbser ] = mastarr[ mastfreqdir[ nh, i ], cbser ] ) and
      ( rz[ ceser ] = mastarr[ mastfreqdir[ nh, i ], ceser ] ) then
   begin
     id := mastfreqdir[ nh, i ];
     result := true;
     break
   end;

except
 exit
end;
end;
*)



(*function Cirecs2Mastarr( const rcirecs : tcirecs; const rncirecs : integer; const ry, rysegs, ryi1arr : tintegerdynarray): boolean;
var i, j, k, ryserid, abc, id :integer; w : tintegerdynarray; r : Tptbrancharr;
begin
result := false;
try

 if nmast + rncirecs >= high( mastarr ) then
 begin
  setlength( mastarr,     length( mastarr ) + 5000 );
  setlength( mastex,      length( mastarr ));
  setlength( mastfreqdir, length( mastarr ));
 end;

 if rncirecs > 0 then
  for i := 0 to rncirecs-1 do
  begin

       r := rcirecs[ i ];

       if not setserpair( r, ry, ryi1arr, rysegs ) then
       begin
        abc := abc * 1;
        exit;
       end;

       if ReplacerOf( r, id ) then
       begin
         setlength( mastex[ id ], length( mastex[ id ] ) + 1 );
         mastex[ id, high( mastex[ id ] ) ] := r
       end
       else
       begin

         inc( nmast );

         mastarr[ nmast-1 ]       := r;

         mastarr[ nmast-1, cid ]  := nmast - 1;

         if not tomppdir( r[ cn ], nmast - 1, mastfreqdir ) then
         begin
           abc := abc * 1;
           exit;
         end;

         {if not MastCheckserlengths then
         begin
            nmast := nmast * 1;
         end;}

       end;

 end;

except
 exit
end;
result := true;
end;
*)

function GetMaxRec( const w : Tptbrancharr; const x : tcirecs; const q : integer ): Tptbrancharr;
var i : integer;
begin
result := w;
try

  for I := 0 to High( x ) do
   if x[ i, q ] > w[ q ] then
   begin
     result := x[ i ];
   end;

except
 exit
end;
end;

(*function Masttemp2mastarr: boolean;
var i, j, k, ryserid, abc, id :integer; w : tintegerdynarray; r : Tptbrancharr;
begin
result := false;
try

 if nmast >= high( mastarr ) then
 begin
  setlength( mastarr,     length( mastarr ) + 5000 );
  setlength( mastex,      length( mastarr ));
  setlength( mastfreqdir, length( mastarr ));
 end;

 for i := 0 to HighestID-1 do
  if length( masttemp[ i ] ) > 0 then
   for j := 0 to High( masttemp[ i ] ) do
   begin

       r :=  masttemp[ i, j ] ; //GetMaxRec( masttemp[ i ], clev );

       if ReplacerOf( r, id ) then
       begin
         r[ cextra ] := id;
        // setlength( mastex[ id ], length( mastex[ id ] ) + 1 );
        // mastex[ id, high( mastex[ id ] ) ] := r
       end
       else
       begin

         inc( nmast );

         mastarr[ nmast-1 ]       := r;

         mastarr[ nmast-1, cid ]  := nmast - 1;

         if not tomppdir( r[ cn ], nmast - 1, mastfreqdir ) then
         begin
           abc := abc * 1;
           exit;
         end;

         {if not MastCheckserlengths then
         begin
            nmast := nmast * 1;
         end;}

       end;

   end;

if not MastMpsamleCheck then exit;

 { for i := 0 to HigestID-1 do
   if length( masttemp[ i ] ) > 0 then
    mastarr[ i ] := GetMaxRec(  mastarr[ i ], masttemp[ i ], clen );

if not MastMpsamleCheck then exit;  }

except
 exit
end;
result := true;
end;
*)

function IncQueueCounters( ): boolean;
begin
result := false;
try

  // inc( totxcount,     i2 - i1 + 1 );

 {  inc( totnsign,      nsign );

   inc( totncirecs,    ncirecs );

   inc( totndisters,   ndisters );
   inc( totnlist2freq, nlist2freq );

   inc( totndists,     ndists );

   normmast := nmast; }


except
 exit
end;
result := true;
end;

function getintpair( a, b : integer ) : tintpair;
begin
try
  result[ 1 ] := a;
  result[ 2 ] := b;
except
  exit
end;
end;

function ToCurrpair( a, b : integer ) : boolean;
begin
result := false;
try
  Currpair[ 1 ] := a;
  Currpair[ 2 ] := b;
except
  exit
end;
result := true;
end;

Function MastCommonTerminal( idl, idr : longint ) : boolean;
var a, b, c : tintegerdynarray; na,nb : integer;
begin
result := false;
try
 try

  if not GetPatPrimList( idl, na, a ) then exit;

  if not GetPatPrimList( idr, nb, b ) then exit;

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



function  FreeExhaustive22( const na, nb : integer; Fre : tmpp; nfx : integer; Bdens, crit : extended; minab : integer;
                 mindistance, maxdistance : integer; var qd1, qd2, qnab : integer; var p : extended ) : boolean;
var k, i, im, Nabtemp, Lentemp, xstart, xstop : integer; ptemp{, lastp} : extended;
begin
result := false;
try
 ptemp  := 999;
 p := 888;
 qd1 := -1;
 qd2 := -1;
 qnab := -1;

 if ( na < 2 ) or ( nb < 2 ) then exit;

 //inc( nfree22 );

 xstart := 0;
 xstop := nfx-1;

// lastp := -1;

 {if ( mindistance > 0 ) or ( maxdistance < maxint ) then
  if not AdjustMinMaxDist( fre, mindistance, maxdistance, xstart, xstop ) then exit;}

 if ( xstart <= xstop ) and ( xstop >= 0 ) then
 for k := xstart to xstop do
   for i := xstop downto k do
   begin

    //  nabtemp := Fdynoccs( fre, k, i );

     nabtemp := 0;
      for im := k to i do
       nabtemp := nabtemp + fre[ 1, i ];

      if nabtemp < minab
       then break;

      lentemp := Fre[ i, 0 ] - Fre[ k, 0 ] +1;

      {if speedmem
       then ptemp := MatTest2011(    na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
       else} ptemp := GeneralTest2017( na, nabtemp, 1. - intpower( 1.- bdens, lentemp ) );

     // if inrange( lentemp, mindistance, maxdistance ) then
      if ptemp <= crit then
      begin

        p := ptemp;
        qd1  := Fre[ k, 0 ]; //{0} {F[ 1, ivalcol ]};  //!!!!!!!
        qd2  := Fre[ i, 0 ];
        qnab   := nabtemp;
        result := true;

        exit;
      end;

//      lastp := ptemp;

   end;
except
 exit
end;
end;

(*
  function DistAndTest22( univariate : boolean; A, B : Tintegerdynarray; cialg : integer;
  mind, maxd : integer; crit : extended; minab: integer; var p: extended;
  var qdab : tdab; var qFx : T2Dintegerdynarr; var qd1, qd2, qnab : integer ) : boolean;
  var Lx : tintegerdynarray;  i, x, sum, T, zindex  : integer; density : double; W : tdoubledynarray; //qdab : tdab;
  xxp : extended;  xxd1, xxd2, xxnab, addedNab : integer; wwFx : T2Dintegerdynarr;
  begin
  result := false;
  try

   inc( ndistandtest );

   x := 0;
   if univariate then x := 1;
   if length(A)-x < minab then exit;
   if length(B)-x < minab then exit;

   if not GetABIntervals( A, B, mind, maxd, Lx, periodsdynarr, qdab ) then exit;

   if not DynInt2Fre( Lx, qFx ) then exit;
   finalize( Lx );

  // treat density types:

   if not inrange( currsearchparam[ idensestimtype ], 1, 3 ) then
    showmessage('densitytype out of range');

   density := SerDensity( B, currsearchparam[ idensestimtype ] );

   T := fgetobstime;

   inc( zntests );

   inc( nnkk );

   case cialg of

     0 : begin
           if not FreeExhaustive2010( length(A)-x, length(B)-x, qFx,
                      density, crit, minab, mind, maxd,{out:} qd1, qd2, qnab, p ) then exit;
         end;

     1 : if not Fast_CIinward( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd,  qd1, qd2, qnab, p ) then exit;

     2 : if not Free_Heuristic( length(A)-x, length(B)-x, qFx, density, crit, mind, maxd, qd1, qd2, qnab, p ) then exit;

   end;

  //31. May 2013:
   if cialg <= 1 then
    if not Extend_CI( qfx, length( a ) - x, qd1, qd2, qnab, density, p  ) then exit;

  //end 31. May 2013

   if ( qnab < minab ) then exit;

   inc( xnsign );


  except
    exit;
  end;
  result := true;
  end;

*)

function newnormsearch : boolean;
// Global variables are MPsample, segs and Masterrecs
var nn, xiv, xjv, j1, j2, i2, iv, jv, iz, jz, iw, izw, irr, jrr, totdists, ynsers, iysegs, ncirecs, insamples: integer; ds : tmpp; nds : integer;
 r : Tptbrancharr; cirecs : tcirecs;  totds, iy : integer; y, ysegs, yi1arr, dssegs : tintegerdynarray;
 serleft, serright, oserleft, oserright, {leftlev, rightlev, leftlen, rightlen,} xd1, xd2 : integer;
 zz : Tintegerdynarray; ndisters, ndists : integer;
 fx : tmpp; cda, nyreplace, nmpreplace, nmixedreplace : integer;
  I: Integer;
var nfx, Nlist2freq : integer; na, nb, nab, nsign : integer; px : extended;
 iqn, jqn, qsum, qyserid, qserlen, qiy, qiysegs, qd, ndebug: integer; foundid : integer; s: string; z : tstringlist;
 xnonsign : array of Tpointdynarray; ip: tintegerdynarray; ixs, xnsl, xnbytedrop : integer; //xxarr     : array[ 0..99 ] of tmpp;  xxsegsarr : array[ 0..99 ] of tmpp;
 //xunsignmpp : tmpp;
// unsignpairs : array of Tintpair; nup : integer;
begin
result := false;
try

//--------------------------------------------------------------debugging
   z := tstringlist.Create;
  // z.Sorted := true;
  s := syspath + '\' + 'refnotw.txt';
 { if not fileexists( syspath + '\' + 'refnotw.txt' ) then
   showmessage('not found: refnotw.txt')
  else z.LoadFromFile(syspath + '\' + 'refnotw.txt');  }
//--------------------------------------------------------------end debugging
 { if FirstMPRepeats( irr, jrr ) then
     showmessage('ser repeat' );}

   setlength( ip, 1000 );
   for i := 0 to High(ip) do
     ip[ i ] := 0;

   finalize( firstlast_ets_dir );
   firstlast_ets_dir := nil;

   finalize( besers_dir );
   besers_dir := nil;

   setlength( cirecs, maxcirecs );

   setlength( y, cmax_y );
   setlength( ysegs, cmax_y div 10 );
   setlength( yi1arr, length( ysegs ));

   setlength( ds, 4,  cdslength );
   setlength( zz,     cdslength );
   setlength( dssegs, cmaxsamples );

   setlength( fx, 2, 10000 );

   totdists := 0;

   //progressbar1.Max := (length( wtable )-1) * length( wtable[ 0 ] );

   if not initcounters( true ) then
      begin
       ndists := ndists * 1;
       exit;
      end;

   finalize( durarr );
   setlength( durarr, cpucount);
   swrow := tstopwatch.Create;

  //data check:
   if not MastCheckserlengths then
      begin
       ndists := ndists * 1;
       exit;
      end;

   if not MastMpsamleCheck then
      begin
       ndists := ndists * 1;
       exit;
      end;

  { for irr := 0 to nmast-1 do
    if mastarr[ irr, cid ] <> -9 then
     for jrr := cbser to ceser do
      if not inrange( mastarr[ irr, jrr ], 0, nseries-1 ) then
      begin
       ndists := ndists * 1;
       exit;
      end; }
   // end data check

   xnsl := nseries*100;
   setlength( xnonsign, cpucount+1, xnsl );
   xnbytedrop := 0;

   for xiv := 0 to cpucount-1 do
   begin

      ip[ xiv ] := 0;

      swrow.Start;

      ndisters   := 0;

      nlist2freq := 0;

      ndists  := 0;

      ncirecs := 0;
      ynsers  := 0; // !!

      nyreplace     := 0;
      nmpreplace    := 0;
      nmixedreplace := 0;

      for izw := 0 to high( y ) do
        y[ izw ] := 0;
      for izw := 0 to High( ysegs ) do
        ysegs[ izw ] := 0;

      nsign := 0;

     // wtable processing starts, for each row:

      iy     := 0;
      iysegs := 0;
      ynsers := 0;

      j1 := xiv * rowlen;
      j2 := (j1 + rowlen) -1;
      nn := j1;

     for xjv := j1 to j2 do
      begin

       iv := nn div lastnmast;
       jv := nn mod lastnmast;
       inc( nn );

       if ( mastarr[ iv, cbser ] <> -9 ) and ( mastarr[ jv, cbser ] <> -9 ) then
       if ( iv < lastnmast ) and ( jv < lastnmast ) then
       begin

        if mastarr[ jv, cbser ] <> mastarr[ iv, ceser ] then
        if ( mastarr[ iv, cn ] >= qxminab ) and ( mastarr[ jv, cn ] >= qxminab ) then
        if max( mastarr[ iv, clev ], mastarr[ jv, clev ] ) + 1 = currlevel  then
        begin

         serleft   := mastarr[ iv, ceser ];
         serright  := mastarr[ jv, cbser ];

         if ( serleft <> serright ) then
         if True then

         if ((( serleft * bmsquare ) + serright) < bmx.Size ) and
            bmx.Bits[ ( serleft * bmsquare ) + serright ]
           then inc( xnbytedrop )
         else
         begin

            oserleft  := mastarr[ iv, cbser ];
            oserright := mastarr[ jv, ceser ];

            //debugging------------------------------------------------------
            if currlevel = 1 then
            begin
              s := eventtypelist[ iv-1 ] + ' ' +  eventtypelist[ jv-1 ];
             if z.indexof( s ) > -1 then
             begin
              s := s + '';
             end;
            end;

            //------------------------------------------------------ends debugging

            if not xxdistdynser( mpsample[ serleft ], mpsample[ serright ], mpsample[ oserleft ], mpsample[ oserright ],
                      mpsegs[ serleft ], mpsegs [ serright ], qxmind, ds, zz, nds ) then
                      begin
                       cda := cda * 1;
                       exit;
                      end;

        //    if not addset( tree, serleft, serright, 2 ) then exit;

            inc( ndists, nds );
            inc( ndisters );

            na := length( mpsample[ serleft  ] );
            nb := length( mpsample[ serright ] );

           if ( na >= qxminab ) and ( nb >= qxminab ) and ( nds >= qxminab ) then
           if xxList2Freq( zz, nds, fx, nfx ) then
           begin

             inc( nlist2freq );

            if not gNewFreeExhaustive( qxsigncrit, na, nb, qxminab, nb / newtotobstime, fx, nfx, qxkind, xd1, xd2, nab, px ) then
             // if FreeExhaustive22( na, nb, fx, nfx, nb / newtotobstime, qxsigncrit, qxminab, 0, maxint, xd1, xd2, nab, px ) then
              begin

                  xnonsign[ xiv, ip[ xiv ] ].X := serleft;
                  xnonsign[ xiv, ip[ xiv ] ].Y := serright;
                  inc( ip[ xiv ] );

              end
              else
              begin

               inc( nsign );

               if xxGendouble( xd1, xd2, ds, dssegs, nds ) then
               begin

                 insamples := InNsamples( dssegs, nallsamples );

                 if ( not inmix22( ds, nds )) and ( insamples >= minsamples ) then
                 begin

                   if not SetCIrec( iv, jv, nds, xd1, xd2, insamples, px, cirecs[ ncirecs ] )then
                   begin
                    cda := cda * 1;
                    exit; // Next build cirecs
                   end;

                   if not SearchSersInMpsample( cirecs[ ncirecs ], nds, ds ) then
                   begin
                    cda := cda * 1;
                    exit;
                   end;

                   if not SearchSersInY( cirecs[ ncirecs ], ds, y, yi1arr, ynsers, nds ) then
                   begin
                    cda := cda * 1; // error
                    exit; // Next build cirecs
                   end;

                   if IsReplacer( cirecs[ ncirecs ], cirecs, ncirecs ) then
                   begin
                    if replacertype( cirecs[ ncirecs ] ) = 0 then inc( nmpreplace );
                    if replacertype( cirecs[ ncirecs ] ) = 1 then inc( nyreplace );
                    if replacertype( cirecs[ ncirecs ] ) = 2 then inc( nmixedreplace );
                   end
                   else
                   begin
            // 4.
                 // Redundancy reduction filer

                     // Does a masterrecs or y replacer exist?
                     // I.e., does the node series pair already exist in masterrecs or in cirecs?
                     // uses cirecs, y...., mastarr, ds,

                     if not AddYseries( cirecs[ ncirecs ], ds, dssegs, nds, nallsamples,
                                        y, ysegs, yi1arr, iy, ynsers, iysegs ) then
                     begin
                       nsign := nsign * 1;
                       exit; // Next build cirecs
                     end;

                     // data check
                    { cda := YArrRepeats( y, yi1arr, ynsers );
                     if cda > 0 then
                     begin
                       cda := cda * 1;
                     end; }
                     // end data check

                     if ncirecs > maxcirecs-1 then
                       ncirecs := ncirecs * 1; // Error! Dimension overflow

                     inc( ncirecs );

                    end;
                end;
               end;
             end;
           end;
         end;
        end;
       end;
      end; // end jv := j1 to j2

   // Queue processing for this row:
   // copying (y, ysegs) to new mpsample series and cirecs to new masterrecs:

        if not IncQueueCounters then exit;

        inc( totunsign, xnbytedrop );

        inc( totnsign,      nsign );

        inc( totncirecs,    ncirecs );

        inc( totndisters,   ndisters );
        inc( totnlist2freq, nlist2freq );

        inc( totndists,     ndists );

        inc( totyreplace, nyreplace );
        inc( totmpreplace, nmpreplace );
        inc( totmixedreplace, nmixedreplace );

        normmast := nmast;

        if ynsers > levelmaxysers then levelmaxysers := ynsers;
        if iy > iymax then
        begin
         iymax := iy;
         ysermaxuse := ( iymax / cmax_y ) * 100 ;
        end;

        if not Cirecs2Mastarr( cirecs, ncirecs, y, ysegs, yi1arr ) then
        begin
          cda := cda * 1;
        end;

        //--------------------------------------------------

        for Iqn := 0 to ip[ xiv ]-1 do
          setbm( xnonsign[ xiv, iqn ].X, xnonsign[ xiv, iqn ].Y, true );

      //end equivalent Queue ----------------------------

   end; // 'end 0 to cpucount

//progressbar1.Position := progressbar1.Max;
application.ProcessMessages;

//showmessage('ixs=' + inttostr( ixs ) + '   nXXdistdynser=' + inttostr( nXXdistdynser ));


//z.Add( inttostr( z.Count ));
//z.SaveToFile('znorm.txt');

{if not MastMpsamleCheck then
begin
 izw := izw * 1; // debug
end; }
except
  exit
end;
result := true;
end;

{function eserofid( id : integer ) : integer;
begin
   result := masterrecs[ id, 0, ceser ];
end;

function bserofid( id : integer ) : integer;
begin
   result := masterrecs[ id, 0, cbser ];
end;}

initialization

myproc := procedure
begin
  showmessage( 'hello');
end;

//myproc;

end.







