unit ufile2doublearr;

interface

uses udaddmhs, types, classes, sysutils, utypes, uobsperiods;

type

Trdtdata = array of trdtrec;

function UpdateCategoryTable( orglist : tstrings; var list : tstringlist ) : boolean;

function FloatFile2FileLarr( filename, delim : string; crit : double; standardizesample : boolean ) : boolean;

function delimfile2doublearr( filename, delim : string; var A : Tdoubledyndynarr; var varlist : tstringlist ) : boolean;

function FloatTable2MTP( varlist : tstrings; var A : Tdoubledyndynarr;
                           var B : tmpp; crit : double; labels, vvt : tstrings;
                           standardizebysample : boolean  ) : boolean;

function RemoveFirstColumn( var A : Tdoubledyndynarr ) : boolean;

function StandardizeArray( x : tdoubledynarray): boolean;

function StandardizeFloatMatrix( var A : Tdoubledyndynarr; stantype : byte  ) : boolean;

function Standard2OverUnderNeither( var A : Tdoubledyndynarr; crit : double ) : boolean;

function OverUnderNeither2BegEnd( A : Tdoubledyndynarr; crit : double; posi : tintegerdynarray; var B : tmpp; labels : tstrings ) : boolean;

function Varlist2Eventtypeslist( orglist, eventtypes : tstrings) : boolean;

function Varlist2vvtlist( varlist, vvtlist : tstrings) : boolean;

function B2List( labels : tstrings; B : tmpp; list : tstrings; delim : string ): boolean;

Function IsIntegerColumn( A : Tdoubledyndynarr; colno : integer ) : boolean;

//Function HasNegativeValues( x : tintegerdynarray ) : boolean;

Function NegativeValues2Positive( x : tintegerdynarray ) : boolean;

Function HasSampleMarkers( A : Tdoubledyndynarr ) : boolean;

function GetSamples( A : Tdoubledyndynarr ): boolean;

function MPP2IntStrArr( MPP : tmpp; var data : TDynIntStrArr): boolean;

function IntStrData2FileArr( datanam : string; data : TDynIntStrArr  ): boolean;

var

  xA : Tdoubledyndynarr;

  xvarnamelist : tstringlist;

  xB : tmpp;

  xpositions : tintegerdynarray;

  intstrdata : TDynIntStrArr;

  xdatanam : string;

implementation
uses ustats, uobspertools, uvariables, ustringlist, db, udatamodule,
udstring, urdt, udynsort,  math, dialogs, umhs,
urawdata, udynlists, udynsertools, uio24, umpptools;

function AddPeriods2IntstrArr( var data : TDynIntStrArr ) : boolean ;
var i, j : integer;
begin
result := false;

try

 if not assigned( data ) then exit;

 if getnperiods < 1 then exit;

 for i := 1 to getnperiods do
  for j := 1 to 2 do
  begin
    setlength( data, length( data ) + 1 );
    with data[ high( data ) ] do
    begin
        x  := getPeriodStartOrEnd( i, j );
        if j = 1 then str := '  :'
                 else str := '&';
    end;
  end;

except
 exit;
end;

result := true;
end;

function MPP2IntStrArr( MPP : tmpp; var data : TDynIntStrArr ): boolean;
var i, j, w, k : integer;
begin
result := false;
try

 finalize( data );

 if not assigned( MPP ) then exit;

 for i := 0 to high( MPP ) do
  for j := 0 to high( MPP[ i ] ) do
  begin
   setlength( data, length( data ) + 1 );
   with data[ high( data ) ] do
   begin
     x := round( mpp[ i, j ]  );
     str := ' ' + EventTypeList[ i ];
   end;
 end;

 if not AddPeriods2IntStrArr( data ) then exit;

 if not SorTIntStrDynArray( data, 0, false ) then exit;

 if not IntStrData2FileArr( xdatanam, data ) then exit;

except
 showmessage( 'Error in MPP2IntStrArr' );
 exit
end;
result := true;
end;

(*
function VVTlist2VVTtable( list : tstringlist ) : boolean;
var i, j : integer;
begin
result := false;

try

 with dm.vvt do
 begin
  close;
  databasename := getcurrentdir;
  tablename    := 'vvt';
  if exists then deletetable;

  with fielddefs do
  begin
   clear;
   add('Actor',     ftstring, 32, false );
   add('b_e',       ftstring, 16, false );
   add('hilo',      ftstring, 32, false );
   add('Behaviors', ftstring, 64, false );
  end;

  createtable;
  open;
  for i := 0 to list.count do
  begin
   append;
   post;
  end;

  j := -1;
  for i := 0 to list.count-1 do
  if list[i] <> '' then
  begin
     if (list[ i ][1] <> ' ') then
     begin
       inc( j );
       if j > 3 then
       begin
        result := true;
        exit;
       end;
       recno := 1
     end;
     if list[ i ][1] = ' ' then
     begin
       edit;
       fields[ j ].Value := trim( list[i] );
       post;
       recno := recno +1;
     end;
   end;
 end;

except
 exit;
end;

result := true;
end;
*)

