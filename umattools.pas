unit umattools;

interface

uses types, utypes, classes,  umpptools, u7fastarrays, ufastroutines2020;

function MatToFile: boolean;

function MatDataFromDisk: boolean;

//function Mat2SampleSers : boolean;

function Mat2Arrays: boolean;

function xMPP2MT( x : Tmpp; var mt : tintegerdynarray ) : boolean;
function xMPP2MP( x : Tmpp; var mp : tintegerdynarray ) : boolean;

function ArraySegment2File( x : tintegerdynarray; i1, i2 : integer; filnam : string ): boolean;

function AddArraySegmentFromFile( var x : tintegerdynarray; filnam : string ): boolean;

function MpMtPatSegTofiles( xmp, xmt : tintegerdynarray; no : integer  ) : boolean;

function Mat2Cumulative: boolean;

function MatUpEventTypeTable: boolean;

function Matind2Durations : boolean;

function Matind2Periods : boolean;

//function Sample2mpmt : boolean;

function Mat2SampleETs : boolean;

//function Mat2MPPs : boolean;

function Mat2Zero : boolean;

function Fi( dname : string ) : integer;

function MatUpEtCountsTable : boolean;

function MatData2Files : boolean;

function Periodofdname( dname : string; var t1, t2 : integer ): boolean;

function InputMatData : boolean;

function xMatCheckStartStop : boolean;

function Filenames2datanames: boolean;

function MatcheckStartStop : boolean;
function CheckMatIndStartStop : boolean;

function GetMatIds: boolean;
function GetMatIdCounts : boolean;

function Mat2RDT : boolean;

// end MAT functions

//-------------------------------

function Mat2SampleIds : boolean;

//Function MatMpp2SamplesIDs : boolean;

function GetSamplesDatanamesofEts: boolean;

//function FinalizeSampleSerList: boolean;

//function SampleszMpMt : boolean;

//function GetETseries( ix : integer; x : Tmpp; var y : Tintegerdynarray ): boolean;

function matfID( id : integer ) : integer;

implementation
uses idglobal, udynlists, udyncounters, uvariables, ustringlist, sysutils, udataiotools, ufileetcounts,
umystatsandstrings, math, utabletools, udatamodule, ufastinput2020, ukeyvars,
TdbDataSet, Tdbtypes, dialogs, uio24, DB;


function Fi( dname : string ) : integer;
begin
 result := ssldatanames.indexof( dname );
end;

function matfID( id : integer ) : integer;
begin
 result := SampleIds[ isample, id ];
end;

function Filenames2datanames: boolean;
var i :integer;
begin
result := false;
try

  freeandnil( ssldatanames );
  ssldatanames := tstringlist.Create;
  ssldatanames.sorted := true;

  for I := 0 to sslFilenames.Count-1 do
    ssldatanames.add( justnameS( lowercase( extractfilename( sslFilenames[ i ] ))));

except
 exit
end;
result := true;
end;

function CheckMatIndStartStop : boolean;
var i :integer;
begin
result := false;
try

 if length( mat ) > 0 then
 begin

  for I := 0 to High( matind )-1 do
  begin
   if mat[ matind[i], 1 ] <> -maxint then
   begin
     showmessage('CheckMatIndStartStop error: x[ 0, 1 ] <> -maxint');
     exit;
   end;

   if mat[ matind[i]-1, 1 ] <> maxint then
   begin
     showmessage('CheckMatIndStartStop error: x[ high( x ), 1 ] <> maxint');
     exit;
   end;
  end;

 end;

except
 exit
end;
result := true;
end;

function MatcheckStartStop : boolean;
begin
result := false;
try

 if mat[ 0, 1 ] <> -maxint then
   begin
     showmessage('CheckStartStop error: mat[ 0, 1 ] <> -maxint');
     exit;
   end;

 if mat[ mathigh, 1 ] <> maxint then
   begin
     showmessage('CheckStartStop error: mat[ high( mat ), 1 ] <> maxint');
     exit;
   end;

