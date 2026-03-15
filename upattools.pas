unit upattools;
// independent

interface

uses uforalltsps, classes, utypes, types, math, vcltee.chart;

 function UpSummaryChart( chart : tchart ): boolean;

 function ResetAllOKPatterns : boolean;

 function redundElim2019 : boolean;

 function BurriedAinB( arows, brows : tmpp ): boolean;

// function GenPatternTables( index : integer; funcs : Tfilefunctionarray ): boolean;

// function TspToProjectEventTypeList( fname : string ): boolean;
 function TspToCommonEventTypeList( fname : string ): boolean;

// function UpProjectEventTypes : boolean;

 function UpProjectCommonEventTypes : boolean;
 function UpProjectProcentCommonEventTypes( xprocent : integer ) : boolean;

// function PatternDurationTables( index : integer ): boolean;

 function PatDurs2File( dataname : string ) : boolean;

 function PatStrings2file( dataname : string): boolean;

 function PatParamToStringList( dataname : string ): boolean;

 function CreateIntervalOccurrenceTable( datnam : string ) : boolean;

 function IntervalSelection( datnam : string; startid, endid : integer; somewithin, allwithin, somebetween, allbetween : boolean ) : boolean;

var intervallimitID1, intervallimitID2 : integer; split : integer;

implementation
uses udynlists, ustringlist, ufselecttabletypes, uintervalselection, ushowprogress, uvariables, uintervals,
usertools, umictoolsnew, udataiotools, DB, umpmtfunctions, urawdata, upatout,
ubpfunctions, uvarioustools, utruth, dialogs, udirectorytools,
udaddmhs, sysutils, idglobal, udatamodule, uobspertools, udiotool;

var txx : text;

x : TMppArr;

function UpSummaryChart( chart : tchart ): boolean;
var i, j :integer;  var nnonterm : integer;
begin
result := false;
try

nnonterm := nnodes - nprim;

with chart do
begin

  if not resetallokpatterns then exit;

//  if not CountIndepBurriedetc then exit;

  series[0].clear;

  series[0].Add( nnodes,              'Nodes              ' + inttostr( nnodes ) );
  series[0].Add( nprim,               'Primitive Nodes    ' + inttostr( nprim ) );
  series[0].Add( nnonterm,            'Non Term           ' + inttostr( nnonterm ) );
  series[0].Add( 0, '' );
  series[0].Add( nbranch,             'Branches           ' + inttostr( nbranch ) );
  series[0].Add( ntopnodes,           'Top Nodes          ' + inttostr( ntopnodes ));
  series[0].Add( 0, '' );
  series[0].Add( nindep,              'Independent        ' + inttostr( nindep ));
  series[0].Add( nnonterm-nindep,     'Dependent          ' + inttostr( nnonterm - nindep ));
  series[0].Add( 0, '' );
  series[0].Add( nisleftnode,         'IsLeftNode         ' + inttostr( nisleftnode ));
  series[0].Add( nisrightnode,        'IsRightNode        ' + inttostr( nisrightnode ));
  series[0].Add( nisleftandrightnode, 'Isleftandrightnode ' + inttostr( nisleftandrightnode ));
  series[0].Add( nisleftorrightnode,  'Isleftorrightnode  ' + inttostr( nisleftorrightnode ));
  series[0].Add( 0, '' );
  series[0].Add( nburried,            'Burried            ' + inttostr( nburried ));

end;
except
 exit
end;
result := true;
end;


function BurriedAinB( arows, brows : tmpp ): boolean;
var i :integer;
begin
result := false;
try

  if length( arows ) = 0 then exit;
  if length( brows ) = 0 then exit;

  if length( brows ) <> length( arows ) then exit; // equal frequency
  if length( brows[0] ) < length( arows[0] ) then exit; // equal length

  for i  := 0 to high( arows ) do
  begin
    if not IntListInList( arows[ i ], brows[ i ] ) then exit;
  end;

except
 exit
end;
result := true;
end;

