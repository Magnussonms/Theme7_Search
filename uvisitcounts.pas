unit uvisitcounts;
// independent

interface

uses types, utypes, grids, StdCtrls, Classes,
vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart, graphics,
ustringgrid;

type

TvisitRec = record

  Noccs : integer;

  NasNode,     NasFirst,        NasInner,         NasLast       : integer;

  rAsNode,     rAsFirst,        rAsInner,         rAsLast       : double;

               rFiNode,         rInNode,          rLaNode       : double;

               First_p,         Inner_p,          Last_p        : extended;
               FI_p,            In_p,             La_p          : extended;

  e_poses, e_freqposes                                          : array[ 0..3 ] of integer;

  NPasses,     NFirstPasses,    NInnerPasses,     NLastPasses   : integer;

  ProbPass,    PFirstPass,      PInnerPass,       PLastPass     : extended;

  GridIndex : integer;

end;

TETvisits = class

  constructor Create;
  destructor Destroy; override;

  function CreateEToccDir : boolean ;
  function UpPrimEToccdir: boolean;

//  function AbsTab2IndexTab( id : integer ) : boolean;

//  function PatUpIndexTabs( IDx : longint ) : boolean;
//  procedure PatOneOccIndexes( r : branch; first, last : longint; ut : boolean; var elepos :longint);

//  function GetNVisits( id : integer ) : integer;
  function GetOccsInPatsAFIL( id : integer; kind : byte ) : integer;
//  function GetEtVisitRatio( id : integer; kind : byte  ) : double;

  function GetPassesAFIL( id : integer; kind : byte ) : integer;

  function VisitPassInfo2ETVisitsRecArr : boolean;

  function  GetTotVisits( kind : byte ) : integer;
  function  GetTotVisitRatio( kind : byte ) : double;

  function  ETrAsNode( id : integer; kind : byte  ) : double;
  procedure Etvisits2StringGrid( sg : TStringGrid );
  function Etvisits2DBtable : boolean;

  function GetInclusiveness( var typesin, procenttypesin, pointsin, procentpointsin : integer ) : boolean;

  //-----------------------------------------------------
  function GetAveragePosProb( kind : byte ) : double;
  function GetpOfObserved( trialsraw : boolean; i : integer; kind : byte; psuccess : single  ): extended;
  function UpAllpOfPos( trialsraw : boolean; kind : byte ): boolean;

  function EsInPatPositions : boolean;

  function NewGetAveragePosProb( kind : byte ) : double;
  function GetEventTypeGridIndices : boolean;
  function UpGridNrawOccs : boolean;
  function GetGridTotOccs : integer;
  function GridOk : boolean;
  function CountSequence( id : integer ) : boolean;
  function ETcountsToGridCounts : boolean ;
  procedure Counts( sg : tstringgrid );
  function GetIdNodeSequence( id : integer; var GridSequence : TIntegerDynArray ) : boolean;
  function GetIdGridSequence( id : integer; var points : tpoints ) : boolean;
  procedure Sequence2list( id : integer; list : Tstrings ) ;

  function RawSeries2ChartSeries( y, id : integer; kind : byte; var chart : tchart; serno : integer; var ntot, Inpats : integer ) : boolean;


  private

   OccInPatsArr, OccAsFirst, OccAsInner, OccAsLast : Tintegerdynarray;

   dirarr : Tintegerdynarray;

   sumoccs : integer;

   xtermlist, xxlist,   buf : Tptermlist;

  public

   ETVisitsRecArr : array of TvisitRec;

   GridTotOccs : integer;

end;

// Functions:

procedure ShowVisits( sg : TStringGrid );
procedure PrepPathgraphs;
function  GetGraphTheoryMEasures: boolean;

var vETvisits : TETvisits;

implementation
uses math, urawdata, umhstools, umpmtfunctions, ubpfunctions,
uvarioustools, utruth, uvariables, udynpattools,
usertools, udistandtest, ubintest2011, uthegrid, idglobal, dialogs, SysUtils, umhs,
udatamodule, Data.DB;

constructor TETvisits.Create;
begin
 inherited create;

 new( xtermlist );

 new( xxlist );

 new( buf );

 {if assigned( vtsp ) then} setlength( ETVisitsRecArr, Nprim );

 finalize( OccInPatsArr );
 finalize( OccAsFirst );
 finalize( OccAsInner );
 finalize( OccAsLast  );
 finalize( dirarr );

end;

destructor TETvisits.Destroy;
begin
 inherited destroy;

 try
  if assigned( xtermlist ) then dispose( xtermlist );
  if assigned( buf )       then dispose( buf );
  if assigned( xxlist )    then dispose( xxlist );
  xtermlist := nil;
  buf       := nil;
  xxlist    := nil;
 except
    exit;
  end;

 if assigned( ETVisitsRecArr ) then finalize( ETVisitsRecArr );  

 try
  if assigned( OccInPatsArr )   then finalize( OccInPatsArr );
  if assigned( OccAsFirst )     then finalize( OccAsFirst );
  if assigned( OccAsInner )     then finalize( OccAsInner );
  if assigned( OccAsLast )      then finalize( OccAsLast );
  if assigned( dirarr )         then  finalize( dirarr );

 except
  exit;
 end;
 
end;


procedure ShowVisits( sg : TStringGrid );
begin
try

   if assigned( vETvisits )
    then freeandnil( vetvisits );

   try
    vETvisits := Tetvisits.create;
    except
     showmessage('Error creating ETvisits');
     exit;
    end;

   if vETvisits.CreateEToccDir then
   begin
    vETvisits.Etvisits2StringGrid( sg );
    if not vETvisits.Etvisits2DBtable then exit;
   end;

except
 Showmessage( 'Error in ShowVisits' );
end;
end;

