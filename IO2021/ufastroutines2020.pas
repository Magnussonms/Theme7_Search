unit ufastroutines2020;

interface

uses utypes, unew7tools, u7mpptools, ustringlist, types,
     u7fastarrays, classes, uvariables;

//function TxtFiles2Mat : boolean;

function SegsofSingleSample( xsample : tmpp ): tmpp;

function NofSegs( segs : tmpp ): integer;


function TxtFiles2MPsample : boolean;

function mat2matind : boolean;

function Mat2Sers: boolean;

//function MPsample2MpMt : boolean;

function Samplesets2Matets: boolean;
//function GetAllSampleSeriesIds: boolean;
function AllSampleSeries2MPsample: boolean;

function SegsCount: integer;

function Datanames2FileNames( ext : string ): boolean;

function FileNames2Datanames : boolean;

function Files2DataandFilenames( files : tstrings ) : boolean;

function CheckSingleSample( x : Tmpp ): boolean;

var  isample, nsamples : integer;


implementation
uses sysutils, uio24, upara22, udynlists, umpmtfunctions, uobspertools, umpptools, urawdata, idglobal, dialogs,
 math, forms {, ukeyvars};


function Samplesets2Matets( ): boolean;
var i, j, k :integer;
begin
result := false;
try

   if not ( matets = nil ) then
     matets.Clear
    else
     matets := tstringlist.Create;

   for i := 0 to high( samplesets ) do
    for j := 0 to samplesets[ i ].Count-1 do
     if matets.indexof( samplesets[ i ][ j ] ) = -1 then
       matets.Add( samplesets[ i ][ j ] );

   matets.Sort;

   k := matets.count;

except
 exit
end;
result := true;
end;

(*
  function GetAllSampleSeriesIds: boolean;
  var i, j, k :integer;
  begin
  result := false;
  try

  // get matets IDs for all series in all samples:

    { setlength( sampleids, length( samplesets ));
     for i := 0 to high( samplesets )do
      setlength( sampleids[ i ], samplesets[ i ].Count ); }

     for i := 0 to high( samplesets )do // all samples
      for j := 0 to samplesets[ i ].Count-1 do  // for ith sample
      begin
       k := matets.indexof( samplesets[ i ][ j ] ); //global id of this series
       if k = -1 then
        showmessage( 'k=-1');
       sampleids[ i, j ] := k; //matets.indexof( samplesets[ i ][ j ] );
      end;

  except
   exit
  end;
  result := true;
  end;

*)
function SegsCount: integer;
var i, j, k :integer;
begin
result := 0;
try

   result := 0;
   for i := 0 to matets.Count-1 do
    for  j := 0 to high( AllSamples ) do
     inc( result, ( MPsegs[ i, j+1 ] - MPsegs[ i, j ] ));

except
 exit
end;
end;

function CheckSingleSample( x : Tmpp ): boolean;
var i, j :integer;
begin
result := false;
try

 if not MppPosiveOrZero( x ) then
 begin
   showmessage( 'not MppPosiveOrZero( mpsample )' );
   exit;
 end;

  if not IsorderedMpp( x ) then
 begin
   showmessage( 'not IsorderedMpp( mpsample )' );
   exit;
 end;

except
 exit
end;
result := true;
end;

