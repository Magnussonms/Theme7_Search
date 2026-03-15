unit u7paratools;

interface

uses types, utypes, system.Classes, math, u7Yroutines, u7fastarrays, u7vars, u7types, unew7tools,
u7const, u7mpptools;

function BpTofile( const datnam : string ) : boolean;
function BpFromfile( const datnam : string ) : boolean;

function SetCIrec( const i, j, nds, rd1, rd2, insamples : integer; p : extended; var x : Tptbrancharr ): boolean;

function SearchMastarrReplacer( var x : Tptbrancharr ) : boolean;

function GenMastTofile( const datnam : string ) : boolean;
function GenMastFromFile( const datnam : string )  : boolean;

function InMix22( x :  tmpp; n : integer ): boolean;

function SearchSersInMpsample( var rcirec : Tptbrancharr; rnds : integer; const rds : tmpp ): boolean;

function replacertype( x : Tptbrancharr ) : integer;

function Cirecs2Mastarr( const rcirecs : tcirecs; const rncirecs : integer; const ry, rysegs, ryi1arr : tintegerdynarray): boolean;

function setserpair( var rx : Tptbrancharr; const vy, vyi1arr, vysegs : tintegerdynarray  ): boolean;

function NewReplacerOf( const rz : Tptbrancharr; var id : integer ) : boolean;

function CountBm( x : tbits; v : boolean ) : integer;

procedure Setbm( i, j : integer; v : boolean );

function Getbm( i, j : integer ) : boolean;

function CopyBM( a : Tbits ) : tbits;

implementation
uses uio24, ubpfunctions, dialogs, uvariables, urawdata;

function CopyBM( a : Tbits ) : tbits;
var i, j : integer; //k : integer;
begin
try

 result      := tbits.Create;
 result.Size := a.Size;

 for I := 0 to a.Size-1 do
   result.Bits[ i ] := a.Bits[ i ];

//k := round( math.intpower( a.Size, -2 ));
except
 showmessage( ' error: CopyMBM' );
 exit
end;
end;

function CountBm( x : tbits; v : boolean ) : integer;
var i, j : integer;
begin
result := 0;
try

 for I := 0 to x.size -1 do
   if x.Bits[ i ] = v then
     inc( result );

except
 showmessage( ' error: Getbm( i, j, w : integer; v : boolean )' );
 exit
end;
end;

function Getbm( i, j : integer ) : boolean;
begin
try

  result := bmx.Bits[ ( i * bmsquare ) + j ];

except
 showmessage( ' error: Getbm( i, j, w : integer; v : boolean )' );
 exit
end;
end;

procedure Setbm( i, j : integer; v : boolean );
begin
try

  bmx.Bits[ ( i * bmsquare ) + j ] := v;

except
 showmessage( ' error: Setbm( i, j, w : integer; v : boolean )');
 exit
end;
end;

