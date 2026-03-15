unit ufastinput2020;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufastroutines2020, Vcl.StdCtrls,
  Vcl.Menus, types, U7MPPTOOLS, u7fastarrays, u7types, unew7tools, math,
   utypes, umystatsandstrings, u7vars, ukeyvars;

type
  Tffastinput2020 = class(TForm)
    OpenDialog1: TOpenDialog;
    Button1: TButton;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    New1: TMenuItem;
    Open1: TMenuItem;
    procedure Button1Click(Sender: TObject);
    procedure New1Click(Sender: TObject);
    procedure Open1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

function xMatDataFromDisk( wpath : string ): boolean;
function xMat2Arrays: boolean;
function xMatData2Files( xpath : string ): boolean;
function SampleSers2MPsample: boolean;
function IsOrdered( x : tintegerdynarray ) : boolean;
function IsOrderedErrindVal( x : tintegerdynarray; var errind, val : integer ) : boolean;
function IsLEorderedErrindVal( x : tintegerdynarray; var errind, val : integer ) : boolean;
function IsGT( x : tintegerdynarray ) : boolean;
function DeleteRepeats( x : tintegerdynarray ) : tintegerdynarray;

function AddSeriesAndSegs( const nsamp : integer; var x : tintegerdynarray ): boolean;

function AddtoMParray( var x : tintegerdynarray; y : tintegerdynarray ): boolean;

var
  ffastinput2020: Tffastinput2020;

implementation
uses uio24, urawdata;

{$R *.dfm}

function timedivider( tdiv : integer ) : boolean;
var i, j, k : integer;
begin
result := false;
try

 for I := 0 to High( AllSamples ) do
  for j := 0 to High( AllSamples[ i ] ) do
   for k := 0 to High( AllSamples[ i, j ] ) do
    AllSamples[ i, j, k ] := ( AllSamples[ i, j, k ] div tdiv );

except
  result := false;
  exit;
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


function xMatToFile( qpath : string ): boolean;
var i :integer; xz : tstringlist;

 matrec : Ttwoints;
begin
result := false;
try

//  showmessage('writing: ' + addbackslashs( qpath ) + 'Mat.tsd' );

   xz := tstringlist.create;
   for i := 1 to mathigh-1 do
      if xz.IndexOf( inttostr( mat[ i, 1 ] ) ) = -1 then
       xz.Add( inttostr( mat[ i, 1 ] ));

   showmessage( inttostr( xz.Count ));


   AssignFile( MatFile, addbackslashs( qpath ) + 'Mat.tsd');
   ReWrite( MatFile );

  { if not xMatcheckStartStop then exit;
   begin
    showmessage( 'xMat2File: xMatcheckStartStop error');
    exit;
   end;}

   for I := 0 to mathigh do
     begin

      matrec.a := mat[ i, 0 ];
      matrec.b := mat[ i, 1 ];

      Write( MatFile, matrec);

     end;

//   j := filesize( MatFile );

   CloseFile(MatFile);

   xz := tstringlist.create;
   for i := 1 to mathigh-1 do
      if xz.IndexOf( inttostr( mat[ i, 1 ] ) ) = -1 then
       xz.Add( inttostr( mat[ i, 1 ] ));

   showmessage( inttostr( xz.Count ));

except
 exit
end;
result := true;
end;

function xMatData2Files( xpath : string ): boolean;
begin
result := false;
try

   sslFilenames.SaveToFile( addbackslashs( xpath ) + 'sslFilenames.tsd' );

   MatEts.savetofile( addbackslashs( xpath ) + 'MatEts' + '.tsd' );

   if not xMatToFile( xpath ) then exit;

except
 exit
end;
result := true;
end;

procedure Tffastinput2020.Button1Click(Sender: TObject);
begin
(*
with opendialog1 do
 if execute then
 begin

  projectpath := extractfilepath( files[ 0 ] );

  sslFilenames.Assign(files);
  if not TxtFiles2Mat then
   showmessage('failed');

  if not xMatData2Files( projectpath ) then exit;

  // Open -----------------------------

  //if not Mat2RDT then exit;

 // if not mat2arrays then exit; }
 end; *)