function ResetAllOKPatterns : boolean;
var dummy : integer;
begin
result := false;
try

  if not SetDependentAndBurried then exit;

  if not SelectDefaultPatterns then exit;

  if not CountIndepBurriedetc then exit;

except
 exit;
end;
result := true;
end;

function redundElim2019 : boolean;
var i, j, k, m, unselcount, notburried, xints :integer;
y : Tbooleandynarray; burried : boolean;
begin
result := false;
try
try

  setlength( x, length( bp ));
  setlength( y, length( x ));
  for I := 0 to High( x ) do
  begin
    finalize( x[ i ] );
    y[ i ] := true;
  end;

  for I := 1 to high( bp ) do
   bp[ i ]^.selected := true;

  N_patterns := CountSelectedIDs( nprim+1, nnodes );

//  if not ResetAllOKPatterns then exit;
  m := 0;
  for I := nprim+1 to nnodes do
      for j := nprim+1 to nnodes do
       if i <> j then
        if ( bp[ j ]^.n = bp[ i ]^.n ) and
           ( bp[ j ]^.len >= bp[ i ]^.len ) then
              inc( m );

  // processing starts here:
  unselcount := 0;
  notburried := 0;
  m := 0;
  for I := nprim+1 to nnodes do
      for j := nprim+1 to nnodes do
      if y[ i ] then
       if i <> j then
        if ( bp[ j ]^.n = bp[ i ]^.n ) then
        if ( bp[ j ]^.len >= bp[ i ]^.len ) then
        begin

          inc( m );

          if x[ i ] = nil then
          begin
            patuptabs22( i );

            if not AbsTab2DynRows( bp[ i ]^.n, bp[ i ]^.len, x[ i ] ) then exit;
          end;

          if x[ j ] = nil then
          begin
            patuptabs22( j );

            if not AbsTab2DynRows( bp[ j ]^.n, bp[ j ]^.len, x[ j ] ) then exit;
          end;

          burried := true;
          for k := 0 to high( x[ i ] ) do
              if not IntListInList( x[ i, k ], x[ j, k ] ) then
              begin
               burried := false;
               inc( notburried );
               break;
              end;

          if burried then
          begin
            y[ i ] := false;
            inc( unselcount );
          end;

        end;

 //   showmessage('unselcount = ' + inttostr( unselcount ));

    //after parallel.for :
    for I := nprim+1 to nnodes do
     bp[ i ]^.selected := y[ i ];

    N_patterns := CountSelectedIDs( nprim+1, nnodes );

finally
  for I := 0 to High( x ) do
    finalize( x[ i ] );
  finalize( x );
end;

halt;

except
 exit
end;
result := true;
end;

function TspToCommonEventTypeList( fname : string ): boolean;
var common : tstringlist;
begin
result := false;
common := nil;
try
  try

    common := tstringlist.Create;

    if not SetSysDir then exit;


    optextread( txx, changefileext( currentdataname, '.tsp' ) );
    if not ReadEventTypesFromTspFile( txx ) then exit;
    closefile( txx );

    if ETsFoundInAllFiles.Count = 0 then
    begin
     ETsFoundInAllFiles.Assign( eventtypelist );
     result := true;
     exit;
    end;

    if not CommonList( ETsFoundInAllFiles, eventtypelist, common ) then exit;

    ETsFoundInAllFiles.Assign( common );

  finally
    common.Free;
  end;
except
 exit
end;
result := true;
end;

(*
function UpProjectEventTypes : boolean;
var func : tfilefunctionarray; olddir : string;
begin
result := false;
try

 try

  fshowprogress.Show;
  fshowprogress.progressbar1.Hide;
  fshowprogress.progressbar2.Hide;

  commoneventtypes.Clear;

  olddir := getcurrentdir;

  if not settspdir then exit;

  setlength( func, 1 );
  func[ 0 ] := TspToProjectEventTypeList;

  if not ForEachLine( func, false, false, false, false, false ) then exit;

 finally
   fshowprogress.hide;
   setcurrentdir( olddir );
 end;

except
 exit
end;
result := true;
end;
*)

