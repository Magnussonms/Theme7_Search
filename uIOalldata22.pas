unit uIOalldata22;

interface

function writeallets: boolean;
function readallets: boolean;

function WriteAllSamplesFile: boolean;
function ReadAllSamplesFile : boolean;

function OutAllData : boolean;
function InAllData : boolean;

function InAllRawData : boolean;

function AllSamples2MultisampleMPP : boolean;

function PrepSingleSampleForDetection( indx : integer ): boolean;

function PrepMultiSampleForDetection : boolean;

implementation
uses u7mpptools, uvariables, usearchparameters, u7fastarrays, udatamodule,umpptools, uobspertools, ueventtools, utypes, urawdata,
dialogs, ufastroutines2020, classes, sysutils, uio24;

function PrepSingleSampleForDetection( indx : integer ): boolean;
begin
result := false;
try

 if indx < 0 then exit;

 finalize( mpsample );
 finalize( mpsegs );

 mpsample := allsamples[ indx ];

 if not CheckSingleSample( mpsample ) then exit;

 mpsegs   := SegsofSingleSample( mpsample );

 eventtypelist.Assign( samplesets[ indx ] );
 nprim  := eventtypelist.Count;
 nnodes := nprim;

 newtotobstime := fGetSampleDuration( indx+1 );

except
 exit
end;
result := true;
end;


function PrepMultiSampleForDetection : boolean;
var k :integer;
begin
result := false;
try

 finalize( mpsample );
 finalize( mpsegs );

 if not AllSamples2MultisampleMPP then exit;
 eventtypelist.Assign( matets );
 newtotobstime := fgetobstime;

 if not MppPosiveOrZero( MPsample ) then
 begin
   showmessage( 'not MppPosiveOrZero( mpsample )' );
   exit;
 end;

except
 exit
end;
result := true;
end;

function Writeallets: boolean;
var i, j :integer;
begin
result := false;
try

 setcurrentdir( syspath );

 if ( matets = nil ) or ( matets.Count < 1 ) then
   if not Samplesets2Matets then exit;

 if matets.Count < 1 then
 begin
  showmessage('Writeallets: matets.Count < 1 ');
  exit;
 end;

 matets.SaveToFile( 'matets.ets' );

 for i := 0 to ssldatanames.Count-1 do
   samplesets[ i ].SaveToFile( ssldatanames[ i ] + inttostr( i+1 ) + '.ets' );

except
 exit
end;
result := true;
end;

function readallets: boolean;
var i, n, nclasses, nitems : integer;
begin
result := false;
try

  matets.LoadFromFile( 'matets.ets' );

  if not NClassesandItemsofETlist( matets, nclasses, nitems ) then exit;

  finalize( samplesets );
  setlength( samplesets, ssldatanames.Count );

  for i := 0 to ssldatanames.Count-1 do
  begin
    samplesets[ i ] := tstringlist.Create;
    samplesets[ i ].LoadfromFile( ssldatanames[ i ] + inttostr( i+1 ) + '.ets' );
  end;

except
 exit
end;
result := true;
end;

function WriteAllSamplesFile: boolean;
var i, j, k, nsamples, nofsample, nofseries : integer; f : file of integer;
begin
result := false;
try
 try

    setcurrentdir( syspath );

    assignfile( f, 'allsamples.ser' );
    rewrite( f );

    nsamples := length( allsamples );
    write( f, nsamples );

    for i := 0 to nsamples-1 do
    begin

      nofsample := length( allsamples[ i ] );
      write( f, nofsample );

      for j := 0 to nofsample-1 do // each series in sample i
      begin

        nofseries := length( allsamples[ i, j ] );
        write( f, nofseries );

        for k := 0 to nofseries-1 do // sets points between 0 and obsdur in series
          write( f, allsamples[ i, j, k ] );   // each t in each amaple series

      end;

   end;

 except
  exit;
 end;

finally
  closefile( f );
end;
result := true;
end;

function ReadAllSamplesFile: boolean;
var i, j, k, nsamples, nofsample, nofseries : integer; f : file of integer;
begin
result := false;
try
 try

    finalize(  allsamples );

    assignfile( f, 'allsamples.ser' );
    reset( f );

    read( f, nsamples );
    setlength( allsamples, nsamples );

    for i := 0 to nsamples-1 do
    begin

      read( f, nofsample );
      setlength( allsamples[ i ], nofsample );

      for j := 0 to nofsample-1 do // each series in sample i
      begin

        read( f, nofseries );
        setlength( allsamples[ i, j ], nofseries );

        for k := 0 to nofseries-1 do // sets points between 0 and obsdur in series
          read( f, allsamples[ i, j, k ] );   // each t in each amaple series

      end;

   end;

 except
  exit;
 end;

finally
  closefile( f );
end;
result := true;
end;

function outperiods22: boolean;
var i, j :integer; f : file of integer;
begin
result := false;
try

  assignfile( f, 'obsperiods.mhs' );
  rewrite( f );

  write( f, n_periodes );

  for i := 1 to n_periodes do
  begin
   write( f, periodetab[ i, 1 ] );
   write( f, periodetab[ i, 2 ] );
  end;

  closefile( f );

except
 exit
end;
result := true;
end;

function Inperiods22: boolean;
var i, j :integer; f : file of integer;
begin
result := false;
try

  assignfile( f, 'obsperiods.mhs' );
  reset( f );
  read( f, n_periodes );
  for i := 1 to n_periodes do
  begin
   read( f, periodetab[ i, 1 ] );
   read( f, periodetab[ i, 2 ] );
  end;

  closefile( f );

except
 exit
end;
result := true;
end;

function OutAllData : boolean;
var i, j :integer;
begin
result := false;
try

  setcurrentdir( syspath );

  ssldatanames.SaveToFile( 'datanames.dns' );

  writeallets;

  if not Outperiods22 then exit;

  if not WriteAllSamplesFile then exit;

except
 exit
end;
result := true;
end;

function InAllData : boolean;
var i, j :integer;
begin
result := false;
try

  setcurrentdir( syspath );

  ssldatanames.LoadfromFile( 'datanames.dns' );

  if not ReadAllEts then exit;

  if not Inperiods22 then exit;

  if not ReadAllSamplesFile then exit;

except
 exit
end;
result := true;
end;

function AllSamples2MultisampleMPP: boolean;
var i, j :integer;
begin
result := false;
try

if length( allsamples ) = 0 then exit;     

 // AllSamples to a multisample MPsample, MPsegs :

 { if not Samplesets2Matets then
         showmessage('Samplesets2Matets failed'); }

  if not ( matets = nil ) then
     matets.Clear
    else
     matets := tstringlist.Create;

  matets.LoadFromFile('matets.ets');

  if not AllSampleSeries2MPsample then
         showmessage('GetAllSampleSeriesIds failed');


except
 exit
end;
result := true;
end;

function InAllRawData : boolean;
var i : integer;
begin
result := false;
try

  if not TxtFiles2AllSamples then
       showmessage('TxtFiles2Alldata failed');

except
 exit
end;
result := true;
end;

end.
