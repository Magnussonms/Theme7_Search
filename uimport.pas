unit uimport;

interface

uses classes {ularrtools , XLSMini, XLSUtilsMini, CellMini};

//function ImportRawDataFiles( list : tstrings; xdelim : string  ) : boolean;

implementation
uses umystatsandstrings, udstring, udyntools, udynlists, umodifiedtime, ufileetcounts, usearchparameters, udataiotools, uvariables, uvvttools,
ufiletools, udirectorytools, uexcelread, ueventtools, variants, ufile2doublearr,utypes,
uetcounts, upromeminifile, idglobal, {uergin, }uodf2larr, SysUtils, umhs, ushowprogress,
uproject, udatamodule, Forms, utabletools, urdtlarrtools, udaddmhs,
Controls, DB, dialogs, urdt, ucnf, ubase, ufasta, urdtdynarr, uvarioustools;

var difnlist : Tstringlist;

(*
  function ImportRawDataFiles( list : tstrings; xdelim : string ) : boolean;
  var i, j, kk, k, iz, lasttime, ndel : integer;  {path,} dname, ext, filename, s : string;
  delim : string; dnlist, templist, xlist, outlist : tstringlist;
  begin
  result := false;
  try
   try

    Lasttime := -1;
    if list.count < 1 then exit;

    dnlist := tstringlist.Create;
    dnlist.Assign( list );
    dnlist.sort;

    finalize( dynrdt );

    xlist   := tstringlist.Create;
    outlist := tstringlist.Create;

    with fshowprogress do
    begin
      label2.show;
      label3.show;
      progressbar2.show;
      progressbar2.min := 1;
      progressbar2.max := dnlist.count;
    end;

    fshowprogress.show;

    dm.BaseTable.IndexFieldNames := 'dataname';
    for i := 0 to dnlist.count-1 do
    if dnlist[ i ] <> '' then
    begin

     //showmessage( dnlist[ i ] );

       filename := expandfilename( dnlist[i] );
       //path     := extractfilepath( filename );
       ext      := lowercase( justextensionS( dnlist[i] ));
       dname    := justnameS( lowercase( extractfilename( filename ) ));

       with fshowprogress do
       begin
        label2.Caption := 'Current file: ' + dname;
        label3.Caption := 'File ' + inttostr( i+1 ) + '/' + inttostr( dnlist.count );
        label2.show;
        label3.show;
        progressbar2.position := i+1;
        application.ProcessMessages;
       end;

       fshowprogress.show;

       if not RemoveDataNameFromProject( dname ) then
             begin
               showmessage('Operation failed');
               exit;
             end;

       dm.basetable.appendrecord( [ dname ] );
       if not DefaultSearchParam2Table then exit;

       //-------------------------------------------------
       if ext = 'txt' then
       begin
         xlist.loadfromfile( filename );

         for Iz := 0 to xlist.count-1 do
          xlist[ iz ] := trim( xlist[ iz ] );

         if not IsListThemeAlphaNumerical( justfilenames( filename ), xlist, outlist ) then
         begin
            outlist.savetofile( changefileext( filename, '.err' ));
            showmessage('Data format error: Illegal characters in data file ' + justfilenames( filename ));
            showmessage('See ' + changefileext( filename, '.err' ) + ' file skipped');
         end
         else if not DelimFile2FileLarr( filename, Tab, true ) then exit;

       end;

       {if ext = 'sdf' then
        if not DelimFile2FileLarr( filename, delim, false ) then exit;

       if ext = 'xls' then
        if not ExcelFile2FileLarr( filename ) then exit;  }

       if ext = 'csv' then
        if not DelimFile2FileLarr( filename, ';', true ) then exit;

       {if ext = 'fte' then
        if not FloatFile2FileLarr( filename, TAB, zcrit, true ) then exit; }

       if ext = 'tsp' then
       begin
        if not Tsp2FileLarr( filename ) then exit;
       end;

      { if ext = 'erg' then
       begin
          if assigned( vergin ) then freeandnil( vergin );
          vergin := Terg2tsp.create;
          if not vergin.Erg2FileLarr( filename ) then exit;
          if assigned( vergin ) then freeandnil( vergin );
       end; }

       {if ext = 'odf' then
       begin
         if not Odf2Larr( dname, lasttime+1, lasttime ) then exit;
         if not Larr2txt( filedynrdt, dname + '.txt' ) then exit;
       end;

       if ext = 'fa' then
       begin
        if not Fasta2Larr( filename, ';' ) then exit;
       end; }

       //if not RemoveStartTimeEndEvents then exit; //added and commented out 8.dec.2014 not tested

       if not PreProcessFileDynRdt( dname ) then exit;

       //Store FileDynRdt in RawDataTable
       if not Sample2RDT( dname, false ) then exit;

       if not CheckDoubleOccs( dname ) then exit;

       //Update counts and lists, for project and sample
  //     if not RDTSampleETlistAndCounts( dname ) then exit;

       if not PeriodsFromRDT then exit;

       if not UpEtCountsTable( dname ) then exit; //!!! Fundamental table; IDs assigned to file Event-Types

       with fshowprogress do
        with progressbar2 do
        begin
          label2.caption := 'Next creating index please wait..this may take a number of minutes for large data';
          position := progressbar2.max;
          application.ProcessMessages;
        end;

       if not AfterRawDataAdditionOrChange( dname ) then exit;

    end; // Next dataname

    if not FileETcountsTable2ProjecArrays then exit; // from FileETcountstable

    if not OldUpDateEventTypeTable then exit;   //back to old 17.11.2016
    if not EventTypeTable2Etcountarr then exit;

    for i := 0 to dnlist.count-1 do
      dnlist[ i ] := justnameS( lowercase( dnlist[ i ] ));

    fshowprogress.label2.caption := 'Creating data backup..please wait..';
    application.ProcessMessages;

    if not CreateRawDataBackUp then exit;

  finally
    if assigned( dynrdt ) then finalize( dynrdt );
    if assigned( filedynrdt )then finalize( filedynrdt );
    freeandnil( dnlist );
    fshowprogress.hide;
    dm.BaseTable.EnableControls;
  end;

  except
    exit
  end;
  result := true;
  end;

*)
end.

