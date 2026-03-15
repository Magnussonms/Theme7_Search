unit usearch;

interface

uses types, utypes, classes, Windows, sysutils, Messages;

//function SearchInAllTsps09: boolean;

//function NewSearchPatterns( dn : string ) : boolean;

//function Search2010 : boolean;

//function ExecSearch( rand : boolean; randtype, loopno : integer  ): boolean;

//function SearchInList( list : Tstrings ) : boolean;

//function ExecRandom2010 : boolean;

var

  patsearcharr   : Tfilefunctionarray;

implementation
uses upattools, udynsort, umystatsandstrings, unextincosts, udyntools, upacket2010, urandom2010, utabletools,
ushowprogress, dialogs,  variants, DB, ubase,
udaddmhs, udatamodule, udirectorytools, uvariables,
ufinder01, udynpattools, udataiotools, utspstatstools,
umpptsp, umhs, ufiletools, ubpfunctions, uforalltsps,
usearchparameters, ubasestats, uspecialcounters,
utspstats, uprojecttools, urawdata, forms, udynlists;



(*
  function ExecSearch( rand : boolean; randtype, loopno : integer  ): boolean;
  var i, j, k, q : integer;
  begin
  result := false;
  try
    try

      with fshowprogress do
      begin
       with label1 do
       begin
        if not rand
         then Caption := currentdataname + ': T-Pattern Detection - Real Data'
         else caption := currentdataname + ': T-Pattern Detection - Randomized Data';
       end;
       progressbar2.visible := rand;
       label4.hide;
       if rand then label4.show;
      end;

      if stopprocessing then
      begin
        Showmessage('Processing Stoped By User');
        exit;
      end;

      randomdata := rand;

      if rand then
      begin

        if randtype = 1 then
         if ( Tdatatype = 'tstring' ) then
          if not TstringRandomize then
          begin
           showmessage('TstringRandomize error');
           exit;
          end;

        if ( tdatatype <> 'tstring' ) then
        begin;
          if not Reset2RawData then exit;

          if not RandomizeMT2015 ( randtype ) then exit;
        end;
      end;

      if assigned( vmhs ) then freeandnil( vmhs );
      vmhs := Tmhs.create;

      if nprim <> eventtypelist.count then
      begin
        showmessage('ExecSearch:  nprim <> eventtypelist.count');
        exit;
      end;

      if Detector then // T-pattern search is done here
      begin

          {if currentsearchparameters[ ipacketsigncrit ] > 0 then
           if not FindAllPackets then exit;}

          if not rand then
          begin

           // if not OutGeneratedData( currentdataname, true ) then exit;

            if not opentable( dm.MHStable, addbackslashs( projectpath ) + SysDirName, 'mhstable' ) then exit;

           //if not MHSstats2Base then exit;

            if currsearchparam[ ipacketsigncrit ] > 0 then
              if not PacketInfoToBASE( currentdataname ) then exit;

            if not PatUpDateVvtCounts( currentdataname ) then exit;

         end;

         if rand then
         begin

           if not resetallokpatterns then exit;

           q := randtype;
           if q = 4 then q := 1;
           if not MhsOutDat( dm.mhsrandomtable, currentdataname, q {randtype}, loopno, '' ) then exit;
           if not WriteDoubleSeriesTable( dm.randomdoubleseriestable, currentdataname, q {randtype}, loopno ) then exit;
         end;

      end;

      finally
       // if assigned( vfinder01 ) then freeandnil( vfinder01 );

      end;
  except
   exit
  end;

result := true;
end;
*)

