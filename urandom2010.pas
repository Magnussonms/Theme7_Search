unit urandom2010;

interface

uses types, utypes;

function CreateRandomNlist( var x : tintegerdynarray; n : integer ): boolean;

function SwaprandomizeArr( var x : tintegerdynarray ): boolean;

//function TstringRandomize : boolean;

//function SwaprandomizeMT: boolean;

//function RandomizeMT2015( randtype : integer ): boolean;

//function PosBlockShuffle2015( intervals : TdynIntPairs ): boolean;

//function RandomizeMTseries2010( idser : integer; intervals : TdynIntPairs; kind : byte ): boolean;

function Shuffle( var x : tintegerdynarray; t1, t2 : integer ): boolean;
function Rotate(  var x : tintegerdynarray; t1, t2 : integer ): boolean;

function PositionShuffle( var x : tintegerdynarray; t1, t2 : integer ): boolean;

implementation
uses udataiotools, uvariables, sysutils, math, udatamodule, udyntools, udynsertools, udynlists, udynsort, usertools, urawdata, uobspertools;

var norandlist : tintegerdynarray;

tdiffs, rands : tintegerdynarray;

procedure swap(var a,b : integer );
var temp : integer;
begin
    temp := a;
    a := b;
    b := temp;
end;

(*
  function SwaprandomizeMT: boolean;
  var i, k :integer;
  begin
  result := false;
  try

    k := high( xtimes );
    if k < 1 then exit;

    for i := 1 to high( xtimes ) do
      swap( xtimes[ i ], xtimes[ random( k ) +1 ]);

  except
   exit
  end;
  result := true;
  end;
*)

function SwaprandomizeArr( var x : tintegerdynarray ): boolean;
var i, k :integer;
begin
result := false;
try

  k := high( x );
  if k < 2 then exit;

  for i := 1 to high( x ) do
    swap( x[ i ], x[ random( k ) +1 ]);

except
 exit
end;
result := true;
end;

function CreateRandomNlist( var x : tintegerdynarray; n : integer ): boolean;
var i :integer;
begin
result := false;
try

 setlength( x, n );

 for I := 0 to High( x ) do
  x[ i ] := i;

 swaprandomizearr( x );

except
 exit
end;
result := true;
end;


(*
  function MTRepeatCheck: boolean;
  var i, j, z :integer;
  begin
  result := false;
  try

    if length( xtimes ) > 1 then
     for i := 1 to mp[ nseries+1 ]-1 do
      for j := i+1 to mp[ nseries+1 ]-1 do
      if i <> j then
        if xtimes[ i ] = xtimes[ j ] then
        begin
          z := 1; // dummy
          exit;
        end;

  except
   exit
  end;
  result := true;
  end;
*)

