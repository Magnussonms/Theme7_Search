unit umhstools;
// independent

interface

uses Classes, Data.DB, utypes, types, FireDAC.Comp.Client, FireDAC.DatS, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef;

function setCurridmhsparameter( paramname : string; val : variant ): boolean;

function MHSselection2Bp : boolean;

function SelectinMHS( table : TFDTable; dname : string; id : integer; independentonly : boolean ): boolean;

function GetMhsEToccsforDname( table : TFDTable; dname : string; var x : tdouble3dynarr ): boolean;

function GetMhsTableTrees( table : TFDTable; dname : string ): boolean;

function GetFirstPatID( table : TFDTable; dname : string; var firstpatid : integer ): boolean;

function GetMHSfromFile( table : TFDTable; dname : string; var x : tdyndouble_series ): boolean;
function GetMhsIdsFreqs( table : TFDTable; dname : string; var x : tintegerdynarray ): boolean;

function GetFilteredDSeries( table : TFDTable; filterstr, field1, field2 : string; var x : Tdyndouble_Series ) : boolean;

function GetFilteredIntegerSeries( table : TFDTable; filterstr, fieldname : string; var x : tintegerdynarray ) : boolean;

function SelectParentPatternsofId( id : integer ): boolean;

function UpTableDoubleSeriesList( table : TDataSet; filterstr : string; var x : Tdyndouble_Series_List ) : boolean; overload;
function UpTableDoubleSeriesList( table : TFDTable; filterstr : string; var x : Tdyndouble_Series_List ) : boolean; overload;
// Removed external TFDDatSTable overload to avoid ambiguous resolution.
// function UpTableDoubleSeriesList( table : TFDDatSTable; filterstr : string; var x : Tdyndouble_Series_List ) : boolean; overload;

//-------------------------------------------------
function UpdateMHSselection( table : TFDTable; dname : string; indeponly : boolean ): boolean;
function UpdateBpSelection( table : TFDTable; dname : string; independentonly : boolean ): boolean;
//----------------------

function SaveBp2MHScolors( table : TFDTable; dname : string ): boolean;
function SaveBp2MHSmarking( table : TFDTable; dname : string ): boolean;
//--------------------------------------------------

function ResetMHSselection( table : TFDTable; dname : string; independonly : boolean ) : boolean;
function QuantitativeMHSselection : boolean;

function GetLengthCounts( var arr : tintegerdynarray ): boolean;
function CumulateParamCounts( k : integer; arr : tintegerdynarray; var cumularr : tdouble3dynarr ): boolean;

function GetMHScountsforDname( table : TFDTable; dname, paramname : string; var cumulcounts : tdouble3dynarr ): boolean;

function ProcessingParameters2Base : boolean;

function HasEventTypeLoop( id : integer ): boolean;

//function EventTypesInMhsSelection( list : tstringlist ) : integer;

procedure GetSelectedPats;

function PrimitivesInMhsSelection( var xx : tintegerdynarray; lev1, lev2 : integer ) : integer;

//procedure Repeats2List( lis : tptermlist; n : integer; etlist : tstrings );

function ETLoopPatUnselect( id : integer ) : integer;
function ETLoopPatSelect( id : integer ) : integer;

function unselectid( id : integer ) : integer;

procedure GetIdLoopETs( id : integer; list : Tstrings );

Procedure GetTerminalETsList( id : integer; list : tstrings );

//Function SetPacketandAssociates( id : longint; k : integer; assoclist : Tassociatelist ) : boolean;

//function CheckMhsMpMT : boolean;

//function CheckNodeSeries( id : longint ) : boolean;

function CondProb : boolean;

function SelectDependRedund : boolean;
function SelectAllBPpats( independentonly : boolean ) : boolean;

var xarr : tptermlist;
    xtermlist : tptermlist;

    foralltspslist : tstringlist;

    nselected : integer;

implementation
uses utreetools, urawdata, ubpfunctions, uvarioustools, umpmtfunctions, dialogs, sysutils, udatamodule,
uvariables, udirectorytools, umictoolsnew, udsort, udexclud, utruth, udataiotools,
idglobal, udynlists, umathlog, math, udoubleseries, ueventtools, udyncounters;

