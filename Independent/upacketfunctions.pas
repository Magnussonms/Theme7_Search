unit upacketfunctions;

interface

uses classes, uvariables, vcltee.chart, utypes, types, Data.DB;

type

  leftaxisposvalues = record
    str   : string;
    lefty : integer;
  end;

Tleftposarr = array of leftaxisposvalues;


function SetSelection( dname : string ): boolean;

function GetMHSassociates( dname : string; table : TDataSet; var poslist, neglist : tstringlist ): boolean;

function GetAssociatesOfId( dname : string;  xid : integer; positiveids, negativeids : Tstrings; initlists : boolean ): boolean;

//function GetNPosNegAssociates( table : TDataSet; dname : string; var npos, nneg : integer ): boolean;

function GetPacketElements( id : integer; dname : string ) : boolean;
function SetBpPacket( dname : string ) : boolean;

//function GetPacketCounts( var npositive, nnegative, nboth, ntotal : integer ): boolean;
//function SetBpPackets : boolean;

//function Associates2Chart2011( chart : tchart; serno, y : integer  ): boolean;
//function AddAssociates( chart : tchart; serno, y : integer ): boolean;

function Associates2List( dname : string; list1, list2 : Tstrings ): boolean;
function GetPacketIdsOfAssociateID( dname : string; id1 : integer; var idsarr : tintegerdynarray ): boolean;

function SatellitesFound( dname : string ): boolean;
function GetSatellites( dname : string; var packetsarr, satelliteIds : tintegerdynarray; var list : tstrings ): boolean;

function TaboosFound( dname : string ): boolean;
function GetTaboos(   dname : string; var packetsarr, tabooIds : tintegerdynarray; var list : tstrings ): boolean;

var leftposarr : Tleftposarr;

implementation
uses udynlists, dialogs, udatamodule, usertools, ucharttools,
sysutils, urawdata, udynsertools, math, utruth;

function GetPacketIdsOfAssociateID( dname : string; id1 : integer; var idsarr : tintegerdynarray ): boolean;
begin
result := false;
try

  finalize( idsarr );

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname );
          filtered := true;
        end;

        first;

        while not eof do
        begin

           if id1 = fieldbyname('associateid').asinteger then
            if not addint( idsarr, fieldbyname('packetid').asinteger ) then exit;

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

function GetMHSassociates( dname : string; table : TDataSet; var poslist, neglist : tstringlist ): boolean;
begin
result := false;
try

  poslist.Clear;
  neglist.Clear;

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname = ' + quotedstr( dname );
          filtered := true;
        end;

        first;
        while not eof do
          begin

             if fieldbyname('selected').asboolean then
               if not GetAssociatesOfId( dname, fieldbyname('id').asinteger, poslist, neglist, false ) then exit;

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

function GetTaboos( dname : string; var packetsarr, tabooIds : tintegerdynarray; var list : tstrings ): boolean;
begin
result := false;
try

  finalize( packetsarr );
  finalize( tabooIds );

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname ) + ' AND ' + 'kind = -1';
          filtered := true;
        end;

        first;

        while not eof do
        begin

           if fieldbyname('N_withassociate').asinteger = 0 then
           begin
            if not addint( packetsarr, fieldbyname('packetid').asinteger ) then exit;
            if not addint( tabooIds, fieldbyname('associateid').asinteger ) then exit;
            if list.indexof( fieldbyname('AssociateString').asstring ) = -1 then
               list.add( fieldbyname('AssociateString').asstring );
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

function TaboosFound( dname : string ): boolean;
begin
result := false;
try

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname ) + ' AND ' + 'kind = -1';
          filtered := true;
        end;

        first;

        while not eof do
        begin

           if fieldbyname('N_withassociate').asinteger = 0 then
           begin
             result := true;
             exit;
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
end;


function GetSatellites( dname : string; var packetsarr, satelliteIds : tintegerdynarray; var list : tstrings ): boolean;
begin
result := false;
try

  finalize( packetsarr );
  finalize( satelliteIds );
  list.clear;

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname ) + ' AND ' + 'kind = 1';
          filtered := true;
        end;

        first;
        while not eof do
        begin

           if ( fieldbyname('N_associate').asinteger     = fieldbyname('N_packet').asinteger ) and
              ( fieldbyname('N_withassociate').asinteger = fieldbyname('N_packet').asinteger ) then
           begin
            if not addint( packetsarr, fieldbyname('packetid').asinteger ) then exit;
            if not addintifnew( satelliteIds, fieldbyname('associateid').asinteger ) then exit;
            if list.indexof( fieldbyname('AssociateString').asstring ) = -1 then
               list.add( fieldbyname('AssociateString').asstring );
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

