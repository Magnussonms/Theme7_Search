unit usearchproc;

interface

uses types, utypes, math, system.classes, system.threading, system.SyncObjs;

const maxoccs = 10000;

const maxspeedtest = 10000000{0};

type

 tsamepairs = array[ 0..2 ] of tintegerdynarray;

 tfastlist = array[ 0..3, 0..1000 ] of integer;

 Tfastlistrow = array[0..7] of integer;

 tfullfastlist = array[0..10000] of tfastlistrow; //Tmpp; //array of Tintegerdynarray;

 tfunconearg = function : integer;

//function ptengineboth : boolean;

function IsPrime(N: Integer): Boolean;

implementation
uses uptroutines, udistandtest, {UfastInput, } usearchparameters,
diagnostics, dialogs, sysutils, vcl.forms, udyntools;

var

      xx : tmpp;

      xFullfastlist : tfullfastlist;
      xnfull : integer;

  //    wcirecs : tcirecs;


      parainc : boolean;

      parallelintest, normalintest  : integer;

      searchparam : tintegerdynarray;

      nkc, totci : integer;

     // nsamples  : integer;
     // sampledur : integer;

     // searchlevel : integer;


function IsPrime(N: Integer): Boolean;
var
  Test, k: Integer;
begin
  if N <= 3 then
    IsPrime := N > 1
  else if ((N mod 2) = 0) or ((N mod 3) = 0) then
    IsPrime := False
  else
  begin
    IsPrime := True;
    k := Trunc(Sqrt(N));
    Test := 5;
    while Test <= k do
    begin
      if ((N mod Test) = 0) or ((N mod (Test + 2)) = 0) then
      begin
        IsPrime := False;
        break; { jump out of the for loop }
      end;
      Test := Test + 6;
    end;
  end;
end;

