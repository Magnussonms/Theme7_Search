unit utframes;

// The T-container is the double-series of pattern that contains the occurrences of other patterns
// It is thus possible to group patterns according to their container/contained relationship.

// patterns (i.e., interval series) that contain complete occurrences of other patterns (intervals)
// are called T-containers or t-frames?
// in some cases all intervals of double-series X (patterns) are contined within a T-container Y,
// but in other cases ony some occurrences of X are contained in Y.
// Also sometimes all occurrences of containter Y contain an instance of X,
// while at other times all occurrences of Y contain at least one X......etc.

interface
uses forms, udatamodule, uvariables, urawdata,
utypes, udynlists, unodeser2010, Data.DB, TdbDataSet, udmictoo,
  FireDAC.Comp.Client;

var dslist : tdyndouble_series_list;

function FrameTableSelection( ds : TDataSet; scope : integer ): boolean;

function UpBpDoubleSeriesList( var x : Tdyndouble_Series_List; i1, i2 : integer ) : boolean;

function IsAssigned2SideDir( x : T2sideDir ): boolean;

//function UpFrameDir : boolean;
function UpFrameDir2011( x : Tdyndouble_Series_List; i1 : integer ) : boolean;

function CheckOne2One( idfirst : integer ) : boolean;

function SelectAllFrames( ds : TDataSet ) : boolean;
function UnSelectAllFrames( ds : TDataSet ) : boolean;

function SelectAllFramed( ds : TDataSet ) : boolean;
function UnSelectAllFramed( ds : TDataSet ) : boolean;

function ExecFrameSelection( ds : TDataSet; filterstr : string ): boolean;

function FramesFramedExist( w : byte ): boolean;
function NonFramesFramedExist( w : byte ): boolean;

function SelWithFramesFramedOf( ix : integer; w : byte ): boolean;

implementation
uses udoubleseries, ushowprogress, utabletools, ubpfunctions, math, usertools,
dialogs, sysutils, umhstools;

function DserAcontainsB( a, b : Tdyndouble_Series; one2one : boolean ): boolean;
var i, j, k :integer;  found : boolean;
begin
result := false;
try

 if one2one then
 begin

    if (( length( a[ 0 ] ) <> length( b[ 0 ] ))) then exit;

    for i := 0 to high( b[ 0 ] ) do
     if not ( inrange( b[ 0, i ], a[ 0, i ], a[ 1, i ] ) and
              inrange( b[ 1, i ], a[ 0, i ], a[ 1, i ] )) then exit;

    result := true;
    exit;

 end;

 k := 0;
 for i := 0 to high( b[ 0 ] ) do
 begin

    found := false;
    for j := k to high( a[ 0 ] ) do
    begin
       if inrange( b[ 0, i ], a[ 0, j ], a[ 1, j ] ) and
          inrange( b[ 1, i ], a[ 0, j ], a[ 1, j ] ) then
          begin
           found := true;
           k := j;
           break;
          end;
      k := j;
    end;

    if not found then exit;
 end;

except
 exit
end;
result := true;
end;


{
function NodeAconftainsB( ida, idb : integer ): boolean;
var i, j :integer; a, b :  Tdyndouble_Series;
begin
result := false;
try

if ( nofnode( ida ) > 0 ) and ( nofnode( idb ) > 0 ) then
begin
 DoubleSeries2Dyn( ida, a );

 DoubleSeries2Dyn( idb, b );

 result := DserAcontainsB( a, b );

 finalize( a );
 finalize( b );
end;

except
 exit
end;
end;
}


function CheckOne2One( idfirst : integer ) : boolean;
var i, j, k, w :integer;
begin
result := true;
if not xyzonetoone then exit;
result := false;
try

  for w := 0 to 1 do
    for i := idfirst to high( framedir[ w ] ) do
       for j := 0 to high( framedir[ w, i ] ) do
        if nofnode( framedir[ w, i, j ] ) <> nofnode( i ) then
        begin
          exit;
        end;

except
 exit
end;
result := true;
end;

