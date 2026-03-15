unit uforalltsps;
// independent

interface

uses types, utypes, variants;

 function zerofunction : boolean;

 function ForAllRawBool( sometspprocedure : TFuncBoolNoParam; disabcontr : boolean ) : boolean;

 function ForEachLine( funcarr : Tfilefunctionarray; currentlineonly, readdata, {readpatterns,} selectedonly, writeraw, writegenerated : boolean ): boolean;

 function IntArrForAllTsps( sometspprocedure : Tdynintarrfunction; intarr : Tintegerdynarray; savenewtsp, disabcontr, readpats : boolean ) : boolean;

 function NoParamForAllTsps( sometspprocedure : TFuncBoolNoParam; savenewtsp, disabcontr : boolean ) : boolean;

 function ForAllSelectedIds( someprocedure : TfuncOneInt ) : integer;

 //function FSelectedIds( f : TdoubleFuncDynArr ) : double; implementation to be made

 procedure ForAllTsps( sometspprocedure : TsomeFunction; somepatternproc : TfuncOneInt; savenewtsp : boolean  );

 function ForAllTspsBool( sometspprocedure : TFuncBoolNoParam; savenewtsp, disabcontr : boolean ) : boolean;

 function ForAllBaseBool( sometspprocedure : TFuncBoolNoParam; selectdata : byte; save : boolean; indatatypes : integer ) : boolean;

// function ExecAllSearches2011( selectdata : byte ) : boolean;

implementation
uses dialogs, urdt, urawdata, ushowprogress, udaddmhs, udataiotools, utruth, uvariables, ufsampleselection, idglobal, ubasestats,
 db, udatamodule, Forms, Controls, ufmemorycheck, uzzz2D, udyntools, udynstats, udynlists, utabletools,
 SysUtils, umhs, umhstools, utspstats, utspstatstools, usearch, upacket2010, usearchparameters, urandrealstats;

function zerofunction : boolean;
begin
  result := false;
end;


(*
  function ExecAllSearches2011( selectdata : byte ) : boolean;
  var rawdataread : boolean; qx : Tvariantdynarray; lastsigncrit : extended;
  bm : tbookmark;
  begin
  result := false;
  try

  // fshowprogress.hide;  //showprog off

     //---------------------
        if nprim <> eventtypelist.count then
             begin
               showmessage('ExecAllSearches2011:  nprim <> eventtypelist.count');
               exit;
             end;
     //-----------------------


    if not SearchParamTable2Arr( qx ) then exit;

    lastsigncrit := qx[ 2 ];

    if selectdata = 2 then
    with dm do
    begin
      randomdoubleseriestable.emptytable;
      mhsrandomtable.emptytable;
    end;

    with dm.basetable do
    begin

        if not Active then exit;
        if isempty    then exit;

        bm := getbookmark;

        if selectdata = 2 then first;

        {with fshowprogress.ProgressBar2 do
        begin
         min := 0;
         max := recordcount;
         min := recno-1;
         Position := recno;
        end;}

        while not eof do
        begin

          // fmemorycheck.showmodal;

           currentdataname := dm.BaseTable.fieldbyname('dataname').asstring;
           if currentdataname = '' then exit;

           if not SearchParamTable2Arr( qx ) then exit;

           with fshowprogress do
           begin
            label1.caption := currentdataname;
            label1.show;
           end;

           rawdataread := false;

           if currsearchparam[ icritinttype ] < 4 then // tpattern detection
           begin
             readpatterns := false;
             DeleteFilteredRecords( dm.MHSRandomTable, 'dataname', currentdataname );
             if not InRawAndPatternDat( currentdataname ) then exit;
             rawdataread := true;

             if not search2010 then exit;

             //showmessage( inttostr( eventtypelist.Count ));

             if not UpDateMHSselection( dm.mhstable, currentdataname, true ) then exit;
             if not PatDnameCalcStoreStats( currentdataname, true ) then exit;
           end;

           if currsearchparam[ ipacketbasetype ] < 3 then // tpacket detection
           begin
            readpatterns := true;
            if not InRawAndPatternDat( currentdataname ) then exit;
            rawdataread := true;

            if not FindAllPackets then exit;

            if not UpDateMHSselection( dm.mhstable, currentdataname, true ) then exit; // ??
            if not PatDnameCalcStoreStats( currentdataname, true ) then exit;
           end;

           if currsearchparam[ irandomtype ] > 0 then // random tpattern detection
           begin
             readpatterns := false;

             //---------------------
             if nprim <> eventtypelist.count then
                  begin
                    showmessage('ExecAllSearches2011:  nprim <> eventtypelist.count');
                    exit;
                  end;
             //-----------------------

             fshowprogress.hide;

             if not rawdataread then
             begin
              if not InRawAndPatternDat( currentdataname ) then exit;
              rawdataread := true;
             end;
             if not execrandom2010 then exit;


            { if not dm.CreateRandomRealStatsTable then exit;

             if not WriteRandomRealStatsTable( 'length' ) then exit;
             if not WriteRandomRealStatsTable( 'level' ) then exit;
             if not WriteRandomRealStatsTable( 'N' ) then exit;

             dm.RandomRealStatsTable.Close;

             if not Dat2DelimFile( dm.RandomRealStatsTable, tab, true, addbackslashs( projectpath ) + 'Randrealstatstable.txt' ) then exit;
             }

           end;

           if selectdata = 0 then
           begin
            result := true;
            exit;
           end;

          next;
      end;
   //   gotobookmark( bm );
    end;
  except
   exit
  end;
  result := true;
  end;
*)

