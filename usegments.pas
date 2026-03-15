unit usegments;

interface

uses utypes;

type

Tsegmentdescriptor = record
 str0 : string;
 start, stop : integer;
 str1, str2 : string;
 perbegin, perend : integer;
end;

//function GetSegments( fname : string ): boolean;
function SegmentsFileToDescriptarr( filnam : string ) : boolean ;
//function Segments2DegreeDoubleser : boolean;
function Segments2Doubleser : boolean;

var
    descriptarr : array of Tsegmentdescriptor;
    doubleser : TdynIntPairs;
    fulllength : integer;

    circlepatdoubleser: TdynIntPairs;
    occpoints, mycolors : array of integer;

implementation
uses uobspertools, SysUtils, classes, ustringlist;

function Segments2Doubleser : boolean;
var i : integer;
begin
result := false;
  if not assigned( descriptarr ) then exit;
  setlength( doubleser, high( descriptarr )+1  );
  for i := 0 to high( descriptarr ) do
  begin
   doubleser[ i, 1 ] := descriptarr[ i ].start;
   doubleser[ i, 2 ] := descriptarr[ i ].stop;
  end;
result := true;  
end;

function Segments2DegreeDoubleser : boolean;
var i : integer;
begin
result := false;
  if not assigned( descriptarr ) then exit;
  setlength( doubleser, high( descriptarr )+1  );
  for i := 0 to high( descriptarr ) do
  with descriptarr[ i ] do
  begin
   doubleser[ i, 1 ] := round( 360 * ( start / perend ));
   doubleser[ i, 2 ] := round( 360 * ( stop  / perend  ));
  end;
result := true;  
end;

{function GetSegments( fname : string ): boolean;
begin
 result := false;
 fname := changefileext( fname, '.seg' );
 if not fileexists( fname ) then exit;
 finalize( descriptarr );
 result := SegmentsFileToDescriptarr( fname );
end;}

function SegmentsFileToDescriptarr( filnam : string ) : boolean ;
var i : integer; list, qlist : tstringlist;
begin
result := false;

  if not fileexists( changefileext( filnam, '.seg') ) then exit;
  list := tstringlist.create;
  list.LoadFromFile( changefileext( filnam, '.seg') );
  
  qlist := tstringlist.create;

  setlength( descriptarr, list.Count );

  with list do
  for i := 0 to count-1 do
  if trim( list[i] ) <> '' then
  begin
   // extracttokenss( list[ i ], ' ', '"', false, qlist );
   string2list( list[ i ], ' ', qlist, false ); // Berlin
   with descriptarr[ i ] do
   if qlist.count >= 3 then
   begin
    str0  := qlist[3];
    perbegin := getPeriodStart(1);
    perend   := getPeriodEnd( GetNPeriods ) - perbegin;
    start := strtoint( trim(qlist[1]) ) - perbegin;
    stop  := strtoint( trim(qlist[2]) ) - perbegin;
    perbegin := 0;
    if qlist.count >= 3 then str1  := qlist[3];
    if qlist.count >= 4 then str2  := qlist[4];
   end;
  end;

  freeandnil( qlist );
  freeandnil( list );

result := true;
end;

end.
