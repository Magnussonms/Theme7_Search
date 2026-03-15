unit usearchparameters;
// independent

interface

uses types, utypes;

const

   cminimumab        =     3;
   csignlevel        = 0.005;
   cFastSlowLimit    =     0;
   cmaxlevels        =     1;
   cLumpfactor       =   0.9;
   cDensEstimType    =     3;
   cfarr             =   90;
   cprotermsonly     = false;
   cExclFreqET       =   2.5;
   cupdateproterms   = false;
   cminSamples       =   100;
   csimfilter        =    -1;
   cstatminoccs      =    -1;
   cpercentofet      =    90;

   cpchangeratio       = 1;
   cMinDistance        = 1;
   cMaxDistance        = 1;
   cminburstdetection  = csignlevel;
   cminpacketsigncrit  = csignlevel;
   cminrandomtype      = 1;
   cminrandomruns      = 2;

   cunivariate     = 1;
   chasburstcomponent  = 1;

   cburstminoccs       = 3;

// OFF values:

   cOFFminoccs         =  -1;
   cOFFsignlevel       = 0.005;
   cOFFFastSlowLimit   =   0;
   cOFFmaxlevels       =   999;
   cOFFLumpfactor      =   999;
 //  cDropEnds         = false;
   cOFFfarr             =   999;
   cOFFprotermsonly     = false;
   cOFFExclFreqET       =   999;
   cOFFupdateproterms   = false;
   cOFFminSamples       =     0;
   cOFFsimfilter        =    -1;
   cOFFmindistance      =     0;
   coffmaxdistance      =     maxint;
   cOFFstatminoccs      =    0;
   coffpercentofet      =    -1;
   cOFFburstdetection   =    -1;
   cOFFpacketsigncrit  =    -1;
   cOFFRandomType       =     0;
   cOFFRandomRuns       =    -1;

   coffPacketbasetype    =  4;
   coffAssociatetype     = -1;
   coffPacketminoccs     = -1;
   coffPacketbasemaxoccs = -1;

   coffUnivariate    = 0;

   coffBurstMinOccs      = -1;

   coffHasBurstComponent = 0;

   coffPercentKept       = 100;

   cOFFpacer             = '';

//-------------------------------------

  iminimumab         =  0;
  iminsamples        =  1;
  isignlevel         =  2;
  imaxniveau         =  3;
  ilumpfactor        =  4;
  idensestimtype     =  5;

  ifarr              =  6;
  icritinttype       =  7;
  iExclFreqET        =  8;
  isimfilter         =  9;
  imindistance       = 10;
  imaxdistance       = 11;

  iburstsigncrit     = 12;
  ipacketsigncrit    = 13;

  irandomruns        = 14;
  irandomtype        = 15;
  istatminoccs       = 16;

  ipercentofet       = 17;

  ipacketbasetype    = 18;
  iassociatetype     = 19;
  ipacketminoccs     = 20;
  ipacketbasemaxoccs = 21;

  iunivariate    = 22;
  iBurstMinOccs      = 23;
  iHasBurstComponent = 24;

  iPacer             = 25;

function Getcurrsearchparam : Tvariantdynarray;

function DefaultSearchParam2Table : boolean;

function DefaultSearchParameters2Arr : boolean;

function SearchParamTable2Arr( var x : Tvariantdynarray ) : boolean;
function SearchParamArr2Table(     x : Tvariantdynarray ) : boolean;

function SearchParamArr2AllRows( x : Tvariantdynarray ) : boolean;

function SearchParam2IntArr( var x : tintegerdynarray ): boolean;

function fminSamples: integer;

function CheckSearchParamArr( x : Tvariantdynarray ) : boolean;

//file input, output:

function SearchParamsToFile( filnam : string ): boolean;

function SearchParamStringListToArr( filnam : string; var x : Tvariantdynarray ) : boolean;

function SearchParamsFromFile( filnam : string ): boolean;

implementation
uses udmictoo, udynlists, uobspertools, variants,
sysutils, idglobal, classes, udatamodule,
ustringlist, db, uvariables, dialogs;


function SearchParamsToFile( filnam : string ): boolean;
var i, j :integer; x : Tvariantdynarray; w : tstringlist;
begin
result := false;
try

  w := tstringlist.Create;

  if not SearchParamTable2Arr( x ) then exit;

  for I := 0 to High( x ) do
    w.Add( x[ i ] );

  w.SaveToFile( changefileext( filnam, '.prm' ));

