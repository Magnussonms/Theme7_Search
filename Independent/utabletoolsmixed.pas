unit utabletoolsmixed;
// independent

interface

uses tdbdataset, classes, DB, types;

function FieldIndex( table : ttdbtable; fname : string ): integer;

function SelUnselMarkedOnly( table : ttdbtable; val : boolean ): boolean; overload;
function SelUnselMarkedOnly( table : TDataSet; val : boolean ): boolean; overload;

function SelectUnselectIdsInList( table : ttdbtable; widslist : tintegerdynarray; val : boolean ): boolean; overload;
function SelectUnselectIdsInList( table : TDataSet; widslist : tintegerdynarray; val : boolean ): boolean; overload;

function IncTableNumberField( table : Ttdbtable; fieldnam : string; incvalue : integer ): boolean;

function ResetClassSelection : boolean;
function GetClassSelection : boolean;

function VVTdat2vvtvvt( filename : string ) : boolean;

function SetAsOrdinalTime( list : tstringlist ) : boolean;

function GetFirstLastIntvalue( table : ttdbtable; filterstr, fieldnam : string; firstlast : boolean; var v : integer ): boolean;

function TableColumn2DoubleDynarr( table : ttdbtable; xfieldname : string; var outbuf : TDoubleDynArray; repeats, add : boolean ) : boolean; overload;
// FireDAC/DB generic overload to support TFDTable/TDataSet
function TableColumn2DoubleDynarr( table : TDataSet; xfieldname : string; var outbuf : TDoubleDynArray; repeats, add : boolean ) : boolean; overload;

function TableColumn2IntDynarr( table : ttdbtable; xfieldname : string; var outbuf : TIntegerDynArray; repeats, add : boolean ) : boolean;

function StringColumn2ListMixedTools( table : ttdbtable; colname : string; list : Tstringlist; repeats : boolean ) : boolean; overload;
function StringColumn2ListMixedTools( table : TDataSet; colname : string; list : Tstringlist; repeats : boolean ) : boolean; overload;
function StringColumn2Tstrings( table : ttdbtable; colname : string; list : Tstrings; repeats : boolean ) : boolean;


function SetTableColumn( newval : string ) : boolean;

function TableStringValues2TStrings( table : ttdbtable; list : Tstrings ) : boolean;

function Columnsort( table : ttdbtable; fieldname : string ): boolean; overload;
function Columnsort( table : TDataSet; fieldname : string ): boolean; overload;

function FirstCharsAreAlphaNumeric( table : ttdbtable; var hurt : string ): boolean;

function CopyTableAtoB( A, B : Ttdbtable ) : boolean;

function NewDelimFile2Dat( filnam : string; delim : char; dir, newtablename : string ): boolean;

function UpDateAbyVarname( a, b : ttdbtable; varnam : string ): boolean;

function AllBfieldsInA( A, B : tfielddefs ): boolean;

function AddExtraBFieldDefsToA( A, B : tfielddefs ): boolean;

function DelimFile2Dat( filnam, delim : string; headings : boolean; newtablename : string ) : boolean;

// has some bug function DelimFile2Table( filnam, delim : string; headings : boolean; table : ttdbtable; dir, newtablename : string ) : boolean;

var updown : boolean;

implementation
uses uio24, ubpselectiontools, umystatsandstrings, forms, udirectorytools, uvariables, ushowprogress,
udstring, idglobal, sysutils, grids, ustringgrid, udatamodule, dialogs, utypes, udynlists;

function FieldIndex( table : ttdbtable; fname : string ): integer;
var i :integer;
begin
result := -1;
try

 with table, fielddefs do
 for I := 0 to Count-1 do
   if lowercase( name ) = lowercase( fname ) then
    result := i;

except
 exit
end;
end;