function setCurridmhsparameter( paramname : string; val : variant ): boolean;
begin
result := false;
try

   with dm.mhstable do
   begin

     filtered := false;
     filter := 'dataname = ' + quotedstr( dm.BaseTable.FieldByName('dataname').AsString);
     filtered := true;

     if locate( 'id', currentid, [] ) then
     begin
       edit;
       fieldbyname( paramname ).value := val;
     end;

   end;

finally
  dm.MHStable.Filtered := false;
end;

result := true;
end;


function GetEToccs( dname : string ): boolean;
begin
result := false;
try

  with dm.ETcountsTable do
  begin
   try

    if not active then exit;

    filtered := false;
    filter   := 'dataname = ' + quotedstr( dname );
    filtered := true;

    while not eof do
    begin
      bp[ fieldbyname( 'id' ).AsInteger ]^.N := fieldbyname('n').AsInteger;
      next;
    end;

   finally
    filtered := false;
   end;
  end;

except
 exit
end;
result := true;
end;


function GetMhsTableTrees( table : TFDTable; dname : string ): boolean;
var i :integer;
begin
result := false;
try

   if length( bp ) > 0 then
      for i := 0 to High( bp ) do
       if assigned( bp[ i ] ) and ( bp[ i ] <> nil ) then
       begin
        with bp[ i ]^ do
        begin

          if assigned( left ) and ( left <> nil ) then
          begin
//            freeandnil( left );
            left := nil
          end;

          if assigned( right ) and ( right <> nil ) then
          begin
//            freeandnil( right );
            right := nil
          end;

        end;

        dispose( bp[ i ] );
        bp[ i ] := nil;

   end;

   finalize( bp );

   with table do
   begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter   := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;
        if recordcount = 0 then exit;

        nprim := fieldbyname('id').AsInteger - 1;
        setlength( bp, nprim + recordcount + 1 );

        for i := 0 to High( bp ) do
        begin
         new( bp[ i ] );

         bp[ i ]^.id := i;

         if i <= nprim
          then bp[i]^.selected := true;

         bp[ i ]^.left  := nil;
         bp[ i ]^.right := nil;
        end;

        if not GetEToccs( dname ) then exit;

        while not eof do
        begin

           with bp[ nprim + recno ]^ do
           begin
             id       := fieldbyname( 'id' ).AsInteger;
             n        := fieldbyname( 'n').asinteger;
             selected := fieldbyname( 'selected' ).AsBoolean;
             idleft   := fieldbyname( 'idleft' ).asinteger;
             idright  := fieldbyname( 'idright').asinteger;
           end;

          next;

        end;

     for i := nprim + 1 to High( bp ) do
     with bp[ i ]^ do
     begin

       if not i = id then exit; //  ??????????????????????

       new( left );
       left  := bp[ round( abs( idleft ))  ];

       new( right );
       right := bp[ round( abs( idright )) ];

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



function UpTableDoubleSeriesList( table : TDataSet; filterstr : string; var x : Tdyndouble_Series_List ) : boolean; overload;
var idx :integer;
begin
result := false;
try

  InitDoubleSeriesList( x );

  idx := -1;
  with table do
  begin

      disablecontrols;
      if not active then exit;
    //  indexname := 'randdsindex';
      filtered := false;
      filter := filterstr;
      filtered := true;

      while not eof do
      begin

        if fieldbyname('id').asinteger <> idx then
        begin
         setlength( x, length( x ) + 1 );
         idx := fieldbyname('id').asinteger;
        end;

        if not addint( x[ high( x ) , 0 ], fieldbyname('t1').asinteger ) then exit;
        if not addint( x[ high( x ) , 1 ], fieldbyname('t2').asinteger ) then exit;

       next;
      end;
  end;

except
 exit;
end;
result := true;
end;