function GetGraphTheoryMEasures: boolean;
var ok : boolean; typesin, procenttypesin, pointsin, procentpointsin : integer ;
begin
result := false;
ok := false;
try
  try

    if assigned( vETvisits ) then freeandnil( vETvisits );
    vETvisits := TETvisits.create;
    if vETvisits.CreateEToccDir then
    ok := vETvisits.GetInclusiveness( typesin, procenttypesin, pointsin, procentpointsin );
    freeandnil( vETvisits );
    if ok then
    begin
     dm.basetable.FieldByName('TypeInclusiveness').AsInteger  := procenttypesin;
     dm.basetable.FieldByName('PointInclusiveness').AsInteger := procentpointsin;
    end;
  finally

  end;
except
 exit;
end;
result := true;
end;



procedure PrepPathgraphs;
begin
GetSelectedPats;
if nselected < 1 then exit;
if assigned( vETvisits ) then freeandnil( vETvisits );
vETvisits := TETvisits.create;
if not vETvisits.GridOk then
begin
  freeandnil( vthegridclass );
  freeandnil( vETvisits );
  showmessage( 'Error in gridfile: gridfile.nxy');
 end;
end;

(*
  function TETvisits.AbsTab2IndexTab( id : integer ) : boolean;
  var i, j : integer; Termlist : tintegerdynarray;
  begin
  result := false;

  try

   if not GetTerminalIds( bp[id], Termlist  ) then exit;

   finalize( dynterminalindices );
   setlength( dynterminalindices, length( dynterms ), length( dynterms[0] ));
   for i := 0 to high( dynterms ) do
    for j := 0 to high( dynterms[0] ) do
    begin
     dynterminalindices[ i, j ] := IndexInSeries22( bp[ Termlist[j]]^.b_ser, dynterms[ i, j ] );
    end;

    finalize( termlist );

  except
   exit
  end;

  result := true;
  end;

*)

function TETvisits.GridOk : boolean;
begin
result := false;
if not fileexists( 'gridfile.nxy' ) then exit;

if not GetEventTypeGridIndices then exit;

//if not UpGridNrawOccs then exit;

result := true;
end;

function TETvisits.CountSequence( id : integer ) : boolean;
var i, nx, idx : integer;
begin
result := false;
GetSelectedPats;
if nselected < 1 then exit;

with vthegridclass do
begin
  nx := 0;
  try
   GetTermList( bp[ id ], xtermlist, nx ) ;
   except
    exit;
   end; 

  if nx > 0 then
  for i := 1 to nx do
  begin

   idx := xtermlist[ i ];

   inc( thegrid[ ETVisitsRecArr[ idx - 1 ].gridindex ].NasPatNodes, nofnode( idx ) );

   if i = 1 then
     inc( thegrid[ ETVisitsRecArr[ idx - 1 ].gridindex ].NasPatOrig, nofnode( idx ) );

   if i = nx then
     inc( thegrid[ ETVisitsRecArr[ idx - 1 ].gridindex ].NasPatDest, nofnode( idx ) );

   with thegrid[ ETVisitsRecArr[ idx - 1 ].gridindex ] do NasPatInner := NasPatNodes - ( NasPatOrig + NasPatDest );
   
  end;

end;

result := true;

end;


function TETvisits.ETcountsToGridCounts : boolean ;
var i : integer;
begin
 result := false;

 if not assigned( vetvisits ) then exit;
 if not assigned( vthegridclass )   then exit;

 try
  vthegridclass.InitTheGridCounts;
 except
  exit;
 end;

 if not assigned( vETvisits ) then vETvisits := Tetvisits.create;
 if not vETvisits.CreateEToccDir then
 begin
   Showmessage( 'Error creating ETvisits' );
   exit;
 end;

 try
  with vetvisits, vthegridclass do
  for i := 0 to nprim-1 do
  with ETVisitsRecArr[ i ] do
  begin
    inc( thegrid[ gridindex ].NrawOccs, nofnode(i+1));
    inc( thegrid[ gridindex ].NasPatNodes, NasNode );
    inc( thegrid[ gridindex ].NasPatOrig,  NasFirst );
    inc( thegrid[ gridindex ].NasPatDest,  NasLast );
  end;
 except
  exit;
 end;

 try
   with vETvisits, vthegridclass do
   begin
    GridTotOccs := GetGridTotOccs;
    for i := 0 to high( thegrid ) do
    with thegrid[ i ] do rawprob := Nrawoccs / gridtotoccs;
   end;
  except
   exit;
  end;  

 result := vthegridclass.NewGetVisitProbs;
end;


function TETvisits.GetGridTotOccs : integer;
var i, tot : integer;
begin
result := -1;
tot := 0;
if assigned( vthegridclass ) then
begin
 try
  with vthegridclass do
  for i := 0 to high( thegrid ) do
  with thegrid[i] do
  begin
    inc( tot, NrawOccs );
  end;
 except
  exit;
 end;
 result := tot
end;
end;

function TETvisits.UpGridNrawOccs : boolean;
var i : integer;
begin
result := false;
if not assigned( vETvisits.ETVisitsRecArr ) then exit;
if not assigned( vthegridclass ) then exit;

vthegridclass.InitTheGridCounts;

with vETvisits, vthegridclass do
 for i := 0 to nprim-1 do
   thegrid[ ETVisitsRecArr[ i ].GridIndex ].NrawOccs := 0;

with vETvisits, vthegridclass do
 for i := 0 to nprim-1 do
   inc( thegrid[ ETVisitsRecArr[ i ].GridIndex ].NrawOccs, nofnode( i+1 ) );

GridTotOccs := GetGridTotOccs;
with vthegridclass do

for i := 0 to high( thegrid ) do
 if gridtotoccs <> 0 then
  with thegrid[ i ] do rawprob := Nrawoccs / gridtotoccs;

result := true;

end;