function UpBpDoubleSeriesList( var x : Tdyndouble_Series_List; i1, i2 : integer ) : boolean;
var i, j, k :integer;
begin
result := false;
try

  InitDoubleSeriesList( x );

  if i2 > i1 then
    for i := i1 to i2 do
    begin
      setlength( x, length( x ) +1 );
      DoubleSeries2Dyn( i, x[ high( x ) ] );
    end;

finally

end;
result := true;
end;


(*function UpFrameDir : boolean;
var i, j, n0, n1, sel0, sel1 :integer; a, b :  Tdyndouble_Series;
begin
result := false;
try

  Initialize2sideDir( FrameDir );

  if nnodes > nprim then
    for i := nprim+1 to nnodes do
    begin

      DoubleSeries2Dyn( i, a );

     for j := nprim+1 to nnodes do
     if i <> j then
     begin

       DoubleSeries2Dyn( j, b );

       if DserAcontainsB( a, b, xyzonetoone ) then
         if not AddTo2SideDir( FrameDir, 0, i, j )
          then exit;

       if DserAcontainsB( b, a, xyzonetoone ) then
         if not AddTo2SideDir( FrameDir, 1, i, j )
          then exit;

     end;
    end;

    if not Count2sideDir(  n0, n1, sel0, sel1 ) then exit;

    showmessage('n0 = '   + inttostr( n0 )     + '   n1 = '   + inttostr( n1 ));
    showmessage('sel0 = ' + inttostr( sel0 ) + '   sel1 = ' + inttostr( sel1 ));

     if not CheckOne2Onethen
     begin
       showmessage('One2one error');
     end;

except
 exit
end;
result := true;
end;
*)
function UpFrameDir2011( x : Tdyndouble_Series_List; i1 : integer ) : boolean;
var i, j, n0, n1, sel0, sel1 :integer; a, b :  Tdyndouble_Series;
begin
result := false;
try

  Initialize2sideDir( FrameDir );

  for i := 0 to high( x ) do
     for j := 0 to high( x ) do
     if i <> j then
     begin

       if DserAcontainsB( x[ i ], x[ j ], xyzonetoone ) then
         if not AddTo2SideDir( FrameDir, 0, i + i1, j + i1 )
          then exit;

       if DserAcontainsB( x[ j ], x[ i ], xyzonetoone ) then
         if not AddTo2SideDir( FrameDir, 1, i + i1, j + i1 )
          then exit;

    end;

    if not Count2sideDir(  n0, n1, sel0, sel1 ) then exit;

   // showmessage('n0 = '   + inttostr( n0 )     + '   n1 = '   + inttostr( n1 ));
   // showmessage('sel0 = ' + inttostr( sel0 ) + '   sel1 = ' + inttostr( sel1 ));

except
 exit
end;
result := true;
end;


function SelWithFramesFramedOf( ix : integer; w : byte ): boolean;
var i, j :integer;
begin
result := false;
try

    if ( ix > high( FrameDir[ w ] )) or ( length( FrameDir[ w, ix ] ) = 0  )then
    begin
     for i := nprim+1 to nnodes do
       bp[ i ]^.selected := false;

     bp[ ix ]^.selected := true;
     result := true;
     exit;
    end;

    if ( ix <= high( FrameDir[ w ] )) then
    if ( length( FrameDir[ w, ix ] ) > 0 )then
      for i := nprim+1 to nnodes do
         if bp[ i ]^.selected then
          if not inlist( FrameDir[ w, ix ], i ) then
           bp[ i ]^.selected := false;

    bp[ ix ]^.selected := true;

except
 exit
end;
result := true;
end;

function IsAssigned2SideDir( x : T2sideDir ): boolean;
var i, j :integer;
begin
result := false;
try

  if ( length( x[ 0 ] ) = 0 ) and
     ( length( x[ 1 ] ) = 0 ) then exit;

except
 exit
end;
result := true;
end;