end;

procedure Tffastinput2020.New1Click(Sender: TObject);
begin
with opendialog1 do
 if execute then
 begin

  projectpath := extractfilepath( files[ 0 ] );

  sslFilenames.Assign(files);
 // if not TxtFiles2Mat then

  if not TxtFiles2MPsample then
    showmessage('TxtFiles2MPsample failed');

{   if not TxtFiles2Alldata then
      showmessage('TxtFiles2Alldata failed');}

  if not xMatData2Files( projectpath ) then exit;


  //if not Mat2RDT then exit;

 end;
end;

function xFilenames2datanames: boolean;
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

function xMatFromfile( zpath : string ) : boolean;
var i :integer; xz : tstringlist;
 matrec : Ttwoints;
begin
result := false;
try

   // Try to open the Mat.tsd binary file for writing to
   AssignFile( MatFile, addbackslashs( zpath ) + 'Mat.tsd');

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

   {if not xMatcheckStartStop then
   begin
    showmessage( 'xMatcheckStartStop error' );
    exit;
   end;}

   // Close the file for the last time
   CloseFile(MatFile);


   xz := tstringlist.Create;
    for i := 0 to mathigh do
     if xz.IndexOf( inttostr( mat[ i, 1 ] ) ) = -1 then
      xz.Add( inttostr( mat[ i, 1 ] ));

except
 exit
end;
result := true;
end;


function xMatDataFromDisk( wpath : string ): boolean;
begin
result := false;
try

freeandnil( sslFilenames );
 sslFilenames := tstringlist.create;
 sslFilenames.sorted := true;

 if fileexists( addbackslashs( wpath ) + 'Mat.tsd' ) then
 begin

   sslFilenames.loadfromFile(  addbackslashs( wpath ) + 'sslFilenames.tsd' );

   MatEts.loadfromfile( addbackslashs( wpath ) + 'MatEts' + '.tsd' );

   if not xFilenames2datanames then exit;

   if not xMatFromfile( wpath ) then exit;

 end;

except
 exit
end;
result := true;
end;

function xAddInt( var x : Tintegerdynarray; v : integer ) : boolean;
begin
result := false;
try

 setlength( x, length( x ) + 1 );
 x[ high( x ) ] := v;

except
 exit
end;
result := true;
end;


function xMatind2Durations : boolean;
var i :integer;
begin
result := false;
try

 finalize( sampledurations );

 newtotobstime := 0;
 for i := 0 to high( matind )-1 do
 begin
   xaddint( sampledurations, ( mat[ matind[ i+1 ]-1, 0 ] - mat[ matind[ i   ]  , 0 ] ) +1 );
   inc( newtotobstime, sampledurations[ i ] );
 end;
 //showmessage('totobstime=' + inttostr( newtotobstime ));

except
 exit
end;
result := true;
end;

function xMat2Zero : boolean;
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

  { if not xMatcheckStartStop then
   begin
    showmessage( 'Filelist2mat: CheckMatStartStop');
    exit;
   end; }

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

function xMat2Cumulative: boolean;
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

 {for j := 0 to high( mat )-1 do
   if mat[ j, 0 ] > mat[ j+1, 0 ] then
   begin
     showmessage( 'Mat2Cumulative: error');
     exit;
   end; }
except
 exit
end;
result := true;
end;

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