function TETvisits.Etvisits2DBtable : boolean;
var i : integer; TableNameValue: string;
begin
result := false;
try
 with dm.ETvisitsTable do
 begin
  Close;
  Connection := dm.FDConnection1;
  TableNameValue := 'etvisitstable';
  TableName := TableNameValue;

  dm.FDConnection1.ExecSQL('DROP TABLE IF EXISTS ' + TableNameValue);

  FieldDefs.Clear;
  IndexDefs.Clear;

  FieldDefs.Add('EventType', ftString, 128, False);
  FieldDefs.Add('N', ftInteger, 0, False);
  FieldDefs.Add('AsNODE', ftInteger, 0, False);
  FieldDefs.Add('AsFirst', ftInteger, 0, False);
  FieldDefs.Add('AsInner', ftInteger, 0, False);
  FieldDefs.Add('AsLast', ftInteger, 0, False);

  FieldDefs.Add('R_NODE', ftFloat, 0, False);
  FieldDefs.Add('R_First', ftFloat, 0, False);
  FieldDefs.Add('R_Inner', ftFloat, 0, False);
  FieldDefs.Add('R_Last', ftFloat, 0, False);

  FieldDefs.Add('First_p', ftFloat, 0, False);
  FieldDefs.Add('Inner_p', ftFloat, 0, False);
  FieldDefs.Add('Last_p', ftFloat, 0, False);

  FieldDefs.Add('R_Fi', ftFloat, 0, False);
  FieldDefs.Add('R_In', ftFloat, 0, False);
  FieldDefs.Add('R_La', ftFloat, 0, False);

  FieldDefs.Add('Fi_p', ftFloat, 0, False);
  FieldDefs.Add('In_p', ftFloat, 0, False);
  FieldDefs.Add('La_p', ftFloat, 0, False);

  FieldDefs.Add('InPATS', ftInteger, 0, False);
  FieldDefs.Add('FirstPa', ftInteger, 0, False);
  FieldDefs.Add('InnerPa', ftInteger, 0, False);
  FieldDefs.Add('LastPa', ftInteger, 0, False);

  FieldDefs.Add('fInPATS', ftInteger, 0, False);
  FieldDefs.Add('fFirstPa', ftInteger, 0, False);
  FieldDefs.Add('fInnerPa', ftInteger, 0, False);
  FieldDefs.Add('fLastPa', ftInteger, 0, False);

  CreateTable;
  Open;

  for i := 0 to nprim-1 do
  with vetvisits.ETVisitsRecArr[ i ] do
  if Nasnode > 0 then
  begin
    Append;
    FieldByName('EventType').AsString := eventtypelist[i];
    FieldByName('N').AsInteger := nofnode( i + 1 );
    FieldByName('AsNODE').AsInteger := NasNode;
    FieldByName('AsFirst').AsInteger := NasFirst;
    FieldByName('AsInner').AsInteger := NasInner;
    FieldByName('AsLast').AsInteger := NasLast;

    FieldByName('R_NODE').AsFloat := rAsNode;
    FieldByName('R_First').AsFloat := rAsFirst;
    FieldByName('R_Inner').AsFloat := rAsInner;
    FieldByName('R_Last').AsFloat := rAsLast;

    FieldByName('First_p').AsFloat := first_p;
    FieldByName('Inner_p').AsFloat := inner_p;
    FieldByName('Last_p').AsFloat := last_p;

    FieldByName('R_Fi').AsFloat := rFiNode;
    FieldByName('R_In').AsFloat := rInNode;
    FieldByName('R_La').AsFloat := rLaNode;

    FieldByName('Fi_p').AsFloat := fi_p;
    FieldByName('In_p').AsFloat := in_p;
    FieldByName('La_p').AsFloat := la_p;

    FieldByName('InPATS').AsInteger := e_poses[ 0 ];
    FieldByName('FirstPa').AsInteger := e_poses[ 1 ];
    FieldByName('InnerPa').AsInteger := e_poses[ 2 ];
    FieldByName('LastPa').AsInteger := e_poses[ 3 ];

    FieldByName('fInPATS').AsInteger := e_freqposes[ 0 ];
    FieldByName('fFirstPa').AsInteger := e_freqposes[ 1 ];
    FieldByName('fInnerPa').AsInteger := e_freqposes[ 2 ];
    FieldByName('fLastPa').AsInteger := e_freqposes[ 3 ];

    Post;
  end;
 end;
except
 exit;
end;
result := true;
end;

procedure TETvisits.Etvisits2StringGrid( sg : TStringGrid );
var i, j, krow : integer; stars, s : string;
begin

