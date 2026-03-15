unit userfreq;

interface

uses Classes, types, utypes, usortprocs, graphics, vcltee.TeEngine, vcltee.Series, ExtCtrls,vcltee.TeeProcs, vcltee.dbChart,
StdCtrls;

//function GetDnamesOfET( var list : tstringlist ) : boolean;

function GetDnamesPerEventTypes( var wlist : tstringlistdynarray ) : boolean;

function GetFileETcountsETlist( var list : tstringlist ) : boolean;

function FileETcounts2DynTable( var Arrq : tdoublempp ) : boolean;

function EtFreq2SortedTable( var A : tmpp ) : boolean;

function EtProjectFreq2Array( var A : tmpp ) : boolean;

procedure LenLevFreq2Larr( sel : string );

Function EventTypeList2Memo( var list : tstrings ) : boolean;

function ETprojectFreqChart( chart : tdbchart; listbox : tlistbox) : boolean;

function SetEventFrequencyChart( chart : tdbchart; listbox : Tlistbox ) : boolean;

var etchartarr : tmpp;

   // xarr : array[ 0..500 ] of integer;

    xarr : tintegerdynarray;

    npoints : integer;

    etprojectlist : tstringlist;

implementation
uses u7fastarrays, umpptools, math, ubpfunctions, utruth, uvariables, udynsort, urawdata,
udatamodule, uproject, DB, dialogs, SysUtils, udyncounters, udstring, uio24, udynlists,
udynstats;

function ETprojectFreqChart( chart : tdbchart; listbox : tlistbox ) : boolean;
var i : integer;
begin
result := false;
try

   with chart do
   begin

      legend.Show;

      with title do
      begin
       Font.Name := 'Arial';
       Font.Size := 14;
       Font.Color := clBlack;
       Font.Style := [fsBold];
       Caption    := 'Project Event-Type Chart';
      end;

      with subtitle do
      begin
       Font.Name := 'Arial';
       Font.Size := 10;
       Font.Color := clBlue;
       Font.Style := [fsBold];
       Caption := 'Data: All Files in Project';
      end;

      with BottomAxis.title do
      begin
       Caption   := 'Event Types';
       Font.Name := 'Arial';
       Font.Size := 12;
      end;

      with LeftAxis.Title do
      begin
       Caption   := 'Number of Occurrences';
       Font.Name := 'Arial';
       Font.Size := 12;
      end;

      series[0].clear;
      series[0].Color := clblue;
      series[0].Title := 'N occs.  ';
      listbox.clear;
      listbox.items.Add('X   Event-Type (N)');
      for i := 0 to high( etchartarr ) do
      begin

        series[0].AddXY( i+1, etchartarr[ i, 1 ], '', clteecolor );

        listbox.items.Add( inttostr( i+1 ) + '  ' + etprojectlist[ etchartarr[ i, 0 ]-1 ] + '  (' + inttostr( etchartarr[ i, 1 ]) + ')' ) ;

      end;

    end;
except
 exit
end;
result := true;
end;

Function EventTypeList2Memo( var list : tstrings ) : boolean;
var i : integer;
begin
result := false;
try

 list.clear;
 for i := 0 to nprim-1 do
   list.add( leftpadded( inttostr(i+1), 4 ) + '  '  +  EventTypeList[ i ] );

except
  exit
end;
result := true;
end;

function EtFreq2SortedTable( var A : tmpp ) : boolean;
var i : integer;
begin
result := false;
try

  setlength( A, nprim, 2 );

  for i := 1 to nprim do
  begin
   A[ i-1, 0 ] := i;
   A[ i-1, 1 ] := length( mpsample[ i-1 ] );
  end;

  if not Sortmppbycol( A, 1 ) then exit;

  npoints := Nprim;

except
 exit;
end;
result := true;
end;

function EtProjectFreq2Array( var A : tmpp ) : boolean;
var i : integer;
begin
result := false;
try

  with dm.EventTypeTable do
  begin

    if not active then exit;

   try
    disablecontrols;

    setlength( A, recordcount, 2 );
    etprojectlist.Clear;
    first;
    while not eof do
    begin

      etprojectlist.Add( fieldbyname('eventtype').AsString );

      A[ etprojectlist.count -1, 0 ] := recno;
      A[ etprojectlist.count -1, 1 ] := fieldbyname('n').asinteger;

      next;
    end;
   finally
   //  enablecontrols;
   end;
  end;

  if not Sortmppbycol( A, 1 ) then exit;

  npoints := Nprim;  //?? 20.052009

except
 exit;
end;
result := true;
end;

function GetFileETcountsETlist( var list : tstringlist ) : boolean;
var i : integer;
begin
result := false;
try

  with dm.ETcountsTable do
  begin

    if not active then exit;

   try
      disablecontrols;

      list.Clear;

      first;
      while not eof do
      begin

        if list.indexof( fieldbyname('eventtype').asstring ) = -1
          then list.Add( fieldbyname('eventtype').asstring );

        next;
      end;

   finally
      projecteventtypes.Sort;
   end;
  end;

except
 exit;
end;
result := true;
end;

function GetDnamesOfET( var list : tstringlist ) : boolean;
var i : integer;
begin
result := false;
try

  with dm.ETcountsTable do
  begin

    if not active then exit;

   try
      disablecontrols;

      list.Clear;

      first;
      while not eof do
      begin

        if list.indexof( fieldbyname('dataname').asstring ) = -1
          then list.Add( fieldbyname('dataname').asstring );

        next;
      end;

   finally
      projecteventtypes.Sort;
   end;
  end;

except
 exit;
end;
result := true;
end;

