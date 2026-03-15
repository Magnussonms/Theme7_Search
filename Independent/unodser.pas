unit unodser;
// independent

interface

uses  {umhs,} utypes, udlinkli, umathlog, uvariables, types;

//function Upfreqserdir( nxx : longint ) : boolean;
//function FindFreqSerIds( x : tintegerdynarray; var ids : Tintegerdynarray ): boolean;
//function TestFreqSerDir( var testok : boolean ) : boolean;

var

 freqserdir   : tmpp; //Tintegerdyntable;

implementation
uses udyncounters, ubpfunctions, umpmtfunctions, sysutils, dialogs, math,
 udynlists, uobspertools, usernew, usertools, urawdata;

 {
function IdentSerInDir( ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to  do
  begin
   for j := 0 to  do
   begin

   end;
  end;

except
 exit
end;
result := true;
end; }


(*
  function Upfreqserdir( nxx : longint ) : boolean;
  var i : longint; ok : boolean;
  begin
  result := false;
  try

    if assigned( freqserdir )  then
     for i := 0 to high( freqserdir ) do
      finalize( freqserdir[ i ] );

     finalize( freqserdir );

     for i := 1 to nxx do
     begin

       if not AddToIntegerDynLists( freqserdir, bp[ i ]^.n, bp[ i ]^.b_ser, true ) then exit;
       if not AddToIntegerDynLists( freqserdir, bp[ i ]^.n, bp[ i ]^.e_ser, true ) then exit;

      end;

      if not TestFreqSerDir( ok ) then exit;

      if not ok then
      begin
       showmessage('Upfreqserdir: TestFreqSerDir error');
       exit;
      end;

  except
   exit
  end;
  result := true;
  end;
*)

(*
  function FindFreqSerIds( x : tintegerdynarray; var ids : Tintegerdynarray ): boolean;
  var i, n :integer;
  begin
  result := false;
  try
   finalize( ids );
   n := length( x );
   if inrange( n, 1, high( freqserdir )) then
    if assigned( freqserdir[ n ] ) then
     for i := 0 to high( freqserdir[ n ] ) do
       if IdentSer( freqserdir[ n, i ], x ) then
         if not addint( ids, freqserdir[ n, i ] ) then exit;
  except
   exit
  end;
  result := true;
  end;
*)

(*
  function TestFreqSerDir( var testok : boolean ) : boolean;
  var i : integer; serids, x : tintegerdynarray;
  begin
  result := false;
  try

   testok := true;

   if assigned( freqserdir ) then
   for i := 1 to nseries do
   begin

    SerId2DynIntarr( i, x );

    if length( x ) > 1 then
    begin

      if not FindFreqSerIds( x, serids ) then exit;

      if not InList( serids, i ) then
      begin
       testok := false;
       showmessage('Error in TestFreqSerDir');
       break;
      end;

    end;

   end;

   finalize( x );

  except
   exit
  end;
  result := true;
  end;

*)
end.

