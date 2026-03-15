unit ulinkCluster;

interface

uses utypes, ubpfunctions, types;

function GetAllSingleLinkClusteres( var linkclusters : tmpp ): boolean;

function GetLinkClusterForEachNode( var linkclusters : tmpp ): boolean;

function SelectIds( x : tintegerdynarray ): boolean;

function FindLongest( q : tmpp ) : integer;

function GetMaxLenId( x : tintegerdynarray ): integer;

function SelectLongestIds( x : tmpp ): boolean;

implementation
uses urawdata, uvariables, udynlists, idglobal, sysutils;

function HasCommonRow( x, y : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( x ) do
   for j := 0 to high( y ) do
    if IdentDynLists( x[ i ], y[ j ] ) then
    begin
      result := true;
      exit;
    end;

except
 exit
end;
end;

function HasCommonColumn( qq, ww : tintegerdynarray; x, y : tmpp ): boolean;
var i, j, k :integer; f : boolean;
begin
result := false;
try

  if length( x[0] ) <> length( y[0] ) then exit;

  for i := 0 to high( x ) do
   for j := 0 to high( y ) do
   if qq[ i ] = ww[ j ] then //same event-type
   begin

    f := IdentDynLists( x[ i ], y[ j ] );

    if f then
    begin
      //same occurrence times also
      result := true;
      exit;
    end;
   end;

except
 exit
end;
end;


function FindLongest( q : tmpp ) : integer;
var i, k : integer;
begin
result := -1;
try

  k := -1;
  for I := 0 to high( q ) do
   if length( q[ i ] ) > k then
   begin
    k := length( q[ i ] );
    result := i;
  end;


except
 exit;
end;
end;

function SelectIds( x : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  for I := nprim+1 to nnodes do
    bp[ i ]^.selected := inlist( x, i );

except
 exit
end;
result := true;
end;

function GetMaxLenId( x : tintegerdynarray ): integer;
var i, k : integer;
begin
result := -1;

if length( x ) > 0 then
try

    k := -1;
    for i := 0 to high( x ) do
      if bp[ x[ i ] ]^.len > k then
      begin
       k := bp[ x[ i ] ]^.len;
       result := x[ i ];
      end;

except
   exit
end;
end;

function GetMaxLength( x : tintegerdynarray ): integer;
var i, k : integer;
begin
result := -1;

if length( x ) > 0 then
try

    k := -1;
    for i := 0 to high( x ) do
      if bp[ x[ i ] ]^.len > k then
      begin
       k := bp[ x[ i ] ]^.len;
       result := x[ i ];
      end;

except
   exit
end;
end;


function SelectLongestIds( x : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  for I := nprim+1 to nnodes do
    bp[ i ]^.selected := false;

  for I := 0 to high( x ) do
  if length( x[ i ] ) > 0 then
  begin
    j := GetMaxLenId( x[ i ] );
    if j > -1
     then bp[ j ]^.selected := true;
  end;

except
 exit
end;
result := true;
end;


function GetLinkClusterForEachNode( var linkclusters : tmpp ): boolean;
var i, j, k, common, fcom, lcom :integer; x, w, q : tintegerdynarray; occarr : tppattab;
var patocc1, patocc2 : tmpp;
begin
result := false;
occarr := nil;
try

  finalize( linkclusters );
  setlength( linkclusters, nnodes + 1 );
  new( occarr );

  for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
  begin

     finalize( x );
     finalize( linkclusters[ i ] );
     addint( x, i );
     bp[ i ]^.selected := false;

     GetTerminalIdsList( i, w );

     PatUpTabs22( i ); { --> PatAbsTab }
     if not AbsTab2DynColumns( nofnode( i ), lengthofnode( i ), patocc1 ) then exit;

     for j := nprim+1 to nnodes do
     if ( bp[ j ]^.selected ) and ( bp[ i ]^.n = bp[ j ]^.n ) then
     begin

        GetTerminalIdsList( j, q );

        PatUpTabs22( j ); { --> PatAbsTab }
        with bp[ j ]^ do
         if not AbsTab2DynColumns( nofnode( j ), lengthofnode( j ), patocc2 ) then exit;

        if i <> j then
         if HasCommonColumn( w, q, patocc1, patocc2 ) then
         begin

           addintifnew( linkclusters[ i ], j );

           bp[ j ]^.selected := false;

         end;

     end;

{     if length( x ) > 1 then
     begin

      // setlength( linkclusters, length( linkclusters ) + 1 );

       CopyList2List( x, linkclusters[ i ] );

     end;
     }
  end;

finally
 dispose( occarr );
end;
result := true;
end;


function GetAllSingleLinkClusteres( var linkclusters : tmpp ): boolean;
var i, j, k :integer; x, w, q : tintegerdynarray; occarr : tppattab;
var patocc1, patocc2 : tmpp;
begin
result := false;
occarr := nil;
try

  finalize( linkclusters );
  new( occarr );

  for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
  begin

    finalize( x );
    addint( x, i );
    bp[ i ]^.selected := false;

    k := 0;
    while k <= high( x ) do
    begin

       GetTerminalIdsList( x[ k ], w );

       PatUpTabs22( x[ k ] ); { --> PatAbsTab }

       if not AbsTab2DynColumns( nofnode( x[ k ] ), lengthofnode( x[ k ] ), patocc1 ) then exit;

       for j := nprim+1 to nnodes do
       if ( bp[ j ]^.selected ) and ( bp[ x[ k ] ]^.n = bp[ j ]^.n ) then
       begin

          GetTerminalIdsList( j, q );

          PatUpTabs22( j ); { --> PatAbsTab }
         // with bp[ j ]^ do
           if not AbsTab2DynColumns( nofnode( j ), lengthofnode( j ), patocc2 ) then exit;

          if x[ k ] <> j then
           if HasCommonColumn( w, q, patocc1, patocc2 ) then
           begin

             addintifnew( x, j );

             bp[ j ]^.selected := false;

           end;

       end;
       inc( k );
     end;

     if length( x ) > 1 then
     begin

       setlength( linkclusters, length( linkclusters ) + 1 );

       CopyList2List( x, linkclusters[ high( linkclusters ) ] );

     end;

  end;

finally
 dispose( occarr );
end;
result := true;
end;


end.