function SelectUnselectIdsInList( table : ttdbtable; widslist : tintegerdynarray; val : boolean ): boolean;
begin
result := false;
try

  with table do
  begin
    first;
    while not eof do
    begin

      if fieldbyname( 'selected' ).asboolean then
      begin

        edit;

        if inlist( widslist, fieldbyname('id').asinteger )
           then fieldbyname( 'selected' ).asboolean := val
           else fieldbyname( 'selected' ).asboolean := not val;

      end;

      next;
    end;

    filtered := false;

 end;
except
 exit
end;
result := true;
end;

function SelectUnselectIdsInList( table : TDataSet; widslist : tintegerdynarray; val : boolean ): boolean;
begin
result := false;
if table = nil then exit;
try

  with table do
  begin
    first;
    while not eof do
    begin

      if fieldbyname( 'selected' ).asboolean then
      begin

        edit;

        if inlist( widslist, fieldbyname('id').asinteger )
           then fieldbyname( 'selected' ).asboolean := val
           else fieldbyname( 'selected' ).asboolean := not val;

      end;

      next;
    end;

    filtered := false;

 end;
except
 exit
end;
result := true;
end;

function SelUnselMarkedOnly( table : ttdbtable; val : boolean ): boolean;
begin
result := false;
try

  with table do
  begin
    first;
    while not eof do
    begin

      edit;

      if fieldbyname('marked').asboolean
       then fieldbyname( 'selected' ).asboolean := val
       else fieldbyname( 'selected' ).asboolean := not val;

      next;
    end;

 end;
except
 exit
end;
result := true;
end;

function SelUnselMarkedOnly( table : TDataSet; val : boolean ): boolean;
begin
result := false;
if table = nil then exit;
try

  with table do
  begin
    if not active then
    begin
      result := true;
      exit;
    end;
    first;
    while not eof do
    begin

      edit;

      if fieldbyname('marked').asboolean
       then fieldbyname( 'selected' ).asboolean := val
       else fieldbyname( 'selected' ).asboolean := not val;

      post;
      next;
    end;

 end;
except
 exit
end;
result := true;
end;


function IncTableNumberField( table : Ttdbtable; fieldnam : string; incvalue : integer ): boolean;
var i, j :integer; bm : tbookmark; r : double;
begin
result := false;
try

with table do
begin
 try

  disablecontrols;
  bm := getbookmark;

  first;
  while not eof do
   begin

    edit;
    try

       r := fieldbyname( fieldnam ).asinteger;
       r := r + incvalue;

       if r >= maxint then
       begin
        showmessage('Time value in concaneted files is too high');
        showmessage('Try reducing time resolution by deviding all time values by a constant');
        showmessage('Use Project, Reorganize Data, Reduce Temporal Resolution');
        exit;
       end;

       try

        fieldbyname( fieldnam ).asinteger := fieldbyname( fieldnam ).asinteger + incvalue;

       except
        exit;
       end;

     except
       exit;
     end;

    next;

   end;

 finally
   gotobookmark( bm );
   enablecontrols;
 end;
end;

except
 exit
end;
result := true;
end;

function VVTdat2vvtvvt( filename : string ) : boolean;
var i : integer;  list : tstringlist; olddir : string;
begin
result := false;
try
 try

  list := tstringlist.create;

  olddir := getcurrentdir;

  with dm. worktable do
  begin

   close;
    Connection := dm.FDConnection1;
   tablename    := justfilenames( filename );
   open;

   setprojectdir;

   for i := 0 to fieldCount - 1 do
   begin
      list.add( fields[ i ].fieldname );

      first;
      while not eof do
      begin

        if trim( fields[ i ].asstring ) <> '' then
         list.add( ' ' + trim( fields[ i ].asstring ));

        next;
      end;

   end;

   close;

  end;

  list.savetofile( 'vvt.vvt' );

finally
  freeandnil( list );
  setcurrentdir( olddir );
end;
except
 exit
end;
result := true;
end;

function ResetClassSelection : boolean;
var i, k : integer;
begin
result := false;

finalize( ClassSelectionArr );