function ForAllBaseBool( sometspprocedure : TFuncBoolNoParam; selectdata : byte; save : boolean; indatatypes : integer ) : boolean;
begin
result := false;
try

  with dm.basetable do
  begin

      if not Active then exit;
      if isempty    then exit;

      if selectdata = 2 then first;

    try

      //disablecontrols;

      with fshowprogress.ProgressBar2 do
      begin
       min := recno-1;
       max := recordcount;
       Position := recno;
      end;

      while not eof do
      begin

         currentdataname := dm.BaseTable.fieldbyname('dataname').asstring;
         if currentdataname = '' then exit;

         with fshowprogress do
         with ProgressBar2 do
         begin
          label1.caption := currentdataname;
          Position := recno;
          application.ProcessMessages;
          label4.Caption := 'File ' + inttostr( recno ) + '/' + inttostr( recordcount );
         end;

         case indatatypes of

          0 : begin //raw data only
               readpatterns := false;
 //              if not InRawAndPatternDat( currentdataname ) then exit;
              end;

          1 : begin // mhs only
               if not mhsindat( currentdataname ) then exit;
              end;

          2 : begin // mhs only
              // if not ingenerateddata( currentdataname ) then exit;
              end;

          3 : begin // both raw and generated data
               readpatterns := true;
 //              if not InRawAndPatternDat( currentdataname ) then exit;
              end;

         end;

         if not sometspprocedure then exit;

         case indatatypes of

          {0 : begin //raw data only
               if nnodes > nprim then
                if not outgenerateddata( currentdataname, true ) then exit;
              end;}

          1 or 2 or 3 : begin // generated data or both raw dna generated data
                    if nnodes > nprim then
                     if not UpDateMHSselection( dm.mhstable, currentdataname, true ) then exit;
                   end;

         end;

         if save then
         begin
          if not ClearBasePatStats( currentdataname, false ) then exit;
          if not PatStats2Base( currentdataname, true ) then exit;
         end;

         if selectdata = 0 then
         begin
          result := true;
          exit;
         end;
         
         next;
      end;
    finally
      //enablecontrols;
    end;
  end;
except
 exit
end;
result := true;
end;

