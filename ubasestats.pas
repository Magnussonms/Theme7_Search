unit ubasestats;

interface

uses utypes, types, udsort, DB, {DBTables,} FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, Classes ;

function GetPrePostIdsOfTarget( pre : boolean; y : tintegerdynarray; targetid : integer; var x : Tintegerdynarray ): boolean;

function GetRetroPre( table : TFDTable; dname : string; targetid, critprocent : integer; before : boolean ): boolean;

function RawDnameCalcStoreStats( dname : string; getfieldlists : boolean ): boolean;

function RawCountETsandItemsIn( table : TFDTable ): boolean;

function CountItemsInPats( table : TFDTable ): boolean;

function StatsUpdateAfterSelection( k : integer; raw : boolean ): boolean;

function MHSstats2Base( dname : string ) : boolean;

function ClearBaseFieldsFrom( nameoffield : string ): boolean;

function ClearAllBaseRowsFrom( nameoffield : string ): boolean;

function ClearBasePatResults: boolean;

function CalcStoreBaseStats( kind : byte; raw : boolean ): boolean;
function PatDnameCalcStoreStats( dname : string; getfieldlists : boolean ): boolean;

implementation
uses ustats, dialogs, udatamodule, udirectorytools, SysUtils, udynlists, math, udstring,
 ubpfunctions, upacketfunctions, uvariables, ueventtools, urawdata, umhstools, utabletools, udmictoo,
ustringlist, utreetools;
var
    xpatcounts : tdoubledynarray;

    ndiff, monodiff, nmonodiff, interdiff, ninterdiff,
    blocksdiff, nblockoccs,
    cyclicaldiff, ncyclicaloccs,
    burstsdiff, nburstoccs,
    ghostcyclesdiff, nghostcycleoccs,
    packetsdiff, npacketoccs,
    posassociatesdiff,
    negassociatesdiff,
    nmarked, ncolored,
    hasburstsdiff, nhasburstoccs,
    hasloopdiff, nhasloopoccs : integer;
//    etcountids, etcountidoccs     : tintegerdynarray;
    itemcountids, itemcountidoccs : tintegerdynarray;
    wlist, qlist : tstringlist;
    etfieldslist, itemfieldlist : tstringlist;
    freqs : tintegerdynarray;

function StatsUpdateAfterSelection( k : integer; raw : boolean ): boolean;
begin
result := false;
try

 case k of

   0 : if not CalcStoreBaseStats( 0, raw ) then exit;

   1 : if not CalcStoreBaseStats( 2, raw ) then exit

 end;

except
 exit
end;
result := true;
end;

function StoreCounts : boolean;
begin
result := false;
try

  with dm.basetable do
  begin

      if not active then exit;

      edit;
      FieldByName('PatDiff').AsInteger          := length(xpatcounts);
      FieldByName('PatOccs').AsInteger          := ndiff;

      FieldByName('MonoDiff').AsInteger         := monodiff;
      FieldByName('MonoOccs').AsInteger         := nmonodiff;

      FieldByName('InterDiff').AsInteger        := interdiff;
      FieldByName('InterOccs').AsInteger        := ninterdiff;

      FieldByName('burstsdiff').AsInteger       := burstsdiff;
      FieldByName('nburstoccs').AsInteger       := nburstoccs;

      FieldByName( 'HasBursts').asinteger       := HasBurstsdiff;
      FieldByName( 'NhasburstOccs').asinteger   := NhasburstOccs;

      FieldByName( 'Hasloop').asinteger         := hasloopdiff;
      FieldByName( 'NhasloopOccs').asinteger    := NhasloopOccs;

      FieldByName( 'Blocks').asinteger          := blocksdiff;
      FieldByName( 'NblockOccs').asinteger      := NblockOccs;

    {  FieldByName( 'Cyclical').asinteger        := CyclicalDiff;
      FieldByName( 'NcyclicalOccs').asinteger   := NcyclicalOccs;

      FieldByName( 'GhostCycles').asinteger     := GhostCyclesdiff;
      FieldByName( 'NghostcycleOccs').asinteger := NghostcycleOccs;}

      FieldByName( 'PacketsDiff').AsInteger     := packetsdiff;
      FieldByName( 'npacketoccs').AsInteger     := npacketoccs;

      FieldByName( 'FileposAssociates').asinteger := posassociatesdiff;
      FieldByName( 'FilenegAssociates').asinteger := negassociatesdiff;

      FieldByName( 'Marked').asinteger          := nmarked;
      FieldByName( 'Colored').asinteger         := ncolored;

  end;
