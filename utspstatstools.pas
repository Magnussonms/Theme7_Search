unit utspstatstools;
// independent

interface

//function SetStatMinoccs( comboindex : integer ): integer;

//function SetStatMinoccs2010( kindofstat : integer ): integer;

function ClearBasePatStats( dname : string; all : boolean ) : boolean;
function  NewClearTspStats2Base : boolean;

implementation
uses urawdata, ustringlist, math, udynlists, ubpfunctions, uvariables,
udatamodule, classes, DB, idglobal, types, utablestats;

function ClearBasePatStats( dname : string; all : boolean ) : boolean;
var i, k1, k2 : integer; list : tstringlist; s : string;
begin
result := false;
try

 with dm.BaseTable do
 begin
 try

      disablecontrols;

      if not active then exit;

      list := tstringlist.create;

      if all then s := 'nonterm'
             else s := 'n_mean';

      GetFieldNames( list );
      k1 := list.IndexOf( s );
      if k1 = -1 then exit;
      k2 := list.IndexOf( 'p_max' );

      if locate( 'dataname', dname, [locaseinsensitive] ) then
      begin
          edit;

          for i := k1 to k2 do
                   fields[i].Value := 0;

          post;
          edit;

      end;

  finally
    enablecontrols;
  end;
 end;
except
 exit
end;
result := true;
end;

function NewClearTspStats2Base : boolean;
var i, k1 : integer; list : tstringlist; s : string;
begin
result := false;
try
  list := tstringlist.create;
  with dm.basetable do
  begin
    if not active then exit;
    try
      disablecontrols;

      GetFieldNames( list );
      lowercaselist( list );
      k1 := list.IndexOf( 'fullset' );
      if k1 = -1 then exit;

      edit;
      for i := k1 to fieldcount-1 do
       fields[i].Value := 0;
      post;
      edit;
     finally
      list.free;
      enablecontrols;
    end;
  end;

  except
 exit
end;
result := true;
end;

function SetStatMinoccs( comboindex : integer ): integer;
var i : integer;  xarr, sta : Tdoubledynarray;
begin
result := -1;

 for i := 1 to nprim do
  if nofnode( i ) > 0 then
     Adddouble( xarr, nofnode( i ) );

   if length( xarr ) > 0 then
   begin
     case comboindex of
        0 : result := round( math.mean( xarr ) );
      //  1 : result := round( ststat.median( xarr ) ); // Berlin
      // else result := round( Percentile( xarr, 0.1 * (comboindex-1)));
     end;
     finalize( xarr );
   end;
end;

{function SetStatMinoccs2010( kindofstat : integer ): integer;
var xarr : Tdoubledynarray;
begin
result := -1;

 if not Filtered_IntegerColumn( dm.FileETcountsTable, 'dataname', currentdataname, 'N', xarr ) then exit;

 if length( xarr ) > 0 then
 begin
   case kindofstat of
      0 : result := round( math.mean( xarr ) );
      1 : result := round( ststat.median( xarr ) );
     else result := round( Percentile( xarr, 0.1 * (kindofstat-1)));
   end;
   finalize( xarr );
 end;

end; }

end.