function UpProjectProcentCommonEventTypes( xprocent : integer ) : boolean;
begin
result := false;
try

  ETsFoundInAllFiles.Clear;

  with dm.eventtypetable do
  begin

   if not active then exit;
   if isempty then exit;

   first;
   while not eof do
   begin

     if ( fieldbyname('percentDN').AsInteger = 100 ) then
      if round( fieldbyname('ET_min').AsInteger * ( xprocent / 100 )) >= 2 then
       ETsFoundInAllFiles.add( fieldbyname('eventtype').AsString );

    next;
   end;

  end;

except
 exit
end;
result := true;
end;

function UpProjectCommonEventTypes : boolean;
begin
result := false;
try

  ETsFoundInAllFiles.Clear;

  with dm.eventtypetable do
  begin

   if not active then exit;
   if isempty then exit;

   first;
   while not eof do
   begin

     if ( fieldbyname('percentDN').AsInteger = 100 ) then
       ETsFoundInAllFiles.add( fieldbyname('eventtype').AsString );

    next;
   end;

  end;

except
 exit
end;
result := true;
end;




(*
  function FuncsForSameData( dn : string; funcarr : Tfilefunctionarray ): boolean;
  var i, j :integer;
  begin
  result := false;
  try

    if length( funcarr ) < 1 then exit;

    if not InRawAndPatternDat( dn ) then exit;

    for i := 0 to high( funcarr ) do
     if not funcarr[i]( dn ) then exit;

  except
   exit
  end;
  result := true;
  end;
*)

(*
  function GenPatternTables( index : integer; funcs : Tfilefunctionarray ): boolean;
  var i : integer;
  begin
  result := false;
  try
   try

    for i := 0 to high( fileempty ) do
     fileempty[ i ] := true;

    case Index of

      0 : begin
             if nnodes <= nprim then
             begin
              //fshowprogress.Show;
              fshowprogress.label1.Caption :='Loading data...';
              if not InRawAndPatternDat( currentdataname ) then exit;
             end;
             fshowprogress.Show;
             fshowprogress.label1.Caption :='Processing...';
             if not FuncsForSameData( currentdataname, funcs )then exit;
          end;

      1 : begin
             if not ForEachLine( funcs, false, true, {true,} false, false, false ) then exit;
          end;

      end;//case

   finally
     fshowprogress.hide;
   end;
  except
   showmessage('Table creation failed');
   exit;
  end;
  result := true;
  end;

*)
function InIntNo( t : integer; xintervals : tdoublempp; default : boolean ): integer;
var i : integer;
begin
  result := -1;

  if length( xintervals ) < 1 then exit;

  if default then
    for i := 0 to high( xintervals[0] ) do
    if ( xintervals[ 0, i ] > -1 ) and ( xintervals[ 1, i ] > -1 ) then
    begin
     if inrange( t, xintervals[ 0, i ], xintervals[ 1, i ]-1 ) then
     begin
       result := i+1;
       exit;
     end;
    end;

  if not default then
    for i := 0 to high( xintervals[0] )-1 do
    if ( xintervals[ 1, i ] > -1 ) and ( xintervals[ 0, i+1 ] > -1 ) then
    begin
     if inrange( t, xintervals[ 1, i ], xintervals[ 0, i+1 ] -1 ) then
     begin
       if result > -1 then
        showmessage('result=' + inttostr( result ));
       result := i+1;
       exit;
     end;
    end;

end;


function IntervalInAnInterval( t1, t2 : integer; dAB : tdoublempp; default : boolean ): integer;
var i, j :integer;
begin
result := -1;
try

  i := InIntNo( t1, dab, default );

  j := InIntNo( t2, dab, default );
  if ( i < 0 ) or ( j < 0 ) then exit;
  if i <> j then exit;
except
 exit
end;
result := i;
end;

function CreateIntervalOccurrenceTable( datnam : string ) : boolean;
var dAB : tdoublempp; i, j, t1, t2, k, nn, sample, startid, endid : integer;  list, list2, patdurlist : Tstringlist;
   a, b, L : tintegerdynarray; s1, s2, s3 : string;
  id, xn, xlength, xlevel, intervals, i_inside, between, i_between, beforeafter : integer;
  patstr : string;