except
 exit
end;
result := true;
end;

function SearchParamsFromFile( filnam : string ): boolean;
var i, j :integer; x : Tvariantdynarray;
begin
result := false;
try

  if not SearchParamStringListToArr( filnam, x ) then exit;

  if not SearchParamArr2Table( x ) then exit;

except
 exit
end;
result := true;
end;

function SearchParamStringListToArr( filnam : string; var x : Tvariantdynarray ) : boolean;
var i, j : integer; w : tstringlist;
begin
result := false;
try

 finalize( x );

 w := tstringlist.Create;

 w.LoadFromFile( filnam );

 with w do
   for i := 0 to w.Count-1 do
    if not AddVariant(  x, w[ i ] ) then exit;

 freeandnil( w );

except
 showmessage('SearchParamStringListToArr exception');
 exit
end;
result := true;
end;


//------------------------------------------------------


function CheckSearchParamArr( x : Tvariantdynarray ) : boolean;
var i : integer ;
begin
result := false;
try

except
 exit
end;
result := true;
end;

function fminSamples: integer;
begin
  result := round(( currsearchparam[ iminsamples ] / 100 ) * Getnperiods );
end;

function DefaultSearchParameters2Arr : boolean;
begin
result := false;
try

     searchparamnames := vararrayof([ 'MinOccs', 'MinSamples', 'SignLevel',
        'Maxlevels', 'LumpFactor', 'PBestimate', 'FARR', 'FastFreeLi',
        'ExclFreqET', 'SimFilter', 'MinDistance', 'MaxDistance', 'BurstDetection',
        'packetsigncrit', 'RandomRuns', 'RandomType',
        'StatMinOccs', 'PercentOfET',
        'Packetbasetype', 'Associatetype', 'Packetminoccs', 'Packetbasemaxoccs',
        'Univariate', 'BurstMinOccs', 'HasBurstComponent', 'Pacer' ]);

     defaultsearchparamarr := vararrayof([ cminimumab, cOFFminsamples, csignlevel,
        cOFFmaxlevels, cOFFLumpfactor, cDensEstimType, cOFFfarr, cFastSlowLimit,
        cOFFExclFreqET, cOFFsimfilter, cOFFmindistance, cOFFmaxdistance, cOFFburstdetection,
        cOFFpacketsigncrit, cOFFRandomRuns, cOFFRandomType,
        cOFFstatminoccs, coffpercentofet,
        coffPacketbasetype, coffAssociatetype, coffPacketminoccs, coffPacketbasemaxoccs,
        coffUnivariate, coffBurstMinOccs, coffHasBurstComponent, coffpacer ] );

except
 exit;
end;
result := true;
end;

function GetSearchParamArr2010( var x : Tvariantdynarray ) : boolean;
var i, j, ifirst, ilast :integer;
begin
result := false;
try

 with dm.BaseTable do
 begin

   ifirst := basetablefieldnames.IndexOf( 'minoccs' );
   ilast  := basetablefieldnames.IndexOf( 'pacer' );

   setlength( x, ilast - ifirst + 1 );

   for i := ifirst to ilast do
   begin
    x[ i ] := fields[ i ].Value;
   end;

   percentkept := 100;
   if FieldByName('source').asstring = ''  then
   begin
     edit;
     FieldByName('source').asstring := '100'
   end
   else
   begin
     percentkept := strtoint( FieldByName('source').asstring );
   end;

 end;
except
 exit
end;
result := true;
end;

function intofprob( r : extended ) : integer;
begin

  result := round( r * maxint );

end;

function ProbOfInt( x : integer ) : double;
begin

  result := x / maxint ;

end;

function Getcurrsearchparam : Tvariantdynarray;
var i, j :integer;
begin
try

 result := currsearchparam;

except
  exit
end;
end;