function AllSampleSeries2MPsample: boolean;
var i, j, k, n, id : integer;
var wds : tmpp; var wq : tintegerdynarray; wn : integer;// foralgo check
begin
result := false;
try

   n := 0;

   setlength( MPsample, matets.Count, 0 );
   setlength( MPsegs,   matets.Count, 0 );

   for i := 0 to matets.Count-1 do
     setlength( MPsegs[ i ], length( AllSamples )+1);

   for i := 0 to high( AllSamples ) do // each sample
    for j := 0 to high( AllSamples[ i ] ) do  // each series in sample
    begin
     inc( n, length( AllSamples[ i, j ] ) );
     id := matets.IndexOf( samplesets[ i ][ j ] );  //the matets id of series
     MPsample[ id ] := MPsample[ id ] + AllSamples[ i, j ]; //adds a series to MPsample
     MPsegs[ id, i+1 ] := length( AllSamples[ i, j ] );
    end;

 // data check:

   if not MppPosiveOrZero( MPsample ) then
   begin
    showmessage( 'not IsorderedMpp( mpsample )' );
    exit;
   end;

   k := 0;
   for j := 0 to matets.Count-1 do
     for i := 0 to high( AllSamples ) do
       inc( k, MPsegs[ j, i+1 ] );

   if k <> n then
   begin
    showmessage('AllSampleSeries2MPsample: k <> n');
    exit;
   end;

   for i := 0 to matets.Count-1 do
   if not CountsToSegs( MPsegs[ i ], length( AllSamples ) ) then
   begin
     showmessage('AllSampleSeries2MPsample: not CountsToSegs( MPsegs[ i ] )');
     exit;
   end;

   if SegsCount <> n then
   begin
    showmessage('AllSampleSeries2MPsample: SegsCount <> n');
    exit;
   end;

   if length( allsamples ) <> length( MPsegs[ 0 ] ) - 1 then
   begin
    showmessage('AllSampleSeries2MPsample: length( allsamples ) <> length( MPsegs[ 0 ] ) - 1');
    exit;
   end;

  // nallsamples := length( allsamples );

   nallsamples := length( MPsegs[ 0 ] ) - 1;

   newtotobstime := fgetobstime;

 n := 0;
 for id := 0 to High( mpsample ) do
  for j := 0 to High( allsamples ) do
   for i := MPsegs[ id, j ] to MPsegs[ id, j+1 ] -1 do
    inc( n );

  if n <> k then
   begin
     showmessage('AllSampleSeries2MPsample: n <> k');
     exit;
   end;

 //algorithm check

{ wnl := 0; // debugging
 wnr := 0; // debugging
 xwnl := 0; // debugging
 xwnr := 0; // debugging
 }

 //runpara( 100 );


 {for k := 0 to High( allsamples ) do
  for i := 0 to high( mpsample ) do
   for j := 0 to High( mpsample ) do}

  {   XXdistdynser( mpsample[ i ], mpsample[ j ], mpsample[ i ], mpsample[ j ],
                   MPsegs[ i ], MPsegs[ j ], 0, wds, wq, wn );}

 {if wnl <> wnr then
 begin
   showmessage( 'wnl <> wnr' );
   exit;
 end;

 if xwnl <> xwnr then
 begin
   showmessage( 'xwnl <> xwnr' );
   exit;
 end;}


except
 exit
end;
result := true;
end;

function NofSegs( segs : tmpp ): integer;
var i, j, k :integer;
begin
result := -1;
try

   k := 0;
   for i := 0 to high( segs ) do
       inc( k, segs[ i, 1 ] );

except
 exit
end;
result := k;
end;

function SegsofSingleSample( xsample : tmpp ): tmpp;
var i, j, k, n, id : integer;
var wds : tmpp; var wq : tintegerdynarray; wn : integer;// foralgo check
begin
finalize( result );
try

   n := 0;

   setlength( result, length( xsample ), 2 );

   for j := 0 to high( xsample ) do  // each series in sample
   begin

     inc( n, length( xsample[ j ] ) ); // for data check

     result[ j, 1 ] := length( xsample[ j ] );

   end;

   if nofsegs( result ) <> n then exit;

except
  exit;
end;
end;

function InitMatdata : boolean;
var i, j :integer;
begin
result := false;
try

  finalize( mat );
  finalize( xmat );

  finalize( matids );
  finalize( matsers );

 // finalize( matperiods );

  finalize( matind );  // ??
  finalize( sampledurations );

