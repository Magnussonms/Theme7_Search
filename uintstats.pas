unit uintstats;

interface
uses uvariables, grids, utypes, types;

Procedure PatIntsStats2Grid( id : longint; stringgrid1 : tstringgrid );

Procedure OneColumnStats( id, icol : longint; var xmin, xmax : integer; var xmean, xmedian, xmode, xstd, xrange : extended);

var

   intsrealarr    : tdoubledynarray;
   intsintegerarr : Tintegerdynarray; //array of integer;
   intstatsdynarr : tdoublempp;//array of tdoubledynarray;
   graphdynarr    : tdoublempp;

implementation
uses udynlists, ustats, ubpfunctions, udaddmhs, math, SysUtils, Controls, umhs;

Procedure PatIntsStats2Grid( id : longint; stringgrid1 : tstringgrid);
var  i, j, nrows, ncols, xmin, xmax :  longint;  pTab : Tppattab;
xmean, xstd : extended;
begin

nrows := nofnode( id );
ncols := bp[id]^.len-1;

with stringgrid1 do
begin
 colcount := ncols+1;
 Rowcount :=  8 ;
 fixedcols := 1;
end;

setlength( intsrealarr, nrows );
setlength( intsintegerarr, nrows );

PatUpTabs22( id );

pTab := patinttab;

with stringgrid1 do
begin
  cells[ 0, 0 ] := 'Stats     ';
  cells[ 0, 1 ] := 'Min       ';
  cells[ 0, 2 ] := 'Max       ';
  cells[ 0, 3 ] := 'Mean      ';
  cells[ 0, 4 ] := 'Median    ';
  cells[ 0, 5 ] := 'Mode      ';
  cells[ 0, 6 ] := 'StdDev    ';
  cells[ 0, 7 ] := 'Max-Min+1 ';

  height := defaultrowheight * rowcount;
end;

with stringgrid1 do
for j := 1 to colcount-1 do
 for i := 1 to rowcount-1 do
   cells[ j, i ] := '';

setlength( intstatsdynarr, stringgrid1.colcount-1, stringgrid1.RowCount-1 );

setlength( graphdynarr, ncols, nrows );

// new 2019 feb 11 for the creating of T-intervalsgraph :
for j := 0 to ncols-1 do
   for i := 0 to nrows-1 do
      graphdynarr[ j, i ] := PTab^[ ( i * ncols ) + j+1 ];
// end


for j := 1 to ncols do
begin
   for i := 1 to nrows do
   begin
      intsrealarr[i-1]    := PTab^[ ( (i-1) * ncols ) + j ]; //GetTabValue( pTab, rowlength, j, i ) - t0;
      intsintegerarr[i-1] := PTab^[ ( (i-1) * ncols ) + j ]; //GetTabValue( pTab, rowlength, j, i ) - t0;
   end;

   mymeanandstddev( intsrealarr, xmean, xstd );
   xmin := minintvalue( intsintegerarr );
   xmax := maxintvalue( intsintegerarr );

   with stringgrid1 do
   begin
     ColWidths[0] := (defaultcolwidth * 2) + gridlinewidth;
     cells[ j, 0 ] := 'StatI' + inttostr( j );
     cells[ j, 1 ] := inttostr( xmin );
     cells[ j, 2 ] := inttostr( xmax );
     cells[ j, 3 ] := floattostrf( xmean , ffFixed, 7, 2);
    // cells[ j, 4 ] := floattostrf( median( intsrealarr ), ffFixed, 7, 2) ;  // Berlin
    // cells[ j, 5 ] := floattostrf( mode( intsrealarr ), ffFixed, 7, 2) ;
     cells[ j, 6 ] := floattostrf( xstd, ffFixed, 7, 2 );
     cells[ j, 7 ] := inttostr( xmax - xmin +1);
   end;

  stringgrid1.Align := alclient;

  intstatsdynarr[ j-1, 0 ] :=  xmin ;
  intstatsdynarr[ j-1, 1 ] :=  xmax ;
  intstatsdynarr[ j-1, 2 ] :=  xmean;
 // intstatsdynarr[ j-1, 3 ] :=  median( intsrealarr ) ;
