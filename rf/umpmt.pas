unit umpmt;
// independent

interface

uses

FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, utypes, uroot, types;

type

 Tmpmt = class( Troot )

    constructor Create;
    destructor Destroy; override;

//    Function  GetE( i : integer ) : integer;

//---------------------
//    function OutMTasMPP( i1, i2 : integer; filename : string ) : boolean;
//---------------------

    Procedure IncNseries( x : integer );

    Function GetFirstT( serid : integer ) : integer;
    Function GetLastT( serid : integer )  : integer;

    Function  N_NonZeroSeries : integer;

    Function GetLastPrimSeries : integer;

    Function  EvenPrim( x : integer ) : boolean;

//    function MtToDoubleSer( serid1, serid2 : integer; var ds : tmpp ): boolean;

  private

  public

  end;

var

   Status : word;

implementation
uses urawdata, dialogs, umpmtfunctions, uvarioustools, uvariables, Sysutils, udiotool, udstring,
ustringlist, classes, udoubleseries, math, usearchparameters, udynlists;

constructor Tmpmt.Create;
begin
 inherited create;
 //InitSearchParam;
end;

destructor Tmpmt.Destroy;
begin

 inherited destroy;

end;


(*
  function Tmpmt.OutMTasMPP( i1, i2 : integer; filename : string ) : boolean;
  var i, j, k : integer;
  f : text;
  begin

  result := false;

  try

    optextwrite( f, filename );

    for i := i1 to i2 do
    begin

      writeln( f, i, '  ', nofser(i));

      k := 0;
      if nofser(i) > 0 then
       for  j := mp[ i ] to mp[ i+1 ]-1 do
       begin

         if j  >= mp[ i+1 ]-1
          then writeln( f, gete( j ) )
          else write( f, gete( j ), ' ' );

          inc( k );

       end;

       if  k <> nofser( i ) then
       showmessage('k <> nofser( i ) ' );
    end;

    close( f );

  except
   showmessage('Error writing MPP file');
   exit;
  end;

  result := true
  end;

  Function Tmpmt.GetE( i : integer ) : integer;
  begin

    {X^.RetE( X, i, w );}

    GetE := {pmt^[ i ]} xtimes[i];

  end;

*)
procedure Tmpmt.IncNseries( x : integer );
begin
  nseries := nseries + x ;
end;


Function Tmpmt.GetFirstT( serid : integer ) : integer;
begin

  GetFirstT := sert( serid, 1 );

end;

Function Tmpmt.GetLastT( serid : integer ) : integer;
begin

  GetLastT := sert( serid, n_of_ser( serid ) );

end;

Function Tmpmt.N_NonZeroSeries : integer;
var i , count  : integer;
begin
count := 0 ;
 if getnseries > 0 then
  for i := 1 to getnseries do if nofser( i ) > 0 then inc( count );

n_nonzeroseries := count;
end;

Function Tmpmt.GetLastPrimSeries : integer;
begin
  GetLastPrimSeries := LastPrimSer;
end;

Function Tmpmt.EvenPrim( x : integer ) : boolean;
begin
EvenPrim := false;
 if ( x <= nprim ) and ( not odd( x ) ) then EvenPrim := true;
end;


//---------------------------------------------
(*

Procedure Tmpmt.FromlistInMP;
var i, x, nvals : integer; qqlist : tstringlist;
begin

qqlist := tstringlist.create;

// readln( tx, x );

inc( itspinlist );
x := strtoint( tspinlist[ itspinlist ] );

 {fordtim.initordtim( x );
 if x < 0 then showmessage( 'This file has: ORDINAL TIME (not Real-Time)' ); 12.11.00}

 if x < 0 then x := -x;
 nseries := x ;

 if not ( nseries >= 1 ) and ( nseries <= maxseries ) then
 begin
{$IFDEF MSWINDOWS}
  showmessage('InMp: error : nseries =');
{$ENDIF}
  writeln('InMp: error : nseries =');
  halt;
 end;

  {for i := 1 to nseries+1 do read( tx, mp[ i ] );
  mp[0] := mp[1]; }

  nvals := 0;
  while nvals < nseries+1 do
  begin

    inc( itspinlist );
    String2List( tspinlist[ itspinlist ], ' ', qqlist, false );

    for i := 0 to qqlist.count-1 do
    begin
     x := strtoint( qqlist[i] );
     inc( nvals );     
     mp[ nvals ] := x;
    end;

   end;

   mp[0] := mp[1];

   {SetN_datapoints( mp[ nseries+1 ] );}

freeandnil( qqlist );

end;


Procedure Tmpmt.TolistMP;
var i : integer; s : string;
begin

tspoutlist.add( inttostr( nseries ));

if not inrange( nseries, 1, maxseries ) then
begin
  showmessage('InMp: error : nseries =');
  exit;
end;

s := '';
for i := 1 to nseries+1 do
begin

  s := s + inttostr( mp[ i ] ) + ' ';
  if i mod 8 = 0 then
  begin
   tspoutlist.add( s );
   s := '';
  end;

end;

if s <> '' then tspoutlist.Add(s);

end;



PROCEDURE Tmpmt.FromListInMT;
var x, i, nvals : integer; qqlist : tstringlist;
begin

qqlist := tstringlist.create;

nvals := 0;
while nvals < mp[ nseries+1 ] do
begin

  inc( itspinlist );
  String2List( tspinlist[ itspinlist ], ' ', qqlist, false );

  for i := 0 to qqlist.count-1 do
  begin
     x := strtoint( qqlist[i] );
     inc( nvals );
     //Asse( nvals, x );
     if not SetIntegerList( xtimes, nvals, x ) then exit;
   end;

 end;

GetMinMaxTime;

freeandnil( qqlist );

end;


Procedure Tmpmt.ToListMT;
var i, k : integer; s : string;
begin

  k := 0;

  s := '';
  for i := 1 to mp[ nseries+1 ] do
  begin
   inc( k );

   s := s + inttostr( gete( i ) ) + ' ';

   if k mod 5 = 0 then
   begin
    tspoutlist.Add( s );
    s := '';
   end;

  end;

  if k mod 5 <> 0 then tspoutlist.Add( s );

end;
*)
//------------------------------- 2006 rf



(*
  function Tmpmt.MtToDoubleSer( serid1, serid2 : integer; var ds : tmpp ): boolean;
  var i, j : integer;
  begin

  result := false;

  if mp[ serid1+1 ] - mp[ serid1 ] <> mp[ serid2+1 ] - mp[ serid2 ] then exit;

  setlength( ds, mp[ serid1+1 ] - mp[ serid1 ] , 2 );

  j := 0;
  for i := mp[ serid1 ] to mp[ serid1+1]-1 do
  begin
   ds[ j, 0 ] := xtimes[ i ];
   inc( j );
  end;

  j := 0;
  for i := mp[ serid2 ] to mp[ serid2+1]-1 do
  begin
   ds[ j, 1 ] := xtimes[ i ];
   inc( j );
  end;

  result := islegalds( ds );

  end;

*)

end.