function FloatFile2FileLarr( filename, delim : string; crit : double; standardizesample : boolean ) : boolean;
var vvtlist : tstringlist;
begin
result := false;
vvtlist := nil;
try

 if not delimfile2doublearr( filename, delim, xA, xvarnamelist ) then exit;

 xdatanam := extractfilename( filename );
 if pos('.', xdatanam ) > 0
  then delete( xdatanam, pos('.', xdatanam ), 999 );

 if assigned( vmhs ) then freeandnil( vmhs );
 vmhs := tmhs.create;


 if not FloatTable2MTP( xvarnamelist, xA, xB, crit, EventTypeList, vvtlist, standardizesample )
  then exit;

 //vvtlist.SaveToFile( 'vvt.vvt' ); 

 if not MPP2IntStrArr( xB, intstrdata )
  then exit;

 // here store in largearray

except
 exit
end;
result := true;
end;


function IntStrData2FileArr( datanam : string; data : TDynIntStrArr  ): boolean;
var i : integer;
begin
result := false;

  finalize( filedynrdt );
  //filelarr := TSt...LArray.Create( length( data ), sizeof( ARec ));
  setlength( filedynrdt, length( data ));

  for i := 0 to high( data ) do
  with filedynrdt[ i ] do
  begin
     dataname := datanam;
     tim   := data[ i ].x;
     Event := data[ i ].str;
  end;

result := true;
end;


function delimfile2doublearr( filename, delim : string; var A : Tdoubledyndynarr; var varlist : tstringlist ) : boolean;
var i, j, nlines, nn : integer; filelist, rowlist : tstringlist; s : string;
begin

result := false;

try

  filelist := tstringlist.create;

  filelist.LoadFromFile(filename);

  if filelist.count = 0 then exit;

  s := filelist[0];

  filelist.Delete(0);

  if not myextracttokens( s, delim, varlist ) then exit;

  //extracttokenss( s, delim, '"', true, varlist );

  nlines := 0;
  for i := 0 to filelist.count-1 do
   if length( filelist[ i ] ) > 0 then inc( nlines );

  finalize( A );
  setlength( A, varlist.count, nlines);

  rowlist := tstringlist.Create;
  nlines := 0;
  for i := 0 to filelist.count-1 do
  if length( filelist[i] )> 0 then
  begin
   myextracttokens( filelist[ i ], delim, rowlist );
   for j := 0 to rowlist.count-1 do
   begin
    A[ j, nlines ] := strtofloat( rowlist[ j ] );
   end;
   inc( nlines );
  end;

except
 exit;
end;

result := true;

end;

function RemoveFirstColumn( var A : Tdoubledyndynarr ) : boolean;
var i, j : integer;
begin
result := false;
try

 for i := 0 to high( A )-1 do
 begin
  for j := 0 to high( A[ i ] ) do
    A[ i, j ] := A[ i+1, j ];
 end;   

 setlength( A, length( A ) -1 );

except
 exit
end;
result := true;
end;

function StandardizeArray( x : tdoubledynarray): boolean;
var i : integer; Mean, Std: extended;
begin
result := false;

if not assigned( x ) then exit;
if length( x ) < 2 then exit;

myMeanAndStdDev( x, Mean, std  );
if std = 0 then exit;

for i := 0 to high( x ) do
 x[ i ] := ( x[ i ] - mean ) / std;

result := true;
end;


function StandardizeFloatMatrix( var A : Tdoubledyndynarr; stantype : byte ) : boolean;
var i, j : integer;
Mean, Std, xx : extended;
begin
result := false;
xx := 0;
try

 for i := 0 to high( A ) do
  if length( A[ i ] ) > 1 then
  begin
   myMeanAndStdDev( A[ i ], Mean, std  );
   if stantype = 0 then xx := mean;
  // if stantype = 1 then xx := median( A[ i ] );
   for j := 0 to high( A[ i ] ) do
   if std <> 0
    then A[ i, j ] := ( A[ i, j ] - xx ) / std
    else A[ i, j ] := -maxdouble;
  end;
except
 exit
end;
result := true;
end;