function xGetMPPcounts( x : Tmpp; var y : Tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try

 finalize( y );
 setlength( y, length( x ));

 for i := 0 to high( x ) do
    y[ i ] := length( x[i] );

except
 exit
end;
result := true;
end;

function xInitMpp( var x : Tmpp; len : integer ): boolean;
var i :integer;
begin
result := false;
try

 for i := 0 to high( x ) do
    finalize( x[ i ] );

 finalize( x );

 setlength( x, len );

except
 exit
end;
result := true;
end;

function xInList( var x : Tintegerdynarray; v : integer ) : boolean;
var i : integer;
begin
result := false;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := true;
   exit;
  end;

except
 exit
end;
end;

function xAddIntIfNew( var x : Tintegerdynarray; v : integer ) : boolean;
begin
result := false;
try

 if not xinlist( x, v ) then
 begin
  setlength( x, length( x ) +1 );
  x[ high( x ) ] := v;
 end;

except
 exit
end;
result := true;
end;

function xMat2SampleIds : boolean;
var i, j :integer;
begin
result := false;
try

  if not xInitMpp( SampleIds, length( matind )-1 ) then exit;

  for i := 0 to high( matind )-1 do
     for j := matind[ i ] to matind[ i+1 ]-1 do
         if inrange( mat[ j, 1 ], 0, maxint-1 ) then
         begin
           if not xaddintifnew( SampleIds[ i ], mat[ j, 1 ] ) then exit;
         end;

except
 exit
end;
result := true;
end;

function xMat2SampleETs : boolean;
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

function xIndexInList( var x : Tintegerdynarray; v : integer ) : integer;
var i : integer;
begin
result := -1;
try

 if not assigned( x ) then exit;

 for i := 0 to high( x ) do
  if v = x[ i ] then
  begin
   result := i;
   exit;
  end;

except
 exit
end;
end;


function xMat2SampleSers : boolean;
var i, j, k :integer;
begin
result := false;
try

    //finalize( sampleidscounts );
    //setlength( sampleidscounts, length( matind )-1 );

    finalize( AllSamples );
    setlength( AllSamples, length( matind )-1 );

    for i := 0 to high( matind )-1 do
    begin

       setlength( AllSamples[ i ], length( sampleids[ i ] ));
      // setlength( sampleidscounts, length( sampleids[ i ] ));

       for j := matind[ i ] to matind[ i+1 ]-1 do
         if inrange( mat[ j, 1 ], 0, maxint-1 ) then
         begin
           k := xIndexInList( sampleids[ i ], mat[ j, 1 ] );
           if not xaddint( AllSamples[ i, k ], mat[ j, 0 ] ) then exit;
           //inc( sampleidscounts[ k ] );
         end;
    end;

except
 exit
end;
result := true;
end;

function addconst( const x : tintegerdynarray; const c : integer ) : tintegerdynarray;
var i :integer;
begin
finalize( result );
setlength( result, length( x ) );
try

   for I := 0 to High( x ) do
     result[ i ] := x[ i ] + c;

except
  exit
end;
end;

function InitConst( x : tintegerdynarray; q : integer ) : tintegerdynarray;
var i :integer;
begin
result := x;
try

   for I := 0 to High(result) do
     result[i] := q;

except
  exit
end;
end;

function DeleteRepeats( x : tintegerdynarray ) : tintegerdynarray;
var i : integer;
begin
finalize( result );
try

   for I := 0 to High(x)-1 do
     if x[ i ] <> x[ i+1 ] then
      xaddint( result, x[i] );

except
  exit
end;
end;



function IsOrdered( x : tintegerdynarray ) : boolean;
var i :integer;
begin
result := false;
try

   for I := 0 to High(x)-1 do
     if x[ i ] >= x[ i+1 ] then exit;

except
  exit
end;
result := true;
end;

function IsOrderedErrindVal( x : tintegerdynarray; var errind, val : integer ) : boolean;
var i :integer;
begin
result := false;
try

   val := -1;
   errind := -1;

   for I := 0 to High(x)-1 do
     if x[ i ] >= x[ i+1 ] then
     begin
       errind := i;
       val := x[ i ];
       exit;
     end;

except
  exit
end;
result := true;
end;

function IsLEorderedErrindVal( x : tintegerdynarray; var errind, val : integer ) : boolean;
var i :integer;
begin
result := false;
try

   val := -1;
   errind := -1;

   for I := 0 to High(x)-1 do
     if not ( x[ i ] <= x[ i+1 ] ) then
     begin
       errind := i;
       val := x[ i ];
       exit;
     end;

except
  exit
end;
result := true;
end;

function IsGT( x : tintegerdynarray ) : boolean;
var i :integer;
begin
result := false;
try

   for I := 0 to High(x)-1 do
     if x[ i ] > x[ i+1 ] then exit;

except
  exit
end;
result := true;
end;

function fpair( a, b : integer ) : Tpairsarr;
var w : tintpair;
begin
try

  w[1] := a;
  w[2] := b;
  setlength( result, 1 );
  result[0] := w;

except
  exit
end;
end;



function getindex( x : tintegerdynarray; v : integer ) : integer;
var i : integer;
begin
try

result := -1;

 for i := 0 to High( x ) do
   if x[ i ] = v then
   begin
    result := i;
    exit;
   end;

except
 result := -1;
 exit;
end
end;

function AddtoMParray( var x : tintegerdynarray; y : tintegerdynarray ): boolean;
var i, i1, v : integer;
begin
result := false;
try

 v := 0;
 if length( x ) > 0 then
    v := x[ high( x ) ] +1;

 i1 := length( x ) ;

 if length( y ) > 0 then
 begin
  setlength( x, length( x ) + length( y ));

  for I := 0 to high( y ) do
   x[ i1 + i ] := v + ( y[ i ] ) ;
 end;
except
 exit
end;
result := true;
end;

function AddSeriesAndSegs( const nsamp : integer; var x : tintegerdynarray ): boolean;
begin
result := false;
try
except
 exit
end;
result := true;
end;


{function SampleSers2MPsample: boolean;
var i, j, m, k, h, nnsamples, tlast :integer; rr, tots : tintegerdynarray;
  imp: Integer; errind, errval : integer;
begin
result := false;
try

 // here all the series of each sample are stored one after the other on
 // one Tintegerdynarray (as in the MP, MT format).


    finalize(  MPsample );
    setlength( MPsample, matets.Count);

    nnsamples := length( AllSamples );

    finalize( MPsegs );
    setlength( MPsegs, matets.Count, nnsamples+1 );

    for i := 0 to High( MPsegs ) do
     for j := 0 to High( MPsegs[ i ] ) do
           MPsegs[ i, j ] := 0;

    setlength( tots, matets.count );
    for imp := 0 to matets.count-1 do // for each et
    begin

     // create new mpsample and segs series pair:

     if not AddSeriesAndSegs( imp, nnsamples, tots ) then exit;

    // data check imp series:

      if tots[ imp ] < 1 then
        k := k * 1;

      if tots[ imp ] <> length( mpsample[ imp ] ) then
        k := k * 1;

      m := SumofMPSegs( imp, nnsamples );
      if m <> length( mpsample[ imp ] ) then
        k := k * 1;

    end;// data check imp


   for I := 0 to matets.count-1 do
    if not IsLEorderedErrindVal( MPsegs[ i ], errind, errval ) then
    begin
        k := k * 1;
        exit;
    end;


    if MPsegs[ matets.count-1, High( AllSamples )+1 ] <> length( mpsample[ matets.count-1 ] )  then
    begin
         k := k * 1;
         exit;
    end;

    // data check, debugging:

     for i := 0 to matets.count-1 do
     begin

       if tots[ i ] <> length( mpsample[ i ] ) then
       begin
        k := k * 1;
       end;

       m := 0;
       for j := 0 to nnsamples-1 do
        m := m + ( MPsegs[ i, j+1 ] - MPsegs[ i, j ] );

       if m <> length( mpsample[ i ] ) then
       begin
         m := m + 0;
         exit;
       end;

     end;

     If not IsorderedMpp( mpsample ) then
     begin
       m := m + 0;
       exit;
     end;


except
 exit
end;
//showmessage('Leaving SampleSers2MPsample; newtotobstime=' + inttostr(newtotobstime));
result := true;
end;
}

function SampleSers2MPsample: boolean;
var id, j, imp, k :integer; s : string;
  i: Integer;
begin
result := false;
try

 // here all the series of each sample are stored one after the other on
 // one Tintegerdynarray (much as in the MP, MT format).

    for i := 0 to high( allsamples ) do
      if not IsorderedMPP( allsamples[i] ) then
        exit;

    for i := 0 to high( allsamples ) do
    begin
      k := MinOfOderedMpp( allsamples[i] );
      if not MppPlusK( allsamples[i], -k ) then
        exit;
    end;

    nseries := 0;

    finalize(  MPsample );
    setlength( MPsample, matets.Count);

    finalize( MPsegs );
    setlength( MPsegs, matets.Count, length( allsamples )+1 );

    for i := 0 to High( mpsegs ) do
     for j := 0 to High( mpsegs[ i ] ) do
       mpsegs[ i, j ] := 0;

     // create new mpsample and segs series pair:

   for id := 0 to matets.count-1 do // for each et - series
    begin

       s := matets[ id ];
       nseries := id+1;

       for j := 0 to high( allsamples ) do // for each sample
       begin

          imp := getindex( sampleids[ j ], id ); // get imp index in sample

          if imp > -1 then
          begin

            AddtoMParray( mpsample[ imp ], AllSamples[ j, imp ]);

            mpsegs[ imp, j+1 ] := length( AllSamples[ j, imp ] );

          end;

        end; //0..j  sample no

        {if imp > -1 then
        if not countToind( mpsegs[ imp ], length( allsamples ) ) then
        begin
          exit;
        end;}

          // data check
        if not xisordered( mpsample[ id ] ) then
          exit;
        // end check

    end; // id or series number in MPsample

    if matets.count <> nseries then
      exit;

    if not IsorderedMPP( mpsample ) then
      exit;

except
 exit
end;
result := true;
end;


function xGetSamplesDatanamesofEts: boolean;
var i, j :integer;
begin
result := false;
try

 setlength( DatanamesofEts,       MatEts.count, 0 );

 setlength( SamplesETcounts, MatEts.count, 0 );

 for i := 0 to high( SampleIds ) do
  for j := 0 to high( SampleIds[ i ] ) do
    if not xaddint( DatanamesofEts[ SampleIds[ i, j ] ], i ) then exit;

{ for i := 0 to high( SampleIds ) do  // for each sample
  for j := 0 to high( SampleIds[ i ] ) do // for the listof ids in that sample
    if not adddouble( SamplesETcounts[ SampleIds[ i, j ] ], SampleIdsCounts[ i, j ] ) then exit;  }

except
 exit
end;
result := true;
end;


function xMat2Arrays: boolean;
var i :integer;
begin
result := false;
try

   if not mat2matind then exit;
   if not xmatind2durations then exit;


 //  if not xMat2Zero then exit;           // optional
 //  if not xMat2Cumulative then exit;     // optional
   if not Matind2periods then exit;

   if not Mat2Sers then exit;

   if not xGetMPPcounts( matsers, MatIdsCounts ) then exit;

   //-----  samples:

   if not xMat2SampleIds then exit;
   if not xMat2SampleETs then exit;
   if not xMat2SampleSers then exit;

   setlength( sampleidscounts, length( AllSamples ));
   for I := 0 to High( AllSamples ) do
    if not xGetMPPcounts( AllSamples[i], sampleidscounts[i] ) then exit;

   if not xGetSamplesDatanamesofEts then exit; //  ????

 {  if not SampleszMpMt then exit; }

  { if not xMatcheckStartStop then
   begin
    showmessage( 'Filelist2mat: CheckMatStartStop');
    exit;
   end; }

except
 exit
end;
result := true;
end;

procedure Tffastinput2020.Open1Click(Sender: TObject);
begin
    if not xMatDataFromDisk( projectpath ) then exit;
    if not xmat2arrays then
    begin
     showmessage('xmat2arrays: Open failed');
     exit;
    end;

end;

end.