except
 exit
end;
result := true;
end;

function xMatCheckStartStop : boolean;
begin
result := false;
try

 if length( xmat ) < 1 then
 begin
   showmessage('xMatCheckStartStop: length( xmat ) < 1');
   exit;
 end;

 if length( xmat ) > 0 then
 begin

   if xmat[ 0, 1 ] <> -maxint then
   begin
     showmessage('xMatCheckStartStop error: x[ 0, 1 ] <> -maxint');
     exit;
   end;

   if xmat[ high( xmat ), 1 ] <> maxint then
   begin
     showmessage('xMatCheckStartStop error: x[ high( x ), 1 ] <> maxint');
     exit;
   end;

 end;

except
 exit
end;
result := true;
end;


function Mat2RDT : boolean;
var i, j, t : integer; e, oldindex : string;
begin // data copied from Mat to Rawdatatable;
result := false;
try

  if not dm.CreateRawDataTable then exit;

  with dm.RawDataTable do
  begin

    disablecontrols;

    if not active then
     if not opentable( dm.RawDataTable, syspath, 'rawdatatable' ) then exit;

    if not active then exit;

    oldindex  := indexfieldnames;
    indexname := '';
    indexfieldnames := '';

    for I := 0 to High( matind )-1 do
      for j := matind[ i ] to matind[ i+1 ]-1 do
        begin

          t     := mat[ j, 0 ];

          if inrange( mat[ j, 1 ], 0, maxint-1 )
           then e :=  MatEts[ mat[ j, 1 ] ]
           else
           begin
             if mat[ j, 1 ] = -maxint then e := '  :';
             if mat[ j, 1 ] = maxint then e  := '&'
           end;

          appendrecord( [ sslDatanames[ i ], e, t ] );

       end;

    indexfieldnames := 'dataname';

    close;
  end;

except
 exit
end;
result := true;
end;

function MatIndTofile : boolean;
var i :integer;
 matindrec : TOneInt; MatIndFile : File of TOneInt;
begin
result := false;
try

   AssignFile( matindfile, addbackslashs( syspath ) + 'Matind.tsd');
   ReWrite( matindfile );

   if not CheckMatindStartStop then exit;

   for I := 0 to high( matind ) do
     begin

      matindrec.a := matind[ i ];

      Write( MatindFile, matindrec );

     end;

   CloseFile(matindfile);

except
 exit
end;
result := true;
end;

function MpMtPatSegTofiles( xmp, xmt : tintegerdynarray; no : integer ) : boolean;
var k :integer;
 f : File of TOneInt;
begin
result := false;
try

   AssignFile( f, addbackslashs( syspath ) + 'mp' + inttostr( no ) + '.tsd' );
   ReWrite( f );

   k := high( xmp )+1;

   if not ArraySegment2File( xmp, k, high( xmp ),
                 addbackslashs( syspath ) + 'mp' + inttostr( no ) + '.tsd' ) then exit;

   if not ArraySegment2File( xmt, xmp[ high( xmp )-1 ], high( xmt ),
                 addbackslashs( syspath ) + 'mt' + inttostr( isample ) + '.tsd' ) then exit;


except
 exit
end;
result := true;
end;

function MpMtPatSegFromFiles( var x, y : tintegerdynarray; filnam : string ) : boolean;
var f : File of TOneInt;
begin
result := false;
try

   AssignFile( f, filnam );
   ReWrite( f );

   if not AddArraySegmentFromFile( x, filnam ) then exit;

   if not AddArraySegmentFromFile( y, filnam ) then exit;

except
 exit
end;
result := true;
end;