except
 exit
end;
result := true;
end;

function InitCounters: boolean;
begin
result := false;
try

  ndiff       := 0;
  monodiff    := 0;
  nmonodiff   := 0;

  interdiff  := 0;
  ninterdiff := 0;

  burstsdiff := 0;
  nburstoccs := 0;

  HasBurstsdiff := 0;
  NhasburstOccs := 0;

  hasloopdiff := 0;
  NhasloopOccs := 0;

  blocksdiff := 0;
  NblockOccs := 0;

  CyclicalDiff := 0;
  NcyclicalOccs := 0;

  GhostCyclesdiff := 0;
  NghostcycleOccs := 0;

  packetsdiff := 0;
  npacketoccs := 0;

  posAssociatesDiff := 0;
  negAssociatesDiff := 0;

  nmarked := 0;
  ncolored := 0;


except
 exit
end;
result := true;
end;

function MHSstats2Base( dname : string ) : boolean;
var nnx, i : integer; xmean, xstd : extended; newdir, olddir : string;
poslist, neglist : tstringlist;
begin
result := false;
try
 try

  if not initcounters then exit;

  if not StoreCounts then exit;

  poslist := tstringlist.Create;
  neglist := tstringlist.Create;

  if not GetMHSassociates( dname, dm.mhstable, poslist, neglist ) then exit;

  posAssociatesDiff := poslist.count;
  negAssociatesDiff := neglist.count;

  with dm.mhstable do
  begin

       if not active then exit;

       if dname <> '' then
       begin
         filtered := false;
         filter := 'Dataname = ' + quotedstr( dname );
         filtered := true;
       end;

       for i := 0 to paranameslist.Count-1 do
       begin

          first;
          finalize( xpatcounts );

          while not eof do
          begin
           if fieldbyname('selected').asboolean then
           begin

              nnx := fieldbyname('n').AsInteger;
              if fieldbyname('ninselectedsamples').AsInteger > -1
               then nnx := fieldbyname('ninselectedsamples').AsInteger;

              if not (paranameslist[i] = 'n')
               then AddDouble( xpatcounts, fieldbyname( paranameslist[i] ).Asfloat );

               if paranameslist[i] = 'n' then
               begin

                  AddDouble( xpatcounts, nnx );

                  inc( ndiff, nnx );

                 { if fieldbyname( 'nactors' ).AsInteger <= 0 then
                   showmessage( inttostr( fieldbyname( 'nactors' ).AsInteger )); }

                  if fieldbyname( 'nactors' ).AsInteger = 1 then
                  begin
                   inc( monodiff );
                   inc( nmonodiff, nnx );
                  end;

                  if fieldbyname( 'nactors' ).AsInteger > 1 then
                  begin
                   inc( interdiff );
                   inc( ninterdiff, nnx );
                  end;

                  if i = 0 then
                  begin

                     edit;

                     if fieldbyname('hasloop').AsBoolean then
                     begin
                      inc( hasloopdiff );
                      inc( nhasloopoccs, nnx );
                     end;

                     if fieldbyname('block').AsBoolean then
                     begin
                      inc( blocksdiff );
                      inc( nblockoccs, nnx );
                     end;

                     if fieldbyname('packet').AsBoolean then
                     begin
                      inc( packetsdiff );
                      inc( npacketoccs, nnx );
                     end;

                     {if fieldbyname('isposassociate').AsBoolean then
                     begin
                      inc( posassociatesdiff );
                     end;

                     if fieldbyname('isnegassociate').AsBoolean then
                     begin
                      inc( negassociatesdiff );
                     end; }

                     if fieldbyname('burst').AsBoolean then
                     begin
                      inc( burstsdiff );
                      inc( nburstoccs, nnx );
                     end;

                     if fieldbyname('pathasbursts').AsBoolean then
                     begin
                      inc( hasburstsdiff );
                      inc( nhasburstoccs, nnx );
                     end;

                     if fieldbyname('cyclical').AsBoolean then
                     begin
                      inc( cyclicaldiff );
                      inc( ncyclicaloccs, nnx );
                     end;

                     if fieldbyname('ghostcycle').AsBoolean then
                     begin
                      inc( ghostcyclesdiff );
                      inc( nghostcycleoccs, nnx );
                     end;

                     if fieldbyname('marked').AsBoolean then
                     begin
                      inc( nmarked );
                     end;

                     if fieldbyname('nodecolor').asinteger <> 0 then
                     begin
                      inc( ncolored );
                     end;

                 end;
               end;
            end;

           next;
         end;

        if length( xpatcounts ) > 0 then
         with dm.basetable do
         begin
           mymeanandstddev( xpatcounts, xmean, xstd );
           edit;
           FieldByName( paranameslist[i] + '_mean').AsFloat   := xmean;
    //       FieldByName( paranameslist[i] + '_median').AsFloat := median(xpatcounts);  // Berlin
    //       FieldByName( paranameslist[i] + '_mode').AsFloat   := mode(xpatcounts);
           FieldByName( paranameslist[i] + '_std').AsFloat    := xstd;
           FieldByName( paranameslist[i] + '_min').AsFloat    := minvalue( xpatcounts );
           FieldByName( paranameslist[i] + '_max').AsFloat    := maxvalue( xpatcounts );
         end;
       end;

    filtered := false;

  end;

  if not StoreCounts then exit;
  
 finally

  freeandnil( poslist );
  freeandnil( neglist );
  
 end;

