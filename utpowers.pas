unit utpowers;

interface

uses types, utypes;

function TPowerOf( idpat : integer ): extended;

implementation
uses uvariables, ubpfunctions, udynlists, math;

function TPowerOf( idpat : integer ): extended;
var i, sum, k :integer; x : tintegerdynarray;
begin
result := -1;
try

  GetDiffPrimIdsInPatDyn( idpat, x );

  sum := 0;
  for i := 0 to high( x ) do
    inc( sum, bp[ x[ i ] ]^.n );

  k := length( x ) * bp[ idpat ]^.n;

  result := k / sum;

except
 exit
end;
end;

function TPowerPerTerminal( idpat : integer; var h : tdoubledynarray; var xmean, xmedian : extended ): boolean;
var i :integer; x : tintegerdynarray;
begin
result := false;
try
 try

    GetDiffPrimIdsInPatDyn( idpat, x );

    finalize( x );

    for i := 0 to high( x ) do
      if not adddouble( h, bp[ i ]^.n / bp[ x[ i ] ]^.n ) then exit;

    xmean   := mean( h );
  //  xmedian := median( h ); // Berlin

  finally
   finalize( x );
  end;
except
 exit
end;
end;

end.