with sg do
begin

  krow := 0;
  for i := 0 to nprim-1 do
  with vetvisits.ETVisitsRecArr[ i ] do
   if Nasnode > 0
    then inc( krow );

  colcount := 27;
  rowcount := krow+1;

  cells[ 0, 0 ] := 'Event Type';
  cells[ 1, 0 ] := 'N';
  cells[ 2, 0 ] := 'AsNODE';
  cells[ 3, 0 ] := 'AsFirst';
  cells[ 4, 0 ] := 'AsInner';
  cells[ 5, 0 ] := 'AsLast';

  cells[ 6, 0 ] := 'R_NODE';

  cells[ 7, 0 ] := 'R_First';
  cells[ 8, 0 ] := 'R_Inner';
  cells[ 9, 0 ] := 'R_Last';

  cells[ 10, 0 ] := 'First_p';
  cells[ 11, 0 ] := 'Inner_p';
  cells[ 12, 0 ] := 'Last_p';

  cells[ 13, 0 ] := 'R_Fi';
  cells[ 14, 0 ] := 'R_In';
  cells[ 15, 0 ] := 'R_La';

  cells[ 16, 0 ] := 'Fi_p';
  cells[ 17, 0 ] := 'In_p';
  cells[ 18, 0 ] := 'La_p';

  cells[ 19, 0 ] := 'InPATS';
  cells[ 20, 0 ] := 'FirstPa';
  cells[ 21, 0 ] := 'InnerPa';
  cells[ 22, 0 ] := 'LastPa';

  cells[ 23, 0 ] := 'fInPATS';
  cells[ 24, 0 ] := 'fFirstPa';
  cells[ 25, 0 ] := 'fInnerPa';
  cells[ 26, 0 ] := 'fLastPa';

  {cells[ 10, 0 ] := 'Passed';
  cells[ 11, 0 ] := 'PassFirst';
  cells[ 12, 0 ] := 'PassInner';
  cells[ 13, 0 ] := 'PassLast';

  cells[ 14, 0 ] := 'ProbPass';
  cells[ 15, 0 ] := 'ProbFirst';
  cells[ 16, 0 ] := 'ProbInner';
  cells[ 17, 0 ] := 'ProbLast';}

  j := -1;
  for i := 0 to nprim-1 do
  with vetvisits.ETVisitsRecArr[ i ] do
  if Nasnode > 0 then
  begin
    inc ( j );
    cells[ 0, j+1 ]  := eventtypelist[i];
    cells[ 1, j+1 ]  := inttostr( nofnode( i + 1 ) );
    cells[ 2, j+1 ]  := inttostr( NasNode );
    cells[ 3, j+1 ]  := inttostr( NasFirst );
    cells[ 4, j+1 ]  := inttostr( NasInner );
    cells[ 5, j+1 ]  := inttostr( NasLast );

    cells[ 6, j+1 ]  := floattostrf( rAsNode,  ffFixed,  7, 3 );

    cells[ 7, j+1 ]  := floattostrf( rAsFirst, ffFixed,  7, 3 );
    cells[ 8, j+1 ]  := floattostrf( rAsInner, ffFixed,  7, 3 );
    cells[ 9, j+1 ]  := floattostrf( rAsLast,  ffFixed,  7, 3 );

    cells[ 10, j+1 ] := floattostrf( fi_p,  ffFixed,  7, 3 );
    SgMarkSignificant( sg, fi_p, 10, j+1 );

    cells[ 11, j+1 ] := floattostrf( in_p,  ffFixed,  7, 3 );
    SgMarkSignificant( sg, in_p, 11, j+1 );

    cells[ 12, j+1 ] := floattostrf( la_p,   ffFixed,  7, 3 );
    SgMarkSignificant( sg, la_p, 12, j+1 );

    cells[ 13, j+1 ] := floattostrf( rFiNode,  ffFixed,  7, 3 );
    cells[ 14, j+1 ] := floattostrf( rInNode,  ffFixed,  7, 3 );
    cells[ 15, j+1 ] := floattostrf( rLaNode,  ffFixed,  7, 3 );

    cells[ 16, j+1 ] := floattostrf( first_p,  ffFixed,  7, 3 );
    SgMarkSignificant( sg, first_p, 16, j+1 );

    cells[ 17, j+1 ] := floattostrf( inner_p,  ffFixed,  7, 3 );
    SgMarkSignificant( sg, inner_p, 17, j+1 );

    cells[ 18, j+1 ] := floattostrf( last_p,   ffFixed,  7, 3 );
    SgMarkSignificant( sg, last_p, 18, j+1 );

    cells[ 19, j+1 ] := inttostr( e_poses[ 0 ] );
    cells[ 20, j+1 ] := inttostr( e_poses[ 1 ] );
    cells[ 21, j+1 ] := inttostr( e_poses[ 2 ] );
    cells[ 22, j+1 ] := inttostr( e_poses[ 3 ] );

    cells[ 23, j+1 ] := inttostr( e_freqposes[ 0 ] );
    cells[ 24, j+1 ] := inttostr( e_freqposes[ 1 ] );
    cells[ 25, j+1 ] := inttostr( e_freqposes[ 2 ] );
    cells[ 26, j+1 ] := inttostr( e_freqposes[ 3 ] );


    {cells[ 10, i+1 ] := inttostr( Npasses );
    cells[ 11, i+1 ] := inttostr( NFirstPasses );
    cells[ 12, i+1 ] := inttostr( NInnerPasses );
    cells[ 13, i+1 ] := inttostr( NLastPasses );

    cells[ 14, i+1 ] := floattostrf( ProbPass,  ffFixed,  7, 3 );
    cells[ 15, i+1 ] := floattostrf( PFirstPass, ffFixed,  7, 3 );
    cells[ 16, i+1 ] := floattostrf( PInnerPass, ffFixed,  7, 3 );
    cells[ 17, i+1 ] := floattostrf( PLastPass,  ffFixed,  7, 3 );}
  end;
 end;
end;

function TETvisits.GetInclusiveness( var typesin, procenttypesin, pointsin, procentpointsin : integer ) : boolean;
var i, j, ntypes, npoints : integer;
begin
result := false;
try

  typesin  := 0;
  ntypes   := 0;
  pointsin := 0;
  npoints  := 0;

  j := -1;
  for i := 0 to nprim-1 do
  with vetvisits.ETVisitsRecArr[ i ] do
  if IsSelected( i+1 ) then
  if Nasnode > 0 then
  begin
    inc ( typesin );
    //cells[ 0, j+1 ]  := eventtypelist[i];
    inc( pointsin, NasNode );
  end;

  for i := 1 to nprim do
  if IsSelected(i) then
  begin
   if nofnode( i ) > 0 then inc( ntypes );
   inc( npoints, nofnode( i ) ); 
  end;

  if ntypes <> 0 then
   procenttypesin := round( ( typesin / ntypes ) * 100. );

  if npoints <> 0 then
   procentpointsin := round( ( pointsin / npoints ) * 100. );
  
except
 exit
end;
result := true;
end;




function TETvisits.GetEventTypeGridIndices : boolean;
var i, k : integer;
begin
result := false;
if not assigned( vETvisits ) then vETvisits := Tetvisits.create;
if assigned( vthegridclass ) then