(*
  function ExecRandom2010 : boolean;
  var j, jxx, i, k, nruns, i1, i2 : integer; searchok, writeok : boolean; w : string;
  begin
  result := true;

  finalize( rannextinarr );

  if nprim <> eventtypelist.count then
      begin
        showmessage('ExecRandom2010:  nprim <> eventtypelist.count');
        exit;
      end;


  if currsearchparam[ irandomtype ] < 1 then exit;

  result := false;
  try

    if stopprocessing then
    begin
      Showmessage('Processing Stoped By User');
      exit;
    end;

    on_random := true;

    if not deletefilteredrecords( dm.mhsrandomtable, 'dataname', currentdataname ) then exit;
   // if not deletefilteredrecords( dm.randomdoubleseriestable, 'dataname', currentdataname ) then exit;

    with fshowprogress do
    begin
     caption   := currentdataname + ' T-pattern Detection - Randomized Data';

     label1.show;
     label4.show;
     label4.caption   := 'Random Runs';
     progressBar2.max := progressBar1.min +1;
     progressBar2.min := 1;
     progressBar2.position := 1;
     progressBar2.max := currsearchparam[ iRandomRuns ];
     progressbar2.show;

     show;
    end;
    application.processmessages;

    nruns := currsearchparam[ iRandomRuns ];

    i2 := 2;
    i1 := 1;
    if currsearchparam[ irandomtype ] = 4 then
    begin
       i1 := 4;
       i2 := 4;
    end;
    for j := i2 downto i1 do
      if ( j = currsearchparam[ irandomtype ] ) or ( currsearchparam[ irandomtype ] = 3 )
        or ( currsearchparam[ irandomtype ] = 4 ) then
      begin

        with fshowprogress do
        begin
         case j of
           1 : label2.caption := 'Shuffle Each Series';
           2 : label2.caption := 'Rotate Each Series';
           4 : label2.caption := 'Shuffle Positions';
         end;
         {if j = 2
          then label2.caption := 'Rotation'
          else label2.caption := 'Shuffling'}
        end;

        for i := 1 to nruns do
        begin

           fshowprogress.progressBar2.Position := i;

           if stopprocessing then
           begin
             result := true;
             showmessage('Processing Stoped By The User');
             exit;
           end;

           k := currsearchparam[ iRandomRuns ] ;
           w := inttostr( i ) + ' / ' + inttostr( k );
           { with fshowprogress.Label2 do
              if j = 1
               then Caption := 'Shuffled Data: ' + w
               else Caption := 'Rotated Data:  ' + w;}

           application.ProcessMessages;
           jxx := j;
           if ( currsearchparam[ irandomtype ] = 4 ) then jxx := 4;
           if not ExecSearch( true, jxx, i ) then exit;

           {randomizeddata := true;
           if not FindAllPackets then exit; }

         end;

       end;

    // if not CopyIntegerDynArr( ytimes, xtimes ) then exit;
    // if not reset2rawdata then exit;
    // if not ingenerateddata( currentdataname ) then exit;

  except
   exit
  end;
  result := true
  end;
*)

function deleteassociatesfile( dn : string ): boolean;
var olddir : string;
begin
result := false;
try

   olddir := getcurrentdir;
   if SetSysDir then
   begin
    if fileexists( changefileext( dn, '.acs' ) )
     then deletefile( changefileext( dn, '.acs' ) );
   end;
   setcurrentdir( olddir );

except
 showmessage('Error deleting associates file');
 exit
end;
result := true;
end;

(*
  function NewSearchPatterns( dn : string ) : boolean;
  var i, j :integer;
  begin
  result := false;
  try

    readpatterns := false;
    if not InRawAndPatternDat( dn ) then exit;

    if not DeleteDerivedPatData( dn ) then exit;

    fshowprogress.Label2.Caption := 'Real Data (not randomized)';

    if currsearchparam[ irandomtype ] > 0 then
    begin
     if not ExecRandom2010 then exit;
    end;

    if not NewClearTspStats2Base then exit;

    if not Execsearch( false, 0, 0 ) then exit;

  except
   exit
  end;
  result := true;
  end;
*)


(*
  function Search2010 : boolean;
  var i, j :integer;
  begin
  result := false;
  try

    if not ClearBasePatResults then exit;

    SetSearchEndTime('SearchStart');

    if not SearchParamTable2Arr( currsearchparam ) then exit;

   // if not NewClearTspStats2Base then exit;

    if not DeleteDerivedPatData( currentdataname ) then exit;

  //showmessage( inttostr( eventtypelist.Count ));

    if not Execsearch( false, 0, 0 ) then exit;

    if not PatDnameCalcStoreStats( currentdataname, true ) then exit;

    SetSearchEndTime('SearchEnds');

  except
   exit
  end;
  result := true;
  end;
*)


(*
  function SearchInList( list : Tstrings ) : boolean;
  var i, j : integer; dummy, olddir : string;
  begin
  result := false;
  try

   if list.count < 1 then exit;

   finalize( realdatafre );

   for i := 0 to list.count-1 do
   begin

     currentdataname := list[ i ];
     dummy := currentdataname;

     if not deleteassociatesfile( currentdataname ) then exit;

     if assigned( vmhs ) then freeandnil(vmhs);
     vmhs := tmhs.create;
     readpatterns := false;

     if InRawAndPatternDat( currentdataname ) then
      if dm.BaseTable.locate( 'DATANAME', currentdataname, [loCaseInSensitive]) then
        if not NewSearchPatterns( dummy ) then exit;

   end;
  except
   exit;
  end;
   result := true;
  end;
*)

{function SearchInAllTsps09: boolean;
begin
result := false;
try

 if not ForEachLine( patsearcharr, false, false, false, false, false, true ) then exit;

except
 exit
end;
result := true;
end;}

initialization

 finalize( patsearcharr );
 setlength( patsearcharr, 1 );
// patsearcharr[0] := newsearchpatterns;

 FormatSettings := TFormatSettings.Create;
 FormatSettings.DateSeparator := '/';
 FormatSettings.ShortDateFormat := 'dd/mm/yyyy hh:mm:ss';

finalization

 finalize( patsearcharr );

end.