function ArraySegment2File( x : tintegerdynarray; i1, i2 : integer; filnam : string ): boolean;
var i :integer;  r : TOneInt; f : File of TOneInt;
begin
result := false;
try

   AssignFile( f, filnam );
   ReWrite( f );

   for I := i1 to i2 do
     begin

      r.a := x[ i ];

      Write( f, r );

     end;

   CloseFile(f);


except
 exit
end;
result := true;
end;

function AddArraySegmentFromFile( var x : tintegerdynarray; filnam : string ): boolean;
var i :integer;  r : TOneInt; f : File of TOneInt;
begin
result := false;
try

   AssignFile( f, filnam );

   // Reopen the file in read only mode
   FileMode := fmOpenRead;
   Reset( f );

   i := high( x );

   setlength( x, length( x ) + filesize( f ) );

   while not Eof( f ) do
   begin
     Read( f, r );

     inc( i );
     x[ i ] := r.a;
   end;

   CloseFile( f );

except
 exit
end;
result := true;
end;


function MatIndFromfile : boolean;
var i :integer;
 matindrec : TOneInt;
 MatIndFile : File of TOneInt;
begin
result := false;
try

   AssignFile( MatindFile, addbackslashs( syspath ) + 'Matind.tsd');

   // Reopen the file in read only mode
   FileMode := fmOpenRead;
   Reset(MatindFile);

   finalize( matind );

   setlength( matind, filesize( MatindFile ) );
 //  showmessage( inttostr( filesize( MatindFile ) ));

   i := 0;
   while not Eof(MatindFile) do
   begin
     Read( MatindFile, matindrec );
     matind[ i ] := matindrec.a;
     inc( i );
   end;

   if not CheckMatIndStartStop then exit;

   // Close the file for the last time
   CloseFile(MatindFile);

except
 exit
end;
result := true;
end;

function MatFromfile : boolean;
var i :integer;
 matrec : Ttwoints;
begin
result := false;
try

   // Try to open the Mat.tsd binary file for writing to
   AssignFile( MatFile, addbackslashs( syspath ) + 'Mat.tsd');

   // Reopen the file in read only mode
   FileMode := fmOpenRead;
   Reset(MatFile);

   finalize( mat );

   setlength( mat, filesize( MatFile ), 2 );
  // showmessage( inttostr( filesize( MatFile ) ));

   i := 0;
   while not Eof(MatFile) do
   begin
     Read( MatFile, matrec );
     mat[ i, 0 ] := matrec.a;
     mat[ i, 1 ] := matrec.b;
     inc( i );
   end;

   mathigh := high( mat );

   if not MatcheckStartStop then exit;

   // Close the file for the last time
   CloseFile(MatFile);

except
 exit
end;
result := true;
end;

function MatToFile: boolean;
var i :integer;
 matrec : Ttwoints;
begin
result := false;
try

   AssignFile( MatFile, addbackslashs( syspath ) + 'Mat.tsd');
   ReWrite( MatFile );

  { if not MatcheckStartStop then exit;
   begin
    showmessage( 'Mat2File: MatcheckStartStop error');
    exit;
   end; }

   for I := 0 to mathigh do
     begin

      matrec.a := mat[ i, 0 ];
      matrec.b := mat[ i, 1 ];

      Write( MatFile, matrec);

     end;

//   j := filesize( MatFile );

   CloseFile(MatFile);

except
 exit
end;
result := true;
end;

function MatData2Files : boolean;
begin
result := false;
try

   sslFilenames.SaveToFile( addbackslashs( syspath ) + 'sslFilenames.tsd' );

   MatEts.savetofile( addbackslashs( syspath ) + 'MatEts' + '.tsd' );

   if not MatToFile then exit;

except
 exit
end;
result := true;
end;

function MatDataFromDisk: boolean;
begin
result := false;
try