//   setlength( eventsgridcorr, length( thegrid ) );
   for i := 0 to nprim-1 do
   with ETVisitsRecArr[ i ] do
   begin
     GridIndex := vthegridclass.GetEventGridIndex( eventtypelist[ i ] );
     if GridIndex = -1 then
     begin
       showmessage('Warning: correspondance error; data vs. gridfile.nxy. Not found=' + eventtypelist[ i ]);
       showmessage('Event-type names in data different from gridfile names?');
       exit;
      end;
  end;
  result := true;

end;


{function TETvisits.GetNVisits( id : integer ) : integer;
var i, nvisits : integer;
begin

 nvisits := 0;
 for i := dirarr[ id ] to dirarr[ id + 1 ] -1 do
     if OccInPatsArr[ i ] = 1 then inc( nvisits );

 result := nvisits;

end; }

function TETvisits.GetOccsInPatsAFIL( id : integer; kind : byte ) : integer;
var i, count : integer;
//kind values 0, 1, 2 for respectively visits, origvisits and destvisits
begin

 result := 0;
 count := 0;
 if not assigned( OccAsInner ) then showmessage('not assigned( OccAsInner ) ');
 if length( OccAsInner ) < 1 then showmessage('length( OccAsInner ) < 1');

 for i := dirarr[ id-1 ] to dirarr[ id ] -1 do
 try
     if ( i < 0 ) or ( i > high( Occinpatsarr )) then
     begin
      showmessage( '( i < 0 ) or ( i > high( Occinpatsarr )'  );
      exit;
     end;
     if (kind = 0) and ( OccInPatsArr[ i ] > 0 ) then inc( count );
     if (kind = 1) and ( OccAsFirst[ i ]   > 0 ) then inc( count );
     if (kind = 2) and ( OccAsInner[i ]    > 0 ) then inc( count );
     if (kind = 3) and ( OccAsLast[ i ]    > 0 ) then inc( count );
   except
    showmessage( 'i=' + inttostr( i ) + ' kind=' + inttostr( kind ));
    exit;
   end;

 result := count;
end;

(*
  function CheckAllSeries: boolean;
  var i, j :integer;
  begin
  result := false;
  try

   for i := 0 to high( xtimes ) do
     if xtimes[i] < 0 then
     begin
       showmessage('xtimes[' + inttostr( i ) + ' ] = ' + inttostr( xtimes[i] ));
       exit;
     end;

   for i := 1 to nnodes do
    with bp[ i ]^ do
    if n > 1 then
       for j := 1 to n-1 do
       begin

          if sert( b_ser, j ) >= sert( b_ser, j+1 )then
          begin
           showmessage('CheckAllSeries error in b_ser' );
           exit;
          end;

          if sert( e_ser, j ) >= sert( e_ser, j+1 )then
          begin
           showmessage('CheckAllSeries error in e_ser' );
           exit;
          end;

       end;

  except
   exit
  end;
  result := true;
  end;
*)

function TETvisits.RawSeries2ChartSeries( y, id : integer; kind : byte; var chart : tchart; serno : integer; var ntot, Inpats : integer ) : boolean;
var i, t, k : integer;
begin
result := false;
try
{if not CheckAllSeries then exit;
with vetvisits do
 for i := dirarr[ id-1 ] to dirarr[ id ]-1 do
 begin
     k := i - dirarr[ id-1 ] +1;

     t := serT( bp[ id ]^.b_ser, k );

     if t < 0 then
      showmessage('t < 0   k=' + inttostr( k ) + '     t=' + inttostr(t ));
 end; }

with vetvisits do
 for i := dirarr[ id-1 ] to dirarr[ id ]-1 do
 begin

     if patternsfound then     
     if ( i < 0 ) or ( i > high( Occinpatsarr )) then
     begin
      showmessage( '( i < 0 ) or ( i > high( Occinpatsarr )'  );
      showmessage('i=' + inttostr(i ) + '   high( Occinpatsarr )=' + inttostr( high( Occinpatsarr ) ) );
      exit;
     end;

     if not inrange( i - dirarr[ id-1 ] +1, 1, bp[ id ]^.n ) then
      showmessage('not inrange( i - dirarr[ id-1 ] +1, 1, bp[ id ]^.n ) ');

     t := serT( bp[ id ]^.b_ser, i - dirarr[ id-1 ] +1 );

     if t < 0 then
      showmessage('t < 0' );

     inc( ntot );

     if patternsfound then
      if OccInPatsArr[ i ] > 0 then inc( Inpats );

     case kind of

       0 : with chart.series[ serno ] do
              AddXY( t, y, '', clgreen );

       1 : with chart.series[ serno ] do
            if OccInPatsArr[ i ] > 0
             then AddXY( t, y, '', clblue );

       2 : with chart.series[ serno ] do
            if OccInPatsArr[ i ] <= 0
             then AddXY( t, y, '', clred );

       3 : with chart.series[ serno ] do
            if OccInPatsArr[ i ] > 0
             then AddXY( t, y, '', clblue )
             else AddXY( t, y, '', clred );

       4 : with chart.series[ serno ] do
            if OccInPatsArr[ i ] > 0
             then AddXY( t, y, '', clyellow )
             else AddXY( t, y, '', clred );

       5 : with chart.series[ serno ] do
            if OccInPatsArr[ i ] > 0
             then AddXY( t, y, '', clblue )
             else AddXY( t, y, '', clyellow );

      end;

  end;
  
except
 exit
end;

result := true;
end;

function TETvisits.GetPassesAFIL( id : integer; kind : byte ) : integer;
var i, count, x : integer;
//kind values 0, 1, 2 for respectively visits, origvisits and destvisits
begin

 result := 0;
 count := 0;
 x := 0;
 i := 0;
 if not assigned( OccAsInner ) then
 begin
  showmessage( 'not assigned( OccAsInner )');
  exit;
 end;
 try
  i := 0;
  for i := dirarr[ id-1 ] to dirarr[ id ] -1 do
  begin
     if (kind = 0) then x := OccInPatsArr[  i ] ;
     if (kind = 1) then x := OccAsFirst[  i ] ;
     if (kind = 2) then x := OccAsInner[ i ] ;
     if (kind = 3) then x := OccAsLast[  i ] ;
     if x >=0 then inc( count, x )
              else showmessage('x < 0');
  end;
 except
  showmessage( 'GetPassesAFIL: Error; i ='+ inttostr(i) +
               '  id=' + inttostr( id ) +
               ' kind=' + inttostr( kind ));
  exit;
 end;  

 result := count;
