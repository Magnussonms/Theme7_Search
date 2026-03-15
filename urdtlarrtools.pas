unit urdtlarrtools;
// Independent

interface

uses utypes;

function Larr2Txt( larr : teventdynarr; filnam : string ) : boolean;

function GetLarrPeriods( larr : teventdynarr; dname : string ) : boolean;

implementation
uses uobspertools, idglobal, Classes, SysUtils, usortprocs,
udynsort, uio24, udyntools;

function Larr2Txt( larr : teventdynarr; filnam : string ) : boolean;
var i : integer; wlist : tstringlist;
begin
result := false;
try
  try

    if not assigned( larr ) then exit;
    if length( larr ) <= 1 then exit;

    SortEventdynarr( larr, SortDname_T_Event );

    wlist := Tstringlist.create;

    for i := 0 to high( larr ) do
    with larr[ i ] do
      wlist.add( dataname + tab + inttostr( tim ) + tab + event );

    wlist.SaveToFile( filnam );

  finally
   freeandnil( wlist );
  end;
except
 exit
end;
result := true;
end;

function GetLarrPeriods( larr : teventdynarr; dname : string ) : boolean;
var i, startperiod: integer; ev : string;  arec : trdtrec;
begin
result := false;
startperiod := 0;
try
   Initperiods;

   for i := 0 to high( larr ) do
   with larr[ i ] do
   begin

     if ( lowercase( Dataname ) = lowercase( dname ) ) then
     begin

      ev := event;

      ev := trim(ev);

      if ( ev = ':' ) or ( ev = '&' ) then
      begin

       if ev = ':' then
                   startperiod := tim;

       if ev = '&' then
                   AddNewPeriod( startperiod, tim )

      end;
     end; 
  end;
except
 exit
end;
result := OkPeriodes;
end;



end.