except
 exit
end;
result := true;
end;

function Counts2TAble( table : TFDTable; dnam : string; inlist : tstrings; countarx : tintegerdynarray ): boolean;
var i : integer;
begin
result := false;
try

  with table do
  begin

    if not active then exit;

    if locate( 'dataname', dnam, [ locaseinsensitive ] ) then
    begin
      edit;
      try
        for i := 0 to high( countarx ) do
         fieldbyname( inlist[ i+1 ] ).asinteger := countarx[ i ]
      except
       showmessage('case 1: inlst.count=' + inttostr( inlist.Count ) + '   length(countarr)=' + inttostr( length(countarx)));
      end
     end
     else
     begin
      try
       append;
       fieldbyname('dataname').asstring := dnam;
       for i := 0 to high( countarx ) do
        fieldbyname( inlist[ i+1 ] ).asinteger := countarx[ i ];
      except
       showmessage('case 2');
      end

     end;

     if state in [ dsedit, dsinsert ] then
     begin
       post;
       edit;
     end;

  end;
except
 exit
end;
result := true;
end;

function InitCounts : boolean;
var i, j :integer;
begin
result := false;
try

// Initialize the ET count arrays
//  finalize( etcountids );
//  finalize( etcountidoccs );
//  setlength( etcountids,    projecteventtypes.count );
//  setlength( etcountidoccs, projecteventtypes.count );

{  for i := 0 to projecteventtypes.Count - 1 do
  begin
   etcountids[    i ] := 0;
   etcountidoccs[ i ] := 0;
  end; }

// Initialize the Item count arrays

  finalize( itemcountids );
  finalize( itemcountidoccs );
  setlength( itemcountids,    projectitems.count );
  setlength( itemcountidoccs, projectitems.count );

  for i := 0 to projectitems.Count - 1 do
  begin
   itemcountids[    i ] := 0;
   itemcountidoccs[ i ] := 0;
  end;

except
 exit
end;
result := true;
end;

function IncETCounts( s : string; n : integer ) : boolean;
var i, j :integer;
begin
result := false;
try

{  i := etfieldslist.indexof( s );

  if not inrange( i-1, 0, high( etcountids )) then
  begin
   showmessage( 'IncCounts: not inrange ' + inttostr( i-1 ) + '  0 to ' + inttostr( high( etcountids ))  );
   exit;
  end;

  inc( etcountids[ i - 1 ] );
  inc( etcountidoccs[ i - 1 ], n );
 }
except
 exit
end;
result := true;
end;

function IncItemCounts( zlist : tstrings; n : integer ) : boolean;
var i, j :integer;
begin
result := false;
try

  for j := 0 to zList.Count - 1 do
  begin

     zlist[ j ] := EventTypeNameToFieldName( zlist[ j ], '_' );

     i := itemfieldlist.indexof( zlist[ j ] );

     if not inrange( i - 1, 0, high( itemcountids ) )then
     begin
      showmessage( inttostr(i) + '   '  + wlist[ j ] );
      exit;
     end;

     inc( itemcountids[ i - 1 ] );
     inc( itemcountidoccs[ i - 1], n );

  end;

except
showmessage('IncCounts: error1');
 exit
end;
result := true;
end;

