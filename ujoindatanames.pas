unit ujoindatanames;

interface

uses classes, utypes;

  function TimeFleshOk( dynarr : teventdynarr ) : boolean;

  function SetMergePeriodLimits( dynarr : teventdynarr ) : boolean;

  function SetDatanamesTo( dynarr : teventdynarr; newdname : string ) : boolean;

  procedure SetAllSampleStartsToZero(   dynarr : teventdynarr );
  function FixSampleOverlapping( dynarr : teventdynarr ) : boolean;

  function GetdynarrDataNames( dynarr : teventdynarr; samplenames : tstringlist ) : boolean;

  procedure DnameData2Origin( dynarr : teventdynarr );
  procedure FixDataNameOverlapping( dynarr : teventdynarr );

  function SetDataNamesToIndepvarValue( arr : teventdynarr; indepvarname : string ): boolean ;

implementation
uses uvariables, dialogs, urdtlarrtools, SysUtils, upromeminifile,usortprocs {,ularrtools}, udatamodule,DB;

//var arec : TRdtRec;

function SetDataNamesToIndepvarValue( arr : teventdynarr; indepvarname : string ): boolean ;
// rename the datanames in dynrdt to the corresponding independent variable value:
var i : integer; lastdn, newvalue : string;
begin
result := false;
try

   if not dm.IndepVarsTable.Active then exit;

   lastdn := '((*&*&^*&^*';

   for i := 0 to high( arr ) do
   with arr[ i ] do
   begin

       if lowercase( dataname ) <> lowercase( lastdn ) then
       begin
        if dm.IndepVarsTable.locate('DATANAME', dataname, [locaseinsensitive] )
         then newvalue := lowercase( 'd_' + dm.IndepVarsTable.fieldbyname( indepvarname ).Value )
         else newvalue := 'missing';
         lastdn := lowercase( dataname );
       end;

       dataname := newvalue;

   end;

except
 exit;
end;
result := true;
end;

function SetMergePeriodLimits( dynarr : teventdynarr ) : boolean;
var i, first : integer; s : string; xmin, xmax : integer;
begin
result := false;
try

  xmin := 999999999;
  xmax := -1;

  if not assigned( dynarr ) then exit;

  if length( dynarr ) < 1 then exit;

  //dynarr.Sort( SortDname_T_Event );

  first := 0;

  // find lowest vs. highest period limits:
  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin

     s := event;
     s := trim(s);
     if ( s[1] = ':' ) and ( tim < xmin  ) then xmin := tim;
     if ( s[1] = '&' ) and ( tim > xmax  ) then xmax := tim;

     tim := tim - first;

  end;

  // Delete period limits other than the highest and the lowest:

  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin
     s := event;
     s := trim(s);

     if ( s[1] = ':' ) and ( tim <> xmin  ) then event := '';
     if ( s[1] = '&' ) and ( tim <> xmax  ) then event := '';

     tim := tim - first;

  end;

except
 exit
end;
result := true;
end;

function SetDatanamesTo( dynarr : teventdynarr; newdname : string ) : boolean;
var i, first : integer;
begin
result := false;
try

 if not assigned( dynarr ) then exit;

 if length( dynarr ) < 1 then exit;

 for i := 0 to high( dynarr ) do
 with dynarr[ i ] do
 begin
    Dataname := newdname;
 end;

except
 exit
end;
result := true; 
end;

function GetdynarrDataNames( dynarr : teventdynarr; samplenames : tstringlist ) : boolean;
var i, first : integer;
begin
result := false;
try

  if not assigned( dynarr ) then exit;
  if not assigned( samplenames ) then exit;

  samplenames.clear;
  
  if length( dynarr ) < 1 then exit;

  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin

    with samplenames do
      if indexof( Dataname ) = -1 then
         add( Dataname );

   end;

except
 exit
end;
result := true; 
end;    

procedure SetAllSampleStartsToZero( dynarr : teventdynarr );
var i, first : integer; s : string;
begin

  if not assigned( dynarr ) then exit;

  if length( dynarr ) < 1 then exit;

  first := 0;

  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin

       s := event;

       if trim( s ) = ':' then first := tim;

       tim := tim - first;

  end;
end;

function FixSampleOverlapping( dynarr : teventdynarr ) : boolean;
var i, first, last : integer; s : string; z : double;
begin
result := false;
try

 z := maxint;

 if not timefleshok(dynarr)
  then SetAllSampleStartsToZero( dynarr );

 last := 0;

  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin

   z := tim + last;
   if z > maxint then
    begin
      Showmessage( 'Occurrence time overflow; try dividing all occurrence times by an integer factor');
      exit;
    end;

   tim := tim + last;
   s := event;

   if trim( s ) = '&'
    then last := tim +1;

  end;
except
 exit
end;
result := true;
end;


function TimeFleshOk( dynarr : teventdynarr ) : boolean;
var i : integer;
begin
result := false;
try

 for i := 0 to high( dynarr )-1 do
 with dynarr[ i ] do
 begin

  if dynarr[ i +1 ].Tim < tim then
  begin
    exit;
  end;

 end;
except
 exit
end;
result := true;
end;



procedure DnameData2Origin( dynarr : teventdynarr );
var i, first : integer; dyy : string;
begin

  if not assigned( dynarr ) then exit;

  if length( dynarr ) < 1 then exit;

  //dynarr.Sort( SortDname_T_Event );

  first := 0;

  dyy := '';

  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin

    if dyy <> Dataname then
    begin
     first := Tim;
     dyy   := Dataname;
    end;

    tim := Tim - first;

 end;

end;


procedure FixDataNameOverlapping( dynarr : teventdynarr );
var i, first, last : integer; dname : string;
begin

 if not timefleshok( dynarr ) then DnameData2Origin( dynarr );

 last := 0;
 dname := '';

  for i := 0 to high( dynarr ) do
  with dynarr[ i ] do
  begin
   tim := tim + last;
   if dname <> dataname then
   begin
    last  := tim +1;
    dname := dataname;
   end;
  end;

end;




end.
