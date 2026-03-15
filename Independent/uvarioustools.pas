unit uvarioustools;
// independent

interface

uses uvariables, utypes, types;

function CheckData09 : boolean;

//procedure SetIdlist( i, val : integer );
//Function GetIdlist( i : integer ) : integer;

function WriteNewProIniFile : boolean;

//from uTsp  2009

function TimeProcentToAbs( procent : integer ): integer ;

function SampleInstanceFilter( id : integer ) : integer;
function SelectMarkedOnly( i1, i2 : integer ): boolean;
function SelectColoredOnly( i1, i2 : integer ) : boolean;
function ResetColoredIDs( id : integer ) : integer;
function ResetMarkedIDs( id : integer ) : integer;
function GetBpNmarked : integer;
function GetNcolored : integer;
// end from utsp

function  Upbp_N : boolean;

function  GetMaxPrimSer : longint;

procedure SerFreqStats( var N, sum, Mean, Median, StanDev, MinValue, MaxValue : extended );

Function  N_of_ser( serid : integer ) : integer;

procedure SetLastPrimSeries( no : integer );

procedure SetNseries( x : integer );

//Function  GetFocCondNodes( idl, idr : longint; var focnodes : tintegerdynarray; var condnodes: tintegerdynarray ): boolean;

implementation
uses u7fastarrays, urawdata, unodser, udlinkli, usernew, uspecialcounters, classes, inifiles, uobspertools, DB, udatamodule, uvvttools,
umpmtfunctions, utruth, ubpfunctions, math, dialogs, sysutils,
ustats, udynlists, usertools, udyntools, udynstats, uio24;

function TimeProcentToAbs( procent : integer ): integer ;
var t : integer;
begin
result := -1;

if not math.inrange( procent, 0, 100 ) then
begin
 showmessage('Procent value must be between 1 and 100');
 exit;
end;

try

   t := getobsstart + round( ( fgetObstime / 100 ) * procent );

 except
   exit;
end;
result := t;
end;

function MHSTimeProcentToAbs( procent : integer ): integer ;
var t : integer;
begin
result := -1;

if not math.inrange( procent, 0, 100 ) then
begin
 showmessage('Procent value must be between 1 and 100');
 exit;
end;

try
   t := getobsstart + round( ( fgetObstime / 100 ) * procent );
 except
   exit;
end;

result := t;
end;

procedure SetLastPrimSeries( no : integer );
begin
  LastPrimSer := no;
end;

procedure SetNseries( x : integer );
begin
  nseries := x ;
end;

function WriteNewProIniFile : boolean;
var list : tstringlist;
begin
result := false;
list := nil;
try
try

  MyIniFile := TmemIniFile.Create( projectinifile );

  list := tstringlist.create;

  //---------------

  MyIniFile.ReadSectionValues('Project_Directory', list);

  //if Memo1.Lines.Values['Directory_Name'] <> vproject.projectdir then

  MyIniFile.WriteString('Project_Directory', 'Directory_Name', projectpath );

  //---------------

   MyIniFile.WriteString('Data_Parameters', 'Time_Scale', InitialTimeScale);

  //---------------

   MyIniFile.WriteString('Data_Parameters', 'Randomized', 'No');

  //---------------

   MyIniFile.WriteString('Data_Parameters', 'FramesPerSec', '25');
   MyIniFile.WriteString('Data_Parameters', 'ClockTime', 'Yes');
   MyIniFile.WriteString('Data_Parameters', 'CodingTimeRes', '0.01');

  //---------------

  MyIniFile.WriteString('Data_Parameters', 'PatternFilterState', 'Off');

finally

  MyInifile.UpdateFile;
  MyIniFile.Free;
  freeandnil( list );

end;

except
 exit
end;
result := true;
end;

function SelectMarkedOnly( i1, i2 : integer ): boolean;
var i :integer;
begin
result := false;
try

  for i := i1 to i2 do
  if isselected( i ) then
  begin
   if not bp[ i ].marked
    then unselect( i );
  end;

except
 exit
end;
result := true;
end;

