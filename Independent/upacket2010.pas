unit upacket2010;

interface

uses types, utypes, uvariables, vcltee.chart, ubpfunctions, vcltee.TeEngine;

//function SearchForAssociatesAndPackets: boolean;
function FindAllPackets : boolean;

function ClearPacketAndAssociates : boolean;
//-----------------------
Function PosNegAssociateTest( posneg : byte; X : tintegerdynarray; var p : extended ) : boolean;
function GetI1I2( par1, par2 : integer; var i1, i2, j1, j2 : integer ) : Boolean;
function GetAssociates( posneg : byte; j1, j2 : integer; var count : integer ): boolean;
//-----------------------

//function Packet2Chart( id, y : integer; firstser : integer; var chart : tchart ): boolean;

//-----------------------
function SetDoubleSeries1( var xx : Tdyndouble_Series ): boolean;
function SetSeries( var x : Tintegerdynarray ): boolean;

implementation
uses Forms, DB, udatamodule, uselbuftools, variants, udirectorytools, udataiotools, ufiletools,
urawdata, utruth, udynlists, uobspertools, uintervals, u_n_k_generator, ushowprogress,
math, usertools, udyntools, udynsertools, classes, sysutils, udiotool, dialogs, uio24,
ucharttools, upacketfunctions, usearchparameters, utabletools, uforalltsps, upatout, FireDAC.Comp.Client;

function QuoteIdentSQLite(const Ident: string): string;
begin
  Result := '"' + StringReplace(Ident, '"', '""', [rfReplaceAll]) + '"';
end;

function DeleteFilteredRecordsFD(Table: TFDTable; const FieldName: string; const Value: string): Boolean;
begin
  Result := False;
  try
    if (Table = nil) or (Table.TableName = '') then
      Exit;
    if Table.Connection = nil then
      Table.Connection := dm.FDConnection1;
    Table.Connection.ExecSQL(
      'DELETE FROM ' + QuoteIdentSQLite(Table.TableName) +
      ' WHERE ' + QuoteIdentSQLite(FieldName) + ' = :val',
      [Value]
    );
    if Table.Active then
      Table.Refresh;
    Result := True;
  except
    Exit(False);
  end;
end;

var
BaseIdList   : tintegerdynarray;
packetid, assoc_pre, assoc_post    : integer;
//xpk_pre, xpk_post : integer;

{
function SetIsPosNegAssociate( x : tintegerdynarray; posneg : boolean ): boolean;
var i :integer;
begin
result := false;
try

  for i := 1 to max( nprim, nnodes ) do
  with bp[ i ]^ do
  begin
   isposassociate := false;
   isnegassociate := false;
  end;

  for i := 0 to high( x ) do
  with bp[ x[ i ] ]^ do
  begin
   if posneg
    then isposassociate := true
    else isnegassociate := true;
  end;


except
 exit
end;
result := true;
end;
}

function GetAssociates( posneg : byte; j1, j2 : integer; var count : integer ): boolean;
var i, j, k : integer; p : extended; etser : tintegerdynarray; s : string;
begin
result := false;
try

  //xpk_pre  := maxint;
  //xpk_post := -maxint;

  count := 0;

  for i := j1 to j2 do
   if IsSelected( i ) and ( nofnode( i ) > 1 ) then
    if not InList( BaseIdList, i ) then
    begin

       SerId2DynIntarr( bp[i]^.b_ser, etser );  // repeated generation of event-type double series

       if not PosNegAssociateTest( posneg, etser, p ) then exit;
       if p <= xpacketsigncrit then
       begin

          inc( count );

          with bp[ i ]^ do
           if posnegkind = 1
            then isposassociate := true
            else isnegassociate := true;


          if i <= nprim
            then s := eventtypelist[ i ]
            else PatEleString( false, i, false, false, s );

          if posnegkind > 0
           then k := critcomblen
           else k := nofnode(packetid) - critcomblen;

          dm.packettable.appendrecord( [ currentdataname, true, packetid, nofnode(packetid), k,
                                        i, nofnode(i), posnegkind, p, assoc_pre, assoc_post, s ] );

          if posnegkind = 1
           then addintifnew( posassociatelist, i )
           else addintifnew( negassociatelist, i );

         with bp[ packetid ]^ do
          begin
           inc( npositive );
           inc( nnegative );
          end;

       end;
  end;

except
 exit
end;
result := true;
end;