function FrameFramedSel( w, idx : integer; v : boolean ): boolean;
begin
result := true;
try
  if ( idx > high( FrameDir[ w ] ))
   then result := not v
   else
   if length( FrameDir[ w, idx ] ) = 0
      then result := not v
      else result := v;
except
 exit
end;
end;

function SelFrameFramedOfId( w, idx : integer; v : boolean ): boolean;
var i : integer;
begin
result := false;
try
bp[ idx ]^.selected := true;

 for i := nprim+1 to nnodes do
  with bp[ i ]^ do
   if selected then
   begin

      if v and (( idx > high( FrameDir[ w ] )) or ( not inlist( FrameDir[ w, idx ], i ))) then
      begin
       selected := false;
      end;

      if ( not v ) and ( idx <= high( FrameDir[ w ] )) and inlist( FrameDir[ w, idx ], i ) then
      begin
       selected := false;
      end;

   end;

bp[ idx ]^.selected := true;
except
 exit
end;
result := true;
end;

function FrameSelection( ds : TDataSet; w: byte; v : boolean ) : boolean;
var i :integer;
begin
result := false;
try

  if not inrange( w, 0, 1 ) then exit;

  if not IsAssigned2SideDir( FrameDir ) then exit;

  if not currentonly then
  begin
    ds.First;
    while not ds.Eof do
    begin
      if ds.FieldByName('selected').AsBoolean then
      begin
        ds.Edit;
        ds.FieldByName('selected').AsBoolean := FrameFramedSel( w, ds.FieldByName('id').AsInteger, v );
      end;
      ds.Next;
    end;
  end;

  if currentonly then
    if not SelFrameFramedOfId( w, currentid, v ) then exit;

except
 exit
end;
result := true;
end;

function SelectAllFrames( ds : TDataSet ) : boolean;
begin
result := false;
try

 if not FrameSelection( ds, 0, true ) then exit;

except
 exit
end;
result := true;
end;

function UnSelectAllFrames( ds : TDataSet ) : boolean;
begin
result := false;
try

 if not FrameSelection( ds, 0, false ) then exit;

except
 exit
end;
result := true;
end;

function SelectAllFramed( ds : TDataSet ) : boolean;
begin
result := false;
try

 if not FrameSelection( ds, 1, true ) then exit;

except
 exit
end;
result := true;
end;

function UnSelectAllFramed( ds : TDataSet ) : boolean;
begin
result := false;
try

 if not FrameSelection( ds, 1, false ) then exit;

except
 exit
end;
result := true;
end;

function ExecFrameSelection( ds : TDataSet; filterstr : string ): boolean;
var idfirst : integer; hasRandomFields : boolean;
begin
result := false;
try

  Initialize2sidedir( framedir );
  // Apply filter and get first id explicitly on the dataset
  ds.Filtered := False;
  ds.Filter := filterstr;
  ds.Filtered := True;
  ds.First;
  idfirst := -1;
  if ds.RecordCount > 0 then
    idfirst := ds.FieldByName('id').AsInteger;

  if idfirst > 0 then
  begin

    // Choose source based on presence of random-run fields by checking fields safely
    // If the dataset defines 'kind' and 'loop', treat it as random doubleseries
    hasRandomFields := (ds.FindField('kind') <> nil) and (ds.FindField('loop') <> nil);

    if hasRandomFields then
    begin
      if not UpTableDoubleSeriesList( dm.randomdoubleseriestable, filterstr, dslist ) then exit;
    end
    else
    begin
      if not UpTableDoubleSeriesList( dm.doubleseriestable, filterstr, dslist ) then exit;
    end;

    if not UpFrameDir2011( dslist, idfirst ) then exit;

{    if not CheckOne2One( idfirst ) then
    begin
      showmessage('One2one error');
    end;  }

    case Tframeindex of
      0 : if not SelectAllFrames( ds )   then exit;
      1 : if not UnSelectAllFrames( ds ) then exit;
    end;

    case Tframedindex of
      0 : if not SelectAllFramed( ds )   then exit;
      1 : if not UnSelectAllFramed( ds ) then exit;
    end;

  end;