function GetFilteredDSeries( table : TFDTable; filterstr, field1, field2 : string; var x : Tdyndouble_Series ) : boolean;
begin
result := false;
try

  with table do
  begin

      if not active then exit;
      filtered := false;
      filter := filterstr;
      filtered := true;

      first;
      finalize( x[ 0 ] );
      finalize( x[ 1 ] );

      while not eof do
      begin

        if not addint( x[ 0 ], fieldbyname( field1 ).asinteger ) then exit;
        if not addint( x[ 1 ], fieldbyname( field2 ).asinteger ) then exit;

       next;
      end;

      filtered := false;
  end;

except
 exit;
end;
result := true;
end;

function GetFilteredIntegerSeries( table : TFDTable; filterstr, fieldname : string; var x : tintegerdynarray ) : boolean;
begin
result := false;
try

  with table do
  begin

      if not active then exit;
      filtered := false;
      filter := filterstr;
      filtered := true;

      first;
      finalize( x );

      while not eof do
      begin

        if not addint( x, fieldbyname( fieldname ).asinteger ) then exit;

       next;
      end;

      filtered := false;
  end;

except
 exit;
end;
result := true;
end;

function SelectParentPatternsofId( id : integer ): boolean;
var i :integer;
begin
result := false;
try

 for i := nprim+1 to high( bp ) do
 //if IsSelected( i ) then
 begin
   IsParentNode( i, id );
  { GetIdsInPatDyn( i, arr );
   if not InList( arr, id )
    then unselect( i ); }
 end;

except
 exit
end;
result := true;
end;

function UpdateMHSselection( table : TFDTable; dname : string; indeponly : boolean ): boolean;
var id :integer;
begin
result := false;
try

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

           id := fieldbyname('id').asinteger;
           edit;

           with bp[ id ]^ do
            if indeponly
             then fieldbyname('selected').asboolean := Selected and indep
             else fieldbyname('selected').asboolean := Selected;

           next;

        end;

     finally
       if state in [ dsedit ] then
       begin
        post;
        edit;
       end;
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function SelectinMHS( table : TFDTable; dname : string; id : integer; independentonly : boolean ): boolean;
begin
result := false;
try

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

           if id = fieldbyname('id').asinteger then
           begin
             edit;
             if independentonly
               then fieldbyname('selected').asboolean := fieldbyname('indep').asboolean
               else
               begin
                fieldbyname('selected').asboolean := true;
                break;
               end;
           end;

           next;
        end;

     finally
       if state in [ dsedit ] then
       begin
        post;
        edit;
       end;
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;


function GetMHSfromFile( table : TFDTable; dname : string; var x : tdyndouble_series ): boolean;
var id :integer;
begin
result := false;
try

  finalize( x[ 0 ] );
  finalize( x[ 1 ] );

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

           id := fieldbyname('id').asinteger;

           if id > high( x[ 0 ] ) then
           begin
            setlength( x[ 0 ], id+1 );
            setlength( x[ 1 ], id+1 );
           end;

           x[ 0, id ] := fieldbyname('idleft').asinteger;
           x[ 1, id ] := fieldbyname('idright').asinteger;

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

function GetMhsIdsFreqs( table : TFDTable; dname : string; var x : tintegerdynarray ): boolean;
var id :integer;
begin
result := false;
try

  //finalize( x );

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

           id := fieldbyname('id').asinteger;

           if id > high( x ) then
            setlength( x, id+1 );

           x[ id ] := fieldbyname('n').asinteger;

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