try
  with dm.classselectiontable do
  begin

    if ( not active ) or isempty then
    begin
     showmessage('Error resetting Class Selection');
     exit;
    end;

    first;

    k := 0;
    while not eof do
     begin
      edit;
      inc ( k );
      fieldbyname('selected').asboolean := true;
      next;
     end;

     if recordcount <> k then
        showmessage('recordcount <> k');

     setlength( ClassSelectionArr, k );

     for i := 0 to high( ClassSelectionArr ) do
       ClassSelectionArr[ i ] := true;

   end;
except
 showmessage('Error in ResetClassSelection');
 exit
end;
result := true;
end;

function GetClassSelection : boolean;
var i : integer;
begin
result := false;
try

  setlength( classselectionarr, length( varvaldir ) );
  for i := 0 to High( classselectionarr ) do
   classselectionarr[ i ] := true;

  with dm.classselectiontable do
  begin
    close;
    Connection := dm.FDConnection1;
    tablename    := 'classselectiontable';
    if not active then
     open;
    if isempty
     then exit;
    begin
     setlength( classselectionarr, recordcount );
     first;
     while not eof do
     begin
       ClassSelectionArr[ recno - 1 ] := fieldbyname('selected').asboolean;
       next;
     end;
    end;
   end;
except
 exit
end;
result := true;
end;


function SetAsOrdinalTime( list : tstringlist ) : boolean;
var i, j : integer; oldindex : string;
begin
result := false;
try

  with dm.rawdatatable do
  begin
   try

    disablecontrols;

    oldindex := indexname;

    indexname := 'rawshowindex';

    fshowprogress.show;
    with fshowprogress do
    begin
      label1.caption := 'Setting Time To Ordinal';
      label1.visible := true;
      label2.visible := true;
      if list.Count > 0 then
        label2.caption := list[0]
      else
        label2.caption := '';

      with progressbar2 do
      begin
       max      := list.count;
       min      := 0;
       position := 0;
      end;

      progressbar2.show;
      progressbar1.show;
    end;
    application.processmessages;

    for i  := 0 to List.Count - 1 do
    begin

      filtered := false;
      filter   := 'dataname = ' + quotedstr( list[ i ] );
      filtered := true;

      with fshowprogress do
       with progressbar1 do
       begin
         min      := 0;
         max      := recordcount;
         position := 0;
       end;
      application.processmessages;

      first;
      j := 0;

      while not eof do
      begin
        edit;

        inc( j );

        fieldbyname('time').asinteger := j;

        fshowprogress.progressbar1.position := j;

        next;
      end;

  end;

   finally

      if state in [dsedit, dsinsert] then
        begin
          post;
          edit;
        end;

       filtered := false;

      //addindex( 'rawdataindex', 'dataname;eventtype;time', [ixcaseinsensitive] );
      //addindex( 'rawdataindex', 'dataname;time;eventtype', [ixcaseinsensitive] );

      indexname := oldindex;
      fshowprogress.hide;
      enablecontrols;
   end;

 end;


 fshowprogress.hide;

except
 exit
end;
result := true;
end;