begin
result := false;

try
 try

  if ( not includeets ) and ( not includepats )then exit;
  if includeets then
  begin
   startid := 1;
   endid   := nprim;
  end
  else
  begin
   startid := nprim+1;
   endid   := nnodes;
  end;
  if includepats then
  begin
   endid   := nnodes;
  end;

  if ( startid > nnodes ) then exit;

  fselecttabletypes.SetParam;

  nn := CountSelectedIDs( nprim+1, nnodes );
  with fshowprogress do
  begin
     progressbar1.position := 0;
     progressbar1.max := nn;
     progressbar1.show;
     show;
  end;

  List := tstringlist.create;
  if fileempty[ 3 ] then
  begin
    list.add('dataname' + tab + 'id' + tab + 'sample' + tab + 'n' + tab + 'length' + tab + 'level' + tab +
      'intervals' + tab + 'between' + tab + 't1' + tab + 't2' + tab + 'i_inside' + tab + 'i_between' + tab +
      'splittime' + tab +'beforeafter');
  end;

  if not SerId2DynIntarr( bp[ intervallimitID1 {combobox1.ItemIndex +1} ]^.b_ser, a ) then exit;
  if not SerId2DynIntarr( bp[ intervallimitID2 {combobox2.ItemIndex +1} ]^.b_ser, b ) then exit;
  if not GetABDurIntervals( A, B, L, dAB ) then exit;
  //---
  k := 0;
  for i := startid to endid do
  if IsSelected( i ) then
  begin
     inc( k );
     fshowprogress.progressbar1.position := k;
     id        := i;
     xn        := nofnode( i );
     xlength   := lengthofnode( i );
     xlevel    := levelofnode(  i );
     intervals := length( dab[ 0 ] );  // number of intervals as specified
     between   := intervals -1;        // number of intervals between the specified intervals
     for j := 1 to xn do
     begin
         t1 := sert( bp[ i ]^.b_ser, j );
         t2 := sert( bp[ i ]^.e_ser, j );
         i_inside  := IntervalInAnInterval( t1, t2, dAB, true );
         i_between := IntervalInAnInterval( t1, t2, dAB, false );
         if ( i_inside > 0 ) and ( i_between > 0) then
          showmessage('Error: i_inside=' + inttostr( i_inside) + '   i_between=' + inttostr( i_between ));
         beforeafter := -1;
         if split > -1 then
         begin
           if ( t1 < split  ) and ( t2 < split  )
            then beforeafter := 1;
           if ( t1 >= split ) and ( t2 >= split )
            then beforeafter := 2;
         end;
         sample := inpernum( t1 );
         list.add( datnam + tab +
         inttostr( id ) + tab +
         inttostr( sample ) + tab +
         inttostr( xn ) + tab +
         inttostr( xlength ) + tab +
         inttostr( xlevel ) + tab +
         inttostr( intervals ) + tab +
         inttostr( between ) + tab +
         inttostr( t1 ) + tab +
         inttostr( t2 ) + tab +
         inttostr( i_inside ) + tab +
         inttostr( i_between ) + tab +
         inttostr( split ) + tab +
         inttostr( beforeafter ));

      end;
  end;


  if singlefile then
  begin
   AppendStringlist2File( txintsel, list );
   fileempty[ 3 ] := false;
  end
  else list.SaveToFile( 'Intsel_' + datnam + '.txt' );

finally
  freeandnil( list );
end;
except
 exit;
end;
result := true;
end;

function IntervalSelection( datnam : string; startid, endid : integer; somewithin, allwithin, somebetween, allbetween : boolean ) : boolean;
var dAB : tdoublempp; i, j, t1, t2, k, nn, sample, nwithin, nbetween : integer;
   //list, list2, patdurlist : Tstringlist;
   a, b, L : tintegerdynarray; s1, s2, s3 : string;
  xn, intervals, beforeafter : integer;
  patstr : string;