function StandardizeByFirstVar( var A : Tdoubledyndynarr ) : boolean;
var i, j, k, sampleno : integer; x : tdoubledynarray;
Mean, Std: extended;
begin
result := false;
try

 finalize( x );
 sampleno := round( A[ 0, 0 ] );

 for i := 1 to high( A ) do
 begin

  finalize( x );

  for j := 0 to high( A[i] ) do
  begin

   adddouble( x, A[ i, j ] );

   if ( A[ 0, j ] <> sampleno ) or ( j = high( A[ i ] )) then
   begin

    myMeanAndStdDev( x, Mean, std  );

    for k := 0 to high( A[ i ] ) do
     if A[ 0, k ] = sampleno
      then A[ i, k ] := ( A[ i, k ] - mean ) / std;

    sampleno := round( A[ 0, j ] );

   end;   
  end;
 end;
except
 exit
end;
result := true;
end;

function B2List( labels : tstrings; B : tmpp; list : tstrings; delim : string ): boolean;
var i, j : integer; s : string;
begin
result := false;

try
 list.Clear;
 for i := 0 to high( B ) do
 if length( B[ i ] ) > 0 then
 begin
  s := '';
  for j := 0 to high( B[ i ] ) do
  begin
    s := s + delim + inttostr( B[ i, j ] );
  end;
  if s <> '' then
  begin
   if s[1] = delim then delete( s, 1, 1 );
  end;
  list.add( labels[ i ] );
  list.add( s );
 end;
except
 exit;
end;

result := true;
end;

Function IsIntegerColumn( A : Tdoubledyndynarr; colno : integer ) : boolean;
var i : integer;
begin
result := false;
try

 for i := 0 to high( A[ colno ] ) do
   if A[ colno, i ] <> int( A[ colno, i ] ) then exit;

except
 exit
end;

result := true;
end;

Function HasSampleMarkers( A : Tdoubledyndynarr ) : boolean;
var i : integer;
begin
result := true;
try

 for i := 0 to high( A[ 0 ] ) do
   if ( A[ 0, i ] = -1 ) or ( A[ 0, i ] = -2 ) then exit;

except
 result := false;
 exit
end;

result := true;
end;

{Function HasNegativeValues( x : tintegerdynarray ) : boolean;
var i : integer;
begin
result := true;
try

 for i := 0 to high( x ) do
   if x[ i ] < 0 then exit;

except
 result := false;
 exit
end;

result := false;
end;}

Function NegativeValues2Positive( x : tintegerdynarray ) : boolean;
var i : integer;
begin
result := false;
try

 for i := 0 to high( x ) do
   if x[ i ] < 0 then x[ i ] := - x[ i ];

except
 exit
end;

result := true;
end;


function GetSamples( A : Tdoubledyndynarr ): boolean;
var i, sampleno : integer;
// Assumes that positions array has been filled
begin
result := false;
try

 InitPeriods;
 sampleno := round( A[ 1, 0 ] - 99 );

 for i := 0 to high( A[1] ) do
 begin

   if A[ 1, i ] <> sampleno then
   begin

    sampleno := round( A[ 1, i ] );

    if GetNPeriods > 0 then
    begin
     SetPeriodEnd( GetNPeriods, round( A[ 0, i -1 ] ) );
    end;

    AddNewPeriod( 0, 0 );
    SetPeriodStart( GetNPeriods, round( A[ 0, i ] ) );

   end;
   
 end;

 SetPeriodEnd( GetNPeriods, round( A[ 0, high( A[0] ) ]));
 
except
 showmessage('Error getting sample/period limits');
 exit
end;   
result := true;
end;


function  FloatTable2MTP( varlist : tstrings; var A : Tdoubledyndynarr;
                           var B : tmpp; crit : double; labels, vvt : tstrings;
                           standardizebysample : boolean  ) : boolean;
var i: integer; var positions : Tintegerdynarray;
begin
result := false;
try

 finalize( positions );
 setlength( positions, length( A[ 0 ] ));

 if varlist.indexof( 'Time' ) = 1 then
 begin

  for i := 0 to high( A[0] ) do
   positions[ i ] := round( A[ 0, i ] );

  if not RemoveFirstColumn( A ) then exit;
  varlist.Delete(0)
 end
 else for i := 0 to high( A[0] ) do positions[ i ] := i;   

 // standardization: 
 if varlist.indexof( 'Sample' ) = 1 then
 begin

   GetSamples( A );

   if standardizebysample then
   begin
    if not standardizebyfirstvar( A ) then exit;
   end;

   if not RemoveFirstColumn( A ) then exit;
   varlist.Delete(0);

 end
 else
 begin
    AddNewPeriod( 0, 0 );
    SetPeriodStart( 1, round( positions[ 0 ] ) );
    SetPeriodEnd(   1, round( positions[ high( positions ) ] ) );
 end;

 if not StandardizeFloatMatrix( A, 1 ) then exit; // 0=mean, 1=median

 if not Standard2OverUnderNeither( A, crit ) then exit;

 if not OverUnderNeither2BegEnd( A, crit, positions, B, labels ) then exit;

 ReplaceCharInList( varlist, '_', ',', true ) ;

 if not Varlist2Eventtypeslist( varlist, labels ) then exit;