procedure Setbm22( i, j : integer; v : boolean );
var k, m : integer;
begin
try

 { k := i div bmsquare;
  m := ( j div bmsquare );

  bmarr[ k, m ].Bits[ ;

  if True then


  bmx.Bits[ ( i * bmsquare ) + j ] := v;  }

except
 showmessage( ' error: Setbm( i, j, w : integer; v : boolean )');
 exit
end;
end;


function setserpair( var rx : Tptbrancharr; const vy, vyi1arr, vysegs : tintegerdynarray  ): boolean;
var i, abc, vyserid : integer; //w : tintegerdynarray;
begin
result := false;
try

  if nseries >= high( mpsample ) then
  begin
   setlength( mpsample,   length( mpsample ) + 5000 );
   setlength( mpsegs,     length( mpsample ) );
   setlength( serfreqdir, length( mpsample ) );
  end;

  for i := cbser to ceser do
      if rx[ i ] < 0 then
      begin

        vyserid := - ( rx[ i ] +1 );

        setlength( mpsample[ nseries ], rx[ cn ] );
        if not Segment2Intdynarr( vy, vyi1arr[ vyserid ], rx[ cn ], mpsample[ nseries ] ) then
               abc := abc * 1;

       { if not xisordered( mpsample[ nseries ] ) then
        begin
          abc := abc * 1;
          exit;
        end; }

        abc := indexinMPsample( mpsample[ nseries ] );
        if abc > -1 then
        begin
          rx[ i ] := abc;
        end
        else
        begin

          inc ( nseries );

          if not tomppdir( rx[ cn ], nseries-1, serfreqdir ) then
          begin
            abc := abc * 1;
            exit;
          end;

            { if not CopyDynArray( w, mpsample[ nseries-1 ] ) then
                  abc := abc * 1; }

             // check
            { if length( mpsample[ nseries-1 ] ) < 1 then
             begin
                abc := abc * 1;
                exit
             end;

             if not xisordered( mpsample[ nseries-1 ] ) then
             begin
               abc := abc * 1;
               exit;
             end; }
             // end check

           rx[ i ] := nseries - 1; // ???

           setlength( mpsegs[ nseries-1 ], nallsamples +1 );
           if not Segment2Intdynarr( vysegs, vyserid * ( nallsamples +1 ), ( nallsamples + 1), mpsegs[ nseries-1 ] ) then
           begin
             abc := abc * 1;
             exit;
           end;

              // data check
             {if not xisordered( mpsample[ i ] ) then
             begin
               abc := abc * 1;
               exit;
             end;

             if sumsegs( mpsegs[ nseries-1 ], nallsamples ) <> length( mpsample[ nseries-1 ] ) then
             begin
                abc := abc * 1;
                exit;
             end;

             if not IsorderedMPsample then
             begin
                abc := abc * 1;
                exit;
             end; }
             // end data check

        end;

      end;

except
 exit
end;
result := inrange( rx[ cbser ], 0, nseries-1 ) and inrange( rx[ ceser ], 0, nseries-1 );
end;

function NewReplacerOf( const rz : Tptbrancharr; var id : integer ) : boolean;
var i, j, nw : integer;
begin
result := false;
try

id := -1;

nw := rz[ cn ];
if nw > high( mastfreqdir ) then
begin
  nw := nw * 1;
  exit;
end;


 if length( mastfreqdir[ nw ] ) > 0 then
   for j := 0 to high( mastfreqdir[ nw ] ) do
   begin
    i := mastfreqdir[ nw, j ];
    if mastarr[ i, cn ] > 0 then
     if ( rz[ cbser ] = mastarr[ i, cbser ] ) and
        ( rz[ ceser ] = mastarr[ i, ceser ] ) then
    begin
     id := i;
     result := true;
     break
    end;
   end;

except
 exit
end;
end;



function Cirecs2Mastarr( const rcirecs : tcirecs; const rncirecs : integer; const ry, rysegs, ryi1arr : tintegerdynarray): boolean;
var i, j, k, ryserid, qqcda :integer; w : tintegerdynarray; r : Tptbrancharr; foundid : integer;
begin
result := false;
try

  if nmast + rncirecs >= high( mastarr ) then
        setlength( mastarr, length( mastarr ) + 5000 );

  if rncirecs > 0 then
    for i := 0 to rncirecs-1 do
    begin

       r := rcirecs[ i ];

       if not Setserpair( r, ry, ryi1arr, rysegs ) then
             qqcda := qqcda * 1;

       if Newreplacerof( r, foundid ) then
       begin
         r[ cid ] := foundid;   // double series already exists
         {inc( nextras );
         mastextras[ nextras ] := r; }
       end
       else
      // if ToCurrpair( r[ cbser ], r[ ceser ] ) and ( not FindIntPair( besers_dir ))then
       begin
        if nmast < high( mastarr ) then
        begin

        //---------------------------------------------
          { if ( r[ cd1 ] = 0 ) and ( r[ cd2 ] = 0 ) and MastCommonTerminal( r[ cidleft], r[ cidright ] ) then //????? 2010 question
            begin
             // drop this pattern
             result := true;
             exit;
            end; }
        //---------------------------------------------

            inc( nmast );

            mastarr[ nmast ]       := r;

            mastarr[ nmast, cid ]  := nmast;

            tomppdir( r[ cn ], nmast, mastfreqdir );

         //   Insertintpair( besers_dir );

        end;

       end;

    end;

except
 exit
end;
result := true;
end;


function replacertype( x : Tptbrancharr ) : integer;
begin
result := -1;

   if ( x[ cbser ] >= 0 ) and ( x[ ceser ] >= 0 )
     then result := 0 // mpreplace
     else
     if inrange( x[ cbser ], -maxint + 1, -1  ) and inrange( x[ ceser ], -maxint + 1, -1  )
      then result := 1 // y-replace
       else if ( x[ cbser ] > -maxint ) and ( x[ ceser ] > -maxint ) then result := 2; // mixed y and MP

end;


function SearchSersInMpsample( var rcirec : Tptbrancharr; rnds : integer; const rds : tmpp ): boolean;
var i, j, kk, nsn, ixq, jxq :integer;
begin
result := false;
try

  {if FirstMPRepeats( ixq, jxq ) then
  begin
    nsn := nsn * 1;
  end;}

  for j := cbser to ceser do
   if length( serfreqdir[ rnds ] ) > 0 then
    for i := 0 to High( serfreqdir[ rnds ] ) do
     begin

       if IdentDynSer( mpsample[ serfreqdir[ rnds, i ] ], rds[ j - cbser ], rnds ) then
       begin
         rcirec[ j ] := serfreqdir[ rnds, i ];
         if not inrange( rcirec[ j ], 0, nseries-1 ) then
           kk := 123;
         break;
       end;

     end;


 { if FirstMPRepeats( ixq, jxq ) then
  begin
    nsn := nsn * 1;
  end; }

except
 exit
end;
result := true;
end;


function InMix22( x :  tmpp; n : integer ): boolean;
var i, w : integer;
begin
result := true;
try

  for i := 0 to n - 2 do
   if x[ 1, i ] > x[ 0, i+1 ] then
   begin
    w := 1;
    //showmessage('InMix22 pattern dropped');
    exit;
   end;

except
 //showmessage('Inmix: exception');
 exit;
end;
result := false;
end;

function BpTofile( const datnam : string ) : boolean;
var i : integer; f : file of Treenode; r : Treenode;
begin
result := false;
try
 try

  if length( bp ) > 0 then
  begin

   assignfile( f, datnam + '.bpf' );
   rewrite( f );

   for I := 0 to high( bp ) do
   begin
     r := Treenode( bp[ i ]^ );
     write( f, r );
   end;

  end;

 finally

   closefile( f );

 end;

except
 exit
end;
// data read-back check:
result := BpFromFile( datnam );
end;

function BpFromfile( const datnam : string ) : boolean;
var i : integer; f : file of Treenode; r : Treenode;
begin
result := false;
try
 try

   assignfile( f, datnam + '.bpf' );
   reset( f );

   finalize( bp );
   setlength( bp, filesize( f ) );

   for I := 0 to High( bp ) do
   begin
     new( bp[ i ] );
     read( f, Treenode( bp[ i ]^  ));
   end;

   nnodes := high( bp );

   for I := 0 to nprim do
   with bp[ i ]^ do
   begin
     left  := nil;
     right := nil;
   //  len   := 1;
   //  level := 0;
   end;

   // Update left, right pointers:
   for I := nprim+1 to High( bp ) do
   with bp[ i ]^ do
   begin

     left := bp[ idleft ];
     if left^.ID  <> idleft  then
     begin
      showmessage( 'BpFromfile error: left^.ID  <> idleft');
      exit;
     end;

     right := bp[ idright ];
     if right^.ID <> idright then
     begin
      showmessage( 'BpFromfile error: right^.ID  <> idright');
      exit;
     end;

   end;

   // bp check:

 finally

   closefile( f );

 end;

except
 exit
end;
result := true;
end;

function GenMastTofile( const datnam : string ) : boolean;
var i : integer; f : file of Tptbrancharr;
begin
result := false;
try
 try

  if length( mastarr ) > nprim then
  begin

   assignfile( f, datnam + '.mas' );
   rewrite( f );

   for I := nprim+1 to high( mastarr ) do
     write( f, mastarr[ i ] );

  end;

 finally

   closefile( f );

 end;

except
 exit
end;
// data read-back check:
result := GenMastFromFile( datnam );
end;

function GenMastFromFile( const datnam : string )  : boolean;
var i : integer; f : file of Tptbrancharr;
begin
result := false;
try
 try

   assignfile( f, datnam + '.mas' );
   reset( f );

   setlength( mastarr, nprim + filesize( f ) );

   i := nprim;
   while not eof( f ) do
   begin
     inc( i );
     read( f, mastarr[ i ] );
   end;

   nnodes := i;

 finally
    closefile( f )
 end;
except
 exit
end;
result := true;
end;


function SetCIrec( const i, j, nds, rd1, rd2, insamples : integer; p : extended; var x : Tptbrancharr ): boolean;
var leftlev, rightlev, leftlen, rightlen : integer;
begin
result := false;
try

  leftlev  := mastarr[ i, clev ];
  rightlev := mastarr[ j, clev ];

  leftlen  := mastarr[ i, clen ];
  rightlen := mastarr[ j, clen ];

  x[ cn ]      := nds;

  x[ cbser ]   := -maxint;

  x[ ceser ]   := -maxint;

  x[ cidleft ] := i; //y[ i, cid ];
  x[ cidright] := j; //y[ j, cid ];

  x[ clev ]    := max( leftlev, rightlev ) + 1;
  x[ clen ]    := leftlen + rightlen;

  x[ cd1 ]     := rd1;
  x[ cd2 ]     := rd2;

  x[ cp ]      := round( p * maxint );

  x[ cextra ]  := -1; // when no node with same doubleser exists

  x[ csamp ]   := insamples;

except
 exit
end;
result := true;
end;

function SearchMastarrReplacer( var x : Tptbrancharr ) : boolean;
var i, j, ndebug :integer;
begin
result := false;
try

  // I.e., does the node series pair already exist in masterrecs?

  for i := 0 to nmast do
    if ( x[ cbser ] = mastarr[ i, cbser ] ) and
       ( x[ ceser ] = mastarr[ i, ceser ] ) then
        begin
          x[ cextra ] := i; // found. save id
          result := true;
          exit;
        end;

except
 exit
end;
end;



end.
 