function getfirstlastintvalue( table : ttdbtable; filterstr, fieldnam : string; firstlast : boolean; var v : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  v := - maxint;
  with table do
  begin

     if not active then exit;

     try

        filtered := false;
        filter := filterstr;
        filtered := true;

        if firstlast
         then first
         else last;

        if recordcount > 0 then
         v := fieldbyname( fieldnam).asinteger;

     finally
       filtered := false;
     end;
  end;

except
 exit
end;
result := true;
end;

function TableColumn2DoubleDynarr( table : ttdbtable; xfieldname : string; var outbuf : TDoubleDynArray; repeats, add : boolean ) : boolean; overload;
begin
result := false;
try

with table do
begin
 first;
 if not add then finalize( outbuf );

 while not eof do
 begin
  if repeats
   then adddouble( outbuf, fieldbyname( xfieldname ).value )
   else adddoubleifnew( outbuf, fieldbyname( xfieldname ).value );
  next;
 end;

 first;
end;

except
 exit
end;
result := true;
end;

function TableColumn2DoubleDynarr( table : TDataSet; xfieldname : string; var outbuf : TDoubleDynArray; repeats, add : boolean ) : boolean; overload;
begin
result := false;
try

with table do
begin
 first;
 if not add then finalize( outbuf );

 while not eof do
 begin
  if repeats
   then adddouble( outbuf, fieldbyname( xfieldname ).Value )
   else adddoubleifnew( outbuf, fieldbyname( xfieldname ).Value );
  next;
 end;

 first;
end;

except
 exit
end;
result := true;
end;

function TableColumn2IntDynarr( table : ttdbtable; xfieldname : string; var outbuf : TIntegerDynArray; repeats, add : boolean ) : boolean;
begin
result := false;
try

with table do
begin
 first;
 if not add then finalize( outbuf );

 while not eof do
 begin
  if repeats
   then addint( outbuf, fieldbyname( xfieldname ).value )
   else addintifnew( outbuf, fieldbyname( xfieldname ).value );
  next;
 end;

 first;
end;

except
 exit
end;
result := true;
end;


function TableStringValues2TStrings( table : ttdbtable; list : Tstrings ) : boolean;
var i : integer;
begin
result := false;
try
 with table do
 if active then
 begin
 try
  disablecontrols;
  list.clear;
  first;
  while not eof do
  with list do
  begin
    for i := 0 to fieldcount-1 do
      if fields[i].DataType = ftstring then
        if length( fields[i].AsString ) > 0 then
         if list.IndexOf( lowercase(fields[i].AsString) ) = -1 then
           Add( lowercase(fields[i].AsString) );
    next;
  end;
  first;
  finally
   enablecontrols;
  end;
end;
except
 exit
end;
result := true;
end;

function StringColumn2ListMixedTools( table : ttdbtable; colname : string; list : Tstringlist; repeats : boolean ) : boolean;
var i : integer; bm : tbookmark;
begin
result := false;
try
 list.clear;
 with table do
 if active and (not isempty ) then
 begin
 try
  bm := getbookmark;
  disablecontrols;
  first;
  while not eof do
  with list do
  begin
    if length( fieldbyname( colname ).AsString ) > 0 then
     if indexof( fieldbyname( colname ).AsString ) = -1 then
       Add( lowercase( fieldbyname( colname ).AsString ));
    next;
  end;
  first;
  finally
   gotobookmark( bm );
   enablecontrols;
  end;
end;
except
 exit
end;
result := true;
end;

function StringColumn2ListMixedTools( table : TDataSet; colname : string; list : Tstringlist; repeats : boolean ) : boolean;
var bm : tbookmark;
begin
result := false;
try
 list.clear;
 if (table <> nil) and table.active and (not table.isempty ) then
 begin
  try
   bm := table.getbookmark;
   table.disablecontrols;
   table.first;
   while not table.eof do
   begin
     if length( table.fieldbyname( colname ).AsString ) > 0 then
      if list.indexof( table.fieldbyname( colname ).AsString ) = -1 then
        list.Add( lowercase( table.fieldbyname( colname ).AsString ));
     table.next;
   end;
   table.first;
  finally
   table.gotobookmark( bm );
   table.enablecontrols;
  end;
 end;
except
 exit
end;
result := true;
end;

function StringColumn2Tstrings( table : ttdbtable; colname : string; list : Tstrings; repeats : boolean ) : boolean;
var i : integer; bm : tbookmark;
begin
result := false;
try
 list.clear;
 with table do
 if active and (not isempty ) then
 begin
 try
  bm := getbookmark;
  disablecontrols;
  first;
  while not eof do
  with list do
  begin
    if length( fieldbyname( colname ).AsString ) > 0 then
     if indexof( fieldbyname( colname ).AsString ) = -1 then
       Add( lowercase( fieldbyname( colname ).AsString ));
    next;
  end;
  first;
  finally
   gotobookmark( bm );
   enablecontrols;
  end;
end;
except
 exit
end;
result := true;
end;



function SetTableColumn( newval : string ) : boolean;
var i : integer;
begin
result := false;
try
 with dm.rawdatatable do
 begin
  first;
  while not eof do
  begin
    edit;
    fieldbyname('dataname').asstring:= newval;
    next;
  end;
  if state in [dsedit, dsinsert] then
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

function DelimFile2Dat( filnam, delim : string; headings : boolean; newtablename : string ) : boolean;
var xcount, i, j, start: integer; s : string;
InFileList, valuelist : Tstringlist;
begin
  result := false;

  if not fileexists( filnam ) then
  begin
   showmessage('Warning: Input file not found: ' + filnam );
   exit;
  end;

 // if assigned( InFileList ) then freeandnil( InFileList );
  InFileList := Tstringlist.create;
  InFileList.LoadFromFile( filnam );

  if InFileList.count < 1 then
  begin
   showmessage('Warning: Input file ' + filnam + ' is empty');
   exit;
  end;

//  if assigned( valuelist ) then freeandnil( valuelist );
  valuelist := Tstringlist.create;

  if not headings then start := 0 else start := 1;

// How many columns:

  s := trim( InFileList[ 0 ]);

  MyExtractTokens( s, delim, valuelist );
 // showmessage( valuelist[ valuelist.Count-1 ]);

//  if s <> '' then ExtractTokensS( s, delim, '"', true, valuelist );
 // showmessage('Number of columns=' + inttostr( valuelist.count ));

  with dm.WorkTable do
  begin
   close;
    Connection := dm.FDConnection1;
   tablename    := newtablename;
   if exists then deletetable;
   with fielddefs do
   begin
    clear;
    if headings
     then for i := 0 to valuelist.count-1 do add( valuelist[i], ftstring, 32, false )
     else for i := 0 to valuelist.count-1 do add( 'var' + inttostr(i+1), ftstring, 32, false );
   end;
   createtable;
   open;
  end;

  xcount := 0;
  for i := start to InFileList.Count-1 do
   if trim( InFileList[ i ] ) <> '' then inc( xcount );

  for j := start to InFileList.count-1 do
  if trim( InFileList[j] ) <> '' then
  begin

    s := InFileList[j];
    if s <> '' then
    begin
       valuelist.clear;
       MyExtractTokens( s, delim, valuelist);
//       showmessage( valuelist[ valuelist.Count-1 ]);

      // showmessage('Number of columns=' + inttostr( valuelist.count ));
       if (valuelist.count <> dm.worktable.FieldCount) then
       begin
        showmessage('Error: wrong number of columns in record in file: ' + filnam );
        dm.worktable.Close;
        exit;
       end;

       dm.WorkTable.Append;

       for i := 0 to valuelist.count-1 do
       begin
         s := valuelist[i];
         dm.WorkTable.fields[i].asstring := s;
        end;
    end;

   end;

  with dm.WorkTable do
  begin
   if state in [ dsedit, dsinsert ] then post;
   close;
  end;


 //freeandnil( InFileList );
 //freeandnil( valuelist );
 result := true;
end;

(*
function DelimFile2Table( filnam, delim : string; headings : boolean; table : ttdbtable; dir, newtablename : string ) : boolean;
var xcount, i, j, start: integer; s : string;
InFileList, valuelist : Tstringlist;
begin
  result := false;

  if not fileexists( filnam ) then
  begin
   showmessage('Warning: Input file not found: ' + filnam );
   exit;
  end;

  if assigned( InFileList ) then freeandnil( InFileList );
  InFileList := Tstringlist.create;
  InFileList.LoadFromFile( filnam );

  if InFileList.count < 1 then
  begin
   showmessage('Warning: Input file ' + filnam + ' is empty');
   exit;
  end;

  if assigned( valuelist ) then freeandnil( valuelist );
  valuelist := Tstringlist.create;

  if not headings then start := 0 else start := 1;

// How many columns:

  s := trim( InFileList[ 0 ]);

  ExtractTokensS( s, delim, '"', true, valuelist );

//  if s <> '' then ExtractTokensS( s, delim, '"', true, valuelist );
 // showmessage('Number of columns=' + inttostr( valuelist.count ));

  with table do
  begin
   close;
   databasename := dir;
   tablename    := newtablename;
   if exists then deletetable;
   with fielddefs do
   begin
    clear;
    if headings
     then for i := 0 to valuelist.count-1 do add( valuelist[i], ftstring, 32, false )
     else for i := 0 to valuelist.count-1 do add( 'var' + inttostr(i+1), ftstring, 32, false );
   end;
   createtable;
   open;
   close;
   open;

   xcount := 0;
   for i := start to InFileList.Count-1 do
    if trim( InFileList[ i ] ) <> '' then inc( xcount );

   for j := start to InFileList.count-1 do
  //  if trim( InFileList[j] ) <> '' then
    begin

      s := trim( InFileList[j] );
      if s <> '' then
      begin

         valuelist.clear;
         ExtractTokensS( s, delim, '"', true, valuelist);

        // showmessage('Number of columns=' + inttostr( valuelist.count ));

         if ( valuelist.count <> table.FieldCount ) then
         begin
          showmessage('Error: wrong number of columns in record in file: ' + filnam );
          table.Close;
          exit;
         end;

         Append;

         for i := 0 to valuelist.count-1 do
           fields[ i ].asstring := valuelist[ i ];

      end;
     end;
  end;

  with Table do
   if state in [ dsedit, dsinsert ] then post;

 freeandnil( InFileList );
 freeandnil( valuelist );
 result := true;
end;
*)

function AddExtraBFieldDefsToA( A, B : tfielddefs ): boolean;
var i : integer;
begin
result := false;
try

  for i := 0 to b.Count-1 do
   if a.IndexOf( lowercase( b[i].Name ) ) = -1 then
   begin
    a.AddFieldDef;
    a[ a.Count-1 ] := b[ i ];
   end;

except
 exit
end;
result := true;
end;

function AllBfieldsInA( A, B : tfielddefs ): boolean;
var i : integer;
begin
result := false;
try

  for i := 0 to b.Count-1 do
   if a.IndexOf( lowercase( b[i].Name ) ) = -1 then exit;

except
 exit
end;
result := true;
end;


function UpDateAbyVarname( a, b : ttdbtable; varnam : string ): boolean;
var i : integer;
begin
result := true;

  if a.FieldCount = 0 then exit;
  if a.IsEmpty then exit;

  if b.FieldCount = 0 then exit;
  if b.IsEmpty then exit;

result := false;
try

  a.Edit;
  with b do
  begin
   first;
   while not eof do
   begin
     if Locate( varnam, fieldbyname( varnam ).asstring, [loCaseInSensitive] ) then
       for i := 0 to fieldcount-1 do
       if not ( lowercase( fields[i].FieldName ) = lowercase( varnam )) then
       begin
         a.FieldByName( fields[i].FieldName ).Value := fields[i].value;
       end;
    next;
   end;
 end;

except
 exit
end;
result := true;
end;

function NewDelimFile2Dat( filnam : string; delim : char; dir, newtablename : string ): boolean;
var i, j : integer; varnames, typelist : tstringlist;
sgwork : tstringgrid;
begin
result := false;
try
 typelist := tstringlist.create;
 varnames := tstringlist.create;
 sgwork   := tstringgrid.Create(nil); //nil! 12.02.2008 .. may not work!

 if not LoadStringGridFromDelimited( sgwork, filnam, delim ) then exit;

 if not GetStringGridDataTypes( sgwork , varnames, typelist ) then exit;

// if fileexists( newtablename + '.net' ) then deletefile( newtablename + '.net' );

 //dm.IndepVarsTable.Close;
 with dm.Worktable do
 begin
   close;
   Connection := dm.FDConnection1;
   tablename    := newtablename;
   if exists
    then deletetable;

   with fielddefs do
   begin
    clear;
     for i := 0 to varnames.count-1 do
     begin
      if typelist[i] = 'dtstring'  then
        add( varnames[i], ftstring, 128, false );
      if typelist[i] = ''          then
        add( varnames[i], ftstring, 128, false );

      if typelist[i] = 'dtinteger' then
        add( varnames[i], ftinteger,  0, false ) ;

      if typelist[i] = 'dtfloat'   then
        add( varnames[i], ftfloat,    0, false ) ;
     end;
   end;
   createtable;
   open;
   first;
   edit;
   with sgwork do
    for j := 1 to rowcount-1 do
    begin
     append;
     for i := 0 to colcount-1 do
      fieldbyname( varnames[i] ).Value := cells[ i, j ];
     post;
    end;
    edit;

 end;

 finally
  freeandnil( varnames );
  freeandnil( typelist );
  freeandnil( sgwork );
 end;
result := true;
end;

function FirstCharsAreAlphaNumeric( table : ttdbtable; var hurt : string ): boolean;
var i, j :integer; templist : tstringlist; s : string[1];
begin
result := false;
hurt := '';

templist := tstringlist.create;

try

  try

   if not table.Active then exit;

    table.getfieldnames( templist );

    for i := 0 to templist.count-1 do
    begin
     s := templist[ i ];
     if not MyIsStrAlphaNumeric( s {, ''}) then
     begin
      hurt := templist[ i ];
      exit;
     end;
    end;

  except
   exit
  end;

finally
   templist.Free;
end;
result := true;
end;

function AreFieldNamesAlphaNumeric( table : ttdbtable ): boolean;
var i :integer; templist : tstringlist;
begin
result := false;
try

 templist := tstringlist.create;

 if not table.Active then exit;

  table.getfieldnames( templist );

  for i := 0 to templist.count-1 do
   if not MyIsStrAlphaNumeric( templist[ i ] {, '0123456789'} ) then exit;

 templist.Free;

except
 exit
end;
result := true;
end;


function CopyTableAtoB( A, B : Ttdbtable ) : boolean;
var i : integer;  s : string; w : tstringlist;
begin
result := false;
w := nil;

with A do // the source table
begin

 close;

 if not active then open;

 a.disablecontrols;

 try
   if (not B.active) then exit;

   B.DisableControls;

   w := tstringlist.create;
   B.getfieldnames( w );

   first;
   while not eof do
   begin
      B.append;

      for i := 0 to fieldcount-1 do
       if w.IndexOf( fields[i].FieldName ) > -1 then
         B.FieldByName( fields[ i ].FieldName ).value := fields[i].value;

     next;
   end;

  finally

   B.EnableControls;
   a.EnableControls;
    if assigned( w ) then w.Free;

  end;

end;

with B do
if state in [dsedit, dsinsert] then
begin
 post;
 edit;
end;

result := true;
end;



function Columnsort( table : ttdbtable; fieldname : string ): boolean;
var w : tstringlist;  s : string;
begin
result := false;
try
 w := tstringlist.Create;
 with table do
 begin

    indexname := '';

    filtered := false;
    GetIndexNames( w );
    if w.Count > 0 then
    begin
      if w.IndexOf( 'xxx' ) > -1 then
      begin
       deleteindex('xxx');
       if fileexists( 'xxx.ind' )
        then deletefile( 'xxx.ind' );
      end;
    end;

    if updown
     then indexfieldnames := fieldname
     else indexfieldnames := fieldname + ':D';

    updown := not updown;

   indexname := 'xxx';
 end;
except
 exit;
end;
result := true;
end;

function Columnsort( table : TDataSet; fieldname : string ): boolean;
begin
result := false;
if table = nil then exit;
try
  if not table.Active then
  begin
    result := true;
    exit;
  end;

  if table is TTdbTable then
  begin
    if updown
      then TTdbTable(table).IndexFieldNames := fieldname
      else TTdbTable(table).IndexFieldNames := fieldname + ':D';
  end;

  updown := not updown;
except
  exit;
end;
result := true;
end;



end.