end;

{
function TETvisits.GetEtVisitRatio( id : integer; kind : byte ) : double;
var i, count, nn : integer; ratio : double;
begin
 result := -1;
 count := 0;
 ratio   := -1;

 count := GetOccsInPatsAFIL( id, kind );

 nn := vtsp.nofnode( id );

 if count > nn then
 begin
  showmessage( 'Error in GetVisitRatio: nvisits > nn: ' + inttostr( count ) + ' > ' + inttostr( nn ));
  exit;
 end;

 ratio := count / nn ;
 result := ratio;
end;
}

function TETvisits.ETrAsNode( id : integer; kind : byte ) : double;
begin
result := -1;
with ETVisitsRecArr[id-1] do
begin
  if kind = 0 then result := NasNode / nofnode( id );
 end;
end;

function TETvisits.UpPrimEToccdir: boolean;
var i, j :integer;
begin
result := false;
try

 finalize(dirarr );
 setlength( dirarr, nprim+2 );
 //for i := 0 to high( dirarr ) do dirarr[i] := 0;

 sumoccs := 0;
 dirarr[0] := 1 ;

 for i := 1 to nprim do
 begin
   dirarr[ i ] := dirarr[ i-1 ] + nofnode( i );
   inc( sumoccs, nofnode( i ) );
 end;

except
 exit
end;
result := true;
end;

function TETvisits.CreateEToccDir : boolean ;
var i, j, k, m: integer; totratio : double;
Termlist : tintegerdynarray;
begin
result := false;
try

 if not UpPrimEToccdir then exit;

 finalize( OccInPatsArr );
 finalize( OccAsFirst );
 finalize( OccAsInner );
 finalize( OccAsLast );

 setlength( OccInPatsArr,  sumoccs+1 );
 setlength( OccAsFirst,    sumoccs+1 );
 setlength( OccAsInner,    sumoccs+1 );
 setlength( OccAsLast,     sumoccs+1 );

 {for i := 0 to high( OccInPatsArr )  do OccInPatsArr[i]  := 0;
 for i := 0 to high( OccAsFirst )    do OccAsFirst[i]  := 0;
 for i := 0 to high( OccAsInner )    do OccAsInner[i] := 0;
 for i := 0 to high( OccAsLast )     do OccAsLast[i]  := 0;}

 {with vtsp do
 for i := nprim+1 to nnodes do
 if selected( i ) then
 begin
  if not PatUpIndexTabs( i ) then  //lots going on here!
  begin
   showmessage('Error in Visitcounts' );
   exit;
  end;
 end;}

 //-----------------------------------------------

 for i := nprim+1 to nnodes do
 if IsSelected( i ) then
 begin

   finalize( termlist );
   if not GetTerminalIds( bp[i], Termlist  ) then exit;
   PatUpTabs22( i );
 //  AbsTab2IndexTab( i );
   if length( dynterminalindices[0] ) <> length( termlist ) then exit;

   for m := 0 to nofnode( i )-1 do
     for j := 0 to high( termlist ) do
     begin
       k := dirarr[ termlist[j]-1 ] + dynterminalindices[ m, j ] -1;
       inc( OccInPatsArr[  k  ] );
       if j = 0 then inc(  OccAsFirst[  k ] );
       if (j > 0) and (j<high( termlist )) then inc(  OccAsInner[  k  ] );
       if j = high( termlist ) then inc(  OccAsLast[ k  ]   );
     end;
     
 end;

 finalize( termlist );
 //-----------------------------------------------

 if not VisitPassInfo2ETVisitsRecArr then exit;

 for i := 1 to 3 do UpAllpOfPos( true, i );

 for i := 1 to 3 do UpAllpOfPos( false, i ); 

 if not EsInPatPositions then showmessage('Error: EsInPatPoses');

{
 showmessage( 'gettotvisitratio='     + floattostr( gettotvisitratio( 0 )));
 showmessage( 'getORIGtotvisitratio=' + floattostr( gettotvisitratio( 1 )));
 showmessage( 'getDESTtotvisitratio=' + floattostr( gettotvisitratio( 2 )));
 }

except
 exit
end;
result := true;
end;

function TETvisits.VisitPassInfo2ETVisitsRecArr : boolean;
var i, NSelectedPats : integer;
begin
result := false;

if not assigned( vetvisits ) then vetvisits := Tetvisits.create;

GetSelectedPats;
NSelectedPats := CountSelectedIDs( nprim+1, nnodes );

{with vtsp do
  if nprim > 0 then
   for i := 1 to nprim do fillchar( ETVisitsRecArr[ i-1 ], sizeof(ETVisitsRecArr[ i-1 ]), 0 );}

 //if not GetEventTypeGridIndices then exit; //!!!!!!!!!!!!!!!! 2.06.04

  if nprim > 0 then
   for i := 1 to nprim do
   with ETVisitsRecArr[ i-1 ] do
   begin

    noccs := nofnode( i );

    NasNode          := GetOccsInPatsAFIL( i, 0 );
    NasFirst         := GetOccsInPatsAFIL( i, 1 );
    NasInner         := GetOccsInPatsAFIL( i, 2 );
    NasLast          := GetOccsInPatsAFIL( i, 3 );

    rAsNode          := NasNode  / noccs;
    rAsFirst         := NasFirst / noccs;
    rAsInner         := NasInner / noccs;
    rAsLast          := NasLast  / noccs;

    rFiNode          := 99;
    rInNode          := 99;
    rLaNode          := 99;

    if nasnode > 0 then
    begin
     rFiNode         := NasFirst / nasnode;
     rInNode         := NasInner / nasnode;
     rLaNode         := NasLast  / nasnode;
    end;

    NPasses          := GetPassesAFIL( i, 0 );
    NFirstPasses     := GetPassesAFIL( i, 1 );
    NInnerPasses     := GetPassesAFIL( i, 2 );
    NLastPasses      := GetPassesAFIL( i, 3 );

    if nselectedpats <> 0 then
    begin
     ProbPass         := NPasses       / NSelectedPats;
     PFirstPass       := NFirstPasses  / NSelectedPats;
     PInnerPass       := NInnerPasses  / NSelectedPats;
     PLastPass        := NLastPasses   / NSelectedPats;
    end; 

  end;
  result := true;