(*

  function upfastlist( ida, minoccs, currlev : integer;
   var naqqq, alev, aser, qaser : integer; var x : Tfastlist; var n : integer ): boolean;
  var i :integer;
  begin
  result := false;
  try

    alev := ptbp[ ida, clev ];

    aser  := ptbp[ ida, ceser ];
    qaser := ptbp[ ida, cbser ];

    naqqq   := ptbp[ ida, cn ] ; //length( SampleSers[ isample, ptbp[ ida, ceser ] ] );

    n := 0;
    if ( ptbp[ ida, csel ] = 1 ) and ( naqqq >= minoccs ) then
     for i := 1 to ptnnodes do
      if ( ptbp[ i, csel ] = 1 ) and ( ptbp[ i, cn ] >= minoccs )
        and ( ptbp[ i, clumped ] = 0 ) and
        (( max( alev, ptbp[ i, clev ] ) + 1 ) = currlev ) then
       begin

           x[ 0, n ] := i; // idb
           x[ 1, n ] := ptbp[ i, cbser ]; // right begin ser
           x[ 2, n ] := ptbp[ i, ceser ]; // right end   ser
           x[ 3, n ] := ptbp[ i, cn ];    // right ser N

           inc( n );

       end;

  except
   exit
  end;
  result := true;
  end;


function Fullupfastlist( minoccs, currlev : integer; var x : Tfullfastlist; var nfull : integer ): boolean;
var ida, idb, n : integer;
begin
result := false;
try

 n := 0;
 for ida := 1 to ptnnodes do
  if ( ptbp[ ida, csel ] = 1 ) and ( ptbp[ ida, cn ] >= minoccs ) then
   for idb := 1 to ptnnodes do
    if ( ptbp[ idb, csel ] = 1 ) and ( ptbp[ idb, cn ] >= minoccs ) and
      (( max( ptbp[ ida, clev ], ptbp[ idb, clev ] ) + 1 ) = currlev )
      then inc( n );

 //setlength( x, n, 7 );

 n := 0;
 for ida := 1 to ptnnodes do
  if ( ptbp[ ida, csel ] = 1 ) and ( ptbp[ ida, cn ] >= minoccs ) then
   for idb := 1 to ptnnodes do
    if ( ptbp[ idb, csel ] = 1 ) and ( ptbp[ idb, cn ] >= minoccs ) and
      (( max( ptbp[ ida, clev ], ptbp[ idb, clev ] ) + 1 ) = currlev ) then
     begin

         x[ n, 0 ] := ida;
         x[ n, 1 ] := ptbp[ ida, cn ];    // right ser N
         x[ n, 2 ] := ptbp[ ida, cbser ]; // right begin ser
         x[ n, 3 ] := ptbp[ ida, ceser ]; // right end   ser

         x[ n, 4 ] := idb; // idb
         x[ n, 5 ] := ptbp[ idb, cn ];    // right ser N
         x[ n, 6 ] := ptbp[ idb, cbser ]; // right begin ser
         x[ n, 7 ] := ptbp[ idb, ceser ]; // right end   ser

         inc( n );

     end;

     nfull := n;

except
 exit
end;
result := true;
end;



Procedure searchproc( currlevel : integer; fastinarr : tfastlistrow;  var qcirec : Tptbrancharr
                      {var samepairarr : tsamepairs; var nsp : integer});
var   sign : boolean; ici, jci, ir, idummy, ix, jx, dtx, ixq, nnx, bdummy  : integer; // xx : tmpp;

      ida, idb : integer;  kc : integer;

      alev, qaser : integer;

      rightbser, lefteser : integer;

      //fastlist : tfastlist;
      //nfast, ifast   : integer;

      xFx : Tfx;
      nfx : integer;
      xds : array[ 0..1, 0..maxoccs ] of integer; // Tptds;

      univariate : integer;

      ptburstcrit : double;
      burst       : integer;

     qq, ptminab, ptmind, ptmaxd, defaultmind : integer;

      ptkind, ptdefaultkind : integer;

      ptbdens : double;

      ptlumpfactor, ptcrit, ptdefaultcrit  : double;

      sampledur : integer;


   // end search parammeters

   // detection tools and result parameters:

      xp : extended; xd1, xd2, xnab : integer;

      naxzxzx, nb : integer;

      xdab : Tptdab;
      lx   : Tlx;
//      nlx : integer;

      //result vars
      maxfoundlen : integer;
      speedtest: Integer;


      // parallel core routines


      function exlimitcheck( sign : boolean; val, vcrit : integer ) : boolean;
      begin

        if sign
         then result := val < vcrit
         else result := val > vcrit;

      end;


      function setptbranch( var x : Tptbrancharr ) : boolean;
      begin
      result := false;
      try

         if sign then
           if parainc
            then tinterlocked.Increment( parallelintest )
            else inc( normalintest );

         x[ cn ]       := xnab;
         x[ cidleft ]  := ida;
         x[ cidright ] := idb;

      //   x[ cbser ]    := ptxx[1];
      //   x[ ceser ]    := ptxx[2];

         x[ cd1 ]      := xd1;
         x[ cd2 ]      := xd2;

    //     x[ clev ]     := max( alev, rlev ) +1;
    //     x[ clen ]     := alen + rlen;  //lenofpair( ida, idb );

         if ( xp >= 0 ) and ( xp <= 1 )
            then x[ cp ] := round( xp * maxint )
            else x[ cp ] := round( xp );

         x[ cburst ] := burst;

         x[ cmind ] := ptmind;
         x[ cmaxd ] := ptmaxd;

         x[ clumped ] := 0;

         x[ csel ] := 1;

      except
       exit
      end;
      result := true;
      end;



      // The Detection routines:


     (* function ptGenDouble( s1, s2 : Integer ): boolean;
      var i, j, len1, len2, nn, q, m, adummy : integer;
      begin
      result := false;
      try

          s1 := ptbp[ ida, cbser ];
          s2 := ptbp[ idb, ceser ];

          xds[ 0, 0 ] := 0;
          xds[ 1, 0 ] := 0;

          nn := 0;
          if xdab[ 0, 0 ] > 1 then
          begin

            for i := 1 to xdab[ 0, 0 ] do
             if inrange( xdab[ i, 3 ], xd1, xd2 ) then
             begin

                inc( nn );

                xds[ 0, nn ] := samplesers[ isample, s1, xdab[ i, 1 ]-1 ];

                xds[ 1, nn ] := samplesers[ isample, s2, xdab[ i, 2 ]-1 ];

             end;

             xds[ 0, 0 ] := nn;
             xds[ 1, 0 ] := nn;

             if nn <> xnab then
             begin
               //showmessage('GenDouble: error nn <> xnab');
               exit;
             end;

             if nn < ptminab then
             begin
               adummy := 0;
               exit;
             end;

             {if not ptCheckwdseries then
             begin
              //showmessage('GenDouble: error in Checkwdseries');
              exit;
             end;}

          end;

        except
         exit
       end;
      result := true;
      end;


      function GetSerIdsInSample( x : tptds ) : boolean;
      var m, i, js, wg :integer;
      begin
      result := false;
      try

       for m := 0 to 1 do
       begin

        cirecs[ kc, cbser + m ] := maxint;

        for i := 0 to ptnseries-1 do
         if serlengths[ isample, i ] = x[ 0, 0 ] then
         begin

           wg := 1;
           for js := 1 to x[ 0, 0 ] do
            if samplesers[ isample, i, js-1 ] <> x[ m, js ] then
            begin
             wg := -1;
             break
            end;

            if wg = 1 then
            begin
              cirecs[ kc, cbser + m ] := i;

              result := true;
              exit
            end;

        end;
      end;
      except
       exit
      end;
      result := true;
      end;
       *)

{     function xA( i : integer ) : integer;
     begin
       result := xx[ ls, i ] ; //samplesers[ isample, ptbp[ ida, ceser ], i ];
     end;

     function xB( i : integer ) : integer;
     begin
       result := xx[ rs, i ];//samplesers[ isample, ptbp[ idb, cbser ], i ];
     end; }

 {     function ptInMix : boolean;
      var i : integer;
      begin
      result := false;
      try

        for i := 0 to xnab-2 do
         if xds[ 1, i ] > xds[ 0, i+1 ] then
         begin
          result := true;
          exit;
         end;

      except
       exit;
      end;
      end; }


      //----------------------------

(*
        function  FreeSignMax2018( kind : byte; na, nb : integer; Fre : T2Dintegerdynarr; Bdens, crit : extended; minab : integer;
                         mindistance, maxdistance : integer; var qd1, qd2, qnab : integer; var p : extended ) : boolean;
        var k, i, Nabtemp, Lentemp, xstart, xstop : integer; ptemp, ptemp2, lastp : extended;
        xcrit : extended;
        begin
        result := false;
        try

         xcrit := crit;

         ptemp  := 999;
         p := 888;
         qd1 := -1;
         qd2 := -1;
         qnab := -1;

         if ( na < 2 ) or ( nb < 2 ) then exit;

       //  inc( nfree2010 );

         xstart := 0;
         xstop := high( fre );

         lastp := -1;

{

             if ( mindistance > 0 ) or ( maxdistance < maxint ) then
               if not AdjustMinMaxDist( fre, mindistance, maxdistance, xstart, xstop ) then exit;

}

         if ( xstart <= high( fre )) and ( xstop >= 0 ) then
          for k := xstart to xstop do
           for i := xstop downto k do
           begin

              nabtemp := Fdynoccs( fre, k, i );

              if nabtemp < minab
               then break;

              lentemp := Fre[ i, 0 ] - Fre[ k, 0 ] +1;

                    {
                if speedmem
                       then ptemp  := MatTest2011(    na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
                       else } ptemp := GeneralTest2017( na, nabtemp, 1. - intpower( 1.- bdens, lentemp ) );

              if inrange( lentemp, mindistance, maxdistance ) then
               if ptemp <= xcrit then
                begin

                  p := ptemp;
                  qd1  := Fre[ k, 0 ]; //{0} {F[ 1, ivalcol ]};  //!!!!!!!
                  qd2  := Fre[ i, 0 ];
                  qnab   := nabtemp;
                  result := true;

                  if kind = 0 then
                  begin
                   xcrit  := ptemp;
                   result := true;
                  end
                  else
                  begin
                     result := true;
                     exit;
                  end;

                end;

        //      lastp := ptemp;

           end;

        except
         exit
        end;
        end;

        function  ptFreeExhaustive : boolean;
        var k, i, im, Nabtemp, Lentemp, xstart, xstop, cdummy : integer; xcrit, ptemp : extended;
        begin
        result := false;
        try

         xcrit := ptcrit;

         ptemp  := 999;

         xp     := 888;
         xd1    := -88;
         xd2    := -88;
         xnab   := -1;

        if ( na < 2 ) or ( nb < 2 ) then exit;

         xstart := 1;
         xstop := xfx[ 0, 0 ];

         if ( xstart <= xstop ) and ( xstop >= 1 ) then
         for k := xstart to xstop do
           for i := xstop downto k do
           begin

           // nabtemp := ptFnoccs( k, i );

            nabtemp := 0;
            for im := k to i do
              nabtemp := nabtemp + xFx[ i, 2 ];

            lentemp := xFX[ i, 1 ] - xFX[ k, 1 ] +1;

           { if speedmem
               then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
               else}
 //ptemp := GeneralTestESBPCSDaniel( na, nabtemp, 1. - intpower( 1.- ptbdens, lentemp ) );

            //   if nabtemp >= ptminab then
                if ( ptemp <= xcrit ) and ( nabtemp >= ptminab ) then
                 begin

                  xp     := ptemp;
                  xd1    := xfx[ 1, k ];
                  xd2    := xfx[ 1, i ];
                  xnab   := nabtemp;

                  result := true;

                  if ptkind > 0
                   then xcrit := ptemp
                   else exit;

                 end
           end;


        if not result then
        begin

          ptemp  := 999;

          xp     := 888;
          xd1    := -1;
          xd2    := -1;
          xnab   := -1;

        end;
        except
         exit
        end;
        end;



        function  WptFreeExhaustive : boolean;
        var k, i, im, Nabtemp, Lentemp, xstart, xstop, cdummy : integer; xcrit, ptemp : extended;
        begin
        result := false;
        try

         xcrit := ptcrit;

         ptemp  := 999;

         xp     := 888;
         xd1    := -88;
         xd2    := -88;
         xnab   := -1;

        if ( naxzxzx < 2 ) or ( nb < 2 ) then exit;

         xstart := 0;
         xstop  := nfx-1;

         if ( xstart <= xstop ) and ( xstop >= 0 ) then
         for k := xstart to xstop do
           for i := xstop downto k do
           begin

              nabtemp := 0;
              for im := k to i do
                nabtemp := nabtemp + xFx[ 2, i ];

              lentemp := xFX[ 1, i ] - xFX[ 1, k ] + 1;

             { if speedmem
                 then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
                 else}
              ptemp := GeneralTestESBPCSDaniel( naxzxzx, nabtemp, 1. - intpower( 1.- ptbdens, lentemp ) );

              //   if nabtemp >= ptminab then
              if ( ptemp <= xcrit ) and ( nabtemp >= ptminab ) then
              begin

                    xp     := ptemp;
                    xd1    := xfx[ 1, k ];
                    xd2    := xfx[ 1, i ];
                    xnab   := nabtemp;

                    result := true;

                    if ptkind > 0
                     then xcrit := ptemp
                     else exit;

              end

           end;


        if not result then
        begin

          ptemp  := 999;

          xp     := 888;
          xd1    := -1;
          xd2    := -1;
          xnab   := -1;

        end

        except
         exit
        end;
        end;


     (* function ptTestCI : boolean;
        function  ptFast_CIinward : boolean;
        var i, im, Nabtemp, Lentemp, xhigh : integer; ptemp : double;
        begin
        result := false;
        try

         ptemp := 999;
         xp := 888;
         xd1 := -1;
         xd2 := -1;
         xnab := -1;

         if ( na < 2 ) or ( nb < 2 ) then exit;

         xhigh := xfx[ 0, 0 ];

         //start CI search:
         for i := xhigh downto 1 do
         begin

           // nabtemp := Fnoccs( 1, i );

            nabtemp := 0;
            for im := 1 to i do
              nabtemp := nabtemp + xFx[ 2, i ];

            if nabtemp < ptminab then exit;

            lentemp := xfx[ 1, i ] - ptmind;

            {if speedmem
             then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp+1 ), crit )
             else} ptemp := GeneralTestESBPCSDaniel(  na, nabtemp, 1. - intpower( 1.- ptbdens, lentemp ) );

            if ptemp <= ptcrit then
            begin

                xp     := ptemp;
                xd1    := ptmind;
                xd2    := xfx[ 1, i ];
                xnab   := nabtemp;
                result := true;

                if ptkind = 3 // max occs
                 then exit;

            end;

         end;
         result := false;
         exit;
        except
         exit
        end;
        end;

        function  ptFreeExhaustive : boolean;
        var k, i, im, Nabtemp, Lentemp, xstart, xstop, cdummy : integer; xcrit, ptemp : extended;
        begin
        result := false;
        try

         xcrit := ptcrit;

         ptemp  := 999;

         xp     := 888;
         xd1    := -88;
         xd2    := -88;
         xnab   := -1;

        if ( na < 2 ) or ( nb < 2 ) then exit;

         xstart := 1;
         xstop := xfx[ 0, 0 ];

         if ( xstart <= xstop ) and ( xstop >= 1 ) then
         for k := xstart to xstop do
           for i := xstop downto k do
           begin

           // nabtemp := ptFnoccs( k, i );

            nabtemp := 0;
            for im := k to i do
              nabtemp := nabtemp + xFx[ i, 2 ];

            lentemp := xFX[ i, 1 ] - xFX[ k, 1 ] +1;

           { if speedmem
               then ptemp := MatTest2011(     na, nabtemp, 1. - intpower( 1.- bdens, lentemp ), crit )
               else}
 //ptemp := GeneralTestESBPCSDaniel( na, nabtemp, 1. - intpower( 1.- ptbdens, lentemp ) );

            //   if nabtemp >= ptminab then
                if ( ptemp <= xcrit ) and ( nabtemp >= ptminab ) then
                 begin

                  xp     := ptemp;
                  xd1    := xfx[ 1, k ];
                  xd2    := xfx[ 1, i ];
                  xnab   := nabtemp;

                  result := true;

                  if ptkind > 0
                   then xcrit := ptemp
                   else exit;

                 end
           end;


        if not result then
        begin

          ptemp  := 999;

          xp     := 888;
          xd1    := -1;
          xd2    := -1;
          xnab   := -1;

        end;
        except
         exit
        end;
        end;

      begin
      result := false;

      try

        if inrange( ptkind, 0, 1 ) then
            if not ptFreeExhaustive then exit;

        if inrange( ptkind, 2, 3 ) then
          if not ptFast_CIinward then exit;

      except
       exit
      end;
      result := true;
      end;
      *)

   (*   function ptLx2Fre : boolean;
      var i, j, v, xv, dummy: integer;
        function ptCheckLx : boolean;
            var i : integer;
            begin
            result := false;

              if nnx > 1 then
               for i := 0 to nnx-2 do
                   if lx[ i ] > lx[ i+1 ] then exit;

            result := true;
            end;

          function ptSort( order : byte ) : boolean;
          var
             count : integer;
             J, K      : integer;
             ThisValue : integer;
              I: Integer;
                                                {Mod. #1}
            function LOrG( a, b : double; order : byte ) : boolean;
            begin
             if order = 0 then result := a < b;
             if order = 1 then result := a > b;
            end;
          begin
          result := false;

             if not order in [0..1] then exit;
          //   if order = 0 then fx := less;
          //   if order = 1 then fx := greater;

             //Checks -----------------------------------
          {   if not assigned( arr ) then
             begin
              //showmessage( 'SorTIntegerDynArray: not assigned( arr )');
              exit;
             end; }
          {   writeln('Begin SortSIR:  count=', count ); }        {Mod. #3}

             count := nnx;
             if count < 0 then
             begin
              //showmessage( 'SorTIntegerDynArray: Count <= 1');
              exit;                             {Mod. #2}
             end;

          if count > 1 then
          begin

             for J := 0 to count-1 do
                begin
                   ThisValue := lx[J];
                   K := J - 1;
                   while (K > -1) and {(ThisValue > Arr[K])} LorG( ThisValue, lx[K], order ) do            {Mod. #4}
                      begin
                         lx[K + 1] := lx[K];
                         K := K - 1
                      end;
                   lx[K + 1] := ThisValue
                end;

          end;

          result := ptCheckLx;
          end;

      begin
      result := false;
      try

        for i := 0 to 2 do
          for j := 0 to high( xfx ) do
            xfx[ j, i ] := 0;

          for i  := 0 to nnx-1 do
              lx[ i ] := xdab[ i, 2 ];

         if nnx < ptminab then
          begin
           dummy := 1;
           exit;
          end;

          qq := naxzxzx;

          if not ptSort( 0 ) then
                    begin
                     dummy := 1;
                     exit;
                    end;


            if not ptCheckLx then
                     begin
                       dummy := 2;
                       exit;
                     end;

          if qq <> naxzxzx then
            showmessage('qq <> naxzxzx');

       nfx := 1;
       if nnx > 0 then
       begin

          v  := lx[0];

          for i := 0 to nnx-1 do
          begin

            if lx[i] = v then
              inc( xFx[ 2, nfx-1] )
            else
            begin

                 v := lx[i];

                 inc( nfx );

                 xFx[ 1, nfx-1 ] := v;
                 xFx[ 2, nfx-1 ] := 1;

            end
          end;
       end;

      except
        exit
      end;
      result := true;
      end;

(*      function isunivariate( ia, ib : integer ): integer;
      begin
      result := 0;
      try

         ptmind     := defaultmind;
         burst := 0;

         if ( ia <> ib ) and ( ptbp[ ida, ceser ] <> ptbp[ idb, cbser ] ) then exit;

         if ptmind < 1
           then ptmind := 1;

         if ptburstcrit > 0 then
         begin
           ptcrit := ptburstcrit;
           ptkind := 3;
           burst  := 1;
         end;

      except
       exit
      end;
      result := 1;
      end;

      function ptTestCI : boolean;
      begin
      result := false;
      try

        if inrange( ptkind, 0, 1 ) then
            if not ptFreeExhaustive then exit;

      //   2 : if not Fast_CIinward(  0, length(A)-x, length(B)-x, qFx, density, crit, mind, maxd,  qd1, qd2, qnab, p ) then exit;

      //   3 : if not Fast_CIinward( 99, length(A)-x, length(B)-x, qFx, density, crit, mind, maxd,  qd1, qd2, qnab, p ) then exit;

      except
       exit
      end;
      result := true;
      end;
  *)

{  function NewQPairexists : integer;
  var iu : integer;
  begin
  result := -1;
  try
   if ptnnodes > ptnprim then
    for iu := ptnprim+1 to ptnnodes  do
     //if ( ptbp[ iu, cn ] = cirecs[ kc, cn ] ) then
     //if ( ptbp[ iu, clev ] = cirecs[ i, clev ] ) then
     if ( ptbp[ iu, cbser ] = cirecs[ kc, cbser ] ) and
     ( ptbp[ iu, ceser ] = cirecs[ kc, ceser ] ) then
     begin
       result := iu;
       exit;
     end;
   except
    exit
   end;
   end;  }

(*
   function NewQptGenDouble( s1, s2, qd1, qd2 : Integer ): boolean;
                  var i, j, len1, len2, nn, q, m, adummy : integer;
                  begin
                  result := false;
                  try

                      xds[ 0, 0 ] := 0;
                      xds[ 1, 0 ] := 0;

                      nn := 0;
                      if xdab[ 0, 0 ] > 1 then
                      begin

                        for i := 1 to xdab[ 0, 0 ] do
                         if inrange( xdab[ i, 2 ], qd1, qd2 ) then
                         begin

                            xds[ 0, nn ] := samplesers[ isample, s1, xdab[ i, 1 ]-1 ];

                            xds[ 1, nn ] := samplesers[ isample, s2, xdab[ i, 2 ]-1 ];

                            inc( nn );

                         end;

                         xds[ 0, 0 ] := nn;
                         xds[ 1, 0 ] := nn;

                      end;

                    except
                     exit
                   end;
                  result := true;
                  end;
*)
(*

function NewQptInMix : boolean;
                  var i : integer;
                  begin
                  result := false;
                  try

                      for i := 1 to xds[ 0, 0 ] - 1 do
                       if xds[ 1, i ] > xds[ 0, i+1 ] then
                       begin
                        result := true;
                        exit;
                       end;

                    except
                     exit;
                  end;
                  end;

{function NewQGetSerIdsInSample : boolean;
                    var  i, js, m, wg :integer; ok2 : array[0..1] of boolean;
                    begin
                    result := false;
                    try

                     ok2[0] := false;
                     ok2[1] := false;

                     for m := 0 to 1 do
                     begin

                      ok2[m] := false;

                      cirecs[ kc, cbser + m ] := maxint;

                      for i := 0 to ptnseries-1 do
                       if serlengths[ isample, i ] = xds[ 0, 0 ] then
                       begin

                         wg := 1;
                         for js := 1 to xds[ 0, 0 ] do
                          if samplesers[ isample, i, js-1 ] <> xds[ m, js ] then
                          begin
                           wg := -1;
                           break
                          end;

                          if wg = 1 then
                          begin
                            cirecs[ kc, cbser + m ] := i;

                            ok2[m] := true;
                            result := true;
                          end;

                      end;
                    end;
                    except
                     exit
                    end;
                    result := ok2[0] and ok2[1];
                    end;  }

  // Begins CI search procedure:
begin

  // search parameters -------------------------------

  ptcrit           := searchparam[ isignlevel ] / maxint;
  ptdefaultcrit    := ptcrit;

  ptkind           := searchparam[ icritinttype ];
  ptdefaultkind    := ptkind;

  ptminab          := searchparam[ iminimumab ];

  ptmind           := searchparam[ imindistance ];
  defaultmind      := ptmind;
  ptmaxd           := searchparam[ imaxdistance ];

  ptburstcrit      := searchparam[ iburstsigncrit ] / maxint;

  ptlumpfactor     := 999;
  if searchparam[ ilumpfactor ] <> 999
           then ptlumpfactor := searchparam[ ilumpfactor ] / maxint;

  // end search parameters --------------------------------------

  //get the work list:
  //if not upfastlist( ida, ptminab, currlevel, naxzxzx, alev, ls, qaser, fastlist, nfast ) then exit;

  //Get the data:
//  CopyDynDynArrs( SampleSers[ isample ], xx );

  //nsamples := 1;
  sampledur := sampledurations[ isample ];

         { nsignpairs     := 0;
          nbothsersfound := 0;
          nsptot         := 0;  }

//  nsp := 0;

  qcirec[ 0 ] := -8;
  kc := 0;

 { for Ici := 0 to high( cirecs ) do
   for jci := 0 to 15 do
    cirecs[ ici, jci ] := -1;  }

   xnab := -1;

   ida := fastinarr[ 0 ];

   idb := fastinarr[ 4 ];

  // dist and test: --------------------------------------------

   lefteser := fastinarr[ 3 ]; // left end series

   rightbser := fastinarr[ 6 ];  //right begin series

   naxzxzx := fastinarr[ 1 ];
   nB := fastinarr[ 5 ];

   ptcrit     := ptdefaultcrit;

   ptkind     := ptdefaultkind;

   ptmind     := defaultmind;
   burst := 0;  //???

  // is univariate?  -----------------------------------------

   if ( ida <> idb ) { and ( ls <> rs ) }then
     univariate := 0
    else
    begin
      univariate := 1;

      if ptmind < 1
      then ptmind := 1;

      if ptburstcrit > 0 then
      begin
        ptcrit := ptburstcrit;
        ptkind := 3;
        burst  := 1;
      end;
      end;
   // end univariate --------------------------------------------

   // tinterlocked.Increment(sercomparetot);

   //get dists --> xdab: ----------------------------------------

   ix := 0;
   jx := 0;
   nnx := 0;
   while ( ix <= naxzxzx-1 ) and ( jx <= nB-1 ) do
   begin

     dtx :=  xx[ rightbser, jx ] - xx[ lefteser, ix ];

     if ( dtx < ptmind ) then
     begin
       inc( jx )
     end;

     if ( dtx > ptmaxd ) then
     begin
      inc( ix )
     end;

     if inrange( dtx, ptmind, ptmaxd ) then
      if (( ix < naxzxzx-1 ) and ( xx[ rightbser, jx ] - xx[ lefteser, ix + 1 ] >= ptmind  )) // external data access
      then inc( ix )
      else
      begin
       // if ( nsamples = 1 ) {or ( InIntervalNum( B[ j ] ) = InIntervalNum ( A[ i ] ))} then
       // begin

       xdab[ nnx, 0 ] := ix;
       xdab[ nnx, 1 ] := jx;
       xdab[ nnx, 2 ] := dtx;

       inc( nnx );

       // end;

       inc( ix );
       inc( jx )
      end;

   end; //while

   if ( nnx >= ptminab) then
   begin

     if ptLx2Fre then
     begin // --> xfx

       naxzxzx := naxzxzx - univariate;    //external access
       nb := nb - univariate;

       ptbdens := nb / sampledur;
       nb      := nb + univariate;

     // Test for a CI : ------------------------------------------------
       sign := false;
       if inrange( ptkind, 0, 1 ) then
       sign := wptFreeExhaustive;
       if sign then  //--> xd1, xd2, xp

       { if inrange( ptkind, 2, 3 ) then  //--> xd1, xd2, xp
        if not ptFast_CIinward then exit;  }

       begin

         //  tinterlocked.Increment( nsignpairs );

         (*  newQptGenDouble( ptbp[ ida, cbser ], ptbp[ idb, ceser ],
                                           xd1, xd2 );

                       if not NewQptInMix then
                       begin

                         // search for the doubleseries in current series:

                           cirecs[ kc, cbser ] := maxint;
                           cirecs[ kc, ceser ] := maxint;

                         if NewQGetSerIdsInSample then  // output is  cirecs[ kc, cbser/ceser ]
                         begin

                            // series found for both  (no new series needed)

                           // tinterlocked.Increment( nbothsersfound );

                         end;

                        //--------------------------------------------------

                         if kc > high( cirecs ) then // debugging range, array size check
                             begin
                               halt;
                             end;

                         id := NewQPairexists;
                         if id > -1 then
                         begin

                            inc( nsp );
                            samepairarr[ 0, nsp ] := id;
                            samepairarr[ 1, nsp ] := ida;
                            samepairarr[ 2, nsp ] := idb;

                         //   tinterlocked.Increment( nsptot );

                         end
                         else *)
(*

                         idb := fastinarr[ 4 ];

                        // if setptbranch( cirecs[ kc ] )
                         if sign then
                           if parainc
                            then tinterlocked.Increment( parallelintest )
                            else inc( normalintest );

                         qcirec[ cn ]       := xnab;
                         qcirec[ cidleft ]  := ida;
                         qcirec[ cidright ] := idb;

                      //   cirecs[ kc, cbser ]    := ptxx[1];
                      //   cirecs[ kc, ceser ]    := ptxx[2];

                         qcirec[ cd1 ]      := xd1;
                         qcirec[ cd2 ]      := xd2;

                    //     cirecs[ kc, clev ]     := max( alev, rlev ) +1;
                    //     cirecs[ kc, clen ]     := alen + rlen;  //lenofpair( ida, idb );

                         if ( xp >= 0 ) and ( xp <= 1 )
                            then qcirec[ cp ] := round( xp * maxint )
                            else qcirec[ cp ] := round( xp );

                         qcirec[ cburst ] := burst;

                         qcirec[ cmind ] := ptmind;
                         qcirec[ cmaxd ] := ptmaxd;

                         qcirec[ clumped ] := 0;

                         qcirec[ csel ] := 1;

                         inc( kc );

                         if parainc then
                                tinterlocked.increment( nkc )
                                else
                                inc( nkc );

       end;
     end;
   end;
end;
 *)

(*

  function ptengineboth : boolean;
  var ilist, i, j, ida, it, nprimes, nn : integer;  sw : tstopwatch; onlyprimes : boolean;
  ptdur, normdur : integer; qq : Tptbrancharr;
  begin
  result := false;
  try

  //  totci := 0;

    if not SearchParam2IntArr( searchparam ) then exit;

    ptnprim   := length( samplesers[ isample ]);
    ptnseries := length( samplesers[ isample ]);
    ptnnodes  := ptnprim;

    //nnn:= ptnnodes;
    //nn := ptnnodes;

    ptnprim   := length( samplesers[ isample ]);
    ptnseries := length( samplesers[ isample ]);

    setlength( serlengths, length( samplesers ), length( samplesers[ isample ]));
    for it := 0 to High( samplesers[ isample ] ) do
      if it < ptnseries
       then serlengths[ isample, it ] := length( samplesers[ isample, it ] )
       else serlengths[ isample, it ] := 0;

  //  if not ptInitzbp then exit;

   // maxsearchlevel := intsearchparam[ imaxniveau ];

  //--------------------------------------------------------------

  if not CopyDynDynArrs( SampleSers[ isample ], xx ) then
   showmessage('CopyDynDynArrs( SampleSers[ isample ], xx ); Failed');

  // if not Fullupfastlist( 3, 1, xfullfastlist, xnfull ) then exit;

  {
   sw := tstopwatch.Create;
   sw.Start;

   tparallel.for( 0, xnfull-1, procedure( i : integer )
   var xcirecs : tcirecs; //x : tintegerdynarray;
   begin

         setlength( xcirecs, 1000 );

         searchproc( 1, xcirecs );

   end);
   application.processmessages;
   sw.stop;
   showmessage( 'Duration=' + inttostr( sw.ElapsedMilliseconds ));
   }
   //-------------------------------------------------------

   onlyprimes := false;

    sw := tstopwatch.Create;

    if onlyprimes then
    begin

       sw.Start;

       nprimes := 0;
       for I := 1 to maxspeedtest do
          if isprime( i ) then inc( nprimes );

       sw.Stop;
       normdur := sw.ElapsedMilliseconds;

     end
     else
     begin

        parainc      := false;
        normalintest := 0;

  //      if not Fullupfastlist( 3, 1, xfullfastlist, xnfull ) then exit;

        nkc   := 0;
        totci := 0;
        nn    := 0;

      setlength( wcirecs, 1000 );
       for I := 0 to high( wcirecs ) do
         for j := 0 to 15 do
            wcirecs[ i, j ] := -8;

        sw := tstopwatch.Create;
        sw.Start;
        for ilist := 0 to xnfull-1 do
        begin
           searchproc( 1, xfullfastlist[ilist], qq );
           if qq[0] <> -8 then
            begin
              wcirecs[ nn ] := qq;
              if nn >= high( wcirecs ) then
              begin
               showmessage( 'nn >= high( wcirecs )');
               setlength( wcirecs, length( wcirecs ) + 500 );
              end;
              inc( nn );
            end;
        end;

        for I := 0 to high( wcirecs ) do
          if wcirecs[ i, 0 ] <> -8 then
           inc( totci );

        sw.Stop;
        normdur := sw.ElapsedMilliseconds;

      {  if (totci <> nn) or ( totci <> nkc ) then
          showmessage('(totci <> nn) or ( totci <> nkc )'); }

      {  showmessage( 'normalintest='   + inttostr( normalintest )+
                  '   parallelintest=' + inttostr( parallelintest ) +
                  '   nkc=' + inttostr( nkc ));}

      {  if totci <> nkc then
           showmessage( 'n <> nkc' ); }
    end;

  application.ProcessMessages;

  //showmessage('normal for=' + inttostr( normdur ) + '   totci=' + inttostr( nkc ));
  if onlyprimes then
      showmessage('nprimes=' + inttostr( nprimes ));

  //parallel for:
  while 3 > 2 do
  begin

   sw := tstopwatch.Create;
   sw.Start;

   if onlyprimes then
   begin

      sw := tstopwatch.Create;
      sw.Start;

      nprimes := 0;
      tparallel.For( 1, maxspeedtest, procedure( i : integer )
      begin
       if isprime( i ) then
        tinterlocked.Increment( nprimes );
      end);
      application.ProcessMessages;
      sw.stop;
      ptdur := sw.ElapsedMilliseconds;

   end
   else
   begin

      parainc := true;
      parallelintest := 0;

      nkc   := 0;
      totci := 0;

      for I := 0 to high( wcirecs ) do
         for j := 0 to 15 do
            wcirecs[ i, j ] := -8;

      sw := tstopwatch.Create;
      sw.Start;

      tparallel.For( 0, xnfull-1, procedure( i : integer )
      var j : integer; qcirec : Tptbrancharr; //ww : Tfastlistrow;
      begin

        { for j := 0 to 7 do
          ww[ j ] := xfullfastlist[ i, j ]; }

          //ww := xfullfastlist[ i ];

         searchproc( 1, xfullfastlist[ i ], qcirec );

         tthread.Queue(TThread.CurrentThread,
                      procedure
                      begin
                        if qcirec[0] <> -8 then
                        begin
                          wcirecs[ totci ] := qcirec;
                          inc( totci );
                        end;
                      end);

      end);
      application.ProcessMessages;
      sw.Stop;
      ptdur := sw.ElapsedMilliseconds;

      totci := 0;
      for i := 0 to High( wcirecs ) do
        if wcirecs[ i, 0 ] <> -8 then
         inc( totci );

      if totci <> nkc then
       showmessage( 'n <> nkc' );

    {  showmessage( 'normalintest='   + inttostr( normalintest )+
               '    parallelintest=' + inttostr( parallelintest ) +
               '    nkc=' + inttostr( nkc ));}

    end;

  //showmessage('parallel.for=' + inttostr( ptdur )+ '   totci=' + inttostr( nkc ) );
  if onlyprimes
    then showmessage('nprimes=' + inttostr( nprimes ));

  //showmessage('Accelleration=' + floattostr( normdur / ptdur ));

  end;

  except
   exit
  end;
  result := true;
  end;

*)

end.
