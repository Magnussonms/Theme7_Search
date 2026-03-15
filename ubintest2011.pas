unit ubintest2011;
// independent

interface

function MatTest2011( na, nab : integer; phit, crit : extended ): extended;

function GeneralTest2017(NTrials, Nsuccess: longint; ptrial: extended): extended;

Function POISSacc( NA, NAB :integer; p : extended ) : extended ;

Function BinProbGE( NA, NAB : longint; p : extended  ) : extended;

//function GeneralTestESBPCS( NTrials, Nsuccess: longint; ptrial: extended ): extended;

//---------------------

function MyBinomDis(NumTrials, NumHits: longint; ProbHit: extended): extended;

var

  N_BinProbGE, N_Poisac, N_Pnorma : integer;

implementation
uses udistandtest, ESBPCSStatistics, sysutils, math, dialogs, unormdis, uzzz2D, types, udynlists {, uvariables};

Function POISSacc( NA, NAB :integer; p : extended ) : extended ;
var  i : integer;
  AN, xlambd, Pf, sum : extended;
begin

POISSacc := 99;

if (na*p) >= nab
 then exit;

inc( N_poisac );

if ( nab <= 0 ) or ( na <= 0 ) then
begin
  {Showmessage('In Poisac: na, nab =' + inttostr(na) +  ' ' + inttostr(nab) );}
  exit;
end;

{
----------------------------------
POISSON  for: 0 to NAB-1 successes.
----------------------------------
}

 AN     := NA ;
 XLAMBD := AN *  p ;

 Pf     := EXP( -XLAMBD ) ;

 sum     := PF;

try

  for  i := 1 to NAB-1 do
  begin

   //XI := I ;

   if ( pf < mindouble ) then begin
                              POISSacc := mindouble;
                              exit;
                            end;

   Pf := Pf * ( XLAMBD / i ) ;

   sum := sum + Pf ;


  END;

  result := 1. - sum ;

 except
  exit;
 end;

If ( result <  mindouble )  then
begin
 result := mindouble;
end;
end;

function MyBinomDis(NumTrials, NumHits: longint; ProbHit: extended): extended;
var dummy : longint;
var
   Factorials, temp  : extended;
   Smaller, Larger, J : longint;