end;

function TETvisits.GetTotVisitRatio( kind : byte ) : double;
var i, ntot, totvisits : integer; xratio : double;
begin
result := -1;
ntot      := 0;
totvisits := 0;
xratio := 0;

  if nprim > 0 then
   for i := 1 to nprim do
   begin
    inc( ntot , nofnode( i ) );
    inc( totvisits, GetOccsInPatsAFIL( i, kind  ));
   end;
   if ntot > 0 then xratio := totvisits / ntot;
   result := xratio;
end;

function TETvisits.GetTotVisits( kind : byte ) : integer;
var i, ntot, totvisits : integer; xratio : double;
begin
result := -1;
totvisits := 0;

  if nprim > 0 then
   for i := 1 to nprim do
   begin
    inc( totvisits, GetOccsInPatsAFIL( i, kind  ));
   end;
   result := totvisits;
end;

(*
  procedure TETvisits.PatOneOccIndexes( r : branch; first, last : longint; ut : boolean; var elepos :longint);
  { elepos  >   must be 0 at each PatOneOcc external calls}
  begin

  if r = nil then exit;
  with r^ do
  begin

   if  ( left <> nil ) and  ( left^.id > nprim )
        then PatOneOccIndexes( left, first, Other_End22('f', left, first ), ut, elepos )
        else
        begin
         elepos := Succ(  elepos );
         PatAbsRow^[ elepos ] := IndexInSeries22( b_ser, first )
        end;

   if  ( right <> nil )  and  ( right^.id > nprim )
       then PatOneOccIndexes( right, Other_End22('e', right, last ) , last,  ut, elepos)
       else
       begin
        elepos := Succ( elepos );
        PatAbsRow^[ elepos ] := IndexInSeries22( e_ser, last )
       end;

   end;
  end;

*)
(*
  function TETvisits.PatUpIndexTabs( IDx : longint ) : boolean;
  Var i, j, elep, nx, idw, xfirst, xlast, dumm : integer ;
  begin
  result := false;

    nx := 0;
    GetTermList( bp[ idx ], xtermlist, nx );

    with bp[ IDx ]^ do
     for i := 1 to nofnode( idx ) do
     begin
      elep := 0;

      xfirst := SerT( b_ser, i );
      xlast  := SerT( e_ser, i );
      PatOneOccIndexes( bp[ idx ], xfirst, xlast, false, elep  );

      for j := 1 to elep do
      begin
       //PatAbsTab^[ ( i * elep ) + j ] := PatAbsRow^[ j ] ; //not used

       idw := xtermlist[ j ];
       dumm := dirarr[ idw-1 ] + ( patabsrow[ j ] -1 );
       if not (( dumm >= 0 ) and ( dumm <= sumoccs )) then
       begin
         showmessage('Dumm=' + inttostr( dumm ) + '  sumoccs-1='+ inttostr( sumoccs-1));
       end;

       inc( OccInPatsArr[ dirarr[ idw-1 ] + ( patabsrow[ j ] -1 ) ] );

       if not ( elep = lengthofnode( idx )) then showmessage('Error: not ( elep = lengthofnode( idx ))');

       if j = 1                then inc(  OccAsFirst[  dirarr[ idw-1 ]  + patabsrow[ j ] -1 ] );
       if (j > 1) and (j<elep) then inc(  OccAsInner[ dirarr[ idw-1 ]  + patabsrow[ j ] -1 ] );
       if j = elep             then inc(  OccAsLast[  dirarr[ idw-1 ]  + patabsrow[ j ] -1 ] );

      end;

   end;

  result := true;
  end;
*)

function TETvisits.GetAveragePosProb( kind : byte ) : double;
var i, k : integer; sum, val : double;
begin
result := -1;
sum := 0;
k := 0;
val := 0;
for i := 0 to high( ETVisitsRecArr ) do
with ETVisitsRecArr[i] do
 if rAsNode > 0 then
 begin
 
   inc( k );
   if kind = 0 then val := rAsNode;
   if kind = 1 then val := rAsFirst;
   if kind = 2 then val := rAsInner;
   if kind = 3 then val := rAsLast;

   sum := sum + val;

 end;
 if k > 0 then result := sum / k;
end;


function TETvisits.NewGetAveragePosProb( kind : byte ) : double;
var i, k : integer; sum, val : double;
begin
result := -1;
sum := 0;
k := 0;
for i := 0 to high( ETVisitsRecArr ) do
with ETVisitsRecArr[i] do
 if nasnode > 0 then
 begin

   inc( k );
   val := 0;
   if kind = 1 then val := rFiNode; //nasfirst / nasnode;
   if kind = 2 then val := rInNode; //nasinner / nasnode;
   if kind = 3 then val := rLaNode; //naslast  / nasnode;

   sum := sum + val;

 end;
 if k > 0 then result := sum / k;
end;