freeandnil( sslFilenames );
 sslFilenames := tstringlist.create;
 sslFilenames.sorted := true;

 if fileexists( addbackslashs( syspath ) + 'Mat.tsd' ) then
 begin

   sslFilenames.loadfromFile(  addbackslashs( syspath ) + 'sslFilenames.tsd' );

   MatEts.loadfromfile( addbackslashs( syspath ) + 'MatEts' + '.tsd' );

   if not Filenames2datanames then exit;

   if not MatFromfile then exit;

 end;

except
 exit
end;
result := true;
end;

function Mat2Arrays: boolean;
begin
result := false;
try

   if not mat2matind then exit;
   if not matind2durations then exit;
   

   if not Mat2Zero then exit;           // optional
   if not Mat2Cumulative then exit;     // optional
   if not Matind2periods then exit;

   if not Mat2Sers then exit;

   if not GetMPPcounts( matsers, MatIdsCounts ) then exit;

   //-----  samples:

   if not Mat2SampleIds then exit;
   if not Mat2SampleETs then exit;
//   if not Mat2SampleSers then exit;

//   setlength( sampleidscounts, length( samplesers ));
 {  for I := 0 to High( samplesers ) do
    if not GetMPPcounts( samplesers[i], sampleidscounts[i] ) then exit; }

   if not GetSamplesDatanamesofEts then exit; //  ????

 {  if not SampleszMpMt then exit; }

   if not MatcheckStartStop then
   begin
    showmessage( 'Filelist2mat: CheckMatStartStop');
    exit;
   end;

except
 exit
end;
result := true;
end;

function InputMatData : boolean;
begin
result := false;
try

  if not MatDataFromDisk then exit;

  if not mat2arrays  then exit;

except
 exit
end;
result := true;
end;



(*
Function MatGetSampleEtList( dname : string; var exlist : tstringlist ) : boolean ;
var i, ix : integer;
begin
result := false;
try

  exlist.clear;

  ix := datanamelist.IndexOf( dname );

  for I := matind[ ix ] to matind[ ix + 1 ] do
     if inrange( mat[ i, 1 ], 0, maxint-1 ) then
           addstringifnew( exlist, lowercase( matetlist[ mat[ i, 1 ] ] ));

except
  exit;
end;
result := true;
end;
*)

function GetMatIds: boolean;
var i :integer;
begin
result := false;
try

 finalize( MatIds );

 for i := 0 to high( mat ) do
    if inrange( mat[ i, 1 ], 0, maxint-1 ) then
     if not addintifnew( MatIds, mat[ i, 1 ] ) then exit;

except
 exit
end;
result := true;
end;

function GetMatIdCounts : boolean;
var j, k :integer;
begin
result := false;
try

//  if not InitializeTdoubledyntable( itIdCounts, length( matind )-1 ) then exit;

  for j := 0 to high( mat ) do
    if inrange( mat[ j, 1 ], 0, maxint-1 ) then
       begin

          k := IndexInList( MatIds, mat[ j, 1 ] );

          if not IncintegerDynList( MatIdsCounts, k, 1 ) then exit;

       end;

except
 exit
end;
result := true;
end;


(*
  function SamplesMPP2SampleIDs : boolean;
  var i, j :integer;
  begin
  result := false;
  try

    if not Initmpp( SampleIdsCounts, length( SampleSers ) ) then exit;

    for i := 0 to high( SampleSers ) do  // each sample
    begin

      if length( SampleIds[ i ] ) > 0 then
        setlength( SampleIdsCounts[ i ], length( SampleIds[ i ] ));

      for j := 0 to high( SampleIds[ i ] ) do // for each id/series
          SampleIdsCounts[ i, j ] := length( SampleSers[ i, SampleIds[ i, j ] ] );

    end;

  except
   exit
  end;
  result := true;
  end;

*)

function Mat2SampleIds : boolean;
var i, j :integer;
begin
result := false;
try

  if not InitMpp( SampleIds, length( matind )-1 ) then exit;

  for i := 0 to high( matind )-1 do
     for j := matind[ i ] to matind[ i+1 ]-1 do
         if inrange( mat[ j, 1 ], 0, maxint-1 ) then
         begin
           if not addintifnew( SampleIds[ i ], mat[ j, 1 ] ) then exit;
         end;

