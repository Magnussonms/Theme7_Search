unit uspecialcounters;

interface

function PatUpDateVVTCounts( dname : string ) : boolean;

implementation
uses urawdata, sysutils, idglobal, classes, DB, udatamodule, uvvttools,
ueventtools, dialogs, uvariables, uio24, uobspertools;

var

  xetlist : tstringlist;

function PatUpDateVVTCounts( dname : string ) : boolean;
var occs, nclasses, nitems, nevents : integer;
begin
result := false;

try

  if nprim >= nnodes then
  begin
   result := true;
   exit;
  end;
  if Fgetobstime <= 0 then
  begin
   showmessage('UpDateBaseParam fatal error: obs time <= 0');
   halt;
  end;

  if EventTypesInMhsSelection( xetlist ) = -1
   then showmessage('Error in PatUpDateVVTCounts: EventTypesInMhsSelection' );

  if not NClassesAndItemsOfEventTypesList( dname, nclasses, nitems, nevents )
    then showmessage( 'Error in PatUpDateVVTCounts: NClassesAndItemsOfEventTypesList'); // 060504

except
   exit;
end;

try
 try

   xfnlist.Clear;
   with dm.BaseTable do
   begin
   try
      disablecontrols;
      if not active then exit;
      if not Locate('dataname',(dname), [loCaseInsensitive]) then exit;

      GetFieldNames( xfnlist );

      if not (state in [dsedit]) then edit;

      if xfnlist.IndexOf( 'ETsInPats' )     <> -1 then fieldbyname( 'ETsInPats').asinteger         := xetlist.count;
      if xfnlist.IndexOf( 'ClassesInPats' ) <> -1 then fieldbyname( 'ClassesInPats').asinteger     := nclasses;
      if xfnlist.IndexOf( 'ItemsInPats' )   <> -1 then fieldbyname( 'ItemsInPats').asinteger       := nitems;

     { if xfnlist.IndexOf( 'HasPatterns' ) <> -1 then
       if nnodes > nprim then fieldbyname( 'HasPatterns').asinteger := nnodes - nprim
                         else fieldbyname( 'HasPatterns').asinteger := 0;}

      //vidselection.Truetab2intbuf; //debugging 04.05.04

      {fieldbyname( 'NonTerm').asinteger    := vtsp.GetN_NonTerminals;

      fieldbyname( 'PatDiff').asinteger    := vtsp.n_selectedpatterns; // vidselection.GETnintbuf; !! 04.05.04
      fieldbyname( 'PatOccs').asinteger    := sumidfreqs( nprim+1, nnodes );
      fieldbyname( 'MonoDiff').asinteger   := GetMonoDiff( occs );
      fieldbyname( 'MonoOccs').asinteger   := Occs;
      fieldbyname( 'InterDiff').asinteger  := vtsp.N_SelectedPatterns - fieldbyname( 'MonoDiff').asinteger;
      fieldbyname( 'InterOccs').asinteger  := fieldbyname('patoccs').asinteger -
                                               fieldbyname( 'MonoOccs').asinteger; }
     { fieldbyname( 'Binomial' ).asinteger  := N_BinProbGE;
      fieldbyname( 'Poisson'  ).asinteger  := N_poisac;
      fieldbyname( 'Tottests').asinteger   := N_BinProbGE + N_poisac;}

      if state in [dsedit, dsinsert] then
      begin
       post;
       edit;
      end;
   finally
     enablecontrols;
   end;
   end;

finally
  xfnlist.clear;
end;
except
  exit;
end;
result := true;
end;

initialization

  xetlist := tstringlist.create;

finalization

 freeandnil( xetlist );


end.