function TETvisits.GetpOfObserved( trialsraw : boolean; i : integer; kind : byte; psuccess : single ): extended;
var psucess, px, ps : extended;  trials, nsuccess : integer;
begin
result := 99;
nsuccess := 0;
with ETVisitsRecArr[i] do
begin

   if kind = 1 then nsuccess := nasfirst;
   if kind = 2 then nsuccess := nasinner;
   if kind = 3 then nsuccess := naslast;

   if trialsraw
    then trials := noccs
    else trials := nasnode;
    
   ps     := psuccess;

   px := 98;
   if ( nsuccess > 1 ) and ( nsuccess <= trials ) and ( trials > 0 ) then
    px := GeneralTestESBPCSDaniel( trials, nsuccess-1, ps );
     //BinomDist( nsuccess-1, trials, ps, true );

    result := px;

 end;
end;

function TETvisits.UpAllpOfPos( trialsraw : boolean; kind : byte ): boolean;
var i : integer; pave, p : extended;
begin
result := false;
if not assigned( ETVisitsRecArr ) then exit;

if trialsraw
 then pave := GetAveragePosProb( kind )
 else pave := NewGetAveragePosProb( kind );

for i := 0 to high( ETVisitsRecArr ) do
with ETVisitsRecArr[i] do
begin

   p := GetpOfObserved( trialsraw, i, kind , pave );

   if trialsraw then
   begin
    if kind = 1 then Fi_p := p;
    if kind = 2 then In_p := p;
    if kind = 3 then La_p := p;
   end
   else
   begin
    if kind = 1 then first_p := p;
    if kind = 2 then inner_p := p;
    if kind = 3 then last_p  := p;
   end;
 end;
 result := true;

end;

procedure MarkLaterRecurrentValues( xbuf : Tptermlist; nx : integer );
var i, j : integer;
begin
 for i := 1 to nx do
 if xbuf[ i ] > 0 then
  for j := i+1 to nx do
    if ( xbuf[ j ] > 0 ) and ( xbuf[ i ] = xbuf[ j ] ) then
      xbuf[ j ] := -xbuf[ j ];
end;


function TETvisits.EsInPatPositions : boolean;
var i, j, ix, nx, nn : integer;
begin

result := false;

if assigned( ETVisitsRecArr ) then
 for i := 0 to high( ETVisitsRecArr ) do
  with ETVisitsRecArr[ i ] do
    for j := 0 to 3 do
    begin
      e_poses[ j ]     := 0;
      e_freqposes[ j ] := 0;
     end;

for i := nprim + 1 to nnodes do
if IsSelected( i ) then
begin
   Getidsinpat( i, buf, nx );
   MarkLaterRecurrentValues( buf, nx );
   for j := 1 to nx do
   if  ( buf[ j ] <= nprim ) and ( buf[ j ] > 0 ) then
   with ETVisitsRecArr[ buf[ j ]-1 ] do
   begin
    inc( e_poses[ 0 ] );
    if j = 1  then inc( e_poses[ 1 ] ) else
    if j = nx then inc( e_poses[ 3 ] )
    else inc( e_poses[ 2 ] );

    nn := nofnode( buf[ j ] );
    inc( e_freqposes[ 0 ], nn );
    if j = 1  then inc( e_freqposes[ 1 ], nn ) else
    if j = nx then inc( e_freqposes[ 3 ], nn )
    else inc( e_freqposes[ 2 ], nn );
   end;
end;
result := true;
end;

procedure TETvisits.Counts( sg : tstringgrid );
begin
//list1.Hide;
if ETcountsToGridCounts then
begin
 //image1.visible              := false;

 vthegridclass.TheGrid2StringTable( sg );

// mainform.save1.enabled := true;
end;
end;

procedure TETvisits.Sequence2list( id : integer; list : tstrings ) ;
var i , k, nx : integer;
begin
 nx := 0;
 GetTermList( bp[ id ], xxlist, nx ) ;
 if not ( nx = bp[ id ].len ) then
 begin
   showmessage( 'not (nx = bp[ id ].len)' );
   exit;
 end;

list.clear;
if not assigned( vthegridclass ) then exit;
with list, vthegridclass do
for i := 1 to nx do
if assigned( ETVisitsRecArr ) then
begin
try
  k := ETVisitsRecArr[xxlist[ i ]-1 ].GridIndex ;
  with thegrid[ k ] do
   with node do
    list.add( floattostrf(i, fffixed, 4, 0 ) + '.  ' + trim( etname ) +
               '  (' +  inttostr( x ) + ', ' + inttostr( y ) + ')' );
except
 exit;
end;
end;
end;


function TETvisits.GetIdGridSequence( id : integer; var points : tpoints ) : boolean;
var i, nx, k : integer;
begin
result := false;

if not assigned( vetvisits ) then exit;
GetSelectedPats;
if nselected < 1 then exit;

 setlength( points, bp[ id ].len );
 nx := 0;
 GetTermList( bp[ id ], xxlist, nx ) ;
 if not ( nx = bp[ id ].len ) then
 begin
  showmessage( 'not (nx = bp[ id ].len)' );
  exit;
 end;

with vthegridclass do
for i := 1 to nx do
with vETvisits do
begin
 k := ETVisitsRecArr[ xxlist[ i ] -1 ].GridIndex;
 points[ i-1 ].x :=  thegrid[ k ].node.x;
 points[ i-1 ].y :=  thegrid[ k ].node.Y;
end;

result := true;

end;



function TETvisits.GetIdNodeSequence( id : integer; var GridSequence : TIntegerDynArray ) : boolean;
var i, nx, k: integer;
begin
result := false;

if not assigned( vetvisits ) then exit;

setlength( GridSequence, bp[ id ].len );
nx := 0;
GetTermList( bp[ id ], xxlist, nx ) ;
if nx < 1 then exit;

for i := 1 to nx do
  with vETvisits do
  begin
  
   k := ETVisitsRecArr[ xxlist[ i ] -1 ].GridIndex;

   if k < 0 then
   begin
    //showmessage(''GetIdNodeSequence: error k < 1 ;  k=' + inttostr( k ));
    exit;
   end;

   GridSequence[ i - 1 ] := k;
  end;

result := true;

end;

end.
