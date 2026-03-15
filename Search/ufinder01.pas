unit ufinder01;

interface

uses
{$IFDEF MSWINDOWS}
  Classes, Graphics, Controls, Forms,
  windows, StdCtrls, DB, {DBTables,} FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
{$ENDIF}
{$IFDEF LINUX}
  Classes, QControls,
  QStdCtrls,
{$ENDIF}

 SysUtils, utypes, utci, udiotool, udlinkli, umathlog;

{function SimulationTest(iaz, jxz, minabz: integer; xfastCIz: boolean;
  signcritz, tempsigncritz: double): boolean;}

Function Detector: boolean;
function COMPARser(minab: longint; signcrit: real): boolean;
//function GetNextNiveau : boolean;
//function TreatAllRightNodes( idl, lastniv: integer ): boolean;
function InitDetector: boolean;
//function AddEventType_PermSelection: boolean;

var

//  fslim: longint;

  searchongoing: boolean;

implementation

uses usampleserio, umystatsandstrings, usearchproc, urandom2010, upattools, {uptengine,} {uptroutines,} diagnostics, udataiotools, uzzz2D, uprocessing, urawdata, unodser, udaddmhs, umhstools, ubpfunctions, uvarioustools,
  uobspertools, unodeser2010, udynlists, udyncounters, uintervals, udyntabletools,
  umpmtfunctions, udexclud, utruth, uvariables, uetcounts, ucreatetables, umhs,
  variants, ueventtools, math, ucitools, udmictoo, umpptsp, ufmemorycheck,
  ufileetcounts, UmictoolsNew, umultiplexing, udyntools, usearchparameters,
  upromeminifile, uio24,
  udatamodule, dialogs, utest2011, udcommon, uprogress,
  ushowprogress, types, ubpselectiontools;

var

  SWfind : tstopwatch;

 // levdir: array [ 0 .. 50, 1 .. 2 ] of integer;

  levelsdir : TdynIntPairs;

  lastniv, nextniv: integer;

  carr : tbytedynarray;

  qq : tintegerdynarray;


Function BegEnd(i, j: longint): boolean;
begin
  BegEnd := false;
  if Odd(i) and (j = i + 1) then
    BegEnd := true;
end;

Function Synchro(xd1, xd2: longint): boolean;
begin
  Synchro := false;
  if (xd1 = 0) and (xd2 = 0) then
    Synchro := true;
end;

function IsAtFreeLevel(a, b: integer): boolean;
begin
  result := ( bp[a]^.level >= currsearchparam[ icritinttype ] ) or ( bp[b]^.level >= currsearchparam[ icritinttype ] );
end;

(*
function SimulationTest(iaz, jxz, minabz: integer; xfastCIz: boolean;
  signcritz, tempsigncritz: double): boolean;
var
  w: boolean;
begin
  result := false;
  try

    if not SimuDistAndTest98(iaz = jxz, bool2int( xfastCIz ), signcritz, wnab,
      wd2 - wd1 + 1) then
      exit;

    // repeat usual test to get the continuation of pattern construction right:
    MT_to_DynArr(bp[jxz]^.b_ser, B_arr);
    wNB := length(B_arr);

    w := DistAndTest150206(iaz = jxz, A_arr, B_arr, bool2int( not xfastCIz ), wmindist,
      tempsigncritz, minabz, wzp, wdab, wfx, wd1, wd2, wnab);

    wzp := wpsim;

  except
    exit
  end;
  result := true;
end;
*)

(*

  function SetCiRec( var x : tcirec; rs1, rs2, rd1, rd2, rnab, rmindist : integer; rfastci : boolean; rscrit, rp, rfastprob : extended ): boolean;
  begin
  result := false;
  try
    with x do
    begin
        cs1       := rs1;
        cs2       := rs2;
        cd1       := rd1;
        cd2       := rd2;
        cnab      := rnab;
        cscrit    := rscrit;
        cp        := rp;
        cfastci   := rfastci;
        cfastprob := rfastprob;
    end;
  except
   exit
  end;
  result := true;
  end;

  function GetCiRec( var x : tcirec; var rd1, rd2, rnab, rmindist : integer; var rfastci : boolean; var rp, rfastprob : extended ): boolean;
  begin
  result := false;
  try
    with x do
    begin
      rd1 := cd1;
      rd2 := cd2;
      rnab:= cnab;
      rp  := cp;
      rfastci  := cfastci;
      rfastprob:= cfastprob;
    end;
  except
   exit
  end;
  result := true;
  end;

*)
function SetCarr( a, b, c, d : boolean; var x : tbytedynarray ): boolean;
var i :integer;
begin
result := false;
try

 for i := 0 to High( x ) do
    x[ i ] := 0;

 if a then x[ 0 ] := 1 else x[ 0 ] := 0;

 if b then x[ 1 ] := 1 else x[ 1 ] := 0;

 if c then x[ 2 ] := 1 else x[ 2 ] := 0;

 if d then x[ 3 ] := 1 else x[ 3 ] := 0;