{
function IncCounts( s : string; n : integer ) : boolean;
var i, j :integer;
begin
result := false;
try

  i := etfieldslist.indexof( s );

  if not inrange( i-1, 0, high( etcountids )) then
  begin
    showmessage( 'IncCounts: ' + 'not inrange( i-1, 0, high( etcountids ))'  );
   exit;
  end;

  inc( etcountids[ i - 1 ] );
  inc( etcountidoccs[ i - 1 ], n );

  string2list( s, '_', wlist, false );

  for j := 0 to wList.Count - 1 do
  begin

   wlist[ j ] := EventTypeNameToFieldName( wlist[ j ] );

   i := itemfieldlist.indexof( wlist[ j ] );

   if not inrange( i - 1, 0, high( itemcountids) )then
   begin
    showmessage( inttostr(i) + '   '  + wlist[ j ] );
    exit;
   end;

   inc( itemcountids[ i - 1 ] );
   inc( itemcountidoccs[ i - 1], n );
  end;

except
showmessage('IncCounts: error1');
 exit
end;
result := true;
end;
}
function GetIdsOfId( id, nprim : integer; pairs : tdyndouble_series; var x : tintegerdynarray): boolean;
var i, idfirst : integer;  z : tintegerdynarray; finished : boolean;
begin
result := false;
try

  finalize( z );
  finalize( x );

  if id > nprim then
  begin
   addintifnew( x, pairs[ 0, id ] );
   addintifnew( x, pairs[ 1, id ] );
  end
  else addintifnew( x, id );

  i := 0;
  finished := false;
  if length( x ) > 1  then
  repeat
    while i <= high( x ) do
    begin
      if x[ i ] < 0 then X[ i ] := - X[ i ];
      if x[ i ] > nprim then
      begin
       addintifnew( z, x[ i ] );
       addintifnew( z, round( abs( pairs[ 0, x[ i ] ] )));
       addintifnew( z, round( abs( pairs[ 1, x[ i ] ] )) );
      end
      else addintifnew( z, x[ i ] );
     inc( i );
    end;
    if length( z ) = length( x )
     then finished := true
     else copylist2list( z, x );
  until finished;

except
 exit
end;
result := true;
end;

function Id1IsInId2( id1, id2, nprim : integer; pairs : tdyndouble_series ): boolean;
var x : tintegerdynarray;
begin
result := false;
try

  finalize( x );
  addint( x, id2 );

  if id2 > nprim then
   if not GetIdsofId( id2, nprim, pairs, x ) then exit;

  result := inlist( x, id1 );

except
 exit
end;
end;

function GetPrePostIdsOfTarget( pre : boolean; y : tintegerdynarray; targetid : integer; var x : Tintegerdynarray ): boolean;
var i, k, i1, i2 :integer; found : boolean;
// stores in x those ids that precede/follow the target id in the pattern ids list, y;
begin
result := false;
try

  k := indexinlist( y, targetid );

  if pre then
  begin
   i1 := 0;
   i2 := k-1
  end
  else
  begin
   i1 := k+1;
   i2 := high( y )
  end;

  finalize( x );

  if ( i1 >= 0 ) and ( i1 <= i2 ) then
   for i := i1 to i2 do
   begin
    found := false;
    FindIdInTree( bp[ y[ i ]], targetid, found );
    if not found then
     if not addint( x, y[ i ] ) then exit;
   end;

except
 exit
end;
result := true;
end;


function GetBeforeOrAfterIds( mhs : tdyndouble_series; targetid, critprocent : integer; before : boolean; var y : tintegerdynarray ): boolean;
var i, j :integer;  qq : boolean; x : tintegerdynarray;
begin
result := false;
try

  finalize( y );
  for i  := nprim+1 to high( mhs[ 0 ] ) do
  begin
      qq := true;
      if not GetIdsofId( i, nprim, mhs, x ) then exit;
      if inlist( x, targetid ) then
      begin
       if ( 100. * ( freqs[ targetid ] / freqs[ i ] ) >= critprocent ) then
        for j := 0 to high( x ) do
         if not Id1IsInId2( targetid, x[ j ], nprim, mhs ) then
          if x[ j ] = targetid then
            qq := false
           else
            if qq = before then
             if ( 100. * ( freqs[ targetid ] / freqs[ x[ j ] ] ) >= critprocent )
              then addintifnew( y, x[ j ] );
      end;
  end;

except
 exit
end;
result := true;
end;

function GetRetroPre( table : TFDTable; dname : string; targetid, critprocent : integer; before : boolean ): boolean;
var i, targetfreq : integer;  mhs : tdyndouble_series; y : tintegerdynarray;
  j: Integer; qq : boolean;
