unit utrends;

interface

uses utypes;

function OneD_FasterSlowerProb( a : array of integer; var pfaster, pslower  : extended ): boolean;

function TwoD_FasterSlowerProb( a : t2dintegerdynarr; var pfasterdynarr, pslowerdynarr : Textendeddynarr; var pfaster, pslower  : extended ): boolean;

implementation
uses udistandtest {ubintest2011};

function OneD_FasterSlowerProb( a : array of integer; var pfaster, pslower  : extended ): boolean;
var i, n, h, k : integer;
begin
 result := false;

 if length( a ) < 3 then exit;

 n := 0;
 k := 0;
 h := 0;

 for i := 0 to high( a )-1 do
 begin
   if a[ i ] < a[ i+1 ] then inc( n );
   if a[ i ] > a[ i+1 ] then inc( k );
   if a[ i ] = a[ i+1 ] then inc( h );
 end;

 pfaster := GeneralTestESBPCSDaniel( n+k, n, 0.5 );
 pslower := GeneralTestESBPCSDaniel( n+k, k, 0.5 );

 result := true;

end;


function TwoD_FasterSlowerProb( a : t2dintegerdynarr; var pfasterdynarr, pslowerdynarr : Textendeddynarr; var pfaster, pslower  : extended ): boolean;
var i, j, n, h, k : integer;
begin
 result := false;

 if length( a ) < 3 then exit;

 n := 0;
 k := 0;
 h := 0;

 setlength( pfasterdynarr, length( a ));
 setlength( pslowerdynarr, length( a ));

 for j := 0 to high( a ) do
 begin
   OneD_FasterSlowerProb( a[j], pfasterdynarr[j], pslowerdynarr[j] );
   for i := 0 to high( a[j] )-1 do
   begin
     if a[ j, i ] < a[ j, i+1 ] then inc( n );
     if a[ j, i ] > a[ j, i+1 ] then inc( k );
     if a[ j, i ] = a[ j, i+1 ] then inc( h );
   end;
 end;
 pfaster := GeneralTestESBPCSDaniel( n+k, n, 0.5 );
 pslower := GeneralTestESBPCSDaniel( n+k, k, 0.5 );

 result := true;

end;


end.