function SaveBp2MHScolors( table : TFDTable; dname : string ): boolean;
var id :integer;
begin
result := false;
try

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

           id := fieldbyname('id').asinteger;
           edit;
           fieldbyname('nodecolor').asinteger := bp[ id ].nodefr.nodecolor;

           next;

        end;

     finally
       //post;
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function SaveBp2MHSmarking( table : TFDTable; dname : string ): boolean;
var id :integer;
begin
result := false;
try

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

           id := fieldbyname('id').asinteger;
           edit;
           fieldbyname('marked').asboolean := bp[ id ].marked;

           next;

        end;

     finally
       //post;
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function UpdateBpSelection( table : TFDTable; dname : string; independentonly : boolean ): boolean;
var id :integer; s : string;
begin
result := false;
try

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

           id := fieldbyname('id').asinteger;

           s := fieldbyname('terminalstring').asstring;

           bp[ id ]^.selected := fieldbyname('selected').asboolean;

           bp[ id ]^.indep    := fieldbyname('independ').asboolean;

           if independentonly then
            if not bp[ id ]^.indep then bp[ id ]^.selected := false;

          next;

        end;

     finally
       //post;
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function GetFirstPatID( table : TFDTable; dname : string; var firstpatid : integer ): boolean;
var id :integer;
begin
result := false;
try

  firstpatid := -1;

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

        if recordcount > 0 then
           firstpatid := fieldbyname('id').asinteger;

     finally
       //post;
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function ResetMHSselection( table : TFDTable; dname : string; independonly : boolean ) : boolean;
begin
result := false;
try

 with table do
 begin

   if not active then exit;

   try

        disablecontrols;

        filtered := false;

        if dname <>  '' then
        begin
         filter := 'dataname =' + quotedstr( dname );
         filtered := true;
        end;

        first;

        while not eof do
        begin

           edit;

           if independonly
            then fieldbyname('selected').asboolean := fieldbyname('independ').AsBoolean
            else fieldbyname('selected').asboolean := true;

           next;

         end;

finally
  if dname <>  '' then filtered := false;
  enablecontrols;
end;
end;

except
 exit
end;
result := true;
end;

function QuantitativeMHSselection : boolean;
var id :integer; dname : string;
begin
result := false;
try

  with dm.MHStable do
  begin

     if not active then exit;

     try

        disablecontrols;

        dname := dm.BaseTable.FieldByName( 'dataname' ).AsString;

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;

        while not eof do
        begin

           id := fieldbyname('id').asinteger;
           edit;

           fieldbyname('selected').asboolean := true;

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

function MHSselection2Bp : boolean;
var id :integer; dname : string;
begin
result := false;
try

  with dm.MHStable do
  begin

     if not active then exit;

     try

        disablecontrols;

        dname := dm.BaseTable.FieldByName( 'dataname' ).AsString;

        filtered := false;
        filter   := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;

        while not eof do
        begin

          edit;

            id := fieldbyname('id').asinteger;

            if fieldbyname('selected').asboolean
             then bp[ id ].selected := true
             else bp[ id ].selected := false;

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


function GetMHScountsforDname( table : TFDTable; dname, paramname : string; var cumulcounts : tdouble3dynarr ): boolean;
var i, j, k, lastk, loop, lastloop : integer; countarr : tintegerdynarray;
begin
result := false;
try
 try

    finalize( countarr );

    with table do
    begin
    try

       disablecontrols;

       if not active then exit;

       first;

       filtered := false;
       filter   := 'dataname = ' + quotedstr( dname );
       filtered := true;

       lastloop := fieldbyname('loop').AsInteger;
       lastk    := fieldbyname('kind').AsInteger;

       first;

       if recordcount > 0 then
       begin
         while not eof do
         begin

           i    := fieldbyname( paramname ).asinteger;

           if fieldbyname( 'selected' ).asboolean or ( i = 0 ) then
           begin

             k    := fieldbyname('kind').AsInteger;
             loop := fieldbyname('loop').AsInteger;

             i    := fieldbyname( paramname ).asinteger;

             if loop <> lastloop then
             begin

               if not CumulateParamCounts( lastk, countarr, cumulcounts ) then exit;

               for j := 0 to high( countarr ) do
                 countarr[ j ] := 0;

               finalize( countarr );
               lastloop := loop;
               lastk    := k;

             end;

             if i > 0 then
             begin
              if i > high( countarr ) then setlength( countarr, i+1 );
              inc( countarr[ i ] );
             end;

           end;

           next;

         end;

         if not CumulateParamCounts( lastk, countarr, cumulcounts ) then exit;

       end;

     finally
        filtered := false;
        enablecontrols;
     end;
    end;

 finally
   finalize( countarr );
 end;
except
 exit
end;
result := true;
end;