function FileETcounts2DynTable( var Arrq : tdoublempp ) : boolean;
var i : integer; s : string;
begin
result := false;
try

  with dm.ETcountsTable do
  begin

    if not active then exit;

   try

    disablecontrols;

    projecteventtypes.Sort;
    setlength( Arrq, projecteventtypes.Count );

    for i := 0 to High( Arrq ) do
       finalize( Arrq[ i ] );

    etprojectlist.Clear;

    first;
    while not eof do
    begin

        i := projecteventtypes.indexof( fieldbyname('eventtype').AsString );

        if not adddouble( Arrq[ i ], fieldbyname('n').asinteger ) then exit;

      next;
    end;
   finally
   //  enablecontrols;
   end;
  end;

except
 exit;
end;
result := true;
end;

function GetDnamesPerEventTypes( var wlist : tstringlistdynarray ) : boolean;
var i : integer; dnam : string;
begin
result := false;
try

  with dm.ETcountsTable do
  begin

    if not active then exit;
    if isempty    then exit;


   try

    disablecontrols;

    projecteventtypes.Sort;
    setlength( wlist, projecteventtypes.Count );

    for i := 0 to High( wlist ) do
       wlist[ i ] := tstringlist.Create;

    etprojectlist.Clear;

    first;
    while not eof do
    begin

        i := projecteventtypes.indexof( fieldbyname('eventtype').AsString );

        if wlist[ i ].indexof( fieldbyname( 'dataname' ).asstring ) = -1
         then wlist[ i ].add( fieldbyname( 'dataname' ).asstring );

      next;
    end;
   finally
   //  enablecontrols;
   end;
  end;

except
 exit;
end;
result := true;
end;

{function
begin

  with dm.serfreqtable do
  begin
   close;
   databasename := vproject.projectdir;
   tablename    := 'serfreq';
     with fielddefs do
     begin
      clear;
      add( 'ET',    ftinteger, 0, true );
      add( 'Noccs', ftinteger, 0, true );
     end;
     createtable;
     open;

     vtsp.etnameslist.clear;
     for i := 0 to vtsp.nprim-1 do
     begin
       appendrecord( [ i+1, arr[i].b ] );
       vtsp.etnameslist.add( inttostr(i+1) + ' = '  +  vtsp.EventTypeList[ arr[i].a-1 ] );
      end;

     if state in [ dsedit, dsinsert ] then post;
   end;
end}

procedure LenLevFreq2Larr( sel : string );
var i, maxval : integer;
begin
maxval := -1;

finalize( xarr );

if nnodes > nprim then
begin

 for i := nprim+1 to nnodes  do
  if IsSelected( i ) then
  with bp[i]^ do
  begin
  
    if lowercase( sel ) = 'len' then
    begin
     if not IncIntegerDynList( xarr, len-1, 1 ) then exit;
     if len > maxval then maxval := len
    end;

    if lowercase( sel ) = 'lev' then
    begin
     if not IncIntegerDynList( xarr, level-1, 1 ) then exit;
     if level > maxval then maxval := level
    end;

    if lowercase( sel ) = 'fre' then
    begin
     if not IncIntegerDynList( xarr, n-1, 1 ) then exit;
     if n > maxval then maxval := n
    end;

    if lowercase( sel ) = 'p' then
    if node_p <> 0 then
    if log10( node_p ) < -1 then
    begin
     if not IncIntegerDynList( xarr, trunc( -log10( node_p )) -1 , 1 ) then exit;
     if trunc( -log10( node_p )) > maxval then maxval := trunc( -log10( node_p ));
    end;
  end;

//  ArraySort( Arr, SizeOf( xarr[ 0 ] ), high(xarr)+1, int_Compare );

  npoints := maxval;

end;

end;

function SetEventFrequencyChart( chart : tdbchart; listbox : Tlistbox ) : boolean;
var i : integer;
begin
result := false;
try

   with chart do
   begin

      with title do
      begin
       Font.Name := 'Arial';
       Font.Size := 14;
       Font.Color := clBlack;
       Font.Style := [fsBold];
       Caption    := 'Event-Type Chart';
      end;

      with subtitle do
      begin
       Font.Name := 'Arial';
       Font.Size := 10;
       Font.Color := clBlue;
       Font.Style := [fsBold];
       Caption := 'Data: ' + Currentdataname;
      end;

      with BottomAxis.title do
      begin
       Caption   := 'Event Types';
       Font.Name := 'Arial';
       Font.Size := 12;
      end;

      with LeftAxis.Title do
      begin
       Caption   := 'Number of Occurrences';
       Font.Name := 'Arial';
       Font.Size := 12;
      end;

      LeftAxis.Increment := 1;

      with series[0] as tbarseries do
      begin
       Clear;
       XValues.Order := lonone;
      end;

      series[0].clear;
      series[0].Color := clgreen;
      series[0].title := 'N occur.';

      listbox.clear;
      listbox.items.add('X  eventtype  (N)');
      for i := 0 to high( etchartarr ) do
      begin
       series[0].AddXY( i+1, etchartarr[ i, 1 ], '', clteecolor );
     {  listbox.items.Add( inttostr( i+1 ) + '  ' + eventtypelist[ etchartarr[ i, 0 ] -1 ] +
       '  (' + inttostr( nofnode( etchartarr[ i, 0 ] )) + ')') ;   }
      end;

    end;
except
 exit
end;
result := true;
end;

function ProcEventOccurrence( dbchart : tdbchart ) : boolean;
var i : integer;
begin
result := false;
try

 { if not EtFreq2Array( etchartarr ) then exit;

  SetEventFrequencyChart( dbchart,  );  }

except
 exit
end;
result := true;
end;


initialization

    etprojectlist := tstringlist.Create;

finalization

    freeandnil( etprojectlist );


end.