except
 exit
end;
result := true;
end;

function bool2byte( boolval : boolean ) : byte;
begin
  result := 0;
  if boolval then result := 1;
end;

function byte2bool( byteval : byte ) : boolean;
begin
  result := byteval = 1;
end;

function univariateparametercheck( v : boolean ) : boolean;
begin
  result := true;

  if ( currsearchparam[ iunivariate ] = 0 ) then exit;

  if v then
  begin

     if ( currsearchparam[ iunivariate ] <= 1 )
      then exit
      else result := false;

  end
  else // v = false
     if ( currsearchparam[ iunivariate ] = 1 ) //only
      then result := false;

end;

(*
  function TreatAllRightNodes( idl, lastniv: integer): boolean;
  var
    jstart, idr, m, iz, k, leftserid, rightserid, difx, qqminoccs : integer; w, arr, dummyarr : tintegerdynarray;
    val : smallint; byteval : byte;
    succes, simsucces, runtest: boolean; qqq : byte;
    s: string;
    q: Integer;
  begin
  result := false;
  try

    inc( ntreatall );
    application.ProcessMessages;

    if stopprocessing then
    begin
     Showmessage('Processing Stopped By User');
     exit;
    end;

    if idl >= levelsdir[ lastniv, 1 ]
     then jstart := 1
     else jstart := levelsdir[ lastniv, 1 ];

    leftserid := bp[ idl ]^.e_ser;

    for idr := jstart to levelsdir[ lastniv, 2 ] do
    begin

       if Get2dbytedynarr( NodePairs, idl, idr ) = 0 then
       if IsSelected( idr ) and  ( bp[ idr ]^.N >= currsearchparam[ iminimumab ] ) and
          ( bp[ idr ]^.percentsamples >= currsearchparam[ iminsamples ] ) and
          ( Max( levelofnode( idl ), levelofnode( idr )) + 1 <= currsearchparam[ imaxniveau ] ) and
          univariateparametercheck( idl = idr ) then
        begin

             if stopprocessing then
              begin
               Showmessage('Processing Stopped By User');
               exit;
              end;

             inc( nrightpairs );

             rightserid := bp[ idr ]^.b_ser;

             wCItype := currsearchparam[ icritinttype ];

             //min max dist:
               wmaxdist := maxint;
               wmindist := 0;

               if ( idl = idr ) then wmindist := 1;

               if currsearchparam[ imindistance ] > 0 then
                wmindist := currsearchparam[ imindistance ];

               if currsearchparam[ imaxdistance ] < maxint then
                wmaxdist := currsearchparam[ imaxdistance ];
             //end min max dist

             qqminoccs  := currsearchparam[ iminimumab ] ;

             wsigncrit := currsearchparam[ isignlevel ];
             if ( currsearchparam[ iburstsigncrit ] > 0 ) and ( idl = idr ) then
             begin
               wmindist := 1;
               wsigncrit := currsearchparam[ iburstsigncrit ];  //dm.BaseTable.FieldByName('burstdetection').AsFloat;   //?????

               if wcitype = 0 then wCItype := 2; // fast CI
               if wcitype = 1 then wcitype := 3;


               if currsearchparam[ iburstminoccs ] > 0 then
                 qqminoccs  := currsearchparam[ iburstminoccs ];
             end;
             if wsigncrit <= 0 then break;

             //wfastCI := not IsAtFreeLevel( idl, idr );

             runtest := true;
             succes  := false;

             byteval := SerPairs[ bp[ idl ]^.e_ser, bp[ idr ]^.b_ser ];

             if not MultiplexValue2Arr( byteval, carr, 2 ) then exit;

             if ( carr[ 0 ] = 1 ) and
                ( wmindist = carr[ 1 ] ) and
                ( wCItype  = carr[ 2 ] ) and
                ( bool2byte( ( currsearchparam[ iburstsigncrit ] > 0 ) and ( idl = idr )) = carr[ 3 ] ) then
                if ( carr[ 4 ] = 0 ) then
                begin

                   runtest := false; // already tried with same parameters and found not significant

                   inc( nruntestfalse )

                end
                else
                begin

                   inc( nsignrepeats );

                   finalize( arr );
                   if ( leftserid <= high( sndorg[ 0 ] ) ) and ( rightserid <= high( sndorg[ 1 ] ) ) then
                     if not GetABSection( sndorg[ 0, leftserid ], sndorg[ 1, rightserid ], arr ) then exit;

                   if length( arr ) > 0 then
                    for k := 0 to high( arr ) do
                     with bp[ arr[ k ] ]^ do
                     if ( qcitype = byte2bool( wCItype )) and ( qmindist = wmindist ) {and ( (burston and ( idl = idr )) = burst )} then
                     begin

                        inc( nstored );

                        wd1  := bd1;
                        wd2  := bd2;
                        wnab := n;
                        wzp  := node_p;

                        if left = nil then
                         showmessage('left = nil');

                        if right = nil then
                         showmessage('right = nil');

                        if ( left^.e_ser <> leftserid )  then
                        begin
                          showmessage('( left^.e_ser <> bp[ idl ]^.e_ser ) ');
                        end;

                        if ( right^.b_ser <> rightserid ) then
                        begin
                          showmessage('( right^.b_ser <> bp[ idr ]^.b_ser )');
                        end;

                        MT_to_DynArr( bp[ idr ]^.b_ser, B_arr );
                        if length( B_arr ) <> bp[ idr ]^.n then exit;
                        wNB := length( B_arr );

                        if not GetABIntervals( A_arr, B_arr, wmindist, wmaxdist, dummyarr, periodsdynarr, wdab ) then exit;

                        if length( wdab ) < currsearchparam[ iminimumab ] then
                        begin
                          showmessage('length( wdab ) < detecpars.minimumab');
                        end;

                        runtest := false;
                        succes  := true;

                        break;

                    end;
                end;

                if runtest then
                begin

                    carr[ 0 ] := 1 ;
                    carr[ 1 ] := wmindist ;

                    carr[ 2 ] := wCItype; //bool2byte( wCItype );
                    carr[ 3 ] := bool2byte( ( currsearchparam[ iburstsigncrit ] > 0 ) and ( idl = idr ));
                    carr[ 4 ] := 0;

                 // copying from MpMt to Tintegerdynarrays:

                    MT_to_DynArr( bp[idr]^.b_ser, B_arr );
                    if length( B_arr ) <> bp[ idr ]^.n then exit;
                    wNB := length( B_arr );

                 // end copying-------------------------------------

  //                  if qqminoccs < 4 then
  //                      showmessage('qqminoccs < 4');

                    succes := DistAndTest150206( idl = idr, A_arr, B_arr, wCItype,
                                wmindist, wmaxdist, wsigncrit, qqminoccs, {currsearchparam[ iminimumab ],}
                                wzp, wdab, wfx, wd1, wd2, wnab );

                    if succes then
                    begin

                        { 24.01.2010 temporary deletion

                              if inrange(detecpars.simfilter, 1, 2) then
                                if SimuDistAndTest98(idl = idr, dparsarr[ icialg ], signcrit, wnab,
                                 wd2 - wd1 + 1) then
                                 begin
                                     // repeat usual test to get the continuation of pattern construction right:
                                     MT_to_DynArr(bp[idr]^.b_ser, B_arr);
                                     wNB := length(B_arr);
                                     succes := DistAndTest150206(idl = idr, A_arr, B_arr,
                                       not xfastCI, wmindist, tempsigncrit, minab, wzp, wdab,
                                       wfx, wd1, wd2, wnab);
                                     wzp := wpsim;
                                 end;


                        carr[ 4 ] := 1;

                        inc( nsucces );

                    end;

                   if not Setbytesquare( SerPairs, bp[ idl ]^.e_ser, bp[ idr ]^.b_ser, Arr2Value( carr ) ) then exit;

               end;

               if succes then
                  if not TreatNewCI( idl, idr, wzp, lastniv + 1 ) then exit;

        end;
    end;
  except
   exit;
  end;
  result := true;
  end;

*)
(*
  function GetNextNiveau: boolean;
  var ix: longint;
  begin
  result := false;
  try

   with fshowprogress do
   begin

    progressbar1.show;
  //  progressbar2.show;

    progressbar1.max := maxint;
    progressbar1.min := 1;
    progressbar1.max := levelsdir[ lastniv, 2 ];

    label5.Caption   := 'Level= ' + inttostr( lastniv + 1 );
   // label3.caption   := 'Left';
   // label4.caption   := 'Right';
    application.ProcessMessages;
   end;

   for ix := 1 to levelsdir[ lastniv, 2 ] do
   begin

      fshowprogress.progressbar1.position := ix;
      fshowprogress.show;
  //    application.ProcessMessages;

      if isselected( ix ) and ( bp[ ix ]^.n >= currsearchparam[ iminimumab ] )
        and ( bp[ ix ]^.percentsamples >= currsearchparam[ iminsamples ] ) then
        begin

          MT_to_DynArr( bp[ ix  ]^.e_ser, A_arr);
          wNA := length(A_arr);

          if not TreatAllRightNodes( ix, lastniv ) then exit;

       end;
    end;
  except
    exit
  end;
  result := true;
  if result = false then showmessage('GetNextNiveau: error');
  end;
*)

function SelectedIds( i1, i2 : integer ): boolean;
var i, kk1, kk2 : integer;
begin
result := false;
try

 kk1 := 0;
 kk2 := 0;
 for i  := 1 to nprim do
  if isselected( i ) then inc( kk1 ) else inc( kk2 );
    showmessage('Selected ETs = ' + inttostr( kk1 ) + '  unselected = ' + inttostr( kk2 ));

except
 exit
end;
result := true;
end;

function COMPARser( minab: longint; signcrit: real): boolean;
var i, new_ci : integer;
 posstd : extended; pp : pointer;
begin
result := false;

//(*
if minab < 2 then
begin
 result := true;
 exit;
end;

try

 SWfind := tstopwatch.Create;
 swfind.Start;

//    if not SelectedIds( 1, nprim ) then exit;

    with fshowprogress do
    begin
     label1.visible := true;
     label2.visible := true;
     label3.caption := '';
     label3.visible := true;
     label5.visible := true;

    // label1.caption := '';
   //  label2.caption := '';
     label3.caption := '';
     label4.caption := '';
     label5.caption := '';
    end;

//    if not CheckEtcountsarr then exit;

    if not InitSerNodeDir( snd, nprim ) then exit;
    finalize( sndorg );

//    if not Upfreqserdir( nprim ) then exit;

    finalize(  SelfAndSubs );
    setlength( SelfAndSubs, nprim+1 );
    for i := 0 to nprim do
     addint( SelfAndSubs[ i ], i );

 //   InitTintegerdynTable( Bossids, 0 );
    InitTmpp( Bossids, 0 );
    finalize(  BossIDs );

    //serpairs:
    finalize(  SerPairs );
    setlength( SerPairs, nseries+1, nseries +1 );
    if not InitByteSquare( SerPairs, 0 ) then exit;
    if Get2dByteSum( SerPairs ) > 0 then
    begin
      showmessage('Get2dByteSum( SerPairs ) > 0');
      exit;
    end;
    //end serpairs

    //Nodepairs:
    finalize( NodePairs );
    setlength( NodePairs, nnodes+1, nnodes +1 );
    if not InitByteSquare( NodePairs, 0 ) then exit;
    if Get2dByteSum( nodepairs ) > 0 then
    begin
      showmessage('Get2dByteSum( nodepairs ) > 0');
      exit;
    end;
    //end Nodepairs

    if not Initzzz2D then exit;

    nfastTests   := 0;
    nfreeTests   := 0;

    N_BinProbGE  := 0;
    N_Poisac     := 0;
    N_Pnorma     := 0;

    zntests      := 0;
    xnsign       := 0;
    yntests      := 0;
    xnrecalc     := 0;
    ngeneral     := 0;
    xnskip       := 0;

    nsucces      := 0;
    ntreatnewci  := 0;
    nafterci     := 0;
    nGetSNDpair  := 0;
    nPairExists  := 0;

    ndistandtest := 0;
    nrightpairs  := 0;
    ntreatall    := 0;
    nGetSetSerIDpair := 0;
    nsignrepeats  := 0;
    nstored       := 0;
    nruntestfalse := 0;
//    nexcluded     := GetNexcludedEventTypes;

//----------------------------------------------

    qqhighestlevel := 0;

    lastniv := 0;
    setlength( levelsdir, 1 );
    levelsdir[ 0, 1 ] := 1;
    levelsdir[ 0, 2 ] := nprim;

    if not Periods2DynIntervals( periodsdynarr ) then exit;

    fshowprogress.Hide;
 (*
    if parallel then // parallel detection:
    begin


  //temporary ----------------------------------------------------

     { finalize( SamplesETs );

      setlength( SamplesETs, 1 );

      SamplesETs[ isample ] := tstringlist.Create;

      for i := 0 to eventtypelist.count-1 do
        samplesets[ isample ].Add( eventtypelist[i] );}

  //end temporary -----------------------------------------------------

   { i := 0;
    repeat
      inc( i );
      //showmessage( 'Randomize' );
    until (i > 1000) or ( not TstringRandomize );    // !!! Temporary RANDOMIZES ALL INPUT
    }

      if not mpmt2samplesers then exit;
      if not Savesamplesers( addbackslashs( projectpath ) + 'current.ser', samplesers[ isample ] ) then exit;

 //     if not Loadsamplesers( addbackslashs( projectpath ) + 'current.ser', samplesers[ isample ] ) then exit;

  for I := 0 to High( samplesers[ isample ] ) do
   if ( mp[ i+2 ] - mp[ i+1 ] ) <> length( samplesers[ isample, i ] ) then
   begin
     showmessage('mpmt2samplesers: error ( mp[ i+1 ] - mp[ i ] +1 ) <> length( samplesers[ isample, i ] )');
     exit;
   end;


      finalize( sampledurations );
      if not addint( sampledurations, fGetSampleDuration( 1 )) then exit;

      //---Parallel detection:

     { if not ptenginesimple then
      begin
        showmessage('ptenginesimple failed in ufinder1');
      end; }

  {  while 3 > 2 do
      if not ptengineboth then
      begin

        showmessage('ptenginesimple failed in ufinder1');

      end; }

//      if not ptengine then exit;  // parallel search done here

      //--------------

      if not upmhs then exit;

      bp[1]^.selected := false; // debug temporary !!!!!!!!!!!!!!!!!

      if not ptSamplesers2xtimes then exit;  // adding the new series to xtimes

 //     if not ptElimredund then exit;

      // ptbp --> bp:

      setlength( bp, ptnnodes+1 );

      for I := nprim+1 to high( bp ) do
       new( bp[ i ] );

        (*
        nnodes := ptnnodes;
            for I := nprim+1 to ptnnodes do
             if not ptInitNonTermNode( i ) then
             begin
               showmessage('ptAddNode: errorin InitNonTermNode');
               exit ;
             end;

             mmm := 0;
             for I := nprim+1 to nnodes do
                for j := nprim+1 to nnodes do
                 if i <> j then
                  if ( ptbp[ j, cn ] = ptbp[ i, cn ] ) and
                     ( ptbp[ j, clen ] >= ptbp[ i, clen ] ) then
                        inc( mmm );

       //      showmessage('mmm=' + inttostr( mmm ));


             finalize( ptbp ); //!! 13 aug 2019

             mmm := 0;
             for I := nprim+1 to nnodes do
                for j := nprim+1 to nnodes do
                 if i <> j then
                  if ( bp[ j ]^.n = bp[ i ]^.n ) and
                     ( bp[ j ]^.len >= bp[ i ]^.len ) then
                        inc( mmm );

           //  showmessage('mmm=' + inttostr( mmm ));

          end;

    *)
    if not parallel then
    begin // non-parallel detection:

      lastniv := -1;
      Repeat

          inc( lastniv );

          nextniv := lastniv + 1;

          setlength( levelsdir, nextniv+1 );

          fshowprogress.label5.caption := 'Level = ' + inttostr( nextniv );
          fshowprogress.progressbar1.show;
          //fshowprogress.progressbar2.show;
          application.ProcessMessages;

          levelsdir[ nextniv, 1 ] := levelsdir[ nextniv - 1, 2 ] + 1;

       // if not CheckEtcountsarr then exit;

          if not checkbp then exit;

 //         if not GetNextNiveau then exit; // processing

          fshowprogress.Hide;
          if inrange( percentkept, 1, 99 ) then
          with dm.BaseTable.FieldByName('dataname') do
           if not LevelUnSelectUnderCritPercent( asstring, nextniv, percentkept ) then exit;

          fshowprogress.Show;
          application.ProcessMessages;

          levelsdir[ nextniv, 2 ] := nnodes;

          new_ci := levelsdir[ nextniv, 2 ] - levelsdir[ nextniv, 1 ] + 1;

          if new_ci > 0 then qqhighestlevel := nextniv;

          if not CheckLeftRightPointers then exit;

      Until ( nextniv >= currsearchparam[ imaxniveau ] ) or (new_ci <= 0);  // search level by level

{       showmessage('ndistandtest=' + inttostr( ndistandtest ) +
                   '  naftergetabintervals=' + inttostr( naftergetabintervals ) +
                   '  zntests='    + inttostr( zntests ) +
                   '  nsucces='    + inttostr( nsucces ) +
                   '  pairrepeats=' + inttostr( bpserpairexists)); }

   end;



  // showmessage('pairrepeats=' + inttostr( bpserpairexists));

 swfind.Stop;
// showmessage(inttostr( swfind.ElapsedMilliseconds div 1000 ) + ' s');

   if not CheckLeftRightPointers then exit;

   if not Uplevlenleftrightpointers then exit ;

   // if not TestFreqSerDir( ok ) then exit;

    if not Inittmpp( cxy, 0 )  then exit;
    if not Inittmpp( fcxy, -1 ) then exit;
    finalize( cxy );
    finalize( fcxy );

    finalize( freqserdir );
    finalize( SelfAndSubs );
    finalize( BossIDs );
    finalize( snd );
    finalize( sndorg );

    finalize( NodePairs );

    finalize( SerPairs );

    nlumped       := Getnlumped;

    if not Record2ProcessingTable then exit;

except
  exit
end;
result := true;
end;

function InitDetector: boolean;
var
  i, j: integer;
begin
  result := false;
  try


    if not SelectAllBPnodes then exit;

    nnodes := nprim;

    Setnseries( nprim );

    currentdataname := dm.BaseTable.FieldByName('dataname').AsString;

    if not UpCanBeLumpedArr then exit;

    if not SetProjectETselection then exit;

// Set percent cut off limit

  //Start. min and max distances, i.e. min and max of d1 and d2.
    wmindist := 9999;
    wmaxdist := -1;
    if basetablefieldnames.IndexOf('mindistance') > -1 then
      wmindist := currsearchparam[ imindistance ];
    if basetablefieldnames.IndexOf('maxdistance') > -1 then
      wmaxdist := currsearchparam[ imaxdistance ];
  //-------------------------------------------------

    xtotalobstime := fGetObsTime;

    if not FreqEliminNodes( currsearchparam[ iExclFreqET ] ) then  exit; // ??

    with dm.tsntable do
      if Active then
      begin
        DisableControls;
        try
          First;
          while not Eof do
            Delete;
        finally
          EnableControls;
        end;
      end;

  except
    exit
  end;
  result := true;
end;

Function Detector: boolean;
var
  nn, oldpatcount: integer;
begin
  result := false;
  try

     if nprim <> eventtypelist.count then
    begin
      showmessage('Detector:  nprim <> eventtypelist.count');
      exit;
    end;


    naftergetabintervals := 0;

    searchongoing := true;

 //   if not FileETcountsTable2Etcountarr then exit;

    if not InitDetector then exit;  // nextincosts addition

    fshowprogress.hide;
    with fshowprogress do
    begin
       label3.caption := '';
    end;
    fshowprogress.show;
    application.ProcessMessages;

    try

       if not COMPARser( currsearchparam[ iminimumab ], currsearchparam[ isignlevel ] ) then exit;

  //      if not ExternalAddReplace then exit;

  //    if not redundElim2019 then exit;

      //if not ResetAllOkPatterns then exit;

  //    if not SetDependentAndBurried then exit;

       N_patterns := CountSelectedIDs( nprim+1, nnodes );

     (*  if not Elimredund then exit;

//        if not ClearPermExclude(1, nnodes) then exit;

        N_patterns := CountSelectedIDs( nprim+1, nnodes );*)

    finally

        searchongoing := false;

        with dm.tsntable do
         if Active and (not IsEmpty) then
         begin
           DisableControls;
           try
             First;
             while not Eof do
               Delete;
           finally
             EnableControls;
           end;
         end;

    end;
  except
    exit
  end;
  result := true;
end;

Function NextPair(var ia, ib: longint; lim: longint): boolean;
begin
  NextPair := true;

  if (ia > lim) or (ib > lim) or (ia < 1) or (ib < 1) then
  begin
    ia := 1;
    ib := 1;
  end
  else
  begin
    inc(ib);
    if ib > lim then
    begin
      inc(ia);
      ib := 1;
      if ia > lim then
        NextPair := false;
      exit;
    end;
  end;
end;

procedure initcarr;
var i : integer;
begin
  for i  := 0 to High( carr ) do
    carr[ i ] := 0;
end;

initialization

  setlength( carr,    5 );
  initcarr;

finalization

 finalize( carr );

end.