begin
result := false;
try

  if ( startid > nnodes ) then exit;

  fselecttabletypes.SetParam;

  if not SerId2DynIntarr( bp[ intervallimitID1 {combobox1.ItemIndex +1} ]^.b_ser, a ) then exit;
  if not SerId2DynIntarr( bp[ intervallimitID2 {combobox2.ItemIndex +1} ]^.b_ser, b ) then exit;
  if not GetABDurIntervals( A, B, L, dAB ) then exit;
  for i := startid to endid do
  if IsSelected( i ) then
  begin
     xn        := nofnode( i );
     intervals := length( dab[ 0 ] );  // number of intervals as specified
     nwithin  := 0;
     nbetween := 0;
     for j := 1 to xn do
     begin
         t1 := sert( bp[ i ]^.b_ser, j );
         t2 := sert( bp[ i ]^.e_ser, j );
         if IntervalInAnInterval( t1, t2, dAB, true ) > 0 then inc( nwithin );
         if IntervalInAnInterval( t1, t2, dAB, false )> 0 then inc( nbetween );
     end;
     if somewithin and ( nwithin  = 0 ) then unselect( i);
     if allwithin  and ( nwithin < xn ) then unselect( i);
     if somebetween and ( nbetween  = 0 ) then unselect( i );
     if allbetween  and ( nbetween < xn ) then unselect( i );
     {    beforeafter := -1;
         if split > -1 then
         begin
           if ( t1 < split  ) and ( t2 < split  )
            then beforeafter := 1;
           if ( t1 >= split ) and ( t2 >= split )
            then beforeafter := 2;
         end;   }
  end;

except
 exit;
end;
result := true;
end;

function PatParamToStringList( dataname : string ): boolean;
var i, nn, k : integer; s : string; list : tstringlist;
begin
result := false;
list := nil;
try
 try

 list := tstringlist.Create;

 if fileempty[ 0 ] then
 begin
  s := 'dataname' + tab + 'id' + tab + 'length' + tab +
       {'cyclical' + tab + 'ghostcycle' + tab +}
       'block' + tab + 'burst' + tab +
       'hasbursts' + tab + 'hasloop' + tab + 'packet' + tab + 'associates';

  list.Add( s );
 end;

  nn := CountSelectedIDs( nprim+1, nnodes );
  with fshowprogress do
  begin
     progressbar1.position := 0;
    if nn > 0 then
    begin
     progressbar1.max := nn;
     progressbar1.show;
    end;
  end;

  k := 0;
  for i := nprim+1 to nnodes do
   if IsSelected( i ) then
   begin

     inc( k );
     fshowprogress.progressbar1.position := k;

     with bp[ i ]^ do
     begin

         s := dataname + tab + inttostr(i) + tab + inttostr( len ) + tab +
         {booltonumstr( iscyclical ) + tab + booltonumstr( ghostcycle ) + tab +}
         booltonumstr( isblock ) + tab +
         booltonumstr( burst ) + tab + booltonumstr( hasbursts ) + tab + booltonumstr( hasloop )
         + tab + booltonumstr( packet ) + tab + inttostr( AssociatesOfId( i ) );

        list.Add(s );

     end;
   end;

   if singlefile then
   begin
     AppendStringlist2File( txparam, list );
     fileempty[ 0 ] := false
   end
   else list.SaveToFile( 'Param_' + dataname + '.txt' );

finally
 list.Free;
end;
  except
   exit;
  end;
result := true;
end;

function PatStrings2file( dataname : string ): boolean;
var list : tstringlist; s : string; nn, k, startid, endid : integer;
i, nactors, nswitches : integer;
begin
result := false;