function SatellitesFound( dname : string ): boolean;
begin
result := false;
try

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname ) + ' AND ' + 'kind = 1';
          filtered := true;
        end;

        first;
        while not eof do
        begin

           if fieldbyname('selectedid').asboolean then
           if ( fieldbyname('N_associate').asinteger     = fieldbyname('N_packet').asinteger ) and
              ( fieldbyname('N_withassociate').asinteger = fieldbyname('N_packet').asinteger ) then
           begin
            result := true;
            exit;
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
end;

function SetSelection( dname : string ): boolean;
var i, j :integer;
begin
result := false;
try

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname ) + ' AND ' + 'kind = 1';
          filtered := true;
        end;

        first;
        while not eof do
        begin

           fieldbyname('selected').asboolean := isselected( fieldbyname('packetid').asinteger );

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
end;


function Associates2List( dname : string; list1, list2 : Tstrings ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  list1.clear;
  list2.clear;

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname );
          filtered := true;
        end;

        first;

        while not eof do
        begin

          if fieldbyname('selectedid').asboolean then
          begin

            s := eventtypelist[ fieldbyname('associateid').asinteger -1 ];

            if fieldbyname('kind').asinteger > 0 then
             with list1 do
              if indexof( s ) = -1 then add( s );

            if fieldbyname('kind').asinteger < 0 then
             with list2 do
              if indexof( s ) = -1 then add( s );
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