except
 exit
end;
result := true;
end;

function FrameTableSelection( ds : TDataSet; scope : integer ): boolean;
var i, j, firstpatid, id, nofnode, noutside, ninside, kinds, loops, start : integer;  tinside, toutside : integer;
a : Tdyndouble_Series; dname : string; sub : string; fldKind, fldLoop: TField; kindExists, loopExists: Boolean;
begin
result := false;
try
 try

 if not dm.basetable.active then exit;
 if not ds.active then exit;

 fshowprogress.show;

 with dm.basetable do
 begin
   if scope > 0 then first;
   while not eof do
   begin

      dname := dm.basetable.fieldbyname('dataname').asstring;
      sub := 'dataname = ' + quotedstr( dname );

      with fshowprogress do
      begin
       label1.caption := dname;
       progressbar2.max := recordcount;
       progressbar2.position := 0;
       progressbar2.show;

       label1.show;
       label2.hide;
       label3.hide;
      end;

      kinds := 0;
      loops := 0;
      start := 0;
      // Detect random-run context by checking fields safely to avoid exceptions
      kindExists := ds.FindField('kind') <> nil;
      loopExists := ds.FindField('loop') <> nil;
      if kindExists then
        fldKind := ds.FieldByName('kind')
      else
        fldKind := nil;
      if loopExists then
        fldLoop := ds.FieldByName('loop')
      else
        fldLoop := nil;
      if kindExists and loopExists then
      begin
        // Compute max values of kind/loop across filtered dataset
        ds.DisableControls;
        try
          ds.First;
          while not ds.Eof do
          begin
            if fldKind.AsInteger > kinds then kinds := fldKind.AsInteger;
            if fldLoop.AsInteger > loops then loops := fldLoop.AsInteger;
            ds.Next;
          end;
        finally
          ds.EnableControls;
        end;
        start := 1;
      end
      else
      begin
        // Fields not present; keep defaults (start = 0)
      end;

      fshowprogress.progressbar1.min := 0;
      fshowprogress.progressbar1.max := kinds * loops;
      if start =  1 then
      with fshowprogress.label2 do
      begin
       caption := 'analyzing random data results';
       show;
      end;
      application.processmessages;

      for i := start to kinds do
       for j := start to loops do
       begin

          if start = 1 then
           fshowprogress.progressbar1.position := i * j;

          sub := 'dataname = ' + quotedstr( dname );

          if start = 1 then
          begin
           sub := sub + ' and kind = ' + quotedstr( inttostr( i ) );
           sub := sub + ' and loop = ' + quotedstr( inttostr( j ) );
          end;

          if not ExecFrameSelection( ds, sub ) then exit;

        end;
      if scope = 0 then
      begin
        result := true;
        exit;
      end;
    fshowprogress.progressbar2.position := recno;
    application.processmessages;
    next;
   end;
 end;
 if ds.state in [ dsedit ] then
 begin
  ds.post;
  ds.edit;
 end;
finally
  ds.filtered := false;
  fshowprogress.hide;
end;
except
 exit;
end;
result := true;
end;


function FramesFramedExist( w : byte ): boolean;
var i, j :integer;
begin
result := true;
try

  if not inrange( w, 0, 1 ) then exit;
  if length( FrameDir ) = 0 then exit;
  

  for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
   if length( FrameDir[ w, i ] ) >  0 then exit;

except
 exit
end;
result := false;
end;

function NonFramesFramedExist( w : byte ): boolean;
var i, j :integer;
begin
result := true;
try

  if not inrange( w, 0, 1 ) then exit;
  if length( FrameDir ) = 0 then exit;

  for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
   if length( FrameDir[ w, i ] ) =  0 then exit;

except
 exit
end;
result := false;
end;






function IsContainer( ): boolean;
var i, j :integer;
begin
result := false;
try

 for i := 0 to nnodes do



except
 exit
end;
result := true;
end;

function IsContained( ): boolean;
var i, j :integer;
begin
result := false;
try


except
 exit
end;
result := true;
end;


end.
