unit uqualitativeselection;

interface

uses types, utypes,  classes, DB, tdbdataset;

function UpMatchTermTable( termstring: string; elist : tstringlist; var X : tmpp ) : boolean;

function AND_match(     X : tmpp; z: tintegerdynarray ) : boolean;

function OR_match(      X : tmpp; z: tintegerdynarray ) : boolean;

function ORDERED_match( X : tmpp; z: tintegerdynarray ) : boolean;

function FilterPatternTable( table : ttdbtable; dname : string; elist : tstringlist; x : tmpp; OrAndOrdered, keepdrop : byte ): boolean; overload;
function FilterPatternTable( table : TDataSet; dname : string; elist : tstringlist; x : tmpp; OrAndOrdered, keepdrop : byte ): boolean; overload;

implementation
uses usetfunctions, udynlists, ustringlist, sysutils, ueventtools, udfilter, dialogs;
var termlist, wlist, qlist : tstringlist;

{ given a list of eventtypes:
  the strings (terms) 1..n in the input edit.text are stored in a Tstringlist[ 1..n ]
  and a corresponding list X[ 1..n ] of tintegerdynarrays is created where array i
  containins the ids mached by term i.

  Non-ORDERED:

  AND: For X to match the ids list Y of a pattern at least one element of each of the idslists in X
  must be found in Y.

  OR: For X to match the ids list Y of a pattern at least one element of one of the idslists in X
  must be found in Y.

  ORDERED:
  For X to match in an ordered way the ids list Y of a pattern at least one element of each of the idslists in X
  must be found in Y such that for i := 1..n, an elements in X[i] must be found in Y[j] and for X[ i+1 ] in Y[ j+a ].
  }

function UpMatchTermTable( termstring: string; elist : tstringlist; var X : tmpp ) : boolean;
var i, j : integer;
// stores in the x[i] integer list the ids of eventtypes that the i'th eventtype template matches
begin
result := false;

  string2list( termstring, ' ', termlist, false ); //selection items to  termlist

  finalize( x );
  setlength( x, termlist.count );

  for i := 0 to termlist.count-1 do // for each eventtype template in the selection
  begin
   string2list( termlist[ i ], ',', wlist, false ); // i'th eventtype template to wlist
   for j := 0 to elist.count-1 do // for each eventtype
   begin
    string2list( elist[ j ], ',', qlist, false );  //j'th eventtype item to qlist
    if IslistAinlistB( wlist, qlist )  // if all the eventtype template items are in the j'th eventtype
     then addint( x[ i ], j+1 );  //add et id to the list of eventtypes that i'th et et template matches
   end;
  end;

result := true;
end;

 // now X[ 0..n-1 ] hasbeen created.

 // next: for each pattern to be considered (in mhs table) store its primitive ids in z[0..m]
 //   nodeids2arr( id, z )

// Pattern match functions:

function AND_match( X : tmpp; z: tintegerdynarray ) : boolean;
var i, j, k : integer; found : boolean; y : tintegerdynarray;
begin
result := false;

 for i := 0 to high( X ) do
 begin
   section( z, x[ i ], y );
   if length( y ) < 1 then exit;
 end;

result := true; // pattern match
end;

function OR_match( X : tmpp; z: tintegerdynarray ) : boolean;
var i, j, k : integer; y : tintegerdynarray;
begin
result := true;

  for i := 0 to high( X ) do
   begin
    section( x[ i ], z, y ) ;
    if length( y ) > 0 then exit;
   end;

result := false;
end;


function ORDERED_match( X : tmpp; z: tintegerdynarray ) : boolean;
var i, j, k, m, mq : integer; found : boolean; w, y : tintegerdynarray;
begin
result := false;

  m := maxint;

  if not CopyList2List( z, w ) then exit;

  for i := 0 to high( X ) do
  begin

   if length( w ) < 1 then exit;   

   section( x[ i ], w, y );
   if length( y ) < 1 then exit;

   for j := 0 to high( w ) do // find the earliest match of the current template
   begin
    if Inlist( y, w[ j ] ) then
    begin
     m := j;
     break;
    end;
   end;

   DeleteToIndex( w, m );

  end;
result := true;
end;

function FilterPatternTable( table : ttdbtable; dname : string; elist : tstringlist; x : tmpp; OrAndOrdered, keepdrop : byte ): boolean;
var i :integer; idsarr : tintegerdynarray; v, match, sel : boolean;
begin
result := false;
match := false;
try

  v:= true;
  if keepdrop = 1 then v := false;

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        if dname <> '' then
        begin
         filter := 'dataname =' + quotedstr( dname );
         filtered := true;
        end;

        first;
        while not eof do
        begin

{NB! new zsel needed:}

           sel := fieldbyname('selected').asboolean;

           if sel then // NB what if repeated matchings are made in MHSrandom? i.e. how to reset???
           begin

             PatternString2Ids( elist, fieldbyname('terminalstring').AsString, idsarr );

             if length( idsarr ) < 1 then
             begin
               showmessage('qualfilter: length( idsarr ) < 1' );
             end;

             if not usefirst
               then idsarr[ 0 ] := -1;

             if length( idsarr ) > 2 then
              if not useinner then
               for i := 1 to high( idsarr ) - 1 do
                idsarr[ i ] := -1;

             if not uselast then
              if length( idsarr ) > 0
               then idsarr[ high( idsarr ) ] := -1;

             case orandordered of
              0 :  match := OR_match(      X, idsarr );
              1 :  match := AND_match(     X, idsarr );
              2 :  match := ORDERED_match( X, idsarr );
             end;

             edit;
             if match then fieldbyname('selected').asboolean := v
                      else fieldbyname('selected').asboolean := not v;
             post;

           end;

           next;

        end;


     finally
       filtered := false;
       if state in [dsedit, dsinsert]
        then
        begin
         post;
         edit;
        end;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function FilterPatternTable( table : TDataSet; dname : string; elist : tstringlist; x : tmpp; OrAndOrdered, keepdrop : byte ): boolean;
var i :integer; idsarr : tintegerdynarray; v, match, sel : boolean;
begin
result := false;
try

  v:= true;
  if keepdrop = 1 then v := false;

  if table = nil then exit;
  with table do
  begin
     if not active then exit;
     try
        disablecontrols;
        filtered := false;
        if dname <> '' then
        begin
         filter := 'dataname =' + quotedstr( dname );
         filtered := true;
        end;

        first;
        while not eof do
        begin
           if fieldbyname('selected').asboolean then
           begin
             PatternString2Ids( elist, fieldbyname('terminalstring').AsString, idsarr );

             if not usefirst then
               idsarr[ 0 ] := -1;

             if length( idsarr ) > 2 then
              if not useinner then
               for i := 1 to high( idsarr ) - 1 do
                idsarr[ i ] := -1;

             if not uselast then
              if length( idsarr ) > 0 then
                idsarr[ high( idsarr ) ] := -1;

             case OrAndOrdered of
                0 : match := OR_match( x, idsarr );
                1 : match := AND_match( x, idsarr );
             else
                  match := ORDERED_match( x, idsarr );
             end;

             sel := fieldbyname('selected').asboolean;
             edit;
             if match then
               fieldbyname('selected').asboolean := v
             else
               fieldbyname('selected').asboolean := not v;
             post;
           end;
           next;
        end;
     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;


initialization

  termlist := tstringlist.create;
  wlist    := tstringlist.create;
  qlist    := tstringlist.create;

finalization

 freeandnil( termlist );
 freeandnil( qlist );
 freeandnil( wlist );

end.
