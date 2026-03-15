unit uddura;
// independent

interface

Function PatDuration( id : integer ) : integer;
Function PatOffTime( id : integer ) : integer;
Function PacketDuration( id, a, b : integer ) : integer;
Function PacketOffTime( id, a, b  : integer ) : integer;

Function PatPercentDuration( id : integer ) : integer;
Function PacketPercentDuration( id, a, b : integer ) : integer;

Function PatOccLength( id, i : integer ): integer;
function PatOccStartStop( id, i : integer ; var i1, i2 : integer ): boolean;
Function PrimOccStartStop( id, i : integer ; var i1, i2 : integer;
                           var err : boolean  ): boolean;
Function IdOccStartStop( id, i : integer ; var i1, i2 : integer;
                         var err : boolean ): boolean;  
implementation
uses urawdata, ubpfunctions, uio24, sysutils, dialogs, uobspertools, umpmtfunctions, uvariables, math, umathlog,
udmictoo;

Function IdOccStartStop( id, i : integer ; var i1, i2 : integer; var err : boolean ): boolean;
begin
 result := false;
 err := false;
 if inrange( id, 1, nprim )
  then result := PrimOccStartStop( id, i, i1, i2, err );
 if inrange( id, nprim+1, nnodes )
  then result := PatOccStartStop(  id, i, i1, i2  );
end;

Function PrimOccStartStop( id, i : integer ; var i1, i2 : integer;
                           var err : boolean ): boolean;
var j : integer;
begin
  PrimOccStartStop := false;
  err := false;
  i1 := -1;
  i2 := -1;
  if id mod 2 = 1 then
  begin
    i1 := sert( bp[ id ]^.b_ser, i );
    j := 1;
    while ( j < nofnode( id +1 ) ) and ( sert( id+1, j ) < i1 ) do inc( j );

    if i1 > sert( id+1, j ) then exit; {"end" not found within obs}

    if ( i+1 <= nofnode( id ) ) and
     ( sert( bp[ id ]^.b_ser, i+1 ) <  sert( id+1, j ))
      then
      begin
       err := true;
       exit; {Error: "end" not coded - i.e., two "begin" without an "end" between}
      end;

    i2 := sert( id+1, j );
    PrimOccStartStop := true;
  end
end;

function PatOccStartStop( id, i : integer ; var i1, i2 : integer ): boolean;
begin
 PatOccStartStop := false;
 with bp[ id ]^ do
 if inrange( id, nprim+1, nnodes ) and inrange( i, 1, n ) then
 begin
  i1 := sert( b_ser, i );
  i2 := sert( e_ser, i );
  PatOccStartStop := true
 end 
end;

Function PatOccLength( id, i : integer ): integer;
begin
 with bp[id]^ do result := ( sert( e_ser, i ) - sert(b_ser, i) +1 )
end;

Function PatDuration( id : integer ) : integer;
var i, dur : integer;
begin

 dur := 0;
 with bp[id]^ do
  for i := 1 to n do
   Dur := dur + ( SerT( e_ser, i ) - SerT( b_ser, i ) +1 );

   if dur <= 0 then
   begin
     showmessage('PatDuration  dur =' + inttostr( dur ));
   end;

result := dur;
end;

Function PacketDuration( id, a, b : integer ) : integer;
var i, begin_time, end_time, dur : integer;
begin
dur := 0;
with bp[id]^ do
for i := 0 to n-1 do begin

  begin_time := SerT( b_ser, i+1 ) - a;
  end_time := SerT( e_ser, i+1 ) + b;

  inc( Dur , end_time - begin_time +1 );

end;
PacketDuration := dur;
end;


Function PatOffTime( id : integer ) : integer;
begin
  PatOffTime := fGetObsTime - PatDuration( id );
end;

Function PacketOffTime( id, a, b  : integer ) : integer;
begin
  PacketOffTime := fGetObsTime - PacketDuration( id, a, b );
end;

Function PatPercentDuration( id : integer ) : integer;
var TotObsTime, patdur, x : integer;
begin
result := -1;
Try

   TotObsTime := fGetObsTime;

   if totobstime = 0 then
   begin
     showmessage('PatPercentDuration: TotObsTime = 0');
     exit;
   end;

   patdur := PatDuration( id );

   x := round( ( patdur / TotObsTime ) * 100.0 );

   if x > 100 then x := 100;

except
 exit;
end;
result := x;
end;

Function PacketPercentDuration( id, a, b : integer ) : integer;
var TotObsTime, x : integer;
begin
   TotObsTime := fGetObsTime;
   x := round( ( PacketDuration( id, a, b ) / TotObsTime ) * 100.0 );
   if x > 100 then x := 100;
   PacketPercentDuration := x;
end;



end.
