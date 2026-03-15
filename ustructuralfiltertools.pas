unit ustructuralfiltertools;
// independent

interface

uses utypes, types, classes, FireDAC.Comp.Client;

const

 ifreefast       = 0;
 iburst          = 1;
 iburstcomp      = 2;
 iblock          = 3;
 icyclical       = 4;
 ighost          = 5;
 ihasloop        = 6;
 ipacket         = 7;
 iisposassociate = 8;
 iisnegassociate = 9;

 nbool = 10;

type

 Tboolfilter = array[ 0..1 ] of Tbooleandynarray; // pattern filter -- boolean array

function InitSelection: boolean;

function SetBranchPatBoolArr( p : branch; var z : tbooleandynarray ): boolean;

function SetMHSpatBoolArr( table : TFDTable; var z : tbooleandynarray ): boolean;

function PatBoolFilter( z : Tboolfilter; q : tbooleandynarray ): boolean;

//function ExecuteBpBoolFilter: boolean;

function MHSexecuteBoolFilter( table : TFDTable; datnam : string ) : boolean;

function MyCrossCountPatTypes( var A : tmpp ): boolean;

var

  checkfilter : Tboolfilter;

  mhsbuffer : Tbooleandynarray;

  boolstrings : tstringlist;

implementation
uses urawdata, ubpfunctions, udyncounters, utruth, uvariables, sysutils, udatamodule, dialogs;

var ix : integer;

function InitSelection: boolean;
var i, j :integer;
begin
result := false;
try

 for i := 0 to 1 do
  finalize( checkfilter[ i ] );

 for i := 0 to 1 do
  setlength( checkfilter[ i ], nbool );

 finalize( mhsbuffer );
 setlength( mhsbuffer, length( checkfilter[0] ));

except
 exit
end;
result := true;
end;

function SetBranchPatBoolArr( p : branch; var z : tbooleandynarray ): boolean;
begin
result := false;
try

  with p^ do
  begin

     z[ ifreefast ]     := qFast;
     z[ iburst ]        := burst;
     z[ icyclical ]     := iscyclical;
     z[ ipacket ]       := packet;
     z[ iblock ]        := isblock;
     z[ iburstcomp ]    := hasbursts;
     z[ ihasloop ]      := hasloop;
     z[ iisposassociate ] := isposassociate;
     z[ iisnegassociate ] := isnegassociate;

  end;

except
 exit
end;
result := true;
end;

function SetMHSpatBoolArr( table : TFDTable; var z : tbooleandynarray ) : boolean;
begin
result := false;
try

   with table do
   begin

     z[ ifreefast ]     := fieldbyname('fast').asboolean;
     z[ iburst ]        := fieldbyname('burst').asboolean;
     z[ icyclical ]     := fieldbyname('cyclical').asboolean;
     z[ ipacket ]       := fieldbyname('packet').asboolean;
     z[ iblock ]        := fieldbyname('block').asboolean;
     z[ iburstcomp ]    := fieldbyname('pathasbursts').asboolean;
     z[ ihasloop ]      := fieldbyname('hasloop').asboolean;
     z[ iisposassociate ] := fieldbyname('isposassociate').asboolean;
     z[ iisnegassociate ] := fieldbyname('isnegassociate').asboolean;

   end;

except
 exit
end;
result := true;
end;

function PatBoolFilter( z : Tboolfilter; q : tbooleandynarray ): boolean;
var i :integer;
begin
result := false;
try

  for i := 0 to high( z[ 0 ] ) do
  begin

    if z[ 0, i ] and ( not q[ i ] ) then exit;

    if z[ 1, i ] and       q[ i ]   then exit;

  end;

except
 exit
end;
result := true;
end;

(*function ExecuteBpBoolFilter: boolean;
var i, nn, kk :integer; datnam : string;
begin
result := false;
kk := 0;
try

  for i := 1 to nnodes do
  if IsSelected( i ) then
  begin

   {if bp[i]^.pathasbursts then
    showmessage('pathasbursts'); }

   if not SetBranchPatBoolArr( bp[ i ], mhsbuffer ) then exit;

   if not PatBoolFilter( checkfilter, mhsbuffer ) then
   begin
     unselect( i );
     if i > nprim then
      inc( kk );
   end;

  end;


except
 exit
end;

if kk > 0 then
begin
 dm.setfullsetoff;
end;
result := true;
end;
*)
function MHSexecuteBoolFilter( table : TFDTable; datnam : string ): boolean;
var i, nn, kk :integer;
begin
result := false;
i := 0;
kk := 0;
try

  with table do
  begin

     first;

     filtered := false;
     if datnam <> '' then
     begin
       filter := 'dataname = ' + quotedstr( datnam );
       filtered := true;
     end;

     while not eof do
     begin

       if fieldbyname('selected').AsBoolean then
       begin

         mhsbuffer[ ifreefast ]       := fieldbyname('fast').asboolean;
         mhsbuffer[ iburst ]          := fieldbyname('burst').asboolean;
         mhsbuffer[ icyclical ]       := fieldbyname('cyclical').asboolean;
         mhsbuffer[ ipacket ]         := fieldbyname('packet').asboolean;
         mhsbuffer[ iblock ]          := fieldbyname('block').asboolean;
         mhsbuffer[ iburstcomp ]      := fieldbyname('pathasbursts').asboolean;
         mhsbuffer[ ihasloop ]        := fieldbyname('hasloop').asboolean;
         mhsbuffer[ iisposassociate ] := fieldbyname('posassociates').asinteger > 0;
         mhsbuffer[ iisnegassociate ] := fieldbyname('negassociates').asinteger > 0;

         if not PatBoolFilter( checkfilter, mhsbuffer ) then
         begin
           edit;
           fieldbyname('selected').AsBoolean := false;
           if i > nprim then
            inc( kk );
         end;

       end;

       next;

     end;

     filtered := false;

  end;

except
 exit
end;

if kk > 0 then
begin
 dm.setfullsetoff;
end;
result := true;
end;

function MyCrossCountPatTypes( var A : tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

  finalize( A );

  for i := nprim + 1 to nnodes do
  if IsSelected( i ) then
  begin

   if not SetBranchPatBoolArr( bp[ i ], mhsbuffer ) then exit;

   if not BoolCrossCount( A, mhsbuffer ) then exit;

  end;

except
 exit
end;
result := true;
end;

initialization

 initselection;
 
 boolstrings := tstringlist.create;
 for ix := 0 to nbool-1 do
  boolstrings.Add( '' );

 boolstrings[ ifreeFast ]        := 'fast';
 boolstrings[ iburst ]           := 'burst';
 boolstrings[ iburstcomp ]       := 'hasbursts';
 boolstrings[ iblock ]           := 'block';
 boolstrings[ icyclical ]        := 'cyclical';
 boolstrings[ ipacket ]          := 'packet';
 boolstrings[ ihasloop ]         := 'hasloop';
 boolstrings[ ighost ]           := 'ghostcycle';
 boolstrings[ iisposassociate ]  := 'isposassoicate';
 boolstrings[ iisnegassociate ]  := 'isnegassoicate';

Finalization

 finalize( mhsbuffer );

 freeandnil( boolstrings );

end.
