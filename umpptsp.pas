unit umpptsp;

interface

uses uvariables, utypes;

Function Tsp2MPP : boolean;
//Function Mpp2Mt( var xmp : tmpp ) : boolean;

//Function RandomizeTsp( rtype : integer ) : boolean;

Function RandomizeMpp( rtype : integer) : integer;

implementation
uses urawdata, uobspertools, umpmtfunctions, uvarioustools, umhs,
udaddmhs, udynsertools, dialogs, SysUtils ;

Function Tsp2MPP : boolean;
var i, j : integer;
begin
result := false;
 try
   if getMaxPrimSer < 1 then exit;
   setlength( xxmpp, nprim );
   with vmhs do
   for i := 1 to nprim do
   begin
    setlength( xxmpp[i-1], n_of_ser( i ) );
    for j := 1 to n_of_ser( i ) do
     xxMPP[ i-1, j-1 ] := sert( i, j );
   end;
except
 exit;
end;
result := true;
end;

(*
  Function Mpp2Mt( var xmp : tmpp ) : boolean;
  var i, j : integer;
  begin
  result := false;
  try

   if not assigned( xmp ) then exit;

   if GetN_of_dyndynarr( xmp ) <> CountSetN_datapoints then
   begin
    showmessage( 'GetN_of_Mpp <> vtsp.GetNpoints:' + inttostr( GetN_of_dyndynarr( xmp ) ) + ' <> '
        + inttostr( CountSetN_datapoints ) );
    exit;
   end;

   if getMaxPrimSer <> length( xmp ) then
   begin
    showmessage( 'vtsp.MaxPrimSer <> length( mpp )' );
    exit;
   end;

   if length( xmp ) < 1 then exit;

   for i := 0 to high( xmp ) do
     if assigned( xmp[ i ] ) then
      for j := 0 to high( xmp[i] ) do
       sett( i+1, j+1, xmp[ i, j ] );

  except
   exit
  end;
  result := true;
  end;

*)

(*
  Function RandomizeTsp( rtype : integer ) : boolean;
  var i : integer;
  begin
  result := false;

  if not Tsp2MPP then
  begin
   showmessage('Tsp2MPP: failed');
   exit;
  end;

  if RandomizeMpp( rtype ) < 1 then
  begin
   showmessage('RandomizeMpp: failed');
   exit;
  end;

  if not Mpp2Mt( xxmpp ) then
  begin
   showmessage('Mpp2Mt: failed');
   exit;
  end;

  finalize( xxmpp );

  result := true;
  end;
*)

Function RandomizeMpp( rtype : integer ) : integer;
var i, j, k : integer;
begin
result := 0;
try
 randomize;
 if ( rtype <> 1 ) and ( rtype <> 2 ) then exit;
 k := 0;

 for i := 1 to getnperiods do
   for j := 0 to high( xxMPP ) do
     k := k + RandomizeSer( xxMPP[ j ], getPeriodStart( i ), getPeriodEnd( i ), rtype );

except
  exit
end;
result := k;
end;


end.