function ForEachLine( funcarr : Tfilefunctionarray; currentlineonly, readdata, {readpatterns,} selectedonly, writeraw, writegenerated : boolean ): boolean;
var i : integer;
begin
result := false;
try

 with dm.basetable do
 try

   if not active then exit;

   disablecontrols;

   if not currentlineonly then first;

   with fshowprogress do
   begin
      progressbar2.position := 0;
      progressbar2.max := recordcount;
   end;

   while not eof do
   begin

     fshowprogress.progressbar2.position := recno;

     currentdataname := fieldbyname('dataname').AsString;

     fshowprogress.label1.caption := 'Dataname = ' + currentdataname;

     readpatterns := true;

     if ( not selectedonly ) then
     begin

       fshowprogress.label1.Caption := currentdataname;

       if readdata then
        //InRawAndPatternDat( currentdataname );

       for i := 0 to high( funcarr ) do
       begin
         funcarr[i]( currentdataname );
       end;

       if writeraw then
        if not Sample2RDT( currentdataname, true ) then exit;

      { if writegenerated then
        if not outgenerateddata( currentdataname, true ) then exit; }

     end;

     if currentlineonly then
     begin
      result := true;
      exit;
     end;

     next;
   end;

   finally

      if not currentlineonly then
   //    InRawAndPatternDat( currentdataname );

      enablecontrols;

      fshowprogress.hide;

  end;
except
 exit
end;
result := true;
end;

function ForAllSelectedIds( someprocedure : TfuncOneInt ) : integer;
var i : integer ;
begin
result := 0;
try
   for i := 1 to nnodes do
    if IsSelected( i ) then
      someprocedure( i );
except
  result := 99
end;
end;

procedure ForAllTsps( sometspprocedure : TsomeFunction; somepatternproc : TfuncOneInt; savenewtsp : boolean );
var saveplace : Tbookmark; s : string; i, nfiles : integer;
begin
if not dm.basetable.Active then exit;
if dm.basetable.isempty then exit;

try
 screen.cursor := crhourglass;
 with dm.basetable do
 begin
  saveplace := getbookmark;
  disablecontrols;
  first;
  nfiles := RecordCount;
  i := 0;
  while not eof do
  begin
   inc( i );
   readpatterns := true;
   s := fields[0].AsString;
 //  if not InRawAndPatternDat( s ) then exit;

   sometspprocedure( somepatternproc );

   if savenewtsp then
   begin
  //  outtspdat( s );
    readpatterns := true;
 //   InRawAndPatternDat( s );
   end;

   next;

   //StatuslineText( 2, inttostr( round(( i / nfiles ) * 100. )) +  '%' );
   //mainform.StatusLine.panels[2].Text := inttostr( round(( i / nfiles ) * 100. )) +  '%';
   application.ProcessMessages;
  end;
  if not isempty then
   gotobookmark( saveplace );
  enablecontrols;
 end;
 finally
  screen.Cursor := crdefault;
end;
end;

function IntArrForAllTsps( sometspprocedure : Tdynintarrfunction; intarr : Tintegerdynarray; savenewtsp, disabcontr, readpats: boolean ) : boolean;
var saveplace : Tbookmark; s : string; i, nfiles : integer;
begin
result := true;
if not dm.basetable.Active then exit;
if dm.basetable.isempty then exit;

result := false;
try
try
 screen.cursor := crhourglass;
 with dm.basetable do
 begin
  saveplace := getbookmark;
  if disabcontr then disablecontrols;
  first;
  nfiles := RecordCount;
  i := 0;
  while i < nfiles do
  begin
   inc( i );
   if assigned( vmhs ) then freeandnil( vmhs );

   if stopprocessing then exit;

   vmhs := TMhs.create;
   readpatterns := readpats;
   s := fields[0].AsString;

   //StatuslineText( 0, s );
   application.ProcessMessages;

 //  InRawAndPatternDat( s );

   sometspprocedure( intarr );

   if savenewtsp then
   begin
 //   outtsp( s );
    freeandnil( vmhs );
    vmhs := TMhs.create;
    readpatterns := true;
 //   InRawAndPatternDat( s );
   end;

   next;

   //StatuslineText( 2, inttostr( round(( i / nfiles ) * 100. )) +  '%' );
   application.ProcessMessages;
  end;
  if not isempty then
   gotobookmark( saveplace );
  if disabcontr then enablecontrols;
 end;