function FindAllPackets : boolean;
var i, j, nn : integer; xpx : extended; found : boolean;
i1, i2, j1, j2, dummy : integer; datnam : string;
begin
result := false;
try

  currentdataname := dm.BaseTable.FieldByName('dataname').AsString;

  if not DeleteFilteredRecordsFD( dm.packettable, 'dataname', currentdataname ) then exit;

  if not SearchParamTable2Arr( currsearchparam ) then exit;

  xpacketminoccs  := currsearchparam[ ipacketminoccs ];
  xpacketmaxoccs  := currsearchparam[ ipacketbasemaxoccs ];
  xpacketsigncrit := currsearchparam[ ipacketsigncrit ];

  if not GetI1I2( currsearchparam[ ipacketbasetype ], currsearchparam[ iassociatetype ], i1, i2, j1, j2 ) then exit;

  xpx := 1;

  if not Periods2DynIntervals( periodsdynarr )then exit;

  if not ClearPacketAndAssociates then exit;

  finalize( posassociatelist );
  finalize( negassociatelist);

  FilePosAssociates := 0;
  FileNegAssociates  := 0;

  //assoccount        := 0;
  posassoctestcount := 0;
  packetcount       := 0;
  packetoccscount   := 0;

  with fshowprogress do
  begin
   label1.caption        := currentdataname + ': Packet Detection';
   label3.Caption        := 'Progress';
   ProgressBar1.min      := i1-1 ;
   ProgressBar1.max      := i2+1 ;
   ProgressBar1.Position := i1 ;
  end;
  application.processmessages;

  for packetid := i1 to i2 do
  begin

    fshowprogress.ProgressBar1.Position := packetid;

    bp[ packetid ]^.packet := false;

    with bp[ packetid ]^ do
    if selected and ( n <= xpacketmaxoccs ) and ( n > xpacketminoccs ) then
    begin

       if not GetDiffIdsInPatDyn( packetid, BaseIdList ) then exit;
       if not DoubleSeries2Dyn( packetid, BaseDoubleSer ) then exit;

       for i := 0 to 1 do
       begin

          if i = 0 then posnegkind :=  1
                   else posnegkind := -1;

          if not GetAssociates( i, j1, j2, dummy ) then exit;

          found := dummy > 0;

       end;

       if found then
        with bp[ packetid ]^ do
         begin
          packet := true;
          inc( packetcount );
          inc( packetoccscount, nofnode( packetid ) );
          inc( FilePosAssociates, npositive );
          inc( FileNegAssociates, nnegative );
         end;

     end;
  end;

// detection finished -- for all potential packet bases and assoicates ---------------------------------------

  if ( i2 > nprim ) then
   if not PacketInfoToMHS( dm.MHStable, currentdataname ) then exit;

  if not PacketInfoToBASE( currentdataname ) then exit


except
 exit
end;
result := true;
end;


function ClearPacketAndAssociates : boolean;
var i : integer;
begin
result := false;
try
 for i := 1 to nnodes do
 with bp[ i ]^ do
 begin

  packet       := false;

  positive_pre := maxint;
  positive_post:= -maxint;

  negative_pre := maxint;
  negative_post:= -maxint;

  npositive := 0;
  nnegative := 0;

  isposassociate := false;
  isnegassociate := false;

 end;
except
 exit;
end;
result := true;
end;


function SetDoubleSeries1( var xx : Tdyndouble_Series ): boolean;
begin
 finalize( xx );
 addint( xx[ 0 ], 700 ); addint( xx[ 1 ], 800 );
 addint( xx[ 0 ], 2000 ); addint( xx[ 1 ], 2200 );
 addint( xx[ 0 ], 8000 ); addint( xx[ 1 ], 8200 );
 addint( xx[ 0 ], 10000 ); addint( xx[ 1 ], 10200 );
end;

function SetSeries( var x : Tintegerdynarray ): boolean;
begin
 finalize( x );
 addint( x, 600 );
 addint( x, 2100 );
 addint( x, 8300 );
 addint( x, 10300 );
end;

function RemoveOverlap( posneg : byte ) : boolean;
begin
result := false;
try

 while DoubleSerOverlap( packetser ) and (( assoc_pre <> 0 ) or ( assoc_post <> 0 )) do
 begin

   assoc_pre := minintvalue( zones[ posneg, 0 ] );
   assoc_post:= maxintvalue( zones[ posneg, 1 ] );

   if -assoc_pre >  assoc_post then if not SetFirstOccOfVtoZero( zones[ posneg, 0 ], assoc_pre )  then exit;
   if -assoc_pre <= assoc_post then if not SetFirstOccOfVtoZero( zones[ posneg, 1 ], assoc_post ) then exit;

   if not AplusV1V2toC( basedoubleser, assoc_pre, assoc_post, PacketSer ) then exit;

 end;

except
 exit
end;
result := true;
end;