except
 exit
end;
result := true;
end;

(*
  function Mat2SampleSers : boolean;
  var i, j, k :integer;
  begin
  result := false;
  try

      //finalize( sampleidscounts );
      //setlength( sampleidscounts, length( matind )-1 );

      finalize( samplesers );
      setlength( samplesers, length( matind )-1 );

      for i := 0 to high( matind )-1 do
      begin

         setlength( Samplesers[ i ], length( sampleids[ i ] ));
        // setlength( sampleidscounts, length( sampleids[ i ] ));

         for j := matind[ i ] to matind[ i+1 ]-1 do
           if inrange( mat[ j, 1 ], 0, maxint-1 ) then
           begin
             k := IndexInList( sampleids[ i ], mat[ j, 1 ] );
             if not addint( Samplesers[ i, k ], mat[ j, 0 ] ) then exit;
             //inc( sampleidscounts[ k ] );
           end;
      end;

  except
   exit
  end;
  result := true;
  end;

*)
function Periodofdname( dname : string; var t1, t2 : integer ): boolean;
begin
result := false;
try

     if mat[ matind[ fi( dname )   ],   0 ] <> - maxint then exit;
     if mat[ matind[ fi( dname )+1 ]-1, 0 ] <>   maxint then exit;

  t1 := mat[ matind[ fi( dname )   ],   0 ];
  t2 := mat[ matind[ fi( dname )+1 ]-1, 0 ];

except
 exit
end;
result := true;
end;

(*
  function FinalizeSampleSerList: boolean;
  var i, j :integer;
  begin
  result := false;
  try

   if length( SampleSers ) > 0 then
     for I := 0 to High( SampleSers ) do
     begin
       for j := 0 to High( SampleSers[i] ) do
        if length( SampleSers[j] ) > 0 then
        finalize( SampleSers[j] );

       finalize( SampleSers[i] );
     end;

   finalize( SampleSers );

  except
   exit
  end;
  result := true;
  end;


*)

function xxx( ): boolean;
begin
result := false;
try


except
 exit
end;
result := true;
end;

(*
function Mat2MPPs : boolean;
var i, j, k, t :integer;
begin
result := false;
try

 if not MatcheckStartStop then
   begin
    showmessage( 'Filelist2mat: MatcheckStartStop error');
    exit;
   end;

// if not FinalizeSampleSerList then exit;

// setlength( SamplesMPPs, ssldatanames.count );


 if length( matind )-1 <> ssldatanames.count then exit;

 for i := 0 to high( matind )-1 do
   setlength( SamplesMPPs[ i ], length( itIdsInSamples[i] ), 0 );

 // Mat samples series as MPPs of all the series in each sample
 for I := 0 to high( matind ) - 1 do
  for j := matind[ i ] to matind[ i+1 ] - 1 do
   if inrange( mat[ j, 1 ], 0, maxint-1 ) then
   begin

    k := indexinlist( itIdsInSamples[i], mat[ j, 1 ] );

    t := mat[ j, 0 ];

    if not addint( SamplesMPPs[ i, k ], t ) then exit;

   end;


// Now translate to MpMt:
 if not Mat2SamplesMpMt then exit;

 if not MatcheckStartStop then
   begin
    showmessage( 'Mat2Series: MatcheckStartStop error');
    exit;
   end;

except
 exit
end;
result := true;
end;
*)

Function mppaddBtoA( Var a : tmpp; b : tmpp ) : Boolean;
Var I, j , i1 : integer;
Begin
Result := false;
Try

 if length( b ) > 0 then
 begin

     If Length( b ) > length( a ) then
      Setlength ( a, length( b ) );

    For I := 0 to high( b ) do
     If length( b[ I ] ) > 0 then
      Begin

          I1 := length( a[ I ] );
          Setlength( a[ i ], length( a[ i] ) + length( b[ i ] ));

          For j := 0 to high( b[ i ] ) do
            a[ i, i1 + j ] := b[ i, j ];

   End;

 end;