except
 exit
end;
 finally
  screen.Cursor := crdefault;
end;
result := true;
end;

function NoParamForAllTsps( sometspprocedure : TFuncBoolNoParam; savenewtsp, disabcontr : boolean ) : boolean;
var saveplace : Tbookmark;
begin
result := true;
if not dm.basetable.Active then exit;
if dm.basetable.isempty then exit;

result := false;
try
try
 screen.cursor := crhourglass;
 with dm.basetable do
 begin
  saveplace := getbookmark;
  if disabcontr then disablecontrols;
  first;
  while not eof do
  begin
   if assigned( vmhs ) then freeandnil( vmhs );

   if stopprocessing then exit;

   vmhs := tmhs.create;
   readpatterns := true;

   //StatuslineText( 0, s );
   application.ProcessMessages;

 //  InRawAndPatternDat( s );

   sometspprocedure;

   if savenewtsp then
   begin
//    outtsp( s );
    freeandnil( vmhs );
    vmhs := tmhs.create;
    readpatterns := true;
//    InRawAndPatternDat( s );
   end;

   next;

   //StatuslineText( 2, inttostr( round(( i / nfiles ) * 100. )) +  '%' );
   application.ProcessMessages;
  end;
  if not isempty then
   gotobookmark( saveplace );
  if disabcontr then enablecontrols;
 end;
except
 exit
end;
 finally
  screen.Cursor := crdefault;
end;
result := true;
end;



function ForAllTspsBool( sometspprocedure : TFuncBoolNoParam; savenewtsp, disabcontr : boolean ) : boolean;
var saveplace : Tbookmark;
begin

result := false;

try

  if not dm.basetable.Active then exit;
  if dm.basetable.isempty then exit;

  try

     screen.cursor := crhourglass;

     with dm.basetable do
     begin

      saveplace := getbookmark;
      if disabcontr then disablecontrols;
      first;
      while not eof do
      begin

         readpatterns := true;
  //       InRawAndPatternDat( s );

         if not sometspprocedure then exit;

         if savenewtsp then
         begin
   //       outtspdat( s );
          freeandnil( vmhs );
          vmhs := tmhs.create;
          readpatterns := true;
  //        InRawAndPatternDat( s );
         end;

         next;

         //StatuslineText( 2, inttostr( round(( i / nfiles ) * 100. )) +  '%' );
         //mainform.StatusLine.panels[2].Text := inttostr( round(( i / nfiles ) * 100. )) +  '%';
         application.ProcessMessages;

      end;
      if not isempty then
       gotobookmark( saveplace );

      if disabcontr then enablecontrols;

     end;

   finally

    screen.Cursor := crdefault;

  end;

except
 exit
end;

result := true;

end;


function ForAllRawBool( sometspprocedure : TFuncBoolNoParam; disabcontr : boolean ) : boolean;
var saveplace : Tbookmark;
begin

result := false;

try

  if not dm.basetable.Active then exit;
  if dm.basetable.isempty then exit;

  try

     screen.cursor := crhourglass;

     with dm.basetable do
     begin

      saveplace := getbookmark;
      if disabcontr then disablecontrols;
      first;
      while not eof do
      begin

         currentdataname := fieldbyname('dataname').AsString;
         readpatterns := false;
       //  s := fields[0].AsString;
    //     InRawAndPatternDat( currentdataname );

         if not sometspprocedure then exit;

         next;

      end;

      if not isempty then
       gotobookmark( saveplace );

      currentdataname := fieldbyname('dataname').AsString;
      readpatterns    := true;
   //   InRawAndPatternDat( currentdataname );

      if disabcontr then enablecontrols;

     end;

   finally

    screen.Cursor := crdefault;

  end;

except
 exit
end;

result := true;

end;



end.
