unit ucitools2011;

interface

uses types, utypes;

function Fdynoccs( Fz : T2Dintegerdynarr;  i1, i2 : integer ) : integer;

{function SearchForCI( Fre : T2Dintegerdynarr; NA, NB, MinD : integer; bdens, crit : extended;
                      var d1, d2, xnab : integer; var p : extended  ): boolean; }

function UpZtable( fre : T2Dintegerdynarr; var z : tmpp; mind : integer ): boolean;

function MarkOffUnsignificantLengths( var z : tmpp; NA, NB, MinD : integer; bdens, crit : extended ): boolean;

//function GetEarliestCI( z : tmpp; NA, NB, MinD : integer; bdens, crit : extended; var xd1, xd2, xnab : integer; var pout : extended ): boolean;

var z   : tmpp;
 //   fre : T2Dintegerdynarr;

implementation
uses umpptools, udistandtest, ubintest2011, math, udynlists, udynsort, dialogs;

(*

  function SearchForCI( Fre : T2Dintegerdynarr; NA, NB, MinD: integer; bdens, crit : extended;
                        var d1, d2, xnab : integer; var p : extended  ): boolean;
  begin
  result := false;
  try

   d1   := -1;
   d2   := -1;
   p    := 99;
   xnab := -1;

   if not UpZtable( fre, z, mind ) then exit;

   if not MarkOffUnsignificantLengths( z, NA, NB, MinD, bdens, crit ) then exit;

   if not GetEarliestCI( z, NA, NB, MinD, bdens, crit, d1, d2, xnab, p ) then exit;  // j is the Z row index of the "earliest" significant case

   if p <= crit then
   begin
     result := true;
     exit
   end;

  except
   exit
  end;
  end;

*)
function Fdynoccs( Fz : T2Dintegerdynarr;  i1, i2 : integer ) : integer;
var i, mx : integer;
begin
try
result := -1;
if length( fz ) < 1 then exit;
if i1 > i2 then exit;

 mx := 0;
 for i := i1 to i2 do
  inc( mx, Fz[ i, 1 ] );

result := mx
except
 exit;
end;
end;


function UpZtable( fre : T2Dintegerdynarr; var z : tmpp; mind : integer ): boolean;
var i, j, k, len, nab, start :integer;
begin
result := false;
try

 start := 0;
 if not assigned( fre ) then
 begin
   showmessage('UpZtable: FRE not assigned( fre )');
   exit;
 end;

 while Fre[ start, 0 ] < mind do
 begin
  inc( start );
  if start > high( fre )
   then exit;
 end;

  finalize( z );

  for i := start to high( fre ) do
  begin

   for j := i to high( fre ) do
   begin

      setlength( z, length( z ) + 1, 6 );

     { nab := 0;
      for k := i to j do
       inc( nab, fre[ k, 1 ] ); }

      z[ high( z ), 0 ] := fre[ j, 0 ] - fre[ i, 0 ] +1;
      z[ high( z ), 1 ] := Fdynoccs( fre, i, j );
      z[ high( z ), 2 ] := i;
      z[ high( z ), 3 ] := j;
      z[ high( z ), 4 ] := fre[ i, 0 ];
      z[ high( z ), 5 ] := fre[ j, 0 ];

   end;

  end;

  if not SortmppByColReverse( z, 0 ) then exit;

except
 exit
end;
result := true;
end;

function MarkOffUnsignificantLengths( var z : tmpp; NA, NB, MinD : integer; bdens, crit : extended ): boolean;
var i, k, last, nabmax :integer;
procedure markoff;
var j, m : integer;
begin
  for j := last+1 to i do
   if z[ j, 0 ] = 0
    then z[ j, 0 ] := -99
    else z[ j, 0 ] := - z[ j, 0 ];

  for m := 0 to high( z ) do
  if z[ m, 0 ] >= -1 then
  begin
   if ( z[ m, 0 ] >= z[ i, 0 ] ) and
      ( z[ m, 1 ] <= z[ i, 1 ] ) then
      if z[ m, 0 ] = 0
          then z[ m, 0 ] := -99
          else z[ m, 0 ] := - z[ m, 0 ];
  end;
end;
begin
result := false;
try

  last := -1;
  nabmax := -1;
  k := 0;

  for i := 0 to high( z ) do
  if z[ i, 0 ] >= -1 then
  begin

    if z[ i, 1 ] > nabmax then
    begin
      nabmax := z[ i, 1 ];
      k      := i;
    end;

    if ( i = high( z )) or ( z[ i, 0 ] <> z[ i+1, 0 ] ) then
    begin
      if GeneralTestESBPCSDaniel( NA, z[ k, 1 ], 1. - power( 1. - bdens, z[ k, 0 ] - MinD )) >= crit
       then markoff;

      last := i;
      nabmax := -1;

    end;
  end;

except
 exit
end;
result := true;
end;

(*

  function GetEarliestCI( z : tmpp; NA, NB, MinD : integer; bdens, crit : extended; var xd1, xd2, xnab : integer; var pout : extended ): boolean;
  var i, m, k :integer; x : tmpp; p : extended;
  // j is the Z row index for the selected row (case) and p is the corresponding significant probability
  begin
  result := false;
  try

    xd1 := maxint;
    xd2 := -1;

    for i := 0 to high( z ) do
      if z[ i, 0 ] > -1 then
       AddToIntegerDynLists( x, z[ i, 2 ], i, true ); //allows sarting with the lowest i values below:

    if length( x ) > 0 then
    begin
      for m := 0 to high( x ) do
        for k := 0 to high( x[ m ] ) do
        begin

          i := x[ m, k ];

          if z[ i, 0 ] > -1 then
           if z[ i, 4 ] <= xd1 then
            begin

             p := GeneralTest2017( NA, z[ i, 1 ], 1. - power( 1. - bdens, z[ i, 0 ] - mind ));

             if p <= crit then
             begin

               if xd1 = z[ i, 4 ] then
                 if z[ i, 5 ] > xd2 then
                 begin
                   xd2 := z[ i, 5 ];
                   xnab   := z[ i, 1 ];
                   pout := p;
                 end;

               if xd1 > z[ i, 4 ]  then
               begin
                xd1  := z[ i, 4 ];
                xd2  := z[ i, 5 ];
                xnab := z[ i, 1 ];
                pout := p;
               end;

             end;

            end;
        end;
    end;
  except
   exit
  end;
  result := true;
  end;

*)

end.