begin
result := false;
try

 // if not Initialize2SideDir( retropredir ) then exit;

  if not GetMHSfromFile( table, dname, mhs ) then exit;

  finalize(freqs );
  if not GetMhsIdsFreqs( dm.ETcountsTable, dname, freqs ) then exit;
  if not GetMhsIdsFreqs( dm.mhstable, dname, freqs ) then exit;

  if not GetBeforeOrAfterIds( mhs, targetid, critprocent, before, y ) then exit;

  if length( y ) = 0
  then showmessage('No such patterns or Event-Types Found')
  else
  with table do
  try
    filtered := false;
    filter   := 'dataname = ' + quotedstr( dname );
    filtered := true;
    first;
    while not eof do
    begin
      if fieldbyname('selected').asboolean then
      begin
        if ( not inlist( y, fieldbyname('id').asinteger )) then
        begin
          edit;
          fieldbyname('selected').asboolean := false;
        end;
      end;
      next;
    end;
   finally
     filtered := false;
   end;

except
 exit
end;
result := true;
end;

function NewRetroPre( table : TFDTable; dname : string; targetid, critprocent : integer; before : boolean ): boolean;
var i, targetfreq : integer;  mhs : tdyndouble_series; y : tintegerdynarray;
  j: Integer; qq : boolean;
begin
result := false;
try

 // if not Initialize2SideDir( retropredir ) then exit;

  if not GetMHSfromFile( table, dname, mhs ) then exit;

  finalize(freqs );
  if not GetMhsIdsFreqs( dm.ETcountsTable, dname, freqs ) then exit;
  if not GetMhsIdsFreqs( dm.mhstable, dname, freqs ) then exit;

  if not GetBeforeOrAfterIds( mhs, targetid, critprocent, before, y ) then exit;

  if length( y ) = 0
  then showmessage('No such patterns or Event-Types Found')
  else
  with table do
  try
    filtered := false;
    filter   := 'dataname = ' + quotedstr( dname );
    filtered := true;
    first;
    while not eof do
    begin
      if fieldbyname('selected').asboolean then
      begin
        if ( not inlist( y, fieldbyname('id').asinteger )) then
        begin
          edit;
          fieldbyname('selected').asboolean := false;
        end;
      end;
      next;
    end;
   finally
     filtered := false;
   end;

except
 exit
end;
result := true;
end;

function CountItemsInPats( table : TFDTable ): boolean;
var firstid, i, j :integer; s, dname : string;
w : tintpair; mhs : tdyndouble_series; x : tintegerdynarray;
begin
result := false;
try

  if not Initcounts then exit;

  dname := dm.basetable.fieldbyname('dataname').asstring;

  finalize( mhs );
  if not GetMHSfromFile( table, dname, mhs ) then exit;

  with table do
  begin
     if not active then exit;
     try

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;

        if not EventTypeListFromFileETcountsTable( eventtypelist, dname ) then exit;
        if not EventTypeList2FieldNames( eventtypelist, qlist ) then exit;

        first;
        firstid := fieldbyname('id').asinteger;

        while not eof do
        begin

          if fieldbyname('selected').asboolean then
          begin

             if not GetIdsOfId( fieldbyname('id').asinteger, firstid - 1, mhs, x ) then exit;

            // if not DiffItemsOfIdslist( x, firstid, wlist ) then exit;

            //if not IncItemCounts( wlist, fieldbyname('n').asinteger ) then exit;

          end;

         next;
        end;

     finally
       filtered := false;
     end;
  end;

except
 exit
end;
result := true;
end;

function RawCountETsandItemsIn( table : TFDTable ): boolean;
var idfile, firstid, i, j :integer; s : string;
begin
result := false;
try

  if not Initcounts then exit;

  with table do
  begin
     if not active then exit;
     try

        filtered := false;
        filter := 'dataname =' + quotedstr( dm.basetable.fieldbyname('dataname').asstring );
        filtered := true;

        first;
        while not eof do
        begin

//           if not IncETCounts( EventTypeNameToFieldName( fieldbyname('eventtype').asstring, '_' ), fieldbyname('n').asinteger ) then exit;

           string2list( fieldbyname('eventtype').asstring, ',', ylist, false );
           if not IncItemCounts( ylist, fieldbyname('n').asinteger ) then exit;

         next;
        end;

     finally
       filtered := false;
     end;
  end;

except
 exit
end;
result := true;
end;


function PatDnameCalcStoreStats( dname : string; getfieldlists : boolean ): boolean;
var i : integer;
begin
result := false;
try

 {  if not MHSstats2Base( dname ) then exit; // NB!

   if getfieldlists then
   begin
     dm.itemdiffpatstable.getfieldnames( itemfieldlist );
   end; }