begin
try

   result := 99;

   if (NumTrials < 1) or (NumHits < 0) or (NumHits > NumTrials)
                      or (ProbHit < 0.0) or (ProbHit > 1.0) then
      begin
         result := -1.0;
         exit
      end;

   if ProbHit = 0.0 then
      begin
         if NumHits = 0 then
            result := 1.0
         else
            result := 0.0;
         exit
      end;

   if ProbHit = 1.0 then
       begin
          if NumHits = NumTrials then
             result := 1.0
          else
             result := 0.0;
          exit
       end;

   if (NumHits = 0) or (NumHits = NumTrials) then
      Factorials := 1.0
   else
      begin
         Larger  := NumHits;
         Smaller := NumTrials - NumHits;
         if (NumTrials - NumHits) > NumHits then
            begin
               Larger  := NumTrials - NumHits;
               Smaller := NumHits
            end;
         Factorials := 1.0;
         for J := NumTrials downto (Larger + 1) do
         begin

            Factorials := Factorials * J;

         end;
         for J := 2 to Smaller do
         begin
            Factorials := Factorials / J ;
         end;
      end;
      Temp := ln(Factorials) + NumHits * ln(ProbHit) +
             (NumTrials - NumHits) * ln(1.0 - ProbHit);

   if (Temp < -88.0) then                                 {Mod. #1}
      result := 0.0                                   {Mod. #1}
   else
   try                                                {Mod. #1}
      result := exp(Temp);   // over/under flow problem here in extreme cases
   except
    result := 0.0;  // treat overflow as probability 0
   end;
except
  exit
end;
end;

Function BinProbGE( NA, NAB : longint; p : extended  ) : extended;
var i : longint; x : extended; sum : extended;
  { uses BinomDis from QUE: T.P.Prog.Lib, p. 379 }
begin
result := 99;
try

 if ( na < nab )       then exit;
 if ( p <= 0 )         then exit;
 if ( nab <= (na*p) )  then exit;

 sum := 0.0 ;
 for i := 0 to NAB-1 do
 begin
  x := MyBiNomDis( NA , i , p );
  if x = -1 then showmessage('BinomDis = -1');
  if 1 - ( sum + x ) < (mindouble / 1000) then
  begin
     result := mindouble;
     exit;
  end;
  sum := sum + x;
 end;

 result := 1 - sum;

except
 exit
end;

end;

(*
function GeneralTestESBPCS( NTrials, Nsuccess: longint; ptrial: extended ): extended;
var freq, mean, std, z, probability : extended;
// uses ESBPCSstatistics routines
begin
result := 99.;

  if (NTrials <= 0) or (nsuccess <= 0) or ( nsuccess > ntrials) or
  ( ptrial <= 0) or ( ptrial > 1 ) then exit;

//  inc( ngeneral );

  if Nsuccess <= (ptrial * NTrials) then exit;

  if ( Nsuccess > NTrials ) then exit;

// Daniel:
  if ntrials >= 100 then
  begin
    mean := ptrial * NTrials;
    std := sqrt( mean * (1-ptrial));
    z   := ( nsuccess - mean ) / std;
    if z < 1.5 then exit
    else if z > 4.5 then
         begin
           result := 0;
           exit;
         end;
  end;
// end Daniel
 try

  if ( ptrial <= 0.1 ) and ( ptrial * NTrials <= 5. )
   then result := POISSacc( NTrials, Nsuccess, ptrial )
   else
   begin
     mean := ptrial * Ntrials;
     if ( mean >= 10 ) and ( (ntrials * (1-ptrial)) >= 10) and ( abs( ptrial - 0.5 ) < 0.2 ) then
     begin
      std  := sqrt( mean * ( 1 - ptrial ));
      result := NormalDistGreater ( mean, std, Nsuccess )
     end
     else result := 1.0 - myBinomialLess (ptrial, ntrials, Nsuccess )
   end;

except
 exit
end;
end;
*)


function GeneralTest2011( NTrials, Nsuccess: longint; ptrial: extended ): extended;
var freq, {mean, std,} probability : extended;
//Uses old stat routines
begin
result := 99.;

 // inc( ngeneral );

  if Nsuccess <= (ptrial * NTrials) then exit;

  if ( Nsuccess > NTrials ) then exit;

  if (NTrials <= 0 ) or ( ptrial <= 0) or ( ptrial > 1 ) then exit;

 try

  if ( ptrial <= 0.1 ) and ( ptrial * NTrials <= 5. )
   then result := POISSacc( NTrials, Nsuccess, ptrial )
   else
     if ( ( ntrials * ptrial ) >= 10 ) and ( (ntrials * (1-ptrial)) >= 10) and ( abs( ptrial - 0.5 ) < 0.2 ) then
      result := fnormdisGE( NTrials, Nsuccess, ptrial )
     else
       if ( NTrials <= 200 ) then result := BinProbGE( NTrials, Nsuccess, ptrial )
     else
     {  showmessage('can not calculte test' +
       ' ntrials=' + inttostr(ntrials) +
       '  nsuccess=' + inttostr( nsuccess)+
       '  ptrial=' + floattostrf( ptrial, fffixed, 10, 7 )); }

except
 exit
end;
end;


Function GeneralTest2017( NTrials, Nsuccess: longint; ptrial: extended ) : extended;
begin
 {result := GeneralTestESBPCS( NTrials, Nsuccess, ptrial ); }
   result := 1 - BinomialLess ( ptrial, NTrials, Nsuccess );
end;



function MatTest2011( na, nab : integer; phit, crit : extended ): extended;
var fi, fj, ip : integer; zz : extended; vp : single;
  I: Integer;
  j: Integer;
begin
result := 99;
try

  vp := GetMat( na, nab );

  if ( vp < 0. ) and ( ExtendedToSingle( phit ) >=  -vp )then
   begin
 //   inc( xnskip );
    exit
   end
  else
  begin

      result := GeneralTestESBPCSDaniel( na, nab, phit );

      if phit < 0  then
       showmessage('phit < 0');

      //inc( yntests );

      vp := ExtendedToSingle( phit );

      if vp = 0
       then vp := minsingle;

      if result > crit then
      begin
         vp := -vp;
      end;

      if not StoreMat( na, nab, vp ) then
      begin
       showmessage('StoreMat error in MatTest2011');
       exit;
      end;

      if getmat( na, nab ) <> vp  then
        showmessage( '');

      exit;
  end;
except
 exit
end;
end;


end.