Except
 Exit
End;
Result := true;
End;

(*
  function Sample2mpmt : boolean;
  var i, j, k :integer; q : tmpp;
  begin
  result := false;
  try

  // i := fi( datnam );

     finalize( q );

     if allsamplescombined then
     begin

       if isample = 0 then
         for i := 0 to High( SampleSers ) do
           if not mppaddBtoA( q, SampleSers[ i ] ) then exit;

       xEventTypeList.Assign( MatEts );

     end
     else
     begin
      q := SampleSers[ isample ];
      xEventTypeList.Assign( SamplesETs[ isample ] );
     end;

     if not xmpp2mt( q, xtimes ) then exit;
     if not xmpp2mp( q, Mp )     then exit;

  //   nseries := length( Mp ) -1;
  //   nprim   := nseries;

  except
   exit
  end;
  result := true;
  end;

*)
function xMPP2MT( x : Tmpp; var mt : tintegerdynarray ) : boolean;
var i, j, i1 : integer;
begin
result := false;
try

   finalize( mt );

   for i := 0 to High( x ) do  // go through the series in this sample
       begin

         i1 := length( mt );

         setlength( mt, length( mt ) + length( x[ i ] ));

         for j := 0 to High( x[ i ] ) do // for each series in this sample
           mt[ i1 + j ] := x[ i, j ];

       end;

except
 exit
end;
result := true
end;


function xMPP2MP( x : Tmpp; var mp : tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try


   finalize( mp );

   if not addint( mp, 0 ) then exit;

   for i := 0 to High( x ) do
    if not addint( mp, mp[ i ] + length( x[ i ] )) then exit;

 //  addint( mp, mp[ high( mp ) ] +1 );

except
 exit
end;
result := true
end;

{function MPP2zMP( x : Tmpp ) : boolean;
var i : integer;
begin
result := false;
try

   zmp[ 0 ] then exit;

   for i := 0 to High( x ) do
   begin
     zmp[ i ] := ....+ length( x[ i ] )) then exit;
   end;

 //  addint( mp, mp[ high( mp ) ] +1 );

except
 exit
end;
result := true
end;}


(*
  function SampleszMpMt : boolean;
  var i, j, k :integer; qq : tintegerdynarray;
  begin
  result := false;
  try

    if length( SampleSers ) <> ssldatanames.count then
    begin
     showmessage('Mat2SamplesMpMt: length( SamplesSerList ) <> ssldatanames.count' );
     exit;
    end;

    setlength( SamplesMP,      length( SampleSers ));
    setlength( SamplesMT,      length( SampleSers ));
    setlength( SamplesNseries, length( SampleSers ));

    for i := 0 to High( SampleSers ) do
    begin

      { for j := 0 to High( SamplesMPPs[ i ] ) do  // go through the MPP series in this sample
         begin

           for k := 0 to High( SamplesMPPs[ i, j ] ) do // for each series in this sample
            if not addint( SamplesMT[ i ], SamplesMPPs[ i, j, k ] ) then exit;

           if not addint( SamplesMP[ i ], high( SamplesMT[ i ] ) + 1 ) then exit;

         end;  }

         if not xMpp2Mt( SampleSers[ i ], SamplesMT[ i ] ) then exit;

         if not xMPP2MP( SampleSers[ i ], SamplesMP[ i ] ) then  exit;


         if high( SamplesMP[ i ] )-1 <> high( SampleSers[ i ] ) then exit;

         SamplesNseries[ i ] := length( SampleSers[ i ] );

         //data check:
          Mp := SamplesMp[ i ];
          for j := 0 to High( Mp )-1 do // for all series in this sample
          begin
           if Mp[ j ] <> SamplesMp[ i, j ] then exit;

           if Mp[ j+1 ] - Mp[ j ] <> length( SampleSers[ i, j ] ) then Exit;
          end;

    end;


    // datacheck:

    finalize( qq );

    for k := 0 to ssldatanames.Count-1 do
    begin

      Mp     := samplesmp[ k ];
      xtimes := samplesmt[ k ];

      for I := 0 to High( Mp )-1 do
      begin

         finalize( qq );
         for j := Mp[ i ] to Mp[ i + 1 ] - 1 do
          addint( qq, xtimes[ j ] );

         if Length( qq ) <> length( SampleSers[ k, i ] ) then exit;

         for j := Mp[ i ] to Mp[ i + 1 ] - 1 do
           if xtimes[ j ] <> SampleSers[ k, i, (j - Mp[ i ]) ] then exit;

      end;

    end;

  except
   exit
  end;
  result := true;
  end;

*)
function Matind2Periods : boolean;
var i :integer;
begin
result := false;
try

 n_periodes := 0;
 for i := 0 to high( matind )-1 do
 begin
   inc( n_periodes );
   periodetab[ n_periodes, 1 ] := mat[ matind[ i   ]  , 0 ];
   periodetab[ n_periodes, 2 ] := mat[ matind[ i+1 ]-1, 0 ];
 end;