function GetMhsEToccsForDname( table : TFDTable; dname : string; var x : tdouble3dynarr ): boolean;
var j, k, loop, xnprim : integer; w : tintpair;  kind : byte;
begin
result := false;
try

  UpProIdsDir;

  with table do
  begin
  try

    disablecontrols;

    if not active then exit;
    if isempty then exit;

    first;

    filtered := false;
    filter   := 'dataname = ' + quotedstr( dname );
    filtered := true;

    if recordcount > 0 then
    begin

       first;
       xnprim := fieldbyname('id').AsInteger - 1;

       while not eof do
       begin

           if fieldbyname( 'selected' ).asboolean then
           begin

             w[ 1 ] := fieldbyname('idleft' ).asinteger;
             w[ 2 ] := fieldbyname('idright' ).AsInteger;

             for j := 1 to 2 do
              if w[ j ] < 0 then
               w[ j ] := - w[ j ];

             loop := fieldbyname('loop').AsInteger;
             kind := fieldbyname('kind').AsInteger; // kind should thus vary between 1 and 3

             for j := 1 to 2 do
               if w[ j ] < xnprim then
               begin

                  k := w[ j ] ; //GetProIdOfId( w[ j ] ) - 1; // assumes that UpProIdsDir has been called

                  if not IncDoubleDynList( x[ kind, k ], loop, 1 ) then exit;

               end;
             end;

          next;
        end;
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

function GetLengthCounts( var arr : tintegerdynarray ): boolean;
var i, maxlen :integer;
begin
result := false;
try

 finalize( arr );

 maxlen := -1;
 for i := nprim+1 to high( bp ) do
 with bp[ i ]^ do
  if len > maxlen then maxlen := len;

 setlength( arr, maxlen + 1 );

 for i := nprim+1 to high( bp ) do
 if IsSelected( i ) then
 with bp[ i ]^ do
  inc( arr[ len ] );

except
 exit
end;
result := true;
end;

function CumulateParamCounts( k : integer; arr : tintegerdynarray; var cumularr : tdouble3dynarr ): boolean;
var i, j :integer;
begin
result := false;
try

 if not inrange( k, 0, 2 ) then exit;

 if k > high( cumularr ) then
  setlength( cumularr, k+1 );

  {maxlen := -1;
  for i := 0 to high( cumularr ) do
   if length( cumularr[ i ] ) > maxlen then
    maxlen := length( cumularr[ i ] );

  for i := 0 to high( cumularr ) do
   setlength( cumularr[ i ], maxlen ); }

 for i := 0 to high( cumularr ) do
  if length( arr ) > length( cumularr[ i ] ) then
   setlength( cumularr[ i ], length( arr ));

 for i := 0 to high( cumularr ) do
  for j := 0 to high( cumularr[ i ] ) do
   if length( cumularr[ i, 0 ] ) > length( cumularr[ i, j ] ) then
     setlength( cumularr[ i, j ], length( cumularr[ i, 0 ] ));

 for i := 0 to high( cumularr[ k ] ) do
   if i <= high( arr )
    then adddouble( cumularr[ k, i ], arr[ i ] )
    else adddouble( cumularr[ k, i ], 0 );

except
 exit
end;
result := true;
end;

function SelectDependRedund : boolean;
var i, count : longint;
begin
result :=  false;
try

   count := 0;
   for i := nprim+1 to nnodes do
    with bp[i ]^ do
     if ( not indep ) or redun then
     begin
      Select( i );
      inc( count );
     end;

   showmessage('SelectDependRedund: here Truetab2intbuf( false ) may need to be run  26.01.2009');

except
 exit
end;
result := true;
end;

function SelectAllBPpats( independentonly : boolean ) : boolean;
var i : longint;
begin
result :=  false;
try

   for i := nprim+1 to nnodes do
    with bp[i ]^ do
     begin
      selected := true;
      if independentonly then
        selected := indep;
     end;

except
 exit
end;
result := true;
end;

function CondProb : boolean;
var i : longint ;
begin
result := false;
try

 if nnodes > nprim then
   for i := nprim+1 to nnodes do
    with bp[ i ]^ do
    begin
      cpf := n / left^.N ;
      cpf := n / right^.N ;
    end;