function SelectColoredOnly( i1, i2 : integer ) : boolean;
var i :integer;
begin
result := false;
try

  for i := i1 to i2 do
  if isselected( i ) then
  begin
   if bp[ i ].nodefr.nodecolor = 0 then unselect( i );
  end;

except
 exit
end;
result := true;
end;

function ResetMarkedIDs( id : integer ) : integer;
begin
result := 0;

 with bp[ id ]^ do
  marked := false;

end;

function ResetColoredIDs( id : integer ) : integer;
begin
result := 0;

 with bp[ id ]^ do
  nodefr.nodecolor := 0;

end;

function GetNcolored : integer;
var i : integer;
begin
result := 0;

 for i := nprim+1 to nnodes do
  if bp[ i ]^.selected then
   if bp[ i ]^.nodefr.nodecolor <> 0 then inc( result );

end;

function GetBpNmarked : integer;
var i : integer;
begin
result := 0;

 for i := nprim+1 to nnodes do
   if bp[ i ]^.marked then inc( result );

end;

function SampleInstanceFilter( id : integer ) : integer;
var xn, i, sum : integer; nam : string;
begin
result := 0;
  if not assigned( sampleinstanceselarr ) then exit;

  with bp[ id ]^ do
  begin

    NinSelectedSamples := -1;
    xn := NinPeriodList( id, sampleinstanceselarr );

    if keepselected then
    begin
     if( xn = 0 ) then
     begin
      unselect( id )
     end
     else NinSelectedSamples := xn;
     end
     else
     begin
      if n - xn = 0 then
      begin
       unselect( id )
      end
      else NinSelectedSamples := n - xn;
     end;
   end;
end;

(*
  Function N_of_ser( serid : integer ) : integer;
  begin
  result := -1;
  if not( ( serid >= 0 ) and (serid <= nseries )) then exit;

  result := mp[ serid+1 ] - mp[ serid ];

  if result < 0 then
  begin
    showmessage('Serid=' + inttostr( serid ) + '   n_of_ser=' + inttostr( result ));
    showmessage('nseries=' + inttostr( nseries ));
   end;
  end;

*)

function N_of_ser( serid : integer ) : integer;
begin
result := 0;
try
 result := length( mpsample[ serid ] );
except
  exit;
end;
end;

function Upbp_N : boolean;
var i : integer;
begin
result := false;
try

  for i := 1 to nnodes do
   with bp[ i ]^ do
    n := N_of_ser( b_ser );

except
  exit
end;
result := true;
end;

function CheckData09 : boolean;
var i : integer; a, b : tintegerdynarray;
begin
result := false;
try
 try

   for i := 1 to nnodes do
    with bp[ i ]^ do
    if n > 0 then
    begin

     if nofser(b_ser) <> nofser(e_ser) then exit;

     if not SerId2DynIntarr( b_ser, a ) then exit;
     if n <> length( a ) then
     begin
      showmessage('CheckData09: n <> length( a ). i=' + inttostr( i ));
      exit;
     end;

     if not SerId2DynIntarr( e_ser, b ) then exit;
     if n <> length( b ) then
     begin
      showmessage('CheckData09: n <> length( b ). i=' + inttostr( i ));
      exit;
     end;

    end;

except
  exit
end;

 finally
   finalize( a );
   finalize( b );
 end;

result := true;
end;

function GetMaxPrimSer : longint;
var i, x : longint;
begin
 x := -1;
 result := x;
 for i := 1 to nprim do
 try
  if bp[i]^.b_ser > x then x := bp[i]^.b_ser ;
  except
   exit;
  end;
 result := x ;
end;

procedure SerFreqStats( var N, sum, Mean, Median, StanDev, MinValue, MaxValue : extended );
var i : integer; xmode : extended;
var freqarr : tdoubledynarray;
begin

   n := 0;
   finalize( freqarr );
   for i := 1 to GetMaxprimser do
   begin
     if not adddouble( freqarr, n_of_ser( i ) ) then exit;
   end;

  if not DynArrayStats( freqarr, n, sum, mean, median, xmode, standev, minvalue, maxvalue ) then exit;

//  Stats( freqarr, n, sum, Mean, Median, StanDev, MinValue, MaxValue );

finalize( freqarr );
end;



end.