//  intstatsdynarr[ j-1, 4 ] :=  mode( intsrealarr ) ;
  intstatsdynarr[ j-1, 5 ] :=  xstd;
  intstatsdynarr[ j-1, 6 ] :=  xmax - xmin +1;

 end;
end;

Procedure OneColumnStats( id, icol : longint; var xmin, xmax : integer; var xmean, xmedian, xmode, xstd, xrange : extended);
var  i, j, nrows, ncols : integer;  pTab : Tppattab; intsarr : tintegerdynarray; doublesarr : Tdoubledynarray;
begin

  nrows := nofnode( id );
  ncols := bp[id]^.len-1;

  setlength( doublesarr, nrows );
  setlength( intsarr, nrows );

  PatUpTabs22( id );

  pTab := patinttab;

  finalize( doublesarr );
  finalize( intsarr );

  for i := 1 to nrows do
  begin
      adddouble( doublesarr, PTab^[ ( (i-1) * ncols ) + icol ] );
      addint(    intsarr,    PTab^[ ( (i-1) * ncols ) + icol ] );
   end;

   mymeanandstddev( doublesarr, xmean, xstd );
   xmin := minintvalue( intsarr );
   xmax := maxintvalue( intsarr );
   xrange  := xmax - xmin +1;

 //  xmedian := median( doublesarr ) ;
 //  xmode   := mode(   doublesarr ) ;

end;



{Procedure PatIntsStats2Grid( id : longint; stringgrid1 : tstringgrid);
var  i, j, nrows, ncols, xmin, xmax :  longint;  pTab : Tppattab;
xmean, xstd : extended;
begin

if not assigned( vtsp ) then exit;

nrows := vtsp.nofnode( id );
ncols := vtsp.bp[id]^.len-1;

with stringgrid1 do
begin
 colcount := ncols+1;
 Rowcount :=  8 ;
 fixedcols := 1;
end;

setlength( intsrealarr, nrows );
setlength( intsintegerarr, nrows );

vtsp.PatUpTabs( id );

pTab := patinttab;

with stringgrid1 do
begin
  cells[ 0, 0 ] := 'Stats     ';
  cells[ 0, 1 ] := 'Min       ';
  cells[ 0, 2 ] := 'Max       ';
  cells[ 0, 3 ] := 'Mean      ';
  cells[ 0, 4 ] := 'Median    ';
  cells[ 0, 5 ] := 'Mode      ';
  cells[ 0, 6 ] := 'StdDev    ';
  cells[ 0, 7 ] := 'Max-Min+1 ';

  height := defaultrowheight * rowcount;
end;

with stringgrid1 do
for j := 1 to colcount-1 do
 for i := 1 to rowcount-1 do
   cells[ j, i ] := '';

for j := 1 to ncols do
begin
   for i := 1 to nrows do
   begin
      intsrealarr[i-1]    := PTab^[ ( (i-1) * ncols ) + j ]; //GetTabValue( pTab, rowlength, j, i ) - t0;
      intsintegerarr[i-1] := PTab^[ ( (i-1) * ncols ) + j ]; //GetTabValue( pTab, rowlength, j, i ) - t0;
   end;

   meanandstddev( intsrealarr, xmean, xstd );
   xmin := minintvalue( intsintegerarr );
   xmax := maxintvalue( intsintegerarr );

   with stringgrid1 do
   begin
     ColWidths[0] := (defaultcolwidth * 2) + gridlinewidth;
     cells[ j, 0 ] := 'StatI' + inttostr( j );
     cells[ j, 1 ] := inttostr( xmin );
     cells[ j, 2 ] := inttostr( xmax );
     cells[ j, 3 ] := floattostrf( xmean , ffFixed, 7, 2);
     cells[ j, 4 ] := floattostrf( median( intsrealarr ), ffFixed, 7, 2) ;
     cells[ j, 5 ] := floattostrf( mode( intsrealarr ), ffFixed, 7, 2) ;
     cells[ j, 6 ] := floattostrf( xstd, ffFixed, 7, 2 );
     cells[ j, 7 ] := inttostr( xmax - xmin +1);
   end;

   stringgrid1.Align := alclient;

 end;
end; }


end.



