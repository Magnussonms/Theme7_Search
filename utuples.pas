unit utuples;

interface
uses types, VCLTee.Series,  VCLTee.TeEngine,
  VCLTee.TeeProcs, VCLTee.Chart, classes, Data.DB,
  FireDAC.Comp.Client, utypes;

const

// obslen = 14000;

 cmaxtuplelen = 100;


//type

(*
Tnode = record

   n : integer;

  // lid, rid : integer;

   ldser, rdser : integer;

   {ltuple,} rtuple : tintegerdynarray;

   ltupser, rtupser : integer;

   nab, d1, d2 : integer;


 end;
 *)

// Tmhs = array of Tnode;

Function ORlabel( idsarr : Tintegerdynarray; blankstr : string ) : string;

Function ORlist( idsarr : Tintegerdynarray; var xlist : tstringlist ) : boolean;

//Procedure  GetPatNtupleLengths( idx : integer; var arr : Tdynintpairs );

function SearchAllTuples( xchart : tchart ) : boolean;

Procedure SeriesMinMax( x : tmpp; var xxmin, xxmax : double );

function SearchTuple( currid : integer) : boolean;

procedure createpatterntable( table : TFDTable; dirnam : string );

procedure ShowTuplePat( id : integer; chart : tchart; ets : tstringlist; beam, tuple : boolean );

function GetNtuples( var qmin, qmax : integer ) : integer;

function SaveTuples( fname : string ) : boolean;

function LoadTuples( fname : string ) : boolean;

function getidofalts( p : branch ) : boolean;

//function xyzList2Freq( var z : tintegerdynarray; var x : tmpp ) : boolean;

function TuplesCounts( var maxtuplen : integer ): integer;

var

   Tupleslist : Tmpp;

//   seridsarr : tintegerdynarray;

   qlist : tstringlist;


implementation
uses uio24, udynlists, ucitools, urawdata, uvariables, umpmtfunctions, usertools,
dialogs, math, uobspertools, u2020Generaltest, sysutils, usearchparameters, uvarioustools,
udatamodule;

var

 qscrit  : extended;

 qminnab : integer;

 inserids : Tdyndouble_Series ;

 dseries, currdseries : Tdyndouble_Series;

 countidofalts : integer;

  muteex : boolean;

 qwq : tintegerdynarray;

//sqqq : integer;

  z : array of array of integer;

  axxx, bxxx, counts : tintegerdynarray;

//  otherser, tempser : tintegerdynarray;

  // results:

   xnab, xd1, xd2 : integer;

   nlx   : integer;
   lxarr : tintegerdynarray;

   obslen : integer;

   nfr : integer;
   fr : tmpp;


(*
  Procedure  GetPatNtupleLengths( idx : integer; var arr : Tdynintpairs );
  Procedure GetTupleLength( R : branch );
  begin
   if r = nil then exit;

     if (r^.left  <> nil) {and ( r^.ID > nprim )} then GetTupleLength( r^.left );

  //    addintifnew( arr, length( r^.ridstuple ) );

     AddIntPair2( arr, r^.level, length( r^.ridstuple ) );

     if ( r^.right  <> nil ) {and ( r^.ID > nprim )} then GetTupleLength( r^.right ); //showmessage('ups-right');

  end;

  begin
    finalize( arr );
    GetTupleLength( bp[ idx ] );
  end;

*)

