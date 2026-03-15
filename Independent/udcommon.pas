unit udcommon;
// independent

interface

uses types, utypes,  udpdirec, udlinkli, udinbuf;

Function GetABsection( a, b : Tintegerdynarray; var c : Tintegerdynarray ) : boolean ;

function sAbOrdSection( asec   : Tintegerdynarray;
                        bsec   : Tintegerdynarray;
                    var comsec : Tintegerdynarray ) : boolean;
                    
implementation
uses udynlists, urawdata, udyntools;

function sAbOrdSection( asec   : Tintegerdynarray;
                        bsec   : Tintegerdynarray;
                    var comsec : Tintegerdynarray ) : boolean;
var i, j, k : longint;
{ returns the section of two series - i.e., ORDERED sets }
begin
result := false;
try

   i := 0;
   j := 0;
   finalize( comsec );

   if ( length( asec ) = 0 ) or ( length( bsec ) = 0 ) then exit;

   while ( i <= high( asec )) and ( j <= high( bsec )) do
   begin

     if ( asec[ i ] = bsec[ j ] ) then
     begin
       if not addint( comsec, asec[ i ] ) then exit;
       //inc( k );
       //comsec[ k ] := asec[ i ];
       inc(i);
       inc(j);
     end
     else
     begin
       if ( asec[ i ]  <  bsec[ j ] ) then inc( i );
       if i <= high( asec ) then
        if ( asec[ i ]  >  bsec[ j ] ) then inc( j )
     end;

   end;

except
  exit
end;
result := true;
end;

Function GetABsection( a, b : Tintegerdynarray; var c : Tintegerdynarray ) : boolean ;
var i : longint;
begin
result := false;
try

 finalize( c );

 if ( length( a ) > 0 ) and ( length( b ) > 0 ) then
  for i := 0 to high( b ) do
   if inlist( a, b[ i ] ) then
    addintifnew( c, b[ i ] );

except
 exit
end;
result := true ;
end;

end.