//  freeandnil( MatEts );

  MatEts := tstringlist.create;

  finalize( SampleIds );
  finalize( MatIdsCounts );
  finalize( SampleIdsCounts );
  finalize( AllSamples );

  finalize( SamplesETs );

except
 exit
end;
result := true;
end;

(*
procedure speedString2List( instring : string; delimiter : char;
                         var list : Tstringlist; add : boolean );
var x, firstpart, lastpart : string; found : boolean;
begin
if not add then list.clear;

x := instring;
x := trim( x );

if length( trim( x ) ) > 0 then
begin

 if x[ length(x) ] <> delimiter then x := x  + delimiter ;

   while length( x ) > 0 do
   begin
    SplitD( x, delimiter, firstpart, lastpart, found );
    deleteallcharoccs( delimiter, firstpart );
    if found then
    begin
     if firstpart <> '' then list.add( trim(firstpart) );
     x := lastpart
    end else x := '' ;
   end;

 end;
end;
*)

function addevent2mat( ix, ib, t : integer) : boolean;
begin
result := false;
try

   setlength( xmat, length( xmat ) + 1, 2 );

   xmat[ ix, 0 ] := t;
   xmat[ ix, 1 ] := ib;

except
 exit;
end;
result := true;
end;

function xaddint( var x : tintegerdynarray; t : integer ): boolean;
begin
result := false;
try

  setlength( x, length( x ) +1 );
  x[ high( x )] := t;

except
 exit
end;
result := true;
end;

function AddEvent2Mpp( var x : Tmpp; i, t : integer ): boolean;
begin
result := false;
try

    if i >= high( x ) then
     setlength( x, i+1 );

    if ( length( x[ i ] ) = 0 ) or
       ( t <> x[ i, high( x[ i ] ) ] ) then
       begin
        setlength( x[ i ], length( x[ i ] ) +1 );
        x[ i, high( x[ i ] )] := t;
       end;

except
 exit
end;
result := true;
end;

function Mat2Sers: boolean;
var i, j :integer;
begin
result := false;
try

  finalize(  matsers );
  setlength( matsers, matets.count );

  for I := 0 to High( mat ) do
   if inrange( mat[ i, 1 ], 0, high( matsers )) then
   begin
    if not xaddint( matsers[ mat[ i, 1 ] ], mat[ i, 0 ] ) then exit;
   end;

except
 exit
end;
result := true;
end;


function Xmpp2Xmat( ts, te : integer )  : boolean;
var xz : tstringlist;
  I: Integer;
  j, k : Integer;
begin
result := false;
try

  xz := tstringlist.Create; // debugging
  finalize( xmat ); // !!??

  k := 0;
 // addevent2mat( k, -maxint, ts );

   setlength( xmat, length( xmat ) + 1, 2 );

   xmat[ high( xmat ), 0 ] := ts;
   xmat[ high( xmat ), 1 ] := -maxint;

  inc( k );
  for I := 0 to High( xmpp ) do
  begin

   for j := 0 to High( xmpp[ i ] ) do
     begin
      //addevent2mat( k, i, xmpp[ i, j ] );

      setlength( xmat, length( xmat ) + 1, 2 );

      xmat[ high( xmat ), 0 ] := xmpp[ i, j ];
      xmat[ high( xmat ), 1 ] := i;

      inc( k );
     end;

  end;
 // addevent2mat( k, maxint, te );
   setlength( xmat, length( xmat ) + 1, 2 );

   xmat[ high( xmat ), 0 ] := te;
   xmat[ high( xmat ), 1 ] := maxint;

  if length( xmat ) > k+1 then
   setlength( xmat, k+1 );


  xz.Clear;
  for i := 1 to high( xmat )-1 do
    if xz.IndexOf( inttostr( xmat[ i, 1 ] ) ) = -1 then
        xz.Add( inttostr( xmat[ i, 1 ]  ));

  if xz.count <> length( xmpp ) then
  begin
    k := k * 1;
    exit
  end;

  if xmat[ high( xmat ), 1 ] <> maxint then
    begin
      showmessage('xmat[ high( xmat ), 1 ] <> maxint');
    end;