Function PosNegAssociateTest( posneg : byte; X : tintegerdynarray; var p : extended ) : boolean;
var i : integer; insideser, outsideser : TIntegerDynArray;
stop : boolean;
begin
result := false;
try

 p := 888;

 n := length( basedoubleser[ 0 ] );

 if n > 15 then
 begin
   result := true;
   exit;
 end;

 finalize( zones );
 setlength( zones[ posneg, 0 ], length( basedoubleser[ 0 ] ));
 setlength( zones[ posneg, 1 ], length( basedoubleser[ 1 ] ));

 if not GetInOutSubserOfDoubleSer( x, basedoubleser, insideser,  true )  then exit;
 if not GetInOutSubserOfDoubleSer( x, basedoubleser, outsideser, false ) then exit;

 if length( outsideser ) > 0 then
 begin
  if not NewGetAtoBIntervals( 1, basedoubleser[ 1 ], outsideser, 0, zones[ posneg, 1 ] ) then exit;
  if not NewGetAtoBIntervals( 0, outsideser, basedoubleser[ 0 ], 0, zones[ posneg, 0 ] ) then exit;
 end;

 assoc_pre := minintvalue( zones[ posneg, 0 ] );
 assoc_post:= maxintvalue( zones[ posneg, 1 ] );
 if not AplusV1V2toC( basedoubleser, assoc_pre, assoc_post, PacketSer ) then exit;

 // For those packetintervals (including pro- and post- zones) that overlap,
 // remove the pre- or post- zone that is larger (continue until there are no overlaps):

 if not RemoveOverlap( posneg ) then exit;

 critcomblen := 999;
 p           := 999;
 inc( posassoctestcount );
 stop := false;

 while ( critcomblen > 1 ) do
 begin

   if not TreatInsideCases( posneg, basedoubleser, insideser, zones[ posneg ] ) then exit; // pre and post set to zero for intervals containing a point

   critcomblen := NCritOccs( posneg, basedoubleser, zones[ posneg ], X );  // number of occurrences of packet_intervals with/without X

   if ( critcomblen > 1 ) then
   begin

       if not ProbsOfPosNegIntervals( posneg, PacketSer, zones[ posneg ], length( x ), fgetobstime, piarr ) then exit;

       if not CalcMultivariateBinom( critcomblen-1 ) then exit;

       p := pGEcritlen;  // prob of >= critcomblen occurrences containing a point

       if p < currsearchparam[ ipacketsigncrit ] then
       begin
         result := true; // success, associate found
         exit
       end
       else
       begin
         if (( assoc_pre = 0 ) and ( assoc_post = 0 )) then
         begin
          result := true; // not an associate as zones can not be futher reduced
          exit;
         end;
         // try reducing zone lengths:
         assoc_pre := minintvalue( zones[ posneg, 0 ] );
         assoc_post:= maxintvalue( zones[ posneg, 1 ] );

         if -assoc_pre >  assoc_post then if not SetFirstOccOfVtoZero( zones[ posneg, 0 ], assoc_pre ) then exit;
         if -assoc_pre <= assoc_post then if not SetFirstOccOfVtoZero( zones[ posneg, 1 ], assoc_post ) then exit;

         assoc_pre := minintvalue( zones[ posneg, 0 ] );
         assoc_post:= maxintvalue( zones[ posneg, 1 ] );

         if not AplusV1V2toC( basedoubleser, assoc_pre, assoc_post, PacketSer ) then exit;
       end;

     end;
  end;
except
 exit
end;
result := true;
end;

function GetI1I2( par1, par2 : integer; var i1, i2, j1, j2 : integer ) : Boolean;
begin
result := false;
try

  case par1 of
     0 : begin
          i1 := 1;
          i2 := nprim;
         end;
     1 : begin
          i1 := nprim+1;
          i2 := nnodes;
         end;
     2 : begin
          i1 := 1;
          i2 := nnodes;
         end;
     3 : begin
          showmessage('T-states as packet bases; not yet implemented');
          {i1 := 1;
          i2 := nnodes;}
         end;
   end;

   case par2 of
      0 : begin
           j1 := 1;
           j2 := nprim;
          end;
      1 : begin
           j1 := nprim+1;
           j2 := nnodes;
          end;
      2 : begin
           j1 := 1;
           j2 := nnodes;
          end;
    end;

except
 exit
end;
result := true;
end;

{
function Packet2Chart( id, y : integer; firstser : integer; var chart : tchart ): boolean;
var i:integer; dser, assocarr : Tdyndouble_Series; insideser : tintegerdynarray;
// for positive associates
begin
result := false;
try

 if not assigned( packetarray ) then  exit;
 if length( packetarray[ id, 0 ] ) <= 0 then
 begin
  result := true;
  exit;
 end;

 if not doubleseries2dyn( id, dser ) then exit;

 with chart do
  for i := 0 to seriesCount - 1 do series[i].Clear;

 chart.Series[firstser].Pen.Width := 4;
 if not DoubleSeries2SegmentChart( chart, firstser, dser, y, -1, -1 ) then exit; // the magnet array

 with packetarray[ id, 0, 0 ] do // the packet pre and post values are the same in all its assoicaterec
  if not AplusV1V2toC( dser, packet_pre, packet_post, packetser ) then exit; //the packet plus zones

 chart.series[firstser+1].Clear;
 chart.series[firstser+1].xvalues.order := loNone;
 chart.series[firstser+1].yvalues.order := loNone;

 if not DoubleSeries2SegmentChart( chart, firstser+1, packetser, y-1, -1, -1 ) then exit;
 chart.Refresh;

 if not Associates2Chart( chart, packetarray[ id, 0 ], packetarray[ id, 1 ], firstser+2, y+1 ) then exit;

 chart.LeftAxis.Items.Add( -1, 'PacketZone');

except
 exit
end;
result := true;
end;
}

initialization

finalization

  finalize( posassociatelist );
  finalize( negassociatelist );

end.
