unit u7Yroutines;

interface
uses types, u7const, utypes, u7types, unew7tools;

function AddYseries( var rcirec : Tptbrancharr; const rds : tmpp;
                     const rdssegs : tintegerdynarray; const rnds, rnsamples : integer;
                     var ry, rysegs, ryi1arr: tintegerdynarray; var riy, rynsers, riysegs  : integer): boolean;

function fGetYserindex( ser, seriesarr, i1arr : tintegerdynarray; nsers, n : integer): integer;

function IsReplacer( var x : Tptbrancharr; rcirecs : tcirecs; n : integer ): boolean;

function SearchSersInY( var cirec : Tptbrancharr; const rds : tmpp; const ry, ryi1arr : tintegerdynarray;
                               const rynsers, rnds : integer ): boolean;
function Yarr2Intdynarr( const ry : tintegerdynarray; const i1, n : integer; var x : tintegerdynarray ): boolean;

function IdentYsegments( const x : tintegerdynarray; const i1x, i1z, n : integer ): boolean;

function YArrRepeats( const ry, i1arr : tintegerdynarray; const n : integer ): integer;

var

iymax, levelmaxysers : integer;

ysermaxuse : double;

implementation

function AddYseries( var rcirec : Tptbrancharr; const rds : tmpp;
                     const rdssegs : tintegerdynarray; const rnds, rnsamples : integer;
                     var ry, rysegs, ryi1arr: tintegerdynarray; var riy, rynsers, riysegs  : integer): boolean;
var i, j, ndebug :integer;
begin
result := false;
try

for i := cbser to ceser do
  if rcirec[ i ] = -maxint then // was not found, add to y
  begin

   // data check -------------------------------------------------------
  { if Sumsegs( rdssegs, rnsamples ) <> rnds then  // data check
   begin
    riy := riy * 1;
    exit;
   end; }
   // end data check --------------------------------------------------

   ryi1arr[ rynsers ] := riy;
   if not CopyArraySegment( rds[ i - cbser ], ry, riy, rnds ) then exit;
   inc( riy, rnds );
   ryi1arr[ rynsers+1 ] := riy;

   if riy > cmax_y then
   begin
     ndebug := ndebug * 1;
     exit;
   end;


   {if YArrRepeats( ry, ryi1arr, rynsers ) > 0 then
   begin
     ndebug := ndebug * 1;  // error
   end; }

   // adding the segs of ds:
   if not CopyArraySegment( rdssegs, rysegs, riysegs, rnsamples + 1 ) then exit;
                            inc( riysegs, rnsamples + 1 );

   // data check -------------------------------------------------------
  { if Sumsegs( rdssegs, rnsamples ) <> rnds then // check
   begin
     riy := riy * 1;
     exit;
   end;}

  { j := ArraySumsegs( rysegs, rynsers+1, rnsamples ); // check
   if j <> riy then
   begin
     riy := riy * 1;
     exit;
   end; }
   // end data check --------------------------------------------------

   rcirec[ i ] := -(rynsers+1); // store yserid
   inc( rynsers );

   // now cirecs[ i ] should have a serid either in MPsample or in y:
   if rcirec[ i ] = -maxint then // should be inrange( cirecs[ ncirecs, iz ], -maxint+, -1 )
   begin
    //showmessage('Error: cirecs[ ncirecs, i ] = -maxint');
    j := j * 1;
    exit;
   end;

 end;

except
 exit
end;
result := true;
end;

function fGetYserindex( ser, seriesarr, i1arr : tintegerdynarray; nsers, n : integer): integer;
var i, j :integer; ident : boolean;
begin
result := - 1;
try

 for I := 0 to nsers-1 do
   if n = i1arr[ i+1 ] - i1arr[ i ] then
   begin

     ident := true;

     for j := 0 to n-1 do
       if ser[ j ] <> seriesarr[ i1arr[ i ] + j ] then
       begin
        ident := false;
        break; // not identical
       end;

     if ident then
     begin

       result := i;

       exit;

     end;


   end;

except
 exit
end;
end;

function SearchSersInY( var cirec : Tptbrancharr; const rds : tmpp; const ry, ryi1arr : tintegerdynarray;
                               const rynsers, rnds : integer ): boolean;
var i, j, Yserid :integer;
begin
result := false;
try

 // if a series was not found, then search in Y:
  for i := cbser to ceser do
    if cirec[ i ] = -maxint then
    begin
      Yserid := fGetYserindex( rds[ i - cbser ], ry, ryi1arr, rynsers, rnds );
      if Yserid > -1 then
          cirec[ i ] := -(Yserid+1);  // found
    end;

except
 exit
end;
result := true;
end;

function IsReplacer( var x : Tptbrancharr; rcirecs : tcirecs; n : integer ): boolean;
var i, kk :integer;
begin
result := false;
try
  // Does a cirecs replacer exist? I.e., does the node series pair already exist in cirecs?
  if n > 0 then
   for i := 0 to n-1 do
    if ( rcirecs[ i, cbser ] = x[ cbser ] ) and
       ( rcirecs[ i, ceser ] = x[ ceser ] ) then
     begin
       {if rcirecs[ rncirecs, clen ] > rcirecs[ i, clen ] then// replace if longer
       begin
        rcirecs[ i ] := rcirecs[ rncirecs ];
       end
       else }
       x[ cextra ] := i;
       result := true;
       exit;
     end;
except
 exit
end;
end;

function IdentYsegments( const x : tintegerdynarray; const i1x, i1z, n : integer ): boolean;
var i :integer;
begin
result := false;
try

  for I := 0 to n-1 do
    if x[ i1x + i ] <> x[ i1z + i ] then exit;


except
 exit
end;
result := true;
end;

function YArrRepeats( const ry, i1arr : tintegerdynarray; const n : integer ): integer;
var i, j, j1 : integer;
begin
result := 0;
try

for I := 0 to n-1 do
 begin

   j1 := i+1;

   if j1 <= n-1 then
     for j := j1 to n-1 do
       if ( i <> j ) then
         if IdentYsegments( ry, i1arr[ i ], i1arr[ j ], i1arr[ i+1 ] - i1arr[ i ] +1 ) then
             result := result + 1;

 end;
except
 exit
end;
end;

function Yarr2Intdynarr( const ry : tintegerdynarray; const i1, n : integer; var x : tintegerdynarray ): boolean;
var i : integer;
begin
result := false;
try

setlength( x, n );

for I := 0 to n-1 do
   x[ i ] := ry[ i1 + i ];

except
 exit
end;
result := true;
end;


end.
