unit upara22;

interface

uses system.threading, system.SyncObjs, system.Diagnostics,
u7fastarrays, unew7tools, utypes, types, classes;

function runpara( nrepeats : integer ): boolean;

function randomletterstring( len : byte ): string;

function UpRandomData( const nsamples, maxdur, samplemaxseries : integer ): boolean;

implementation
uses dialogs, sysutils, udynsort, ufastroutines2020, uio24;

function randomletterstring( len : byte ): string;
var i, k1, k :integer; ch : char;
begin
result := '';
try

 k1:= ord( 'a' );
 k := ord('z');

 setlength( result, len+1 );

 for I := 0 to high( result ) do
   result[ i ] := char( random( k-k1 ) );

except
 exit
end;
end;

function UpRandomData( const nsamples, maxdur, samplemaxseries : integer ): boolean;
var i, j, k, w, sampledur : integer; s :string;
begin
result := false;
try

finalize( allsamples );
setlength( allsamples, nsamples );
setlength( SamplesETs, length( allsamples));

sslFilenames := tstringlist.Create;
for I := 0 to high( allsamples) do
  sslFilenames.Add( 'sample' {+ randomletterstring( 2 )} + inttostr(i) + '.tfi');

for i := 0 to high( allsamples ) do
begin

  sampledur := 500 + random( maxdur );  //sets curr sample duration

  SamplesETs[ i ] := tstringlist.create;

  setlength( allsamples[ i ], 1 + random( samplemaxseries )); // nseries in curr sample

  for j := 0 to high( allsamples[ i ] ) do // sets each curr sample series
  begin

   // add new series to curr sample:
    SamplesETs[ i ].Add( 'et' + inttostr( j ) ); // series label to list

    setlength( allsamples[ i, j ], 1 + random( sampledur div 2 ) ); // set series length > 0

    for k := 0 to high( allsamples[ i, j ] ) do // sets series points between 0 and sampledur
      allsamples[ i, j, k ] := random( sampledur );

    SorTIntegerDynArray( allsamples[ i, j ], 0 ); // sort the new series

  end;

end;

// Nowcreate a single multisample MPP:  MatEts, MPsample & MPsegs

 if not Samplesets2Matets then
       showmessage('Samplesets2Matets failed');

 {  if not GetAllSampleSeriesIds then
       showmessage('GetAllSampleSeriesIds failed');}

 if not AllSampleSeries2MPsample then
       showmessage('GetAllSampleSeriesIds failed');
except
 exit
end;
result := true;
end;


function runpara( nrepeats : integer ): boolean;
var i, j, t :integer; SW: TStopWatch; paratot, paradura : integer;
begin
result := false;
(*try


    sw := tstopwatch.Create;
    SW.Start;
    paratot := 0;

    for j := 0 to nrepeats-1 do
    begin

       tparallel.For( 0, high( mpsample ), procedure( xipara : integer )
       var j, rnfx, id : integer; rfx : tmpp;
        rds : tmpp; rq : tintegerdynarray; rn : integer;
       begin

         setlength( rds, 4, 10000 );
         setlength( rq, 10000 );
         setlength( rfx, 2, 10000 );

         id := xipara;

         for j := 0 to High( mpsample ) do
         begin
             XXdistdynser( mpsample[ id ], mpsample[ j ], mpsample[ id ], mpsample[ j ],
                           MPsegs[ id ], MPsegs[ j ], 0, rds, rq, rn );

       //  if not xxList2Freq( rq, rn, rfx, rnfx ) then halt;

           TInterlocked.Increment( paraTot );
         end;

       end);

    end;
    sw.stop;
    paradura := SW.ElapsedMilliseconds;
    sw.Reset;

    showmessage('Paradura milliseconds=' + inttostr( paradura ) );

  //  showmessage('Paratot =' + inttostr( Paratot ) );

  except
   exit
  end;

*)result := true;
end;

end.
