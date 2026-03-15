unit utspstats;

interface

uses utypes, forms, controls;

function SetCalcMinOccsFor( range : byte ) : boolean;

function PatStats2Base( dname : string; usebp : boolean ) : boolean;

Function BpParamStats1(  i1, i2 : integer; paramname : string;
                 var xave, xmedian, xmode, xstd, xmin, xmax : double;
                 var dectiles : Tdectiles ): boolean;

function ETfreqStats( var mean,  median, mode, std, min, max : double;
                      var tiles : Tdectiles ) : boolean;

//function GetFreqStat( dname : string; sel : byte ) : double;

//function StatSetMinOccs( select : Tfunconeint ) : integer ;

implementation
uses utabletools, variants, udataiotools, utspstatstools, ubpfunctions, uvarioustools, utruth, uvariables, udynlists, types,
Classes, udatamodule, DB, udaddmhs, math, SysUtils, urawdata, umhs, dialogs, utablestats;

function FilterTableFD(Table: TDataSet; const FilterString: string): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (not Table.Active) or Table.IsEmpty then
      Exit(True);

    Table.DisableControls;
    try
      Table.Filtered := False;
      Table.Filter := FilterString;
      Table.Filtered := True;
    finally
      Table.EnableControls;
    end;
    Result := True;
  except
    Exit(False);
  end;
end;


Function BpParamStats1( i1, i2 : integer; paramname : string;
                 var xave, xmedian, xmode, xstd, xmin, xmax : double;
                 var dectiles : Tdectiles ) : boolean;
var A : Tdoubledynarray; i : integer; s : string; x : double;
begin
result := false;
try
 try

   xave := -1;
   xmedian := -1;
   xmode := -1;
   xstd := -1;
   xmin := 9999;
   xmax := -1;

   s := trim( lowercase( paramname ) );

   if i2 < i1 then
   begin
    result := true;
    exit;
   end;

   finalize( A );

   x := 0;
   for i := i1 to i2 do
    if IsSelected( i ) or ( i <= nprim ) then
    begin

      if s = 'n'         then x := nofnode( i );
      if s = 'length'    then x := bp[i]^.Len;

      if s = 'level'     then x := bp[i]^.level;

      if s = 'nswitches' then x := bp[i]^.nswitches;
      if s = 'nactors'   then x := bp[i]^.nactors;
      if s = 'd1'        then x := bp[i]^.bd1;
      if s = 'd2'        then x := bp[i]^.bd2;
      if s = 'p'         then x := bp[i]^.node_p;

      if not adddouble( A, x ) then exit;

     end;

   for i := 0 to 11 do
    dectiles[i] := 0;

   for i := 1 to 9 do
    dectiles[i] := -1;

   if length( A ) > 0 then
   begin

     xave    := mean( A );
  //   xmedian := median( A ); // Berlin
  //   xmode   := mode( A );   // Berlin

     if length( A ) > 1
      then xstd := stddev( A )
      else xstd := 0;
     xmin    := minvalue( A );
     xmax    := maxvalue( A );

    { for i := 1 to 9 do
      dectiles[i] := Percentile( A, 0.1 * i ); }

  end;

finally
  finalize( A );
 end;
except
 exit
end;
result := true;
end;

Function MhsDatParamStats1( paramname : string; var xave, xmedian, xmode, xstd, xmin, xmax : double;
                            var dectiles : Tdectiles ) : boolean;
var A : Tdoubledynarray; i : integer; s : string; x : double;
begin
result := false;
try
 try

   xave := -1;
   xmedian := -1;
   xmode := -1;
   xstd := -1;
   xmin := 9999;
   xmax := -1;

   s := trim( lowercase( paramname ) );

   finalize( x );

   with dm.mhstable do
   begin

     if fieldbyname('selected').asboolean then
      if paranameslist.indexof( s ) > -1 then
       if not adddouble( A, fieldbyname( s ).asinteger ) then exit;

    next;
   end;

   for i := 0 to 11 do
    dectiles[i] := 0;

   for i := 1 to 9 do
    dectiles[i] := -1;

   if length( A ) > 0 then
   begin

     xave    := mean( A );
   //  xmedian := median( A ); // Berlin
   //  xmode   := mode( A );

     if length( A ) > 1
      then xstd := stddev( A )
      else xstd := 0;
     xmin    := minvalue( A );
     xmax    := maxvalue( A );

     {for i := 1 to 9 do
      dectiles[i] := Percentile( A, 0.1 * i ); }  // Berlin

  end;

finally
  finalize( A );
 end;
except
 exit
end;
result := true;
end;



function ETfreqStats( var mean,  median, mode, std, min, max : double; var tiles : Tdectiles ) : boolean;
begin
 result := false;
 //if not assigned( vtsp ) then exit;
 //with vtsp do
 result := BpParamStats1( 1, nprim, 'n', mean,  median, mode, std, min, max, tiles );