//   if not CountItemsInPats( dm.mhstable ) then exit;

//   if not Counts2TAble( dm.itemdiffpatstable, dname, itemfieldlist, itemcountids ) then exit;
//   if not Counts2TAble( dm.itempatoccstable,  dname, itemfieldlist, itemcountidoccs  ) then exit;

except
 exit
end;
result := true;
end;

function RawDnameCalcStoreStats( dname : string; getfieldlists : boolean ): boolean;
var i, ix : integer;
begin
result := false;
try

 if getfieldlists then
 begin
  dm.itemrawdifftable.getfieldnames( itemfieldlist );
 end;

 if not RawCountETsandItemsIn( dm.ETcountsTable ) then exit;

 if not Counts2TAble( dm.itemrawdifftable, dname, itemfieldlist, itemcountids ) then exit;
 if not Counts2TAble( dm.itemrawoccstable, dname, itemfieldlist, itemcountidoccs  ) then exit;

except
 exit
end;
result := true;
end;

function CalcStoreBaseStats( kind : byte; raw : boolean ): boolean;
var i : integer; dnam : string; q : tbookmark;
begin
result := false;

try

//  dm.etdiffpatstable.getfieldnames( etfieldslist );
{  dm.itemdiffpatstable.getfieldnames( itemfieldlist );

  with dm.basetable do
  begin

     if (not active) then exit;

     if isempty then
     begin
      result:= true;
      exit;
     end;

     q := getbookmark;

     if kind > 1
       then first;

      while not eof do // going through basetable lines
      begin

         dnam := fieldbyname('dataname').asstring;

        if raw then
          if not RawDnameCalcStoreStats( dnam, false ) then exit;

         if not raw then
          if not PatDnameCalcStoreStats( dnam, false ) then exit;

         if kind = 0 then break;

        next;
      end;

      gotobookmark( q );

  end; }

except
 exit;
end;
result := true;
end;


function ClearBasePatResults: boolean;
var i, k :integer;
begin
result := false;
try

 k := basetablefieldnames.IndexOf( 'StatsUpDated' );

 with dm.BaseTable do
 begin

   try

      disablecontrols;

      edit;

      for i := k+1 to fieldCount - 1 do
      with fields[ i ] do
      begin
       if datatype = ftstring  then value := '';
       if datatype = ftfloat   then value := 0.0;
       if datatype = ftinteger then value := 0;
       if datatype = ftboolean then value := false;
      end;

   finally

     if state in [ dsedit ] then post;
     enablecontrols;

   end;

 end;

except
 exit
end;
result := true;
end;


function ClearBaseFieldsFrom( nameoffield : string ): boolean;
var i, k :integer;
begin
result := false;
try

 k := basetablefieldnames.IndexOf( nameoffield );

 with dm.BaseTable do
 begin
 try

  disablecontrols;

  edit;

  for i := k+1 to fieldCount - 1 do
  with fields[ i ] do
  begin
   if datatype = ftstring  then value := '';
   if datatype = ftfloat   then value := 0.0;
   if datatype = ftinteger then value := 0;
   if datatype = ftboolean then value := false;
  end;

 finally
   if state in [ dsedit ] then post;
   
   enablecontrols;
 end;

 end;

except
 exit
end;
result := true;
end;

function ClearAllBaseRowsFrom( nameoffield : string ): boolean;
var i, k :integer;
begin
result := false;
try
 try

 k := basetablefieldnames.IndexOf( nameoffield );

 with dm.BaseTable do
 begin

  disablecontrols;
  first;

  while not eof do
  begin

      if not ( state in [dsedit] )
       then edit;

      for i := k+1 to fieldCount - 1 do
      with fields[ i ] do
      begin
       if datatype = ftstring  then value := '';
       if datatype = ftfloat   then value := 0.0;
       if datatype = ftinteger then value := 0;
       if datatype = ftboolean then value := false;
      end;

    next;
  end;
 end;

 finally
   dm.BaseTable.enablecontrols;
 end;

except
 exit
end;
result := true;
end;

initialization

  wlist := tstringlist.create;
  qlist := tstringlist.create;

  etfieldslist := tstringlist.create;
  itemfieldlist := tstringlist.create;

finalization

 freeandnil ( wlist );
 freeandnil ( qlist );

 freeandnil ( etfieldslist );
 freeandnil ( itemfieldlist );

end.
