unit uparasearch;

interface

uses types, utypes, u7const, u7vars, u7types, vcl.Forms,
System.Classes, system.threading, system.SyncObjs;

function parasearch22 : boolean;

implementation
uses uio24, u7Yroutines, u7paratools, u7fastarrays, unew7tools, urawdata, math,uvariables;

function parasearch22 : boolean;
var j1, j2 : integer;
begin
result := false;
try

  tparallel.For( 0, cpucount, procedure( xipara : integer )
  var i1, i2, xjv, nn, iv, jv, iz, jz, iw, izw,
  ynsers, iysegs,
  insamples, ncirecs, ndebug : integer;
  ds : tmpp;
  nds : integer;
  cirecs : tcirecs;
  totds, iy : integer;
  y, ysegs, yi1arr, dssegs : tintegerdynarray;
  serleft, serright, oserleft, oserright, xd1, xd2, idrep : integer;
  zz : Tintegerdynarray;
  ndisters, ndists : integer;
  cda, xyz, xyz2, nyreplace, nmpreplace, nmixedreplace : integer;

  fx : tmpp;
  nfx :integer;

  xnonsign : array of Tpointdynarray;
  ip, vqr : tintegerdynarray;

  ixs, xnsl, xnbytedrop : integer;

  Nlist2freq, nsign : integer;
  na, nb, nab : integer;

  px : extended;

  begin

// set dimensions and initialize

      finalize( vqr );
      setlength( vqr, cpucount+1);
      vqr[ xipara ] := xipara;

      finalize( y );
      setlength( y, cmax_y );
      finalize( ysegs );
      setlength( ysegs, cmax_y div 10 );
      finalize( yi1arr );
      setlength( yi1arr, length( ysegs ));

      finalize( ds );
      setlength( ds, 4, cdslength );

      finalize( zz );
      setlength( zz, cdslength );

      finalize( dssegs );
      setlength( dssegs, cmaxsamples );

      finalize( fx );
      setlength( fx, 2, 10000 );

      finalize( cirecs );
      setlength( cirecs, maxcirecs );
      ncirecs := 0;
      nsign   := 0;

 // processing starts, for ipara row:

   //   swrow.Start;

      ndisters := 0;

      nlist2freq := 0;

      ndists := 0;

      ncirecs := 0;
      ynsers := 0; // !!

      finalize( ip );
      setlength( ip, 1000 );
      ip[ xipara ] := 0;

      for izw := 0 to high( y ) do
        y[ izw ] := 0;
      for izw := 0 to High( ysegs ) do
        ysegs[ izw ] := 0;

      finalize( cirecs );
      setlength( cirecs, maxcirecs );

      nsign := 0;

      nyreplace     := 0;
      nmpreplace    := 0;
      nmixedreplace := 0;

     // ixs  := 0;

      finalize( xnonsign );
      xnsl := nseries*100;
      setlength( xnonsign, cpucount+1, xnsl );

      xnbytedrop := 0;

     // wtable processing starts, for each row:

      iy     := 0;
      iysegs := 0;
      ynsers := 0;

      j1 := xipara * rowlen;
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
         if ((( serleft * bmsquare ) + serright) < bmx.Size) and
             bmx.Bits[ ( serleft * bmsquare ) + serright ] then inc( xnbytedrop )
         else
       //  if not InPointList2N( xnonsign[ xipara ], ip[ xipara ], serleft, serright ) then
         begin

            oserleft  := mastarr[ iv, cbser ];
            oserright := mastarr[ jv, ceser ];

            if not xxdistdynser( mpsample[ serleft ], mpsample[ serright ], mpsample[ oserleft ], mpsample[ oserright ],
                                mpsegs[ serleft ], mpsegs [ serright ],
                                qxmind, ds, zz, nds ) then exit;

            inc( ndists, nds );
            inc( ndisters );

            na := length( mpsample[ serleft  ] );
            nb := length( mpsample[ serright ] );

           if ( na >= qxminab ) and ( nb >= qxminab ) and ( nds >= qxminab ) then
           if xxList2Freq( zz, nds, fx, nfx ) then
           begin

              inc( nlist2freq );

             if not gNewFreeExhaustive( qxsigncrit, na, nb, qxminab, nb / newtotobstime, fx, nfx, qxkind, xd1, xd2, nab, px ) then
              begin

                if ip[ xipara ] <= high( xnonsign[ xipara ] )then
                begin
                  xnonsign[ xipara, ip[ xipara ] ].X := serleft;
                  xnonsign[ xipara, ip[ xipara ] ].Y := serright;
                  inc( ip[ xipara ] );
                end;

              end
             else
             begin

               inc( nsign );

               if xxGendouble( xd1, xd2, ds, dssegs, nds ) then
               begin
                 insamples := InNsamples( dssegs, nallsamples );

                 if ( not inmix22( ds, nds )) and ( insamples >= minsamples ) then
                 begin

                // 2. check for inmix:
                 //if inmix( ds, nds ) then exit; // to be added !!!!!!!!!!!!!!!!!!!!!!!!!!

                   insamples := InNsamples( dssegs, nallsamples );

                   if not SetCIrec( iv, jv, nds, xd1, xd2, insamples, px, cirecs[ ncirecs ] )then
                   begin
                      nsign := nsign * 1; // error
                      exit; // Next build cirecs
                   end;

                   if not SearchSersInMpsample( cirecs[ ncirecs ], nds, ds ) then
                   begin
                      cda := cda * 1;
                      exit;
                   end;

                   if not SearchSersInY( cirecs[ ncirecs ], ds, y, yi1arr, ynsers, nds ) then
                   begin
                      nsign := nsign * 1;  // error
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

      // Queue works in main thread and updataes global variables: counters, Mpsample+Mpsegs and Masterrecs
     tthread.Queue(TThread.CurrentThread,
      procedure
      var r : Tptbrancharr; iqn, cda, foundid : integer;
      begin

       //if not IncQueueCounters then exit;

       {setlength( vqrmtt, length( vqrmtt ) + 1 );

        vqrmtt[ xipara ] := vqr;}

        inc( totunsign, xnbytedrop );

        inc( totnsign,      nsign );

        inc( totncirecs,    ncirecs );

        inc( totndisters,   ndisters );
        inc( totnlist2freq, nlist2freq );

        inc( totndists,     ndists );

        inc( totyreplace,     nyreplace );
        inc( totmpreplace,    nmpreplace );
        inc( totmixedreplace, nmixedreplace );

        normmast := nmast;

        if ynsers > levelmaxysers then levelmaxysers := ynsers;
        if iy > iymax then
        begin
         iymax := iy;
         ysermaxuse := round( ( iymax / cmax_y ) * 100 );
        end;

        if not Cirecs2Mastarr( cirecs, ncirecs, y, ysegs, yi1arr ) then
        begin
           cda := cda * 1;
        end;

        for Iqn := 0 to ip[ xipara ]-1 do
          setbm( xnonsign[ xipara, iqn ].X, xnonsign[ xipara, iqn ].Y, true );

      end); // Parallel queue

  end); // parallel.for

 application.ProcessMessages;

except
  exit
end;
 result := true;
end;



end.
