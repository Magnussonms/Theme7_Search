unit ufsorttools;

interface

uses types, utypes, classes;

type

  Tarrayrec = record
   A : array[0..1] of double;
  end;

function Sorter2010( selind : integer ) : boolean;

var
    arrayrec : Tarrayrec;
 //   Larr : Tstlarray; // Berlin

    sortindex : integer;

    idsortarr : tdoublempp;

implementation
uses utemplateprobabilities, math, uddura, ustats, uselbuftools, uvariables,
ubpfunctions, umpmtfunctions, udynsort, udynlists, urawdata, ueventtools,
sysutils;

var qqlist : tstringlist;

function FirstTimeOfId( id : integer ): integer;
begin
 result := sert( bp[id]^.b_ser, 1 );
end;

function CompareInts( const E1, E2 ) : integer;  far;
var
  R1, R2  : Tarrayrec;
begin
  R1 := Tarrayrec(E1);
  R2 := Tarrayrec(E2);

  Result := round( R2.A[1] - R1.A[1] );
end;

function CompareDouble( const E1, E2 ) : integer;  far;
var
  R1, R2  : Tarrayrec;
begin
  R1 := Tarrayrec(E1);
  R2 := Tarrayrec(E2);

  if R2.A[1] < R1.A[1] then result := -1;
  if R2.A[1] = R1.A[1] then result := 0;
  if R2.A[1] > R1.A[1] then result := 1;

  //Result := round( R2.A[1] - R1.A[1] );
end;

function Sorter2010( selind : integer ) : boolean;
var i, id, naswitches : integer; xMean, xMedian, xstd, xMin, xMax : double; list : tintegerdynarray;
begin
result := false;
xMean := 0;
xMedian := 0;
try

 finalize( idsortarr );

 if length( selectiondynintbuf ) <= 0 then exit;

 setlength( idsortarr, length( selectiondynintbuf ), 2 );

 for i := 0 to high( selectiondynintbuf ) do
 begin

    id := selectiondynintbuf[ i ];

    idsortarr[ i, 0 ] := id;

   { if id > nprim
     then GetpStats( 1, id, xMean, xMedian, xstd, xMin, xMax );}

    with bp[ id ]^ do
    begin
      if ( selind = 0 ) or ( id <= nprim ) then idsortarr[ i, 1 ] := n;
      if id > nprim then
      begin
        if selind = 1  then idsortarr[ i, 1 ] := Len;
        if selind = 2  then idsortarr[ i, 1 ] := Level;
        if inrange( selind, 3, 4 )  then
         if not  NActorsInPat( id, nactors, naswitches ) then exit;
        if selind = 3  then idsortarr[ i, 1 ] := nactors;
        if selind = 4  then idsortarr[ i, 1 ] := naswitches;
        if selind = 5  then idsortarr[ i, 1 ] := -FirstTimeOfId( id );
        if selind = 6  then idsortarr[ i, 1 ] := PatDuration( id );
        if selind = 7  then idsortarr[ i, 1 ] := xMean;
        if selind = 8  then idsortarr[ i, 1 ] := -log10( NewPofTemplate( id ));
        if selind = 9  then idsortarr[ i, 1 ] := -log10( PofQ( id ));

        if selind = 10 then
        begin
         finalize( list );
         GetDiffPrimIdsInPatDyn( id, list );
         idsortarr[ i, 1 ] := length( list );
         finalize( list );
        end;

        if selind = 11 then
        begin
         finalize( list );
         GetDiffPrimIdsInPatDyn( id, list );
         DiffItemsOfIdslist( list, nprim+1, qqlist );
         idsortarr[ i, 1 ] := qqlist.count;
         finalize( list );
        end;
      end;
    end;
  end;

 if not SortdoublemppByCol( idsortarr, 1 ) then exit;

 finalize( selectiondynintbuf );
 for i := 0 to high( idsortarr ) do
   addint( selectiondynintbuf, round( idsortarr[ i, 0 ] ) );

except
 exit;
end;
result := true;
end;

initialization

  qqlist := tstringlist.create;

finalization

  freeandnil( qqlist );

end.