function Sort22( order : byte ) : boolean;
var
 i, K, count    : integer;
 ThisValue : integer;
 {Mod. #1}
 function LOrG( a, b : integer; order : byte ) : boolean;
 begin
   if order = 0 then result := a < b;
   if order = 1 then result := a > b;
 end;
 begin
 result := false;
 try

    if not (order in [0..1]) then exit;
          //   if order = 0 then fx := less;
          //   if order = 1 then fx := greater;

    count := nlx ; //length( intarr );

    if count < 2 then
    begin
      //showmessage( 'SorTIntegerDynArray: Count <= 1');
      result := true;
      exit;                             {Mod. #2}
    end;

    // sorting starts
    if count > 1 then
    begin
      for i := 0 to count-1 do
      begin
        ThisValue := lxarr[i];
        K := i - 1;
        while (K > -1) and {(ThisValue > Arr[K])} LorG( ThisValue, lxarr[K], order ) do            {Mod. #4}
        begin
         lxarr[K + 1] := lxarr[K];
         K := K - 1
        end;
        lxarr[K + 1] := ThisValue
      end;

      for I := 1 to count-1 do
       if LorG( lxarr[ i ], lxarr[ i-1 ], order ) then exit;

    end;

 except
   exit
 end;

{ if order = 0
  then result := myIsLT( intarr, count )
  else result := myIsGT( intarr, count ); }

result := true;
end;



(*
  function xyzSort( order : byte; var intarr : tintegerdynarray ) : boolean;
  var
   i, K, count    : integer;
   ThisValue : integer;
   {Mod. #1}
   function LOrG( a, b : integer; order : byte ) : boolean;
   begin
     if order = 0 then result := a < b;
     if order = 1 then result := a > b;
   end;
   begin
   result := false;
   try

      if not (order in [0..1]) then exit;
            //   if order = 0 then fx := less;
            //   if order = 1 then fx := greater;

      count := length( intarr );

      if count < 2 then
      begin
        //showmessage( 'SorTIntegerDynArray: Count <= 1');
        result := true;
        exit;                             {Mod. #2}
      end;

      // sorting starts
      if count > 1 then
      begin
        for i := 0 to count-1 do
        begin
          ThisValue := intarr[i];
          K := i - 1;
          while (K > -1) and {(ThisValue > Arr[K])} LorG( ThisValue, intarr[K], order ) do            {Mod. #4}
          begin
           intarr[K + 1] := intarr[K];
           K := K - 1
          end;
          intarr[K + 1] := ThisValue
        end;

        for I := 1 to count-1 do
         if LorG( intarr[ i ], intarr[ i-1 ], order ) then exit;

      end;

   except
     exit
   end;

  { if order = 0
    then result := myIsLT( intarr, count )
    else result := myIsGT( intarr, count ); }

  result := true;
  end;

*)

function xSortTdyndouble_Series( var x: Tdyndouble_Series ; col : byte ) : boolean;
var
   J, K      : longint;
   ThisValue : array[ 0..1 ] of integer;                                    {Mod. #1}
begin
result := false;
try

   if not col in [ 0..1 ] then exit;

   if x[ 0, 0 ] <= 1 then exit;
                              {Mod. #2}
   for J := 1 to x[ 0, 0 ] do
      begin

         ThisValue[ 0 ] := x[ 0, J ];
         ThisValue[ 1 ] := x[ 1, J ];

         K := J - 1;
         while ( K > -1 ) and ( ThisValue[ col ] < x[ col, k ] ) do            {Mod. #4}
            begin
               x[ 0, K + 1 ] := x[ 0, K ];
               x[ 1, K + 1 ] := x[ 1, K ];
               K := K - 1
            end;
         x[ 0, K + 1] :=  ThisValue[ 0 ];
         x[ 1, K + 1 ] := ThisValue[ 1 ];
      end;
except
 exit;
end;

for j := 1 to x[ 0, 0 ] -1 do
 if x[ col, j ] > x[ col, j+1 ]then
 begin
  exit;
 end;

result := true;
end;

Function SerId2DynIntarrAdd : boolean;
var i, j, k : integer;
begin
result := false;
try

  k := 0;

  if inserids[ 0, 0 ] > 0 then
   for I := 1 to inserids[ 0, 0 ] do
    for j := 1 to n_of_ser( inserids[ 0, i ] ) do
    begin
     inc( k );
     dseries[ 0, k ] := serT( inserids[ 0, i ], j );
     dseries[ 1, k ] := serT( inserids[ 1, i ], j );
    end;

    dseries[ 0, 0 ] := k;
    dseries[ 1, 0 ] := k;

except
  exit
end;
result := true;
end;


function joinseries : boolean;  // the resulting series
var i, k, n : integer;
begin
//combines series w[ 0.. high( w )]
//NOTE if series are mutually exclusive the length of result is the sum of ther lengths
// it would be possible to work first only with such cases
result := false;
try

 if inserids[ 0, 0 ] <= 1 then
 begin
  showmessage('length( w ) = 0');
  exit;
 end;

 muteex := true;

 if not SerId2DynIntarrAdd then exit;  // all series pairs of tuple idsto dseries[ 0..2, . ]

 n := 0;
 for i := 1 to inserids[ 0, 0 ] do
   inc( n, nofser( inserids[ 0, i ] ));

if n <> dseries[ 0, 0 ]
 then exit;

 if not xSortTdyndouble_Series( dseries, 0 ) then exit;

 k := 0;
 for I := 1 to dseries[ 0, 0 ] do  //remove repeats
  begin
    if dseries[ 0, k ] <> dseries[ 0, i ] then
    begin;
     inc( k );
     dseries[ 0, 0 ] := k;
     dseries[ 1, 0 ] := k;
     dseries[ 0, k ] := dseries[ 0, i ];
     dseries[ 1, k ] := dseries[ 1, i ];
    end;
  end;

  muteex := ( dseries[ 0, 0 ] = n ); // all values mutually exclusive

  if ( inserids[ 0,0 ] > 1 ) and muteex then
   k := k + 0;

except
  exit;
end;
result := true;
end;

{function inbuf( v : integer; x : tintegerdynarray ) : boolean;
var i : integer;
begin
 result := false;
 for I := 0 to High( x ) do
  if v = x[ i ] then
  begin
    result := true;
    exit;
  end;

end;
}

function xlArr2FR : boolean;
var i, j : integer;
begin
result := false;
try

 if nlx < 2 then exit;

 if not Sort22( 0 ) then // sorts xlarr
   begin
    showmessage('In xxList2Freq');
    exit;
   end;

 j := 0;

 fr[ 0, 0 ] := lxarr[ 0 ];
 fr[ 1, 0 ] := 0;

 for i := 0 to nlx-1 do
  if fr[ 0, j ] = lxarr[ i ] then
    inc( fr[ 1, j ] )
   else
   begin
     inc( j );
     fr[ 0, j ] := lxarr[ i ];
     fr[ 1, j ] := 1;
   end;

 nfr := j;

except
  exit;
end;
result := true;
end;

function Ids2serIds( forw : boolean; idslist : tintegerdynarray ): tintegerdynarray;
var
  I: Integer;
begin
setlength( result, length( idslist ));

  for I := 0 to High( idslist ) do
   begin
    if forw then
     result[ i ] := bp[ idslist[ i ]]^.b_ser
     else
     result[ i ] := bp[ idslist[ i ]]^.e_ser
   end;
end;

function TupleIds2serIdsarr( idslist : tintegerdynarray ): boolean;
var
  I: Integer;
begin
result := false;
try

  inserids[ 0, 0 ] := idslist[ 0 ];
  inserids[ 1, 0 ] := idslist[ 0 ];

  for I := 1 to idslist[ 0 ] do
  begin
    inserids[ 0, i ] := bp[ idslist[ i ]]^.b_ser;
    inserids[ 1, i ] := bp[ idslist[ i ]]^.e_ser
  end;

except
 exit;
end;
result := true;
end;

function inTuple( k : integer; tuple : tintegerdynarray ): boolean;
var i :integer;
begin
result := false;
try

 for I := 1 to tuple[ 0 ] do
 if k = tuple[ i ] then
 begin
   result := true;
   exit;
 end;

except
 exit
end;
end;

function Distan( mindist : integer; a, b : tintegerdynarray ) : boolean;
var i, j, d : integer;
begin
result := false;
try

     nlx := 0;
     j   := 1;

     for i := 1 to a[ 0 ] do
     begin

       d := -123;

       while ( j < b[ 0 ] ) and ( b[ j ] < a[ i ] ) do
       begin

         inc( j );

         if b[ j ] >= a[ i ] then
            d := b[ j ] - a[ i ];

       end;

       if ( d >= mindist ) then
           begin

             z[ 0, nlx ] := i;
             z[ 1, nlx ] := j;
             z[ 2, nlx ] := d;

             lxarr[ nlx ] := d;

             inc( nlx );

           end;

     end;

except
 exit
end;
result := true;
end;

{function zofser( ser : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

 for I := 0 to High( ser ) do
    zer[ i+ 1 ] := ser[ i ];

 zer[ 0 ] := i;

except
 exit
end;
result := true;
end; }

(*
function AddNewEndSeries( p : branch ) : boolean;
var i, j, k : integer;
begin
try
result := false;

  k := dseries[ 0, 0 ];

  j := 0;

  for i := 1 to k do
   with p^ do
    if inrange( b[ z[ i, 1 ] ] - a[ z[ i, 0 ]], d1, d2 ) then
                    begin
                      theseries[ k-1, j ] := a[ z[ i, 0 ]];
                      theseries[ k,   j ] := b[ z[ i, 1 ]];
                      inc( j );
                    end;

except
  exit
end;
result := true;
end;
*)
function SearchTuple( currid : integer ) : boolean;
var i, idtemp, iw, lastnab, lastd1, lastd2, qidser: integer;
 p, px, lastp : extended; ok : boolean; s, s2 : string;


   function test : extended;
   var i, k, h, ns, lentemp : integer;
   xdaniel, dummy : boolean;
   begin
   result := 99; //.....

 //    h := -1;

 // Search for CI in fr:

     xnab := 0;
     xd1  := -1;
     xd2  := -1;

     k := 0;
     h := nfr;

     result := maxint;
     ns     := maxint;

     while ( h >= k ) and ( result > qscrit ) and ( ns >= qminnab ) do
     begin

        ns := 0;
        for i := 0 to h do
          inc( ns, fr[ 1, i ] ); // n occurrences

        lentemp := fr[ 0, h ] - fr[ 0, k ] +1; // CI length

        result := GeneralTestESBPCSDaniel2020( currdseries[ 1,0 ], ns,
                    1. - intpower( 1.- (( dseries[ 0, 0 ] / obslen )), lentemp ), true );

        if ( ns >= qminnab ) and ( result <= qscrit ) then
        begin

         xnab := ns;
         xd1  := fr[ 0, k ];
         xd2  := fr[ 0, h ];

         exit;

        end;

        dec( h );

     end;

   end;

begin
result := false;
try

  lastp := 9999;
  lastnab := -99;
  qidser := 0;

  with bp[ currid ]^ do // search tuple for this id, currid
  begin

     tupleslist[ currid, 0 ] := 1;  // tuple length at 0
     tupleslist[ currid, tupleslist[ currid, 0 ] ] := idright;

 //    SerId2DynIntarr( bp[ idleft ]^.e_ser, currser ); //get the serids of the id tuple

     if not DoubleSeriesOfId22( idleft, currdseries ) then exit;



     if idleft <= nprim then
      s := eventtypelist[ idleft - 1 ]
      else s:= inttostr( idleft );

    for idtemp := 1 to high( bp ) do
     if (idtemp <> idleft) and (idtemp <> idright) then
     if not inTuple( idtemp, tupleslist[ currid ] ) then
     begin

       inc( tupleslist[ currid, 0 ] );  // here the next temporary tuple length is set
       tupleslist[ currid, tupleslist[ currid, 0 ] ] := idtemp; // temp candidate added

       //-------------------------------------------------
       { if tupleslist[ currid, 0 ] > 2 then
          s2 := ' --> ' + ORlabel( tupleslist[ currid  ], ' ' );}
       //-------------------------------------------------

       TupleIds2serIdsarr( tupleslist[ currid ] ) ;  // --> serids[0..1, ..]  Tdyndouble_Series

       if not joinseries then exit; // create a temp dseries[ 0..1, . ]

       if not distan( 0, currdseries[ 1 ], dseries[ 0 ] ) then exit;  // mindistance set to 0, // a to b --> lxarr[ 0..nlx ]:

       if not xlArr2FR then exit;

       // search for a CI:

       if not muteex then
           dec( tupleslist[ currid, 0 ] )  // temp candidate failed
       else
       begin

            px := test;  // calc p value of pair

            if ( px < qscrit ) and ( px < lastp ) and ( xnab > lastnab ) then
            begin // increasing significance and number of AB occurrences

              lastp   := px;
              lastnab := xnab;
              lastd1  := xd1;
              lastd2  := xd2;

             { if idleft <= nprim then
                s := eventtypelist[ idleft - 1 ]
                else s:= inttostr( idleft ); }

              s2 :={ s + }' --> ' + ORlabel( tupleslist[ currid ], ' ' );
              s := s +'';

           end
           else dec( tupleslist[ currid, 0 ] );

       end;

    end;

    //---------------------------------------------------------------
    // Tuple has been fully extended, now update bp[ currid ]:
    //
    // first filter dseries[ 0..1 ] by lastd1, lastd2

    if ( tupleslist[ currid, 0 ] > 0 ) and ( dseries[ 0, 0 ] > 0 ) then
    begin

      // find or add dseries[ 0 ] and  to xtime:
      // if not addseries22( dseries[ 0 ], qidser ) then exit;

      bp[ currid ]^.rtupserid := qidser;
      bp[ currid ]^.tuplelen  := tupleslist[ currid, 0 ];

      bp[ currid ].n   := xnab;
      bp[ currid ].bd1 := xd1;
      bp[ currid ].bd2 := xd2;

      {if not AddDoubleSer( theseries[ currid ], otherser ) then exit;
         with bp[ currid ] do
         begin
          ldser   := high( theseries )-1;
          rdser   := high( theseries );
         end; }

       end;


  end;



except
  exit
end;
result := true;
end;

Procedure SeriesMinMax( x : tmpp; var xxmin, xxmax : double );
var i, j : integer;
begin

 xxmin := maxdouble;
 xxmax := -maxdouble;

 for I := 0 to High( x ) do
  for j := 0 to High( x[ i ] ) do
   begin

     if x[ i, j ] > xxmax
      then xxmax := x[ i, j ];

     if x[ i, j ] < xxmin
      then xxmin := x[ i, j ];

   end;

end;

procedure ShowTuplePat( id : integer; chart : tchart; ets : tstringlist; beam, tuple : boolean );
var j, m : integer; s : string;
begin

if bp[ id ].n < currsearchparam[ iminimumab ] then exit;

with chart do
begin

  for j := 0 to seriescount-1 do
   series[ j ].Clear;

  s := ets[ id ]; //fgetThemeTxt.etlist[ id ];

  with bp[ id ]^ do
   title.Text[0] := s + '   id=' + inttostr( id ) + '      ' +
     '   N=' + inttostr( n ) + '   ['+ inttostr( bd1 ) + ', ' + inttostr( bd2 ) + ']   n=' + inttostr( n );

  with bottomaxis do
  begin
   Automatic := false;
   Maximum   := 13000;
   Minimum   := 1;

  end;

  with LeftAxis do
  begin
    automatic := false;
    minimum   := -1;
    maximum   := 2;
    with Items do
    begin
       clear;
       add( 0, s );
       add( 1, 'd1d2');
       add( 2, 'rtupser');
    end;
  end;

  // leftser
  with bp[ id ]^ do
  for j := 0 to NofSer( e_ser )-1 do
  begin

    series[0].AddXY( sert( e_ser, j ), 1 );

  end;

  with bp[ id ]^ do
  for j := 0 to NofSer( e_ser )-1 do
  begin

    series[ 1 ].XValues.Order := lonone;
    // +d1, +d2 intervals
    series[1].AddXY(     sert( e_ser, j ) + bd1, 1 );
    series[1].Addxy(     sert( e_ser, j ) + bd2, 1 );
    series[1].Addnullxy( sert( e_ser, j ) + bd2, 1 );

    //--------------------
    if beam then
    begin
      series[2].XValues.order := loNone;

      series[2].AddXY(     sert( e_ser, j ), 0 );
      series[2].AddXY(     sert( e_ser, j ) + bd1, 1 );
      series[2].AddnullXY( sert( e_ser, j ) + bd1, 1 );

      series[2].AddXY(     sert( e_ser, j ), 0 );
      series[2].AddXY(     sert( e_ser, j ) + bd2, 1 );
      series[2].AddnullXY( sert( e_ser, j ) + bd2, 1 );
    end;

 end;

    // rtupser:
  { with bp[ id ]^ do
    for j := 0 to nofser( rtupserid ) -1 do
      series[2].AddXY( sert( rtupserid, j ), 2 );}

(*
     // doubleser:
     series[3].clear;
     with bp[ id ]^ do
     for j := 0 to nofser( ltupserid )-1 do
     begin
       // series[3].AddNullXY( theseries[ mhs[ id ].ldser, j ], 0 );
      // series[3].AddXY(     theseries[ ldser, j ], 0 );
       series[3].AddXY(     sert( ltupserid, j ) {+ d1}, 1 );
       series[3].AddXY(     sert( ltupserid, j ), 2 );
       series[3].AddNullXY( sert( ltupserid, j ), 2 );
     end;

     leftaxis.Maximum := 3;

     if tuple then   // each tuple series:
     with bp[ id ]^ do
     for m := 0 to High( ridstuple ) do
     begin

      with LeftAxis.Items do
           add( m+3, ets[ ridstuple[ m ] ]);

      for j := 0 to nofser( ridstuple[ m ] )-1 do
           series[4].AddXY( sert( ridstuple[ m ], j ), m+3 );

      leftaxis.Maximum := m+4;

     end;

*)
end;

end;

procedure createpatterntable( table : TFDTable; dirnam : string );
begin
with table do
begin

  close;

  if not Assigned(dm) then
    Exit;

  Connection := dm.FDConnection1;
  TableName := 'patternlist';

  dm.FDConnection1.ExecSQL('DROP TABLE IF EXISTS ' + TableName);

  FieldDefs.Clear;
  IndexDefs.Clear;
  FieldDefs.Add('Pattern', ftString, 512, True);
  FieldDefs.Add('ID', ftInteger, 0, True);
  FieldDefs.Add('N', ftInteger, 0, True);
  FieldDefs.Add('Tuplen', ftInteger, 0, True);
  CreateTable;
  Open;

 end;
end;

Function ORlabel( idsarr : Tintegerdynarray; blankstr : string ) : string;
var i : integer;
begin
result := '';

  for I := 1 to idsarr[0] do
   if math.inrange( idsarr[i]-1, 0, EventTypeList.Count-1 ) then
   begin
    if result = ''
     then result := EventTypeList[ idsarr[ i ]-1]
     else result := result + blankstr + '|' + blankstr + EventTypeList[ idsarr[ i ] -1]
   end
   else // x[ i ] is a pattern id
   begin
    if result = ''
     then result := inttostr( idsarr[ i ])
     else result := result + blankstr + '|' + blankstr + inttostr( idsarr[ i ] )
   end;

end;

Function ORlist( idsarr : Tintegerdynarray; var xlist : tstringlist ) : boolean;
var i : integer;
begin
result := false;

xlist.Clear;

try

  for I := 0 to High( idsarr ) do
   if math.inrange( idsarr[i]-1, 0, EventTypeList.Count-1 )
    then xlist.Add( EventTypeList[ idsarr[ i ]-1] )
    else xlist.Add( inttostr( idsarr[ i ]));

except
 exit
end;
result := true;
end;



function SearchAllTuples( xchart : tchart) : boolean;
var i, j, n, m, tuplecount, maxlentuple : integer; axxx, bxxx, counts : tintegerdynarray;
  k : Integer; labs : tstringlist; s, sw : string;
  xx : tmpp; serlenmax : integer;
begin
result := false;
try

 finalize( tupleslist );

 setlength( tupleslist, MaxIds2017, cmaxtuplelen );
 xx := tupleslist;

 tuplecount := 0;
 for I := nprim+1 to nnodes do
   for j := 0 to High( tupleslist[ i ] ) do
     tupleslist[ i, j ]:= 0;

//-------------------------------------------
 serlenmax := 0;
 for I := 1 to nprim do
  if bp[ i ]^.N > serlenmax then
    serlenmax := bp[ i ]^.N;

 setlength( dSeries[ 0 ], serlenmax + 2 );
 setlength( dSeries[ 1 ], serlenmax + 2 );
 for j := 0 to 1 do
  for I := 0 to high( dSeries[ j ] ) do
    dSeries[ j, i ] := 0;

 setlength( currdseries[ 0 ], serlenmax + 2 );
 setlength( currdseries[ 1 ], serlenmax + 2 );
 for j := 0 to 1 do
  for I := 0 to high( currdseries[ j ] ) do
    currdseries[ j, i ] := 0;

//-------------------------------------------------


 qscrit  := currsearchparam[ isignlevel ];
 qminnab := currsearchparam[ iminimumab ];

 obslen:= fGetObsTime;

 for i := nprim+1 to high( bp ) do
  if bp[ i ]^.n >= currsearchparam[ iminimumab ] then
    SearchTuple( i );  //for each A series  ,forward

 tuplecount := TuplesCounts( maxlentuple );

 if not SaveTuples( currentdataname + '.tup') then exit;
 if not LoadTuples( currentdataname + '.tup') then exit;

except
 exit;
end;
result := true;
end;

function getidofalts( p : branch ) : boolean;
begin
result := false;
try

  if p = nil then exit;

    if ( p^.level > 0 ) and ( p^.right^.idofalts > 0 ) then
      qlist.add( inttostr( p^.id ) );

   if p^.Left <> nil then
     getidofalts( p^.Left );

   if p^.right <> nil then
    getidofalts( p^.right );


except
  exit
end;
result := true;
end;

function setidofalts( p : branch ) : boolean;
begin

  if p = nil then exit;
  with p^ do
  begin

   if Left <> nil then
     setidofalts( p^.Left );

     if p^.level > 0 then
     begin
       idofalts := tupleslist[ id, 0 ];

       right^.idofalts := tupleslist[ id, 0 ];

       if right^.idofalts > 0 then
        inc( countidofalts );
     end;

   if right <> nil then
    setidofalts( p^.right );

  end;

end;

function TuplesCounts( var maxtuplen : integer ): integer;
var i :integer; tottupeids : integer;
begin
result := 0;
try

   tottupeids := 0;
   maxtuplen  := 0;

   for i := nprim+1 to nnodes do
   begin

      if tupleslist[ i, 0 ] > 0 then
      begin

        inc( result );

        inc( tottupeids, tupleslist[ i, 0 ] );

        if tupleslist[ i, 0 ] > maxtuplen then
          maxtuplen := tupleslist[ i, 0 ];

      end;

   end;

except
 exit
end;
end;

function SaveTuples( fname : string ) : boolean;
var i, j : integer; s: string;
begin
result := false;
try

   qlist.Clear;

   for i := nprim+1 to nnodes do
   begin

      s:= '';

      if tupleslist[ i, 0 ] > 0 then
      begin

        qlist.Add( inttostr( i ));

        qlist.Add( inttostr( tupleslist[ i, 0 ] ));

        for j := 1 to tupleslist[ i, 0 ] do
          qlist.Add( inttostr( tupleslist[ i, j ] ));

      end;

   end;

   qlist.savetofile( fname );

except
   exit;
end;
result := true;
end;

function LoadTuples( fname : string ) : boolean;
var i, j, n, k : integer;
begin
result := false;
try

   qlist.LoadFromFile( fname );

   i := 0;

   while i <= qlist.Count-1 do
   begin

      k:= strtoint( qlist[ i ] );

      inc( i );

      tupleslist[ k, 0 ] := strtoint( qlist[ i ] );

      j := 0;
      for j := 1 to tupleslist[ k, 0 ] do
        tupleslist[ k, j ] := strtoint( qlist[ i + j ] );

      inc( i, j );

   end;

   // set idofalts:

   countidofalts := 0;
   qlist.Clear;

   for I := nprim+1 to nnodes do
   with bp[ i ]^ do
   if right <> nil then
   begin

      idofalts := tupleslist[ i, 0 ];
      tuplelen := tupleslist[ i, 0 ];

      right^.idofalts := tupleslist[ i, 0 ];

      if ( right^.level = 0 ) and ( right^.idofalts > 0 ) then
        qlist.add( eventtypelist[ right^.ID -1 ] );

    end;

    k := qlist.Count;

    countidofalts := 0;
    qlist.Clear;

    for I := nprim+1 to nnodes do
       getidofalts( bp[ i ] );

    k := qlist.Count;

    countidofalts := 0;
    qlist.Clear;

    for I := nprim+1 to nnodes do
    begin

       setidofalts( bp[ i ] );

       getidofalts( bp[ i ] );

    end;

    k := qlist.Count;

except
   exit;
end;
result := true;
end;


function GetNtuples( var qmin, qmax : integer ) : integer;
var i : integer;
begin
result := 0;

qmin := maxint;
qmax := -maxint;

try

   for i := 1 to high( bp ) do
   begin
       if tupleslist[ i-1, 0 ] > 1
         then inc( result );

       if tupleslist[ i-1, 0 ] < qmin then
         qmin := tupleslist[ i-1, 0 ];

       if tupleslist[ i-1, 0 ] > qmax then
         qmax := tupleslist[ i-1, 0 ];
   end;

except
   exit;
end;
end;

(*
function GetPatNtuples( id : integer ) : integer;
var i : integer;
begin
result := 0;
try

   with bp[ i ]^ do
    if level > 0 then
    begin

     if length( left.ridstuple) > 0 then inc( result );

    end
    else
     if length( ridstuple ) > 0 then
     begin
      inc( result );

{       s := eventtypelist[ i-1 ];
       s := s + ' --> ' + ORlabel( ridstuple, ' ' );
       maxlentuple := length( ridstuple );

       if inlist( ridstuple, i ) then
       begin
         showmessage('i= ' + inttostr( i ));
       end; }

     end;
except
 exit;
end;
end;
*)

Initialization

 setlength( inserids[ 0 ], cmaxtuplelen );
 setlength( inserids[ 1 ], cmaxtuplelen );

 setlength( lxarr, 100000 );

 setlength( z, 10000, 3 );

 setlength( fr, 2, 100000 );

 qlist := tstringlist.Create;

end.