except
 exit
end;
result := true;
end;


function TxtOccs2xMat : boolean;
var i, j, i1, ib, t, tstart, tend : integer; e : string; xz : tstringlist;
// Outputs xmat and xmpp for this sample
begin
result := false;
try

//  if not ResetClassSelection then exit;

  if slTxt.count < 1 then exit;

  if lowercase( copy( slTxt[0], 1, pos( tab, slTxt[0] ) -1 )) = 'time'
   then slTxt.Delete(0);

  i1 := high( mat ) + 1;
  finalize( xmat );
  setlength( xmat, slTxt.count, 2 );

  finalize( xmpp );

  j := 0;
  for I := 0 to slTxt.count-1 do
   if trim( slTxt[ i ] ) <> '' then
   begin

       t := strtoint( copy( slTxt[i], 1, pos( #9, slTxt[i] ) -1 ));

       e := trim( copy( slTxt[i], pos( tab, slTxt[i] )+1, 999));

       if ( e = ':' ) or ( e = '&' ) then
       begin
           if e = ':' then
           begin
            ib := -maxint;
           // tstart := t div tdivider;
           end;
           if e = '&' then
           begin
            ib := maxint;
           // tend := t div tdivider;
           end
       end
       else
       begin

         //TEMPORARY!!!  e := trim( xVarselTranslate( e ) ); // !!selection table/array must have been read!!

           ib := MatEts.indexof( e );
           if ib = -1 then
           begin
              MatEts.add( e );
              ib := MatEts.count-1
           end;

           if not AddEvent2Mpp( xmpp, ib, t {div tdivider} ) then
           begin
            t := t * 1;
            exit;  // to the xmpp
           end;

       end;

    //   if not addevent2mat( j, ib, t ) then exit;         // xmat

     //  inc( j );

  end;

  if length( xmpp ) <> MatEts.count then
  begin
   t := t * 1;
   exit;
  end;

  if Nemptyseries( xmpp ) > 0 then
  begin
   t := t * 1;
   exit;
  end;

  if not checkmpporder( xmpp ) then
  begin
   t := t * 1;
   exit;
  end;
 //  showmessage('checkorder error');

//  if not Xmpp2Xmat( tstart, tend ) then exit;

// if not xMatcheckStartStop then exit;

except
 exit;
end;
result := true;
end;


function CountEtOccs : boolean;
var i, j, t, k, q :integer; e : string;
begin
result := false;
try

 if slTxt.count > 0 then
 begin

  if lowercase( copy( slTxt[0], 1, pos( tab, slTxt[0] ) -1 )) = 'time'
   then slTxt.Delete(0);

  // get a sorted eventtypelist:

  for I := 0 to slTxt.count-1 do
   if trim( slTxt[ i ] ) <> '' then
   begin

       t := strtoint( copy( slTxt[i], 1, pos( #9, slTxt[i] ) -1 ));

       e := trim( copy( slTxt[i], pos( tab, slTxt[i] )+1, 999));

       if ( e <> ':' ) and ( e <> '&' ) then
        begin

           k := MatEts.indexof( e );
           inc( etcounts[ k ] );

       end;
   end;
 end;

 if matets.Count = 0 then exit;

except
 exit
end;
result := true;
end;


function Times2mpsample : boolean;
var i, j, t, k, id : integer; e : string;
begin
result := false;
try

 //setlength( mpsample, matets.count );

 Offset := getOffset;

 if matets.Count < 1 then exit;

  //process:
 for I := 0 to slTxt.count-1 do
 if trim( slTxt[ i ] ) <> '' then
 begin

   t := strtoint( copy( slTxt[i], 1, pos( #9, slTxt[i] ) -1 ));

   t := t -offset + newtotobstime + 1;

   if t < 0 then
   begin
     showmessage('Times2mpsample Offset error: t < 0');
     exit;
   end;

   e := trim( copy( slTxt[ i ], pos( tab, slTxt[ i ] ) + 1, 999 ));

  //// e := trim( xVarselTranslate( e ) ); // !!selection table/array must have been read!!

   if  ( e <> ':' ) and ( e <> '&' )  then
   begin

     id := MatEts.indexof( e );

     if id = -1 then
     begin
       showmessage( 'Error: id = -1  e=' + e);
       // MatEts.add( e );
       // id := matEts.count-1
       exit
     end;

     (*if ( length( mpsample ) = 0 ) or
        ( id > high( mpsample )) then
     begin
       showmessage( 'error:  if ( length( mpsample ) = 0 ) or ');
     //  setlength( mpsample, id+1 );
     //  setlength( mpsegs, length( mpsample ), nsamples+1 );
     //  for j := 0 to nsamples do
     //   mpsegs[ id, j ] := 0;
     end; *)

     //setlength( mpsample[ id ], length( mpsample[ id ] ) + 1 );

     mpsample[ id, mpsegs[ id, isample + 1 ]  ] := t;

     inc( mpsegs[ id, isample + 1 ] );

    end;

 end;

  if length( mpsample ) <> matEts.count then
  begin
   t := t * 1;
   exit;
  end;

 for I := 0 to High( etcounts ) do
  if etcounts[ i ] <> length( mpsample[ i ] ) then
  begin
   t := t * 1;
   exit;
  end;

  inc( newtotobstime, tend - tstart );

  AddNewPeriod( tstart, tend );

  if length( Getserswithrepeats( mpsample ) ) > 0 then
  begin
   t := t * 1;
   //exit;
  end;

  if not RemoveRepeatsMPP( mpsample ) then
  begin
   t := t * 1;
   exit;
  end;

  if not checkmpporder( mpsample ) then
  begin
   t := t * 1;
   exit;
  end;

  if Nemptyseries( mpsample ) > 0 then
  begin
   t := t * 1;
   exit;
  end;

 //  showmessage('checkorder error');

// if not xMatcheckStartStop then exit;

except
 exit
end;
result := true;
end;

function TxtOccs2MPsample( var tstart, tend : integer ) : boolean;
var i, j, t, id : integer; e : string; ets : tstringlist;
// Outputs xmat and xmpp for this sample
begin
result := false;
try

//  if not ResetClassSelection then exit;

 if not Times2mpsample then exit;
 
except
 exit;
end;
result := true;
end;


function xmat2mat : boolean;
var i, i1 :integer;
begin
result := false;
try
 try

    i1 := high( mat ) + 1;

    setlength( mat, length( mat ) + length( xmat ), 2 );

    for I := 0 to High( xMat ) do
      mat[ i1 + i ] := xmat[ i ];

    mathigh := high( mat );

    if mat[ mathigh, 1 ] <> maxint then
    begin
     showmessage('xmat2mat: mat[ mathigh, 1 ] <> maxint');
     exit
    end;

//temp !!!    if not MatcheckStartStop then exit;

//    if not addint( matind, high( mat )+1 ) then exit;

  {  if not CheckMatIndStartStop then
    begin
     showmessage('xmat2mat: CheckMatIndStartStop error');
     exit;
    end; }

 finally
  finalize( xmat );
 end;

except
 exit
end;
result := true;
end;

function mat2matind : boolean;
var i, i1 :integer;
begin
result := false;
try
 try

    i1 := high( mat ) + 1;

    mathigh := high( mat );

    if mat[ mathigh, 1 ] <> maxint then
    begin
     showmessage('xmat2mat: mat[ mathigh, 1 ] <> maxint');
     exit
    end;

    finalize( matind );
    xaddint( matind, 0 );
    for i := 0 to High( mat ) do
      if mat[ i, 1 ] = maxint then
       if not xaddint( matind, i+1 ) then exit;


{temp !!!    if not CheckMatIndStartStop then
    begin
     showmessage('mat2matind: CheckMatIndStartStop error');
     exit;
    end; }

 finally
  finalize( xmat );
 end;

except
 exit
end;
result := true;
end;



function IdentArr( a, b : tintegerdynarray ): boolean;
var i : integer;
begin
result := false;
try

 if length( a ) <> length( b ) then exit;

 for I := 0 to High( a ) do
  if a[ i ] <> b[ i ] then exit;

except
 exit
end;
result := true;
end;

(*
  function MatDeleteDoubleOccs : boolean;
  var i, j, count :integer;
  begin
  result := false;
  try

     if not xMatcheckStartStop then exit;
     begin
      showmessage( 'MatDeleteDoubleOccs: CheckMatStartStop error');
      exit;
     end;

     count := 0;
     if high( xmat ) > 1 then
     begin

        if not SorTintegerdyntable( xmat, false ) then exit;

        j := 0;
        for I := 0 to High( xmat )-1 do
         if identarr( xmat[ i ], xmat[ i+1 ] )
         then inc( count )
         else
         begin
           xmat[ j ] := xmat[ i ];
           inc( j )
         end;

         if count > 0 then setlength( xmat, length( xmat ) - count );

     end;

    if not xMatcheckStartStop then exit;
     begin
      showmessage( 'MatDeleteDoubleOccs: CheckMatStartStop error');
      exit;
     end;

  except
   exit
  end;

  result := true;
  end;


function file2Allsamples( filename : string ) : boolean;
var tstart, tend : integer; z : tmpp;
begin
result := false;
try

   slTxt.loadfromfile( filename );

 //  if not TxtOccs2xMat then exit; // sample to buffer

   setlength( allsamples, length( allsamples ) + 1 );

   if not TxtOccs2Mpp( allsamples[ 0 ], tstart, tend ) then
   begin
     exit;
   end;


   if not MatDeleteDoubleOccs then
   begin
    showmessage( 'file2mat: MatDeleteDoubleOccs error');
    exit;
   end;



except
 exit;
end;
result := true;
end;
*)
function TxtFiles2Mat : boolean;
var i, ia : integer;
begin
result := false;
try
  { with fshowprogress do
   begin
     progressbar1.Min     := 0;
     progressbar1.Max     := sslFilenames.count-1;
     progressbar1.visible := true;
   end; }

   if not InitMatdata then exit;

   if not xaddint( matind, 0 ) then exit;

   MatEts.clear;

   //fshowprogress.Show;
   finalize( allsamples );
   for I := 0 to sslFilenames.count-1 do
   begin

    // if not file2mat( sslFilenames[i] ) then exit;

     //fshowprogress.ProgressBar1.Position := i+1;
    // application.processmessages;

   end;

except
 exit;
end;
result := true;
end;

function Datanames2FileNames( ext : string ): boolean;
var i, j :integer;
begin
result := false;
try

if sslfilenames = nil then
 sslfilenames := tstringlist.Create
 else sslfilenames.Clear;

 for I := 0 to ssldatanames.Count-1 do
   sslfilenames.Add( ssldatanames[ i ] + ext);

except
 exit
end;
result := true;
end;

function FileNames2Datanames : boolean;
var i, j :integer;
begin
result := false;
try

if ssldatanames = nil then
 ssldatanames := tstringlist.Create
 else ssldatanames.Clear;

 for I := 0 to sslfilenames.Count-1 do
   ssldatanames.Add( changefileext( sslfilenames[ i ], '' ));

except
 exit
end;
result := true;
end;

function Files2DataandFilenames( files : tstrings ) : boolean;
var i, j :integer;
begin
result := false;
try

 if sslfilenames = nil then
  sslfilenames := tstringlist.Create
   else sslfilenames.Clear;

 sslfilenames.Assign( tstringlist( files ));

 for I := 0 to sslfilenames.Count-1 do
   sslfilenames[i ]:= extractfilename( sslfilenames[ i ] );

 sslfilenames.Sort;

 if not filenames2datanames then exit;

except
 exit
end;
result := true;
end;


function CountsToSegs( var segs : tintegerdynarray ): boolean;
var j : integer;
begin
result := false;
try

  for j := 0 to High( segs )-1 do
       segs[ j+1 ] := segs[ j+1 ] + segs[ j ];

except
 exit
end;
result := true;
end;

function TxtFiles2MPsample : boolean;
var i, j, k, n : integer;
begin
result := false;
try

  MatEts.clear;
  finalize( etcounts );

  finalize( mpsample );
  finalize( MPsegs );

  xtend := 0;

 // Nallsamples   := sslFilenames.Count;

  newtotobstime := 0;

  nsamples :=  sslFilenames.Count;

  with sslFilenames do
   for I := 0 to count-1 do
   begin
     slTxt.loadfromfile( sslFilenames[ i ] );
     if not getetlist( true ) then exit;
   end;

  setlength( etcounts, matets.Count );
  with sslFilenames do
   for I := 0 to count-1 do
   begin
     slTxt.loadfromfile( sslFilenames[ i ] );
     if not countetoccs then exit;
   end;

   setlength( mpsample, MatEts.count );
   for i := 0 to high( mpsample ) do
    setlength( mpsample[ i ], etcounts[ i ] );

   setlength( mpsegs, length( mpsample ), nsamples+1 );
    for k := 0 to High( mpsegs ) do
     for j := 0 to high( mpsegs[k ] ) do
      mpsegs[ k, j ] := 0;

  // read files:
  with sslFilenames do
   for I := 0 to count-1 do
   begin

     slTxt.loadfromfile( sslFilenames[ i ] );

     isample := i;

    // if not TxtOccs2Mpsample( xtstart, xtend ) then
     if not Times2mpsample then
     begin
      j := j * 1;
      exit;
     end;

  end;

  n := 0;
  for I := 0 to High( mpsegs ) do
  begin
    CountsToSegs( mpsegs[ i ] );

    inc( n, mpsegs[ i, high( mpsegs[ i ] )]);
  end;

  nprim := length( mpsegs );

except
 exit;
end;
result := true;
end;

(*
  function MPsample2MpMt : boolean;
  var i, j :integer;
  begin
  result := false;
  try

   setlength( mp, nseries + 2 );

   mp[ 0 ] := 1;

   mp[ 1 ] := 1;

   for i := 1 to nseries do
   begin

     mp[ i+1 ] := mp[ i ] + length( mpsample[ i-1 ] );

     if nofser( i ) <> length( mpsample[ i-1 ] ) then
     begin
       j := j *1;
       exit;
     end;

   end;

   setlength( xtimes, mp[ nseries+1 ] + 1 );

   for i := 1 to nseries do
     for j := 0 to high( mpsample[ i-1 ] ) do
       xtimes[ mp[ i ] + j ] := mpsample[ i-1, j ];

   for i := 1 to nseries do
     for j := mp[ i ] to mp[ i + 1 ] - 1 do
      if xtimes[ j ] <> mpsample[ i-1, j - mp[ i ] ]
        then exit;


   // data check:

   {for I := 0 to nseries-1 do
     for j := 0 to high( mpsample[ i ] ) do
      if mpsample[ i, j ] <> xtimes[ mp[ i+1 ] + j ] then
       exit;}

  except
   exit
  end;
  result := true;
  end;

*)

initialization

  sslFilenames        := tstringlist.Create;
  sslFilenames.Sorted := true;

  ssldatanames        := tstringlist.Create;
  ssldatanames.Sorted := true;

  slTxt := Tstringlist.create;

  MatEts := Tstringlist.create;

finalization

   freeandnil( MatEts );

   freeandnil( slTxt );

   finalize( xmat );

end.
 