function SearchParam2IntArr( var x : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

 setlength( x, length( currsearchparam ) - 1 );

 for I := 0 to High( x ) do
 begin
   if IsInteger( currsearchparam[ i ] )
    then x[ i ] := currsearchparam[ i ]
    else x[ i ] := intofprob( currsearchparam[ i ] );
 end;

except
 exit
end;
result := true;
end;


function SearchParamTable2Arr( var x : Tvariantdynarray ) : boolean;
var i, j, ifirst, ilast :integer;
begin
result := false;
try

 finalize( x );

 with dm.BaseTable do
 if fieldcount > 0 then
 begin

   GetFieldNames( basetablefieldnames );


   ifirst := basetablefieldnames.IndexOf( 'minoccs' );
   ilast  := basetablefieldnames.IndexOf( 'Pacer' );

   //setlength( x, ilast - ifirst + 1 );

   for i := ifirst to ilast do
    if not AddVariant(  x, fields[ i ].Value ) then exit;

   // x[ i - ifirst ] := fields[ i ].Value;

   if fieldbyname('source').AsString <> '' then
     percentkept := strtoint( fieldbyname('source').AsString );

 end;
except
 showmessage('SearchParamTable2Arr exception');
 exit
end;
result := true;
end;

function SearchParamArr2AllRows( x : Tvariantdynarray ) : boolean;
var i, j, ifirst, ilast :integer; bm : tbookmark;
begin
result := false;
try

 ifirst := basetablefieldnames.IndexOf( 'minoccs' );

 if length( x ) < 0 then exit;

 with dm.BaseTable do
 begin

  if isempty then exit;

  try

    bm := getbookmark;

    disablecontrols;

    first;
    while not eof do
    begin

        edit;
        for i := 0 to high( x ) do
          fields[ ifirst + i ].Value := x[ i ] ;

        if fieldbyname('source').AsString <> '' then
          fieldbyname('source').AsString := inttostr( percentkept );

      next;
     end;


  finally
   if state in [dsedit] then
   begin
     post;
     edit;
   end;
   gotobookmark( bm );
   EnableControls;
  end;
 end;

except
 exit
end;
result := true;
end;

function SearchParamArr2Table( x : Tvariantdynarray ) : boolean;
var i, j, ifirst, ilast :integer;
begin
result := false;
try

 ifirst := basetablefieldnames.IndexOf( 'minoccs' );

 if length( x ) < 1 then exit;

 with dm.BaseTable do
 begin

   try

      disablecontrols;

       edit;
       for i := 0 to high( x ) do
         fieldbyname( searchparamnames[ i ] ).Value := x[ i ] ;

       fieldbyname('source').AsString := inttostr( percentkept );

    finally
      if state in [dsedit] then post;
      edit;
      enablecontrols;
    end;

 end;
except
 exit
end;
result := true;
end;

function DefaultSearchParam2Table : boolean;
begin
result := false;
try

 if not SearchParamArr2Table( defaultsearchparamarr ) then exit;


 with dm.BaseTable do
 begin

   try

      disablecontrols;

       edit;

       fieldbyname('source').AsString := inttostr( 100 );

    finally
      if state in [dsedit] then post;
      edit;
      enablecontrols;
    end;

 end;
except
 exit
end;
result := true;
if not result then
begin
  showmessage('DefaultSearchParam2Table: Concatenation error, periods <> 1; periods = ' + inttostr( getnperiods ) );
  exit;
end;
end;



initialization

{ if not DefaultSearchParameters2Arr then
  showmessage('Error intializing default search parameters'); }

     searchparamnames := vararrayof([ 'MinOccs', 'MinSamples', 'SignLevel',
        'Maxlevels', 'LumpFactor', 'PBestimate', 'FARR', 'FastFreeLi',
        'ExclFreqET', 'SimFilter', 'MinDistance', 'MaxDistance', 'BurstDetection',
        'packetsigncrit', 'RandomRuns', 'RandomType',
        'StatMinOccs', 'PercentOfET',
        'Packetbasetype', 'Associatetype', 'Packetminoccs', 'Packetbasemaxoccs',
        'Univariate', 'BurstMinOccs', 'HasBurstComponent', 'Pacer' ]);

     defaultsearchparamarr := vararrayof([ cminimumab, cOFFminsamples, csignlevel,
        cOFFmaxlevels, cOFFLumpfactor, cDensEstimType, cOFFfarr, cFastSlowLimit,
        cOFFExclFreqET, cOFFsimfilter, cOFFmindistance, cOFFmaxdistance, cOFFburstdetection,
        cOFFpacketsigncrit, cOFFRandomRuns, cOFFRandomType,
        cOFFstatminoccs, coffpercentofet,
        coffPacketbasetype, coffAssociatetype, coffPacketminoccs, coffPacketbasemaxoccs,
        coffUnivariate, coffBurstMinOccs, coffHasBurstComponent, coffpacer ] );


finalization


end.