end;

function PatStats2Base( dname : string; usebp : boolean ) : boolean;
var  xmean,  xmedian, xmode, xstd, xmin, xmax : double; i : integer;
tiles : Tdectiles;
s : string;
begin
result := false;
with dm.basetable do
begin

  if not active then exit;
  try

    disablecontrols;

    if not locate( 'dataname', dname, [ locaseinsensitive ] ) then exit;

    edit;

    if not usebp then
      if not FilterTableFD( dm.mhstable, 'dataname = ' + quotedstr( dname) ) then exit;

    for i := 0 to high( paranames ) do
    begin

      if usebp then
       if not BpParamStats1( nprim+1, nnodes, paranames[i], xmean,  xmedian, xmode, xstd, xmin, xmax, tiles ) then exit;
      if not usebp then
       if not MhsDatParamStats1( paranames[i], xmean,  xmedian, xmode, xstd, xmin, xmax, tiles ) then exit;

      edit;
      s := paranames[i];
      fieldbyname( s + '_' + statnames[0]).asfloat   := xmean;
      fieldbyname( s + '_' + statnames[1]).asfloat   := xmedian;
      fieldbyname( s + '_' + statnames[2]).asfloat   := xmode;
      fieldbyname( s + '_' + statnames[3]).asfloat   := xstd;
      fieldbyname( s + '_' + statnames[4]).asfloat   := xmin;
      fieldbyname( s + '_' + statnames[5]).asfloat   := xmax;
      post;
      edit;

    end;

    if not usebp then
       dm.mhstable.filtered := false;

  finally
   enablecontrols;
  end;
end;
result := true;
end;



(*
  function GetFreqStat( dname : string; sel : byte ) : double;
  var mean, median, mode, std, min, max, value : double;
  protiles : tdectiles;
  statparam : array[0..5] of double;
  index : byte;
  begin
  result := -1;
  //if not assigned( vtsp ) then exit;

  index := sel;

  if InRawAndPatternDat( dname ) then
    if ETfreqStats( mean, median, mode, std, min, max, protiles ) then
    begin
     statparam[ 0 ] := mean;
     statparam[ 1 ] := median;
     statparam[ 2 ] := mode;
     statparam[ 3 ] := std;
     statparam[ 4 ] := min;
     statparam[ 5 ] := max;

     if sel > 1 then index := sel -1;

     if index < 2 then result := statparam[ index ]
                  else result := protiles[ index ];

    end;
  end;
*)

function SetCalcMinOccsFor( range : byte ): boolean;
var x : tbookmark;  s : string; v, k : integer;
begin
result := false;
with dm.basetable do
begin

   if not active then exit;
   if isempty then exit;

   x := getbookmark;
   disablecontrols;

   if range > 1 then first;

   while not eof do
   begin
    // StatMinOccs:
     if fieldbyname('statminoccs').AsInteger > 0 then
     begin

       edit;

       k := fieldbyname('statminoccs').AsInteger;

       case k of

         1 : fieldbyname('minoccs').asinteger := round( fieldbyname('etmean').asfloat );
         2 : fieldbyname('minoccs').asinteger := round( fieldbyname('etmedian').asfloat );
         3 : fieldbyname('minoccs').asinteger := round( fieldbyname('etmode').asfloat );

       end;

       if state in [ dsedit, dsinsert ] then
       begin
        post;
        edit;
       end;

     end;

      // Percent of ET:
     if fieldbyname('PercentOfET').AsInteger > -1 then
     begin
      edit;

       v := fieldbyname('PercentOfET').AsInteger;

       if dm.ETcountsTable.locate('dataname;eventtype', vararrayof( [fieldbyname('dataname').asstring, fieldbyname('Pacer').AsString] ), [locaseinsensitive] )
        then fieldbyname('minoccs').asinteger := round( ( v / 100. ) * dm.ETcountsTable.fieldbyname('N').AsInteger );

     end;

     if range = 0 then exit;

     next;
   end;

    enablecontrols;
    if (not isempty) and ( range > 0 ) then
     gotobookmark( x );

end;
result := true;
end;


(*
  function StatSetMinOccs( select : Tfunconeint ) : integer ;
  var  dname : string; x : integer;
  begin
  result := 0;
   with dm.basetable do
   begin
   try
     if ( active = false ) or ( isempty = true ) then exit;
     edit;
     fieldbyname('Statminoccs').AsInteger := select( 0 );

     if select(0) > -1 then
     begin
         x := round( GetFreqStat( fieldbyname('dataname').asstring, select(0) ));
         edit;
         fieldbyname('minoccs').AsInteger   := x;
         if fieldbyname('minoccs').AsInteger < 2 then fieldbyname('minoccs').AsInteger := 2;
         post;
         edit;
     end;

    except
     exit;
    end;

   end;
  end;
*)

initialization



finalization


end.