try
 try

  if (not includeets) and (not includepats)then exit;
  if includeets then
  begin
   startid := 1;
   endid   := nprim;
  end
  else
  begin
   startid := nprim+1;
   endid   := nnodes;
  end;

  if includepats then
  begin
   endid   := nnodes;
  end;

  nn := CountSelectedIDs( nprim+1, nnodes );

  with fshowprogress do
  begin
     progressbar1.min := 0;
    if nn > 0 then
    begin
     progressbar1.position := 0;
     progressbar1.max := nn;
     progressbar1.show;
    end;
  end;

  list := tstringlist.create;

  if filesize( txpatstr ) = 0 then
     list.add( 'dataname' + tab + 'id' + tab + 'N' + tab + 'Length' + tab
                              + 'Level' + tab + 'N_actors' + tab + 'N_switches' + tab +'patstring');

  k := 0;
  for i := startid to endid do
   if IsSelected( i ) then
   begin
     inc( k );
     fshowprogress.progressbar1.position := k;

     s := '';
     patelestring( true, i, false, false, s );
     if not NActorsInPat(i, nactors, nswitches) then exit;
     list.add( dataname + tab + inttostr( i ) + tab + inttostr(nofnode(i)) + tab + inttostr(lengthofnode(i)) + tab
                             + inttostr( levelofnode(i) ) + tab + inttostr( nactors ) + tab + inttostr( nswitches ) + tab + s );
   end;

   if singlefile then
   begin
    AppendStringlist2File( txpatstr, list );
    fileempty[ 2 ] := false;
   end
   else list.SaveToFile( 'Patstr_' + dataname + '.txt' );

finally
  freeandnil( list );
end;
except
 showmessage('Error in ' + 'PatStrings2file' );
 exit
end;

result := true;
end;


function PatDurs2File( dataname : string ) : boolean;
var i, j, dur, nn, k, sample, startid, endid : integer; list : tstringlist;
begin
result := false;
try
 try

    if (not includeets) and (not includepats)then exit;
    if includeets then
    begin
     startid := 1;
     endid   := nprim;
    end
    else
    begin
     startid := nprim+1;
     endid   := nnodes;
    end;

    if includepats then
    begin
     endid   := nnodes;
    end;

    nn := CountSelectedIDs( nprim+1, nnodes );
    with fshowprogress do
    begin
       progressbar1.position := 0;
       if nn > 0 then
       begin
        progressbar1.max := nn;
        progressbar1.show;
       end;
    end;

    list := tstringlist.Create;
    if fileempty[ 1 ]
     then list.Add( 'dataname' + tab + 'id' + tab +
                     'sample' + tab + 'starttime' + tab + 'endtime'+ tab + 'duration');

    k := 0;
    for i := startid to endid do
     for j := 1 to nofnode( i ) do
     if IsSelected( i ) then
     with bp[ i ]^ do
     begin

       inc( k );
       fshowprogress.progressbar1.position := k;

       sample := inpernum( sert( b_ser, j ) );

       dur := sert( e_ser, j ) - sert( b_ser, j ) + 1;

       list.add( dataname + tab + inttostr( i ) + tab + inttostr( sample ) + tab +
                 inttostr( sert( b_ser, j)) + tab + inttostr( sert( e_ser, j ))
                 + tab + inttostr( dur ));

     end;

   if singlefile then
   begin
    AppendStringlist2File( txpatdur, list );
    fileempty[ 1 ] := false;
   end
    else list.SaveToFile( 'Patdur_' + dataname + '.txt' );

  finally
    freeandnil( list );
  end;

except
 showmessage('Error in PatDurs2ListOrFile');
 exit
end;
result := true;
end;
{
function PatternDurationTables( index : integer ): boolean;
var w : tbookmark; dn : string;
begin
result := false;
try

  case Index of

    0 : begin
          PatDurs2File( currentdataname );
          showmessage('Table written to file: ' + 'patdur_' + changefileext( currentdataname, '.txt' ));
        end;

    1 : begin
           with dm.basetable do
           try
               if not active then exit;
               w := getbookmark;
               disablecontrols;
               first;
               while not eof do
               begin
                dn := fieldbyname('dataname').AsString;
                if intsp( dn, false ) then
                 PatDurs2File( dn );
                next;
               end;
            finally
              if not isempty then
               gotobookmark( w );
              enablecontrols;
             end;
          end;
    end; // case
except
  exit;
end;
end;
}

end.

