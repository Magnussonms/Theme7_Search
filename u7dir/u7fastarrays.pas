unit u7fastarrays;

interface

uses types, utypes, classes, uio24;

  var

//    MatEts     : tstringlist;

    xmat       : Tmpp; // work array, temporary
    xmpp       : Tmpp; // work array, temporary

    mat        : Tmpp;
    matsers    : Tmpp;

    mathigh    : integer;

   // matperiods : Tperiodsarr;

    matind          : Tintegerdynarray;  //??

//    tdivider        : integer;

    sampledurations : tintegerdynarray;


    MatIds, MatIdsCounts  : tintegerdynarray;

  // end mat arrays

  // start Samples arrays:



    Serlengths                    : Tmpp;

  //  SamplesInd                    : Tintpairarr; // MAT index; will replace matind
  //  SamplesPeriods                : Tintpairarr; // will replace periods


    SamplesETcounts               : Tdoublempp;

    SampleIds                     : Tmpp;
    SampleIdsCounts               : Tmpp;

    DatanamesofEts                : Tmpp;

    SamplesMP                     : Tmpp;
    SamplesMT                     : Tmpp;
    SamplesNseries                : Tintegerdynarray;

//====================================================================

function InitPrimFreqs22: boolean;

function Identser22( a, b : tintegerdynarray ) : boolean;

function MppRepeats( x : tmpp; ns: integer ) : integer;

implementation
uses uvariables, urawdata, ubpfunctions;

function Identser22( a, b : tintegerdynarray ) : boolean;
var i :integer;
begin
result := false;
try

    if length( a ) <> length( b ) then exit;

    for i := 0 to high( a ) do
      if a[ i ] <> b[ i ] then exit;

except
 exit
end;
result := true;
end;

function MppRepeats( x : tmpp; ns: integer ) : integer;
var i , j, k :integer;
begin
result := 0;
try

  for i := 0 to ns-1 do
   for j := 0 to ns-1 do
     if i <> j then      
       if Identser22( x[ i ], x[ j ] )
        then inc( result );

except
 exit
end;
end;

function InitPrimFreqs22: boolean;
var
  i: longint;
  x: tintpair;
begin
result := false;
try

    for i := 0 to High( bp ) do
       finalize( bp[ i ] );

    finalize( bp );

    setlength( bp, nprim + 1 );
    for i := 0 to High( bp ) do
      new( bp[ i ] );

    for i := 1 to nprim do
    begin

      // addinitializedbranch;
      if not SetInitializedBranch(i) then exit;

      // x[1] := GETidlist(i);
      // x[2] := GETidlist(i);

      x[1] := i;
      x[2] := i;

      InitPrimNode( i, bp[i], length( mpsample[ i-1 ] ), x );

    end;
except
    exit;
end;
result := true;
end;

end.

