unit Uodf2Larr;

interface

uses Classes, SysUtils;

 function  GetTimeResPower( list : Tstrings ) : integer;

 function Odf2Larr( dname : String; timeoffset : integer; var endtime : integer ) : boolean;


implementation
uses ustringlist, uvariables, uproject, urdt, Math, ustates, ucnf,
 DB, uindepvars, utypes;

var wevents : array[1..2] of string;

procedure SplitReal( strreal : string; var intpart, decimalpart : integer);
var intstr, decstr, sep : string;
begin
  if pos( '.' , strreal ) > 0 then sep := '.';
  if pos( ',' , strreal ) > 0 then sep := ',';

  intstr := copy( strreal, 1, pos( sep, strreal )-1);
  decstr := copy( strreal, pos( sep, strreal )+1, 999);

  intpart     := strtoint( intstr );
  decimalpart := strtoint( decstr );
end;


function GetTimeResPower( list : Tstrings ) : integer;
var i, m, maxpower : integer;
ts, s, sep : string;
treat : boolean;
//rtime : double;
begin
treat := false;
maxpower := 0;
GetTimeResPower := 0;

for i := 0 to list.count-1 do
begin

  s:= trim( lowercase( list[i] ));

  if pos('/*', s ) > 0 then delete( s, pos('/*', s ), 9999);

  if treat then
  begin

     ts := copy( s, 1, pos(' ', s )-1);
     if pos('.', ts) > 0 then
     begin
       m := length(ts) - pos( '.', ts );
       if m > maxpower then maxpower := m;
      end;

     if trim(lowercase( s )) = '{end}' then exit;

   end;

  if trim(lowercase( s )) = '{start}' then treat := true;

 end;

 GetTimeResPower := maxpower;

end;



function Odf2Larr( dname : String; timeoffset : integer; var endtime : integer) : boolean;
var treat : boolean; arec : trdtrec;
i, j, m, k, kx, mw, iw : integer;
s, ts, ev : string;
rtime : double;
OccTime, intpart, decimalpart : integer;
list1, wlist, codelist : Tstringlist;
xClassId, dummy  : integer;
B_event, E_event : string;
begin
 result := false;

// sep := '.';

 codelist := Tstringlist.Create;
 wlist := Tstringlist.create;
 list1 := Tstringlist.create;
 list1.LoadFromFile( changefileext( dname, '.odf') );
 if list1.count < 1 then exit;

 GetIndepVarValues( list1, indepvalueslist );
 IndValues2IndepVars( dname, indepvalueslist );

 fillchar( onlist, sizeof( onlist ), 0 );

 finalize( filedynrdt );
 setlength( filedynrdt, list1.Count*2 );
 fillchar( arec, sizeof(arec), 0);

 treat := false;
 j := 0;

 m := GetTimeResPower( list1 ); //values after '.' interpreted as decimals

 for i := 0 to list1.count-1 do
 begin

  s:= trim(lowercase( list1[i] ));

  if pos('{start}', s) <> 0 then treat := true;

  if (pos( '{end}', s ) < 1 )then
    if ( pos('{', s ) > 0 ) or ( pos( '}', s ) > 0 ) then s := '';
  if ( pos('?', s ) > 0 ) then s := '';  

  if pos('/*', s ) > 0 then
  begin
   delete( s, pos('/*', s ), 9999);
   s := trim(s);
   if s[ length(s) ] = ',' then delete( s , length(s), 999 );
  end;

  kx := pos( ' ', s );
  for k := kx+1 to length( s ) do if s[k] = ' ' then s[k] := '_';

  //ExtractTokensS( s, ' ', '"', false, wList );

  string2list( s, ' ', wList, false ); // Berlin

  if wlist.count = 2 then
  begin

      if treat then
      begin
         ts := wlist[0];
         if (pos('.', ts) > 0) or (pos(',', ts) > 0) then
          SplitReal( ts, intpart, decimalpart );

         OccTime := round( intpart * intpower( 10, m ) );
         Occtime := Occtime + decimalpart;

         ev:= wlist[1];
         if lowercase( ev ) = '{end}' then
         begin
          ev := '&';
          treat := false;
         end;

         EventsToAdd( ev, wevents[1], wevents[2] );
         for iw := 1 to 2 do
         if wevents[iw] <> '' then
         begin
            inc( j );
            with arec do
            begin
              dataname := dname;
              Tim      := timeoffset + OccTime;
              for k := 1 to length( wevents[iw]) do
                 if wevents[iw][k] = ' ' then wevents[iw][k] := '_';
              event := ' ' + lowercase( wevents[iw] );
              if pos( ':', event ) > 0 then event := '  :';
              if pos( '&', event ) > 0 then event := '&';
              filedynrdt[ j ] := arec;
            end;
          end;

         {inc( j );
         with arec do
         begin
            dataname := dname;
            Tim      := timeoffset + OccTime;
            for k := 1 to length(ev) do if ev[k] = ' ' then ev[k] := '_';
            event := ' ' + lowercase(ev);
            RdtLarr.put( j, arec );
         end; }
         // if ( timeoffset + round(t) > endtime ) then endtime := timeoffset + round(t);

         if j = 1 then
         begin
            arec.Event := '  :';
            filedynrdt[ 0 ] := arec;
         end;

          // check ongoing classes (states)

       end;
     end;
  end;

 setlength( filedynrdt, j+1 );

freeandnil( list1 );
freeandnil( wlist );
freeandnil( codelist );

result := true;
end;


end.