// if not Varlist2Vvtlist( varlist, vvt ) then exit;

except
 exit;
end;
result := true;
end;

function Standard2OverUnderNeither( var A : Tdoubledyndynarr; crit : double ) : boolean;
var i, j : integer; 
begin
result := false;

try

 for i := 0 to high( A ) do
  if length( A[ i ] ) > 1 then
  begin
   for j := 0 to high( A[ i ] ) do
   begin
     if A[ i, j ] > crit then A[ i, j ] :=  1;
     if A[ i, j ] < -crit then A[ i, j ] := -1;
     if abs( A[ i, j ] ) <> 1 then A[ i, j ] := 0;
   end;  
  end;
except
 exit
end;
result := true;
end;


function Varlist2Eventtypeslist( orglist, eventtypes : tstrings ) : boolean;
var i : integer;
begin
result := false;

if not assigned( orglist ) then exit;
if orglist.count < 1 then exit;

try

 eventtypes.clear;
 with eventtypes do
 for i := 0 to orglist.Count-1 do
 begin
   add( orglist[ i ] + ',b,plus' );
   add( orglist[ i ] + ',e,plus' );
   add( orglist[ i ] + ',b,minus' );
   add( orglist[ i ] + ',e,minus' );
 end;

except
 exit
end;

result := true;
end;


function Varlist2Vvtlist( varlist, vvtlist : tstrings ) : boolean;
var i : integer;
begin
result := false;

try

 if not assigned( vvtlist ) then exit;

 with vvtlist do
 begin
  add('Actor' );
  add(' ' );
  add( 'b_e');
  add('b');
  add('e');
  add('underover');
 end;

 for i := 0 to varlist.Count-1 do
 begin
   vvtlist.add( varlist[ i ] );
 end;

except
 exit
end;

result := true;
end;


function UpDateCategoryTable( orglist : tstrings; var list : tstringlist ) : boolean;
var i : integer;
begin
result := false;

 if not assigned( orglist ) then exit;
 if orglist.count < 1 then exit;

list := tstringlist.Create;

try

 list.add( 'Actor' );

 list.Add( 'b_e' );
 list.Add( ' b' );
 list.add( ' e' );

 list.Add('HiLo');
 list.add(' over');
 list.Add(' under');

 list.Add('Behaviors');

 with list do
 for i := 0 to orglist.Count-1 do
   add( ' ' + orglist[ i ] ) ;   

except
 exit
end;

result := true;
end;

function OverUnderNeither2BegEnd( A : Tdoubledyndynarr; crit : double; posi : tintegerdynarray; var B : tmpp; labels : tstrings ) : boolean;
var i, j, v : integer; on_under, on_over : boolean;
begin
result := false;

// 1 = beg over
// 2 = beg under
// 3 = end over
// 4 = end under

//Now prepare the event point series matrix:

finalize( B );

setlength( B, length( A ) * 4 );

try

 for i := 0 to high( A ) do
  if length( A[ i ] ) > 1 then
  begin

   on_under := false;
   on_over  := false;

   for j := 0 to high( A[ i ] ) do
   begin

    if j > 0 then
    begin

     v := round( A[ i, j ] );

     if ( v <> 1 ) and on_over        then
     begin
      AddInt( B[ ( i * 4 ) + 1 ], posi[ j-1 ] );
      on_over := false;
     end;

     if ( v <> -1 ) and on_under       then
     begin
      AddInt( B[ ( i * 4 ) + 3 ], posi[ j-1 ] );
      on_under := false;
     end;

     if ( v = 1 ) and (not on_over)  then
     begin
      AddInt( B[ ( i * 4 ) + 0 ], posi[ j ] ); // over begins
      on_over  := true;
     end;    

     if ( v = -1 ) and (not on_under) then
     begin
      AddInt( B[ ( i * 4 ) + 2 ], posi[ j ] );
      on_under := true;
     end;

    end;

   end;
  end;
except
 exit
end;
result := true;
end;



end.