function GetAssociatesOfId( dname : string;  xid : integer; positiveids, negativeids : Tstrings; initlists : boolean ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  with dm.packettable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
          filtered := false;
          filter := 'dataname =' + quotedstr( dname );
          filtered := true;
        end;

        if recordcount > 0 then
          if locate('packetid', xid, [] ) then
            while not eof do
            begin

              if fieldbyname('packetid').asinteger = xid then
              begin

                s := eventtypelist[ fieldbyname('associateid').asinteger -1];

                if fieldbyname('kind').asinteger > 0 then
                with positiveids do
                  if indexof( s ) = -1 then add( s )
                else
                with negativeids do
                 if indexof( s ) = -1 then add( s );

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


(*
function SetBpPackets: boolean;
var i, j :integer;
begin
result := true;
try
  if not assigned( packetarray ) then exit;
  if not assigned( bp ) then exit;

  result := false;

  for i := 1 to high( bp ) do
   bp[ i ]^.packet := false;

  if length( packetarray ) > 0 then
  for i := 1 to high( packetarray ) do
    bp[ i ]^.packet := HasAssociates( i );

except
 exit
end;
result := true;
end;


function GetPacketCounts( var npositive, nnegative, nboth, ntotal : integer ): boolean;
var i, j :integer;
begin
result := false;
try

  npositive := 0;
  nnegative := 0;
  nboth     := 0;
  ntotal    := 0;

  if not assigned( packetarray ) then
  begin
   result := true;
   exit;
  end;

  for i := 0 to high( packetarray ) do
  begin

   if ( length( packetarray[ i, 0 ] ) > 0 ) then inc( npositive );

   if ( length( packetarray[ i, 1 ] ) > 0 ) then inc( nnegative );

   if ( length( packetarray[ i, 0 ] ) > 0 ) and
      ( length( packetarray[ i, 1 ] ) > 0 ) then inc( nboth );

   if ( length( packetarray[ i, 0 ] ) > 0 ) or
      ( length( packetarray[ i, 1 ] ) > 0 ) then inc( ntotal );

  end;

except
 exit
end;
result := true;
end;
*)
{
function GetNPosNegAssociates( table : TDataSet; dname : string; var npos, nneg : integer ): boolean;
var i, j :integer;
begin
result := false;
try

 npos := 0;
 nneg := 0;

 with table do
 begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
         filtered := false;
         filter := 'dataname =' + quotedstr( dname );
         filtered := true;
        end;

        first;

        while not eof do
        begin

           if fieldbyname('selected').asboolean then
           begin
            inc( npos, fieldbyname( 'posassociates').AsInteger );
            inc( nneg, fieldbyname( 'negassociates').AsInteger );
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
}
function SetBpPacket( dname : string ) : boolean;
var i, packetid : integer;
begin
result := false;
try

    with dm.packettable do
    if active then     
    begin

        filtered := false;

        filter := 'dataname = ' + quotedstr( dname );

        filtered := true;

        for i := 1 to high( bp ) do
           bp[ i ]^.packet := false;

        first;
        while not eof do
        begin
           packetid := fieldbyname('packetid').asinteger;
           if inrange( packetid, 1, high( bp ) ) then
             bp[ fieldbyname('packetid').asinteger ]^.packet := true;
          next;
        end;

      end;
except
 exit;
end;
result := true;
end;

function GetPacketElements( id : integer; dname : string ) : boolean;
var i, associd, posneg : integer; dser, c : Tdyndouble_Series; insideser : tintegerdynarray;
begin
result := false;
try

    with dm.packettable do
    begin

        filtered := false;

        filter := 'dataname = ' + quotedstr( dname ) + ' AND ' +
                  'packetid = ' + inttostr( id ) {+ ' AND ' +
                  'kind =     ' + inttostr( posnegassociate )};

        filtered := true;

        finalize( posassociatelist );
        finalize( negassociatelist);

        with bp[ id ]^ do
        begin

          npositive := 0;
          nnegative := 0;

          positive_pre  := 0;
          positive_post := 0;

          negative_pre  := 0;
          negative_post := 0;

          first;
          while not eof do
          begin

            associd := fieldbyname('associateid').asinteger;

            posneg := fieldbyname('kind').asinteger;

            if posneg > 0 then
            begin

             addint( posassociatelist, associd );

             inc( npositive );
             i := npositive;

             if fieldbyname('associate_pre').asinteger < positive_pre
              then positive_pre := fieldbyname('associate_pre').asinteger;

             if fieldbyname('associate_post').asinteger > positive_post
              then positive_post := fieldbyname('associate_post').asinteger

            end
            else
            begin

             addint( negassociatelist, associd );

             inc( nnegative );
             i := nnegative ;

             if fieldbyname('associate_pre').asinteger < negative_pre
              then negative_pre := fieldbyname('associate_pre').asinteger;

             if fieldbyname('associate_post').asinteger > negative_post
              then negative_post := fieldbyname('associate_post').asinteger

            end;
           next;
          end;
        end;
    end;
except
 exit;
end;
result := true;
end;




(*
function Associates2Chart( chart : tchart; posassociates, negassociates : TassociateArray; serno, y : integer  ): boolean;
var i :integer;
begin
result := false;
try

   with chart do
   begin
    leftaxis.Minimum := -0.5 - length( negassociates );
    leftaxis.Maximum :=  0.5 + length( posassociates );
    leftaxis.inverted := false;
    leftaxis.labels   := true;
    leftaxis.items.clear;

    LeftAxis.Items.Add( 0, 'Packet Base' );

    if length( posassociates ) > 0 then
     if not AddAssociates( chart, {posassociates,} serno, y, 1 ) then exit;

    if length( negassociates ) > 0 then
     if not AddAssociates( chart, {negassociates,} serno, y, -1 ) then exit;


   end;

except
 exit
end;
result := true;
end;
*)



{function AddAssociates( chart : tchart; associates : tassociatearray; serno, y, posneg : integer ): boolean;
var i, j :integer; dser, c : Tdyndouble_Series; insideser : tintegerdynarray;
begin
result := false;
try

  if length( associates ) > 0 then
  with chart do
  begin
     for i := 0 to high( associates ) do
     with associates[ i ] do
     begin
      LeftAxis.Items.Add( ( y + i ) * posneg, '(' + inttostr( i+1 ) + ') ' + eventtypelist[ associateid-1 ] );
      if not Doubleseries2dyn( associateid, dser ) then exit;
       //if not GetInOutSubserOfDoubleSer( dser[ 0 ], c, insideser, true ) then exit;
      if not Series2Chart( chart, serno, dser[ 0 ], y + i ) then exit;
     end;
  end;

except
 exit
end;
result := true;
end;}

end.