except
 exit
end;
result := true;
end;


(*
  function CheckNodeSeries( id : longint ) : boolean;
  var i, m, nq, xxx : integer;
  begin
  result := false;
  try

    if bp[ id ] = nil then
    begin
      showmessage('CheckNodeSeries: error bp[id] = nil     id=' + inttostr(id) );
      halt;
    end;

    xxx := bp[ id ]^.b_ser;

    for m := 1 to 2 do
    with bp[ id ]^ do
    begin

         nq := n_of_ser( xxx );

         if n <> nq then
         begin
          if m = 1
           then showmessage( 'CheckNodeSeries Err: b_ser' + '  id=' + inttostr(id) )
           else showmessage( 'CheckNodeSeries Err: e_ser' + '  id=' + inttostr(id) );
           exit;
         end;

         for i := mp[ xxx ] to mp[ xxx+1 ] -2 do
          if xtimes[ i ] >= xtimes[ i+1 ] then
          begin
           showmessage('CheckNodeSeries err: xtimes[i] >= xtimes[i+1]   id=' + inttostr( id ));
           showmessage(inttostr( xtimes[i] ) + ' >= ' + inttostr( xtimes[i+1] ));
           if m = 1 then showmessage( 'b_ser')
                    else showmessage( 'e_ser' );
           exit;
         end;

         xxx := bp[ id ]^.e_ser;

     end;

  except
   showmessage('CheckNodeSeries: exception');
   exit
  end;
   result := true;
  end;
*)
  function UpTableDoubleSeriesList( table : TFDTable; filterstr : string; var x : Tdyndouble_Series_List ) : boolean; overload;
  begin
    // Delegate to the TDataSet overload to avoid ambiguous resolution
    Result := UpTableDoubleSeriesList(TDataSet(table), filterstr, x);
  end;



(*
  function CheckMhsMpMT : boolean;
  var  i : longint;
  begin
  result := false;
  try

    serdatchecount := 0;

    if nnodes > nprim then
     for i := nprim+1 to nnodes do
      if ( bp[i]^.left^.ID  = i ) or
       ( bp[i]^.right^.ID = i ) then exit;

    for i := 1 to nnodes do
     if bp[i] <> nil then
      with bp[i]^ do
       if not CheckNodeSeries( i ) then exit;

  except
   exit
  end;
  result := true;
  end;
*)


function ProcessingParameters2Base : boolean;
begin
result := false;
try
  with dm.basetable do
  begin
   if not active then exit;
   edit;
   fieldbyname('SignTests').Value   := zntests;
   fieldbyname('Significant').Value := xnsign;
   fieldbyname('GenSeries').Value   := getnseries - GetMaxPrimSer;
   fieldbyname('DiskNodes').Value   := n_2disk;
   fieldbyname('Added').Value       := n_added;
   fieldbyname('Replaced').Value    := n_replaced;
//   fieldbyname('Redundant').Value   := RedunDrops;
  end;
except
 exit
end;
result := true;
end;

(*
Function SetPacketandAssociates( id : longint; k : integer; assoclist : Tassociatelist ) : boolean;
var i, j : integer;
begin
result := false;
try

 if k < 1 then exit;

 bp[id]^.associates := k;
 bp[id]^.packet     := true;

 for i := 0 to high( assoclist ) do
 begin

   j := absint( assoclist[ i, 0 ] );

   if j < 1 then exit;

   bp[ j ]^.isassociated := true;

 end;

except
 exit
end;
result := true;
end;
*)

procedure GetSelectedPats;
var i : integer;
begin
try
 nselected := 0;
 icurr := 0;

 if not UnselectRedund then exit;
 if not UnselectDepend then exit;
 if not UnselectError  then exit;

 for i := nprim+1 to nnodes do
 if IsSelected( i ) then
   begin
    inc( nselected );
    selarr[ nselected, 1 ] := lengthofnode(i);
    selarr[ nselected, 2 ] := levelofnode( i );
    selarr[ nselected, 3 ] := i
   end;
   if nselected > 0 then
   begin
    Sort3Ints( selarr, nselected );
    icurr := selarr[ nselected, 3 ];
   end;