except
 exit
end;
result := true;
end;

function Matind2Durations : boolean;
var i :integer;
begin
result := false;
try

 finalize( sampledurations );

 for i := 0 to high( matind )-1 do
 begin
   addint( sampledurations, ( mat[ matind[ i+1 ]-1, 0 ] - mat[ matind[ i   ]  , 0 ] ) +1 );
 end;

except
 exit
end;
result := true;
end;



function Mat2SampleETs : boolean;
var i, j :integer;
begin
result := false;
try

 finalize( SamplesETs );

 setlength( SamplesETs, length( SampleIds ) );

 for i := 0 to high( SampleIds ) do
  SamplesETs[ i ] := tstringlist.Create;

 for i := 0 to high( SampleIds ) do
   for j := 0 to High( SampleIds[i] ) do
     SamplesETs[ i ].Add( MatEts[ SampleIds[ i, j ] ] );

except
 exit
end;
result := true;
end;

function MatUpEtCountsTable : boolean;
var i, j :integer;
begin
result := false;
try

  with dm.ETcountsTable do
  begin

     if not active then exit;
     try

        disablecontrols;

        emptytable;

       for i := 0 to High( matind )-1 do
        for j := 0 to SamplesETs[ i ].Count - 1 do
            appendrecord( [ ssldatanames[ i ], j+1, SamplesETs[ i ][ j ], SampleIdsCounts[ i, j ], SampleIdsCounts[ i, j ] {ettempcounts[ i ], ettempsamples[ i ]} ] );

     finally
       enablecontrols;
       close;
       open;
     end;
   end;

except
 exit
end;
result := true;
end;