function TOrderCheck( x : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

  if length( x ) > 1 then
   for i := 0 to High( x )-1 do
    if x[ i ] >= x[ i+1 ] then
      exit;

except
 exit
end;
result := true;
end;

(*
  function MTSerTOrderCheck( i : integer ): boolean;
  var j :integer; x : tintegerdynarray;
  begin
  result := false;
  try

    if mp[ i+1 ] - mp[ i ]-1 > 1 then
     for j := mp[ i ] to mp[ i+1 ] - 2 do
       if xtimes[ j ] >= xtimes[ j+1 ] then
       begin
        exit;
       end;

  except
   exit
  end;
  result := true;
  end;
*)

(*
  function FullMTTOrderCheck( ns : integer ): boolean;
  var i :integer;
  begin
  result := false;
  try

     for I := 1 to ns do
       if not MTSerTOrderCheck( i ) then
       begin
         exit;
       end;

  except
   exit
  end;
  result := true;
  end;
*)

(*
  function TstringRandomize : boolean;
  var i, j, k, w :integer; x : tintegerdynarray;
  begin
  result := false;
  try

     if not Reset2RawData then exit;

     nseries := nprim;

     w := mp[ 1 ];

     if not MTRepeatCheck then
       begin
         halt;
       end;

     if not FullMTTOrderCheck( nseries ) then
      begin
        halt;
      end;

     if not SwaprandomizeMT then exit; // positions swapped within and across series

     if not MTRepeatCheck then
     begin
       halt;
     end;

     for I := 1 to nseries do // sort each series
     begin

       setlength( x, mp[ i+1 ] - mp[ i ] );

       k := 0;
       for j := mp[ i ] to mp[ i+1 ]-1 do
       begin
         x[ k ] := xtimes[ j ];
         inc( k );
       end;

       if k <> length( x ) then
       begin
         halt;
       end;

       if bp[ i ]^.n <> length( x ) then
       begin
         halt;
       end;

       if length( x ) > 1 then
       begin

           if not SortIntegerDynArray( x, 0 ) then
           begin
            halt;
           end;

           if not RepeatCheck( x ) then
           begin
             halt;
           end;

           // check order:
           if not TOrderCheck( x ) then
           begin
             halt;
           end;

           if not CopyArr2MTseries( x, i ) then
           begin
             halt;
           end;

           // check order:
           if not MTSerTOrderCheck( i ) then
           begin
              halt;
           end;

       end;
     end;
  except
   exit
  end;
  result := true;
  end;
*)

(*
begin
  { Fill the array with numbers in order. }
  for i := 1 to MaxSize do
    arr[i] := i;
  { Now shuffle the array. }

  for i := 1 to MaxSize do
    swap(arr[i],arr[random(MaxSize)+1]);
  { Show the shuffled array. }
  for i := 1 to MaxSize do
    writeln(i:2, arr[i] : 5);
end;
*)


function Shuffle( var x : tintegerdynarray; t1, t2 : integer ): boolean;
var n, m :integer;
begin
result := false;
try

  n := length( x );
  m := t2 - t1 +1;
  finalize( x );

  while length( x ) < n do
    addintifnew( x, random( m ) + t1 );

  SortIntegerDynArray( x, 0 );

except
 exit
end;
result := true;
end;

function Rotate( var x : tintegerdynarray; t1, t2 : integer ): boolean;
var i, k, m :integer;
begin
result := false;
try

  m := t2 - t1 +1;
  k := random( m );

  for i := 0 to high( x ) do
    x[ i ] := (( ( x[ i ] - t1 ) + k ) mod m ) + t1;

  SorTIntegerDynArray( x, 0 );

except
 exit
end;
result := true;
end;

//========= TimeUnitShuffle:



(*
  function PrepPosShuffleForSampleInterval( t1, t2 : integer ): boolean;
  begin
  result := false;
  try

    if not GetAllDiffValuesInPeriod( t1, t2, tdiffs ) then exit;

    // create length( tdiffs ) unique random values in randis
    // thereby establishing a one-to-one correspondence between each occurrence position and a unique random number
    // in the same interval, [ t1, t2 ]:

    if not GenUniqueRandomArrOfInterval( length( tdiffs ), t1, t2, rands ) then exit;

    // this allowes replacing tdiffs[ i ] by rands[ i ] within this interval [ t1, t2 ]

  except
   exit
  end;
  result := true;
  end;
*)

function PositionShuffle( var x : tintegerdynarray; t1, t2 : integer ): boolean;
var i, k :integer;
begin
result := false;
try

//NB: assumes that for [ t1, t2 ] PreparePosShuffleForSample has been run.

      for i := 0 to High( x ) do
        if inrange( x[ i ], t1, t2 ) then
        begin
          k := IndexInList( tdiffs, x[ i ] );
          x[ i ] := rands[ k ];
        end;

      SortIntegerDynArray( x, 0 );

except
 exit
end;
result := true;
end;


//============ end TimeUnitShuffle ========================

(*
  function RandomizeMTseries2010( idser : integer; intervals : TdynIntPairs; kind : byte ): boolean;
  var i, k, m :integer;   x, y, z : tintegerdynarray;
  begin
  result := false;
  try

    finalize( z );
    SerId2DynIntarr( idser, x );

    for i := 0 to high( intervals ) do
    begin

      if not GetSubSerofInterval( x, intervals[ i, 1 ], intervals[ i, 2 ], y ) then exit;

      case kind of
        1 : shuffle( y, intervals[ i, 1 ], intervals[ i, 2 ] );
        2 : rotate(  y, intervals[ i, 1 ], intervals[ i, 2 ] );
      end;

      if not addBtoA( z, y ) then exit;
    end;

    for i := 0 to high( z ) do
      xtimes[ mp[ idser ] + i ] := z[ i ];

    //if not CopyDynArr( z, x ) then exit;

  except
   exit
  end;
  result := true;
  end;
*)

(*
  function PosBlockShuffle2015( intervals : TdynIntPairs ): boolean;
  var i, j, k :integer;   x : tintegerdynarray;
  begin
  result := false;
  try

    for i := 0 to high( intervals ) do  // for each sample interval
    begin

      if not PrepPosShuffleForSampleInterval( intervals[ i, 1 ], intervals[ i, 2 ] ) then exit;

      for j := 0 to nseries do
       if not inlist( norandlist, i ) then
       begin

         SerId2DynIntarr( j, x );

         if not PositionShuffle( x, intervals[ i, 1 ], intervals[ i, 2 ] ) then exit;

         // copy series, just position shuffled within current interval, back to xtimes (each full series copied once for each interval):
         for k := 0 to high( x ) do
          xtimes[ mp[ j ] + k ] := x[ k ];

      end;
     end;
  except
   exit
  end;
  result := true;
  end;

*)


function GetNonRandSerIds : boolean;
var id : integer; q : boolean;
begin
result := false;

 q := basetablefieldnames.indexof( 'canrandomize' ) > 0;

 finalize( norandlist );
 with dm.eventtypetable do
 begin
   disablecontrols;
   first;
   while not eof do
   begin

     id := eventtypelist.indexof( lowercase( fieldbyname('eventtype').asstring )) + 1;

     if id > 0 then
     if q
      then
       if (( lowercase( fieldbyname('canrandomize').asstring ) = 'n' ))
             then if not addint( norandlist, bp[ id ]^.b_ser ) then exit
      else
       if (( lowercase( fieldbyname('norandom').asstring ) = 'y' ))
             then if not addint( norandlist, bp[ id ]^.b_ser ) then exit;

     next;
   end;
   enablecontrols;
 end;

result := true;
end;

(*
  function RandomizeMT2015( randtype : integer ): boolean;
  var i, j :integer; sampleintervals : TdynIntPairs;
  begin
  result := false;
  try

   if ( inrange( randtype, 1, 2 ) = false ) and ( randtype <> 4 )then exit;

   if not Periods2DynIntervals( sampleintervals ) then exit;

   if not GetNonRandSerIds then exit;

   if randtype < 4 then
    for i := 1 to nseries do
     if not inlist( norandlist, i ) then
      if not RandomizeMTseries2010( i, sampleintervals, randtype ) then exit;

   if randtype = 4 then
      if not PosBlockShuffle2015( sampleintervals ) then exit;

  except
   exit
  end;
  result := true;
  end;

*)
(*
function TimeBlockRandomizeMT2015( randtype : integer ): boolean;
var i, j :integer; y : TdynIntPairs;
begin
result := false;
try

 if not inrange( randtype, 4, 4 ) then exit;

 if not Periods2DynIntervals( y ) then exit;

 if not GetNonRandSerIds then exit;

{ if randtype < 4 then
  for i := 1 to nseries do
   if not inlist( norandlist, i ) then
    if not RandomizeMTseries2010( i, y, randtype ) then exit;}

 if randtype = 4 then
  for i := 0 to length( y ) do //for all periods, samples, intervals
    if not PositionShuffle( y[ i, 1 ], y[ i, 2 ] ) then exit;

except
 exit
end;
result := true;
end;
*)

(*
function RandomizeIntervals( var x : tintegerdynarray; intervals : TdynIntPairs; kind : byte ): boolean;
var i, k, m :integer;  y, z : tintegerdynarray;  // x and the intervals are assumed to be ordered
begin
result := false;
try

  finalize( z );

  for i := 0 to high( intervals ) do
  begin
    if not GetSubSerofInterval( x, intervals[ i, 1 ], intervals[ i, 2 ], y ) then exit;
    if kind = 0
     then shuffle( y, intervals[ i, 1 ], intervals[ i, 2 ] )
     else rotate(  y, intervals[ i, 1 ], intervals[ i, 2 ] );

    if not addBtoA( z, y ) then exit;
  end;

  if not CopyIntegerDynArr( z, x ) then exit;

except
 exit
end;
result := true;
end;
*)

end.
