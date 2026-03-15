unit urandrealstats;

interface

uses types, utypes, classes;

function WriteRandomRealStatsTable( paramname : string ) : boolean;

function UpRandRealTable: boolean;

implementation
uses umystatsandstrings,  udynlists, utabletools, uvariables, udynstats,
dialogs, udatamodule, umhstools, udyntools, sysutils, Data.DB, idglobal;

var PatParams : tstringlist;

// Export a dataset to a delimited text file (FireDAC/Data.DB compatible)
function DataSetToDelimitedFile(Table: TDataSet; Delim: Char; IncludeHeader: Boolean; const FileName: string): Boolean;
var
  sw: TStreamWriter;
  i: Integer;
  line: string;
begin
  Result := False;
  try
    sw := TStreamWriter.Create(FileName, False, TEncoding.UTF8);
    try
      if IncludeHeader then
      begin
        line := '';
        for i := 0 to Table.FieldCount - 1 do
        begin
          if i > 0 then
            line := line + Delim;
          line := line + Table.Fields[i].FieldName;
        end;
        sw.WriteLine(line);
      end;

      Table.DisableControls;
      try
        Table.First;
        while not Table.Eof do
        begin
          line := '';
          for i := 0 to Table.FieldCount - 1 do
          begin
            if i > 0 then
              line := line + Delim;
            line := line + Table.Fields[i].AsString;
          end;
          sw.WriteLine(line);
          Table.Next;
        end;
      finally
        Table.EnableControls;
      end;
      Result := True;
    finally
      sw.Free;
    end;
  except
    Result := False;
  end;
end;

function RandRealStatsToTable( xrantyp, patparam : byte ): boolean;
var i :integer;
 x : tdoubledynarray;
 xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval : extended;
begin
result := false;
try
 try

// Statistics type 0. Rand-Real:

  finalize( x );
  for i := 2 to high( ranstats ) do
       adddouble( x, ranstats[ i, 1 ] );

  // Get descriptive statistics for Real-Rand:
  DynArrayStats( x, xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval );
  finalize( x );

  // Store these statistics in table:
  with dm.RandomRealStatsTable do
    appendrecord([ currentdataname, xrantyp, patparam, 0, xn, xsum, xave,xmedian, xmode, xstd, xminval, xmaxval ]);

//Statistics Type 1: Standardized Real-Rand:

  finalize( x );
  //calculate and store in X the number of standard deviations from real
  if high( ranstats ) >= 2 then
  begin
   try
    for i := 2 to high( ranstats ) do
      if i <= high( xrealstats ) then
       if ( ranstats[ i, 3 ] > 0 ) then
        adddouble( x, ( xrealstats[ i, 1 ] - ranstats[ i, 1 ] ) / ranstats[ i, 3 ] );
   except
    exit;
   end;

   try
    DynArrayStats( x, xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval );
    finalize( x );
    with dm.RandomRealStatsTable do
     appendrecord([ currentdataname, xrantyp, patparam, 1, xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval ]);
   except
    exit;
   end;

  end;


//Statistics type 2. Rand as percent of Real:

  try
  finalize( x );
  for i := 2 to high( ranstats ) do
  if i <= high( xrealstats ) then
   if xrealstats[ i, 1 ] > 0 then
    adddouble( x, ( ranstats[ i, 1 ] / xrealstats[ i, 1 ] ) * 100.0 );
  except
   exit;
  end;

  try
   DynArrayStats( x, xn, xsum, xave, xmedian, xmode, xstd, xminval, xmaxval );
   finalize( x );
   with dm.RandomRealStatsTable do
    appendrecord([ currentdataname, xrantyp, patparam, 2, xn, xsum, xave,xmedian, xmode, xstd, xminval, xmaxval ]);
  except
   exit;
  end;

 finally
  finalize( x );
 end;
except
 exit
end;
result := true;
end;


function WriteRandomRealStatsTable( paramname : string ) : boolean;
var i, rantyp : integer;
begin
result := false;
try

 finalize( randrealcountarr );
 finalize( xrealstats );

 currentdataname := dm.basetable.fieldbyname('dataname').asstring;

 finalize( randrealcountarr );

 //How many patterns have each value of the parameter in each file?
 //(For each file) get the pattern counts for each paramname value (for example, for each length when paramname=length)
 //and store these count values in randrealcountarr[ 0 ]
 //compared with the correspointing counts for rantype 1 and 2
 //and store the counts in randrealcountarr[ 1 ] and randrealcountarr[ 2 ]

 if dm.BaseTable.FieldByName('patdiff').AsInteger > 0 then
  if not GetMHScountsforDname( dm.MHSTable, currentdataname, paramname, randrealcountarr ) then exit;

 if ( length( randrealcountarr ) = 0 ) or ( length( randrealcountarr[0] ) = 0 ) then
 begin
  for rantyp := 1 to 2 do
   for I := 0 to 2 do
     dm.RandomRealStatsTable.appendrecord( [ currentdataname, rantyp, patparams.indexof( paramname ), i ] )
 end
 else
 begin

   if not GetDynDynStats( randrealcountarr[ 0 ], xrealstats ) then exit;
  // if not RealToChart2010( chart1 ) then exit;

  //now get the counts for each random run (of each type):
   if not GetMHScountsforDname( dm.MHSRandomTable, currentdataname, paramname, randrealcountarr ) then exit;

   for rantyp := 1 to high( randrealcountarr ) do  // randrealcountarr has length=3: for real and each rantype(s)
    begin

      //get the stats for each (length or level..) ) param value over all random runs of this type:
      if not GetDynDynStats( randrealcountarr[ rantyp ], ranstats ) then exit;

      if not RandRealStatsToTable( rantyp, patparams.indexof( paramname ) ) then exit;

    end;
 end;

except
 exit
end;
result := true;
end;

function UpRandRealTable: boolean;
var dnam : string; q : tbookmark;
begin
result := false;
try
 try

  if not dm.CreateRandomRealStatsTable then exit;

  with dm.basetable do
  begin

    if (not active) then exit;

    if isempty then
    begin
     result:= true;
     exit;
    end;

    q := getbookmark;

    first;
    while not eof do
    begin

      if not WriteRandomRealStatsTable( 'length' ) then exit;
      if not WriteRandomRealStatsTable( 'level' ) then exit;
      if not WriteRandomRealStatsTable( 'N' ) then exit;

      next;
    end;

    gotobookmark( q );

  end;

 finally
   if not dm.RandomRealStatsTable.Active then
     dm.RandomRealStatsTable.Open;
   if DataSetToDelimitedFile( dm.RandomRealStatsTable, tab, True, addbackslashs( projectpath ) + 'Randrealstatstable.txt' ) then
     showmessage('Table was written to ' + addbackslashs( projectpath ) + 'Randrealstatstable.txt' )
   else
     showmessage('Operation Failed');
   dm.RandomRealStatsTable.Close;
 end;

except
 exit;
end;
result := true;
end;

initialization

  PatParams := Tstringlist.Create;
  PatParams.Add( 'length');
  PatParams.Add( 'level');
  PatParams.Add( 'N');

finalization



end.