function GetSample( ix : integer; var x : Tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

    finalize( x );
    setlength( x, matind[ ix ] - matind[ ix - 1 ] );

    j := 0;
    for I := matind[ ix-1 ] to matind[ ix ] do
       x [ j ] := mat[ i ];

except
 exit
end;
result := true;
end;

function Mat2Zero : boolean;
var i, j, k :integer;
begin
result := false;
try

   k := mat[ matind[ 0 ], 0 ];

   for I := 0 to High( matind )-1 do
   begin

    for j := matind[ i ] to matind[ i+1 ] - 1 do
     mat[ j, 0 ] := mat[ j, 0 ] - k;

    if i < High( matind )-1 then
     k := mat[ matind[ i+1 ], 0 ];

   end;

   if not MatcheckStartStop then
   begin
    showmessage( 'Filelist2mat: CheckMatStartStop');
    exit;
   end;

   for I := 0 to High( matind )-1 do
    if mat[ matind[ i ], 0 ] <> 0 then
    begin
     showmessage('xMat2Zero: xmat[ i, 0 ] <> 0');
     exit;
    end;

except
 exit
end;
result := true;
end;

function GetETseries( ix : integer; x : Tmpp; var y : Tintegerdynarray ): boolean;
var i : integer;
begin
result := false;
try

   finalize( y );

   for I := 0 to high( x ) do
    if x[ i, 1 ] = ix then
    begin
       setlength( y, length( y ) + 1 );
       y [ high( y ) ] := mat[ i, 0 ];
    end;

except
 exit
end;
result := true;
end;

function GetSamplesDatanamesofEts: boolean;
var i, j :integer;
begin
result := false;
try

 setlength( DatanamesofEts,       MatEts.count, 0 );

 setlength( SamplesETcounts, MatEts.count, 0 );

 for i := 0 to high( SampleIds ) do
  for j := 0 to high( SampleIds[ i ] ) do
    if not addint( DatanamesofEts[ SampleIds[ i, j ] ], i ) then exit;

{ for i := 0 to high( SampleIds ) do  // for each sample
  for j := 0 to high( SampleIds[ i ] ) do // for the listof ids in that sample
    if not adddouble( SamplesETcounts[ SampleIds[ i, j ] ], SampleIdsCounts[ i, j ] ) then exit;  }

except
 exit
end;
result := true;
end;

function MatUpEventTypeTable: boolean;
var i :integer;
begin
result := false;
try

 with dm.EventTypeTable do
 begin

   close;
   Connection := dm.FDConnection1;
   tablename    := 'eventtypetable';
   open;

   try

      disablecontrols;

      indexdefs.Clear;

      for i := 0 to MatEts.Count-1 do
      begin

         append;
         fieldbyname('eventtype').AsString    := MatEts[ i ];

         fieldbyname('canlump').AsString      := 'Y';
         fieldbyname('selected').AsString     := 'Y';
         fieldbyname('canrandomize').AsString := 'Y';

    //     fieldbyname('N').AsInteger         := round( stats[ i, 1 ] );
         fieldbyname('ET_min').AsInteger    := MinIntValue( MatIdsCounts[ i ] );
         fieldbyname('ET_max').AsInteger    := MaxIntValue( MatIdsCounts[ i ] );
 //        fieldbyname('ET_mean').AsFloat     := mean(   itEventtypesCountsinSamples[ i ] );
 //        fieldbyname('ET_std').AsFloat      := stddev( itEventtypesCountsinSamples[ i ] );  //counts for ET over all samples


       //  fieldbyname('ET_median').AsFloat   := median( itEventtypesCountsInDatanames[ i ] );
       //  fieldbyname('ET_mode').AsFloat     := mode( itEventtypesCountsInDatanames[ i ] );

         fieldbyname('Samples').AsInteger   := length( DatanamesofEts[ i ] );
         fieldbyname('DataNames').AsInteger := length( DatanamesofEts[ i ] );

      end;

     finally
      if state in [dsedit, dsinsert] then
      begin
        post;
        edit;
      end;

      while controlsdisabled do
        enablecontrols;

   end;
 end;
except
 exit
end;
result := true;
end;

function Mat2Cumulative: boolean;
var i, j, k :integer;
begin
result := false;
try

 for i := 1 to high( matind )-1 do
 begin

   k := mat[ matind[ i ]-1, 0 ] +1;

   for j := matind[ i ] to matind[ i+1 ]-1 do
     mat[ j, 0 ] := mat[ j, 0 ] + k ;

 end;

 for j := 0 to high( mat )-1 do
   if mat[ j, 0 ] > mat[ j+1, 0 ] then
   begin
     showmessage( 'Mat2Cumulative: error');
     exit;
   end;
except
 exit
end;
result := true;
end;


end.

