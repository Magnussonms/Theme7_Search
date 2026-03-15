unit utablestats;
// independent

interface

uses Classes, DB, TdbDataSet, utypes, types;

function GetColumnIntValues( table : ttdbtable; colname : string; var x : tintegerdynarray; xappend : boolean ) : boolean;

function GetTableFreqDist( table : ttdbtable; filteredfield, filtervalue, namefield, countfield : string; strfreqs : TDynIntStrArr ) : boolean;
function GetColumnMinMax( table : ttdbtable; colname : string; var xmin, xmax : integer ) : boolean; overload;
function GetColumnMinMax( table : TDataSet; colname : string; var xmin, xmax : integer ) : boolean; overload;

procedure GetColStats( table : TDataSet; fieldnam : string; var xsum, xmean, xstd, xminimum, xmaximum : extended );

function SumOfIntegerField( table : ttdbtable; intfieldname : string ): integer;

function Filtered_SumOfIntegerField( table : ttdbtable; filteredfield, filtervalue, intfieldname : string ): integer;

function Filtered_IntegerColumn( table : ttdbtable; filteredfield, filtervalue, intfieldname : string;
                                 var x : tdoubledynarray ): boolean;

function FilterStr_IntegerValue( table : ttdbtable; filterstr : string; intfieldname : string ): integer;

implementation
uses ustats, ustringlist, math, idglobal, sysutils, udynlists;


function GetTableFreqDist( table : ttdbtable; filteredfield, filtervalue, namefield, countfield : string; strfreqs : TDynIntStrArr ) : boolean;
var i :integer; v : tintstr;
// NB: if filteredfield = '' then NO filtering takes place
begin
result := false;
try

  finalize( strfreqs );

  with table do
  begin

   if filteredfield <> '' then
   begin
    filtered := false;
    filter   :=  filteredfield  + ' = ' + quotedstr( filtervalue );
    filtered := true;
   end;

   first;
   while not eof do
   begin

     i := InIntStrList( strfreqs, fieldbyname(namefield).AsString );

     if i = -1 then
     begin

       v.str := fieldbyname(namefield).AsString;
       v.x   := fieldbyname('countfield').AsInteger;

       if not AddIntStr( strfreqs, v ) then exit;

     end
     else inc( strfreqs[ i ].x, fieldbyname('countfield').AsInteger );

     next;
   end;

   if filteredfield <> '' then filtered := false;
  end;

except
 exit
end;
result := true;
end;

function GetColumnMinMax( table : ttdbtable; colname : string; var xmin, xmax : integer ) : boolean;
var t :integer;
begin
result := false;
try

  with table do
  begin

{   if colname <> '' then
   begin
    filtered := false;
    filter   := colname;
    filtered := true;
   end;  }

   first;
   xmin := maxint;
   xmax := -maxint;
   while not eof do
   begin

     t := fieldbyname( colname ).asinteger;

     if t < xmin
      then xmin := t;

     if t > xmax
      then xmax := t;

     next;
   end;

  end;

except
 exit
end;
result := true;
end;

function GetColumnMinMax( table : TDataSet; colname : string; var xmin, xmax : integer ) : boolean;
var t :integer;
begin
result := false;
try
  if table = nil then exit;
  table.first;
  xmin := maxint;
  xmax := -maxint;
  while not table.eof do
  begin
    t := table.fieldbyname( colname ).asinteger;
    if t < xmin then xmin := t;
    if t > xmax then xmax := t;
    table.next;
  end;
except
 exit
end;
result := true;
end;


function GetColumnIntValues( table : ttdbtable; colname : string; var x : tintegerdynarray; xappend : boolean ) : boolean;
var t :integer; bm : tbookmark;
begin
result := false;
try

  if not xappend
   then finalize( x );

  with table do
  begin
   bm := getbookmark;
   disablecontrols;
   first;
   while not eof do
   begin

     t := fieldbyname( colname ).asinteger;

     if t > 0 then
      if not addint( x, t ) then exit;

     next;
   end;
   gotobookmark( bm );
   enablecontrols;
  end;

except
 exit
end;
result := true;
end;


function SumOfIntegerField( table : ttdbtable; intfieldname : string ): integer;
//var bm : tbookmark;
begin
result := 0;
try

  with table do
  begin
   if not active then exit;
   if isempty then exit;
   try
//     bm := getbookmark;
     disablecontrols;
     first;
     while not eof do
     begin
      result := result + fieldbyname( intfieldname ).asinteger;
      next;
     end;
   finally
//     gotobookmark( bm );
     enablecontrols;
   end;
  end;

except
 exit
end;
end;

function Filtered_SumOfIntegerField( table : ttdbtable; filteredfield, filtervalue, intfieldname : string ): integer;
begin
result := 0;
try

  with table do
  begin
   if not active then exit;
   if isempty then exit;

   try

     if filteredfield <> '' then
     begin
      filtered := false;
      filter   :=  filteredfield  + ' = ' + quotedstr( filtervalue );
      filtered := true;
     end;

     first;
     while not eof do
     begin
      result := result + fieldbyname( intfieldname ).asinteger;
      next;
     end;

   finally
    filtered := false;
   end;
  end;

except
 exit
end;
end;

function Filtered_IntegerColumn( table : ttdbtable; filteredfield, filtervalue, intfieldname : string;
                                  var x : tdoubledynarray ): boolean;
begin
result := false;
try

  finalize( x );

  with table do
  begin

     if not active then exit;
     if isempty then exit;

     try

       if filteredfield <> '' then
       begin
        filtered := false;
        filter   :=  filteredfield  + ' = ' + quotedstr( filtervalue );
        filtered := true;
       end;

       first;
       while not eof do
       begin
        if not adddouble( x, fieldbyname( intfieldname ).asinteger ) then exit;
        next;
       end;

     finally
      filtered := false;
     end;

  end;

except
 exit
end;
result :=true;
end;

function FilterStr_IntegerValue( table : ttdbtable; filterstr : string; intfieldname : string ): integer;
begin
result := -1;
try

  if filterstr = '' then exit;

  with table do
  begin

     if not active then exit;
     if isempty then exit;

     try

       filtered := false;
       filter   := filterstr;
       filtered := true;

       result :=  fieldbyname( intfieldname ).asinteger;

     finally
       filtered := false;
     end;

  end;

except
 exit
end;
end;


procedure GetColStats( table : TDataSet; fieldnam : string; var xsum, xmean, xstd, xminimum, xmaximum : extended );
var s : Tstringlist; arr : tdoubledynarray; n : integer; bm : Tbookmark;
begin
s := Tstringlist.create;
with Table do
 if active then
 try
   disablecontrols;
   bm := getbookmark;
   getfieldnames( s );
   uppercaselist( s );
   if s.indexof( fieldnam ) > -1 then
   if fieldbyname( fieldnam ).DataType in [ ftSmallint, ftInteger, ftFloat ] then
   begin
    first;
    n := 0;
    setlength( arr, recordcount );
    while not eof do
    begin
     arr[ n ] := fieldbyname( fieldnam ).asfloat;
     inc( n );
     next;
    end;
   end;
   finally
    gotobookmark( bm );
    enablecontrols;
   end;

   xsum := sum( arr );
   mymeanandstddev( arr, xmean, xstd );
   xminimum := minvalue( arr );
   xmaximum := maxvalue( arr );

freeandnil( s );
end;


end.