except
 exit
end;
end;

function HasEventTypeLoop( id : integer ): boolean;
var list : tintegerdynarray;
begin
result := false;

  if not PatDynTermList( id, list ) then exit;

result := ValueRepeats( list );
end;

function ETLoopPatSelect( id : integer ) : integer;
begin
 result := 0;

 if id <= nprim then exit;
 if haseventtypeloop(id) then
 begin
      select( id );
      //SetExclude( id, true );
      GetIdLoopETs( id, foralltspslist );
  end
  else
  begin
      unselect( id );
      //SetExclude( id, false );
  end;

end;

Procedure GetTerminalETsList( id : integer; list : tstrings );
var i, nx : integer;
begin
list.clear;
nx := 0;
//with vtsp do
//begin
  GetTermList( bp[ id ], xtermlist, nx ) ;
  for i := 1 to nx do list.Add( EventTypeList[ xtermlist[ i ]-1 ] );
//end;
end;

function unselectid( id : integer ) : integer;
begin
 result := 0;
{with vtsp do }unselect( id );
end;

function ETLoopPatUnselect( id : integer ) : integer;
begin
 result := 0;
//if assigned( vtsp ) then
//with vtsp do
//begin
   if id <= nprim then exit;
   if haseventtypeloop(id) then
   begin
      unselect( id );
      //SetExclude( id, false );
   end;
// end;
end;

(*
procedure Repeats2List( lis : tptermlist; n : integer; etlist : tstrings );
var i, j : integer;
begin
if not assigned( vtsp ) then exit;
if not assigned( etlist ) then exit;
if n < 1 then exit;
for i := 1 to n do
 for j := 1 to n do
  if (i <> j) and (lis[ i ] = lis[ j ]) then
  begin
    if etlist.indexof( vtsp.EventTypeList[lis[i]-1] ) = -1 then etlist.Add( vtsp.EventTypeList[lis[i]-1]);
  end;
end;
*)

function GetTerminalEventTypes( id : integer ): boolean;
var i, nx : integer;
begin
result := false;
  if not IsSelected(id) then exit;
  nx := 0;
  GetTermList( bp[ id ], xtermlist, nx ) ;
  for i := 1 to nx do
   if foralltspslist.IndexOf( eventtypelist[ xtermlist[i]-1 ] ) = -1 then
      foralltspslist.add( eventtypelist[ xtermlist[i]-1 ] );

result := true; 
end;   

procedure GetIdLoopETs( id : integer; list : Tstrings );
var i : integer; x, y : tintegerdynarray;
begin
  if not IsSelected( id ) then exit;
  if not PatDynTermList( id, x ) then exit;
  if ValueRepeats( x ) then
  begin
    Repeats2list( x, y );
    if length( y ) < 1 then exit;
     for i := 0 to high( y ) do
         if list.indexof( EventTypeList[ y[i]-1] ) = -1
          then list.Add( EventTypeList[ y[ i ] - 1]);
        end;
end;

function PrimitivesInMhsSelection( var xx : tintegerdynarray; lev1, lev2 : integer ) : integer;
var i, j : integer; yy : tintegerdynarray;
begin
result := -1;

finalize( xx );

 for i := 1 to nnodes do
 with bp[ i ]^ do
 if isselected( i ) and inrange( level, lev1, lev2 ) then
 begin 
  if not PatDynTermList( i, yy ) then exit;
  for j := 0 to high( yy ) do
   if yy[ j ] <= nprim then
   if InIntegerDynList( xx, yy[ j ] ) = -1
    then AddInt( xx, yy[ j ] );
 end;

result := length( xx ); 
end;    

Initialization

  new( xarr );
  new( xtermlist );

Finalization

  if assigned( xarr ) then
  begin
   dispose( xarr );
   xarr := nil;
  end;

  if assigned( xtermlist ) then
  begin
   dispose( xtermlist );
   xtermlist := nil;
  end;

end.
