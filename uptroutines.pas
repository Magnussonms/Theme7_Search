unit uptroutines;

interface

uses forms, types, utypes, {ufastinput,}
system.threading, system.SyncObjs, system.Diagnostics, classes;

function GetNreplacelistentries: integer;

//function ptElimredund: boolean;

//function ptHasBurst( id : integer ) : boolean;

function add2ptbp( i : integer; x : Tptbrancharr ) : boolean;

function add2replacelist( i : integer; x : Tptbrancharr ) : boolean;

//function ReplaceNodes( iparam : integer ): boolean;

//function getnonterminals( id : integer; var x : tintegerdynarray ): boolean;

//function ptInitNonTermNode( ia : integer ) : boolean;


//function ptSamplesers2xtimes: boolean;

//function mpmt2samplesers: boolean;

//function GetMaxfoundlevlen_ptbp: integer;

//function ptpairexists( x : Tptbrancharr ) : integer;

//function bpserpairexists : integer;

function checkdynser( x : tintegerdynarray ): boolean;

//function ptInitzbp : boolean;

//function testfinalptbranch( x : Tptbrancharr ) : boolean;

//function ptCheckFinal_ptbp: boolean;

//function UpdateBserEser: boolean;

var ptbp : Tptbp;

    replacelist : array of Tptbp;

    ptnseries : integer;

    ptnnodes : integer;
    ptnprim  : integer;

    maxfoundlen, maxfoundlev : integer;

    //patrow : tintegerdynarray;

implementation
uses sysutils, udynlists, math, utci, urawdata, ucitools, uvariables, dialogs;


(*
  Function ptIndexInSeries( SerNum , time : integer ): integer ;
  var k, i : integer;
  begin
  result := -1 ;
  try

    k := 0;
    for  i := mp[ SerNum ] to mp[ SerNum + 1 ] -1   do
    begin
     k := Succ( k );
     if xTimes[ i ] = Time  then
     begin
      result := k ;
      exit ;
     end;
    end;

  except
    exit
  end;
  end;

*)
(*Function ptOther_End( ThisEnd : char ; inode : integer ; Time : integer ): integer;
var k, t, q, w : integer;
begin

  result := -1;
  t := -7;
  try
  { showmessage(sk,'Other_End:  ThisEnd, Time =',thisend,'  ',time ); }
  //with p^ do
   if  ThisEnd in ['F','f','B','b'] then
   begin
    q := ptbp[ inode, cbser ];
    w := ptbp[ inode, ceser ];
   end
   else
   begin
    q := ptbp[ inode, ceser ];
    w := ptbp[ inode, cbser ];
   end;

    k := ptIndexInSeries( q, Time ) ;

   // t := xTimes[ mp[ w ] -1  +  k  ] ;

    t := samplesers[ isample, w, k ];

  except
   exit
  end;
  result := t;

end;
*)

(*Procedure ptPatOneOcc( k, idin : integer; first, last : longint; ut : boolean; var elepos :longint);
{ elepos  >   must be 0 at each ptPatOneOcc external calls
  ut      >   dicides output/no output                         }
begin
try

   if  ptbp[ idin, cidleft ] > nprim  then
       begin
         ptPatOneOcc( k, ptbp[ idin, cidleft ], first, ptOther_End('f', ptbp[ idin, cidleft ], first ), ut, elepos );
        end
        else
        begin
          elepos := Succ(  elepos );
          Pattab[ k, elepos ] := first ;
        end;

   if  ptbp[ idin, cidright ] > nprim  then
         ptPatOneOcc( k, ptbp[ idin, cidright ], ptOther_End('e', ptbp[ idin, cidright ], last ) , last,  ut, elepos)
       else
       begin
         elepos := Succ( elepos );
         PatTab[ k, elepos ] := last ;
       end;

except
  exit
end;
end;
*)

function PtGetPrimIds( idx : integer; var idslist : tintegerdynarray ) : boolean;
procedure xxx( id : integer );
begin
(*

      if id > ptnprim then xxx( ptbp[ id, cidleft ] );

      if id <= ptnprim then
      begin
        setlength( idslist, length( idslist ) +1 );
        idslist[ high( idslist ) ] := id;
      end;

      if id > ptnprim then xxx( ptbp[ id, cidright ] );


*)end;
begin
result := false;
try
 finalize( idslist );
 xxx( idx );
except
 exit;
end;
result := true;
end;

Function ptSeriesInSeries( a, b : Tintegerdynarray; na, nb : integer ) : boolean;
var i, j, k : integer;

begin
result := false;
try

  if na > nb then exit;

  k := 0;
  for i := 0 to na-1  do
  begin
   for j := k to nb-1 do
    if a[ i ] = b[ j ] then
    begin
      k := j+1;
      break;
    end;
    exit;
  end;

except
exit;
end;
result := true;
end;

(*

  function ptElimredund: boolean;
  var iz : integer; pattabarr : array[0..1] of Tmpp;
    i, j, k, m, m1, nunselected, count : integer;
    termdir : tmpp; ok : boolean;
        function ptPatUpTabs( NodeID : longint; iw : integer ) : boolean;
        var i, j, elep, qfirst, qlast : longint ; row : array[ 0..50 ] of integer;
          Procedure ptPatOneOcc( iocc, idin : integer; first, last : longint; ut : boolean; var elepos :longint);
          { elepos  >   must be 0 at each ptPatOneOcc external calls
            ut      >   dicides output/no output                         }
          begin
          try

             if ptbp[ idin, cidleft ] > nprim  then
                   ptPatOneOcc( iocc, ptbp[ idin, cidleft ], first, ptOther_End('f', ptbp[ idin, cidleft ], first ), ut, elepos )
                  else
                  begin
                    elepos := Succ(  elepos );
                    row[ elepos-1 ] := first;
                    Pattabarr[ iw, elepos-1, iocc ] := first ;
                  end;

             if ptbp[ idin, cidright ] > nprim  then
                   ptPatOneOcc( iocc, ptbp[ idin, cidright ], ptOther_End('e', ptbp[ idin, cidright ], last ) , last,  ut, elepos)
                 else
                 begin
                   elepos := Succ( elepos );
                   row[ elepos-1 ] := last;
                   PatTabarr[ iw, elepos-1, iocc ] := last ;
                 end;

          except
            exit
          end;
          end;

        begin
         result := false;
         try

            for i := 0 to ptbp[ nodeid, cN ] -1 do
            begin

               elep := 0;

               qfirst := samplesers[ isample, ptbp[ nodeid, cbser ], i ];
               qlast  := samplesers[ isample, ptbp[ nodeid, ceser ], i ];

               ptPatOneOcc( i, nodeid,
                  xtimes[ mp[ ptbp[ nodeid, cbser ]] + i ],
                  xtimes[ mp[ ptbp[ nodeid, ceser ]] + i ], false, elep  );

           end;
         except
          exit
         end;
        result := true;
        end;


  begin
  result := true;
   try

      RedunDrops := 0;

   //   if not SetDependenceForSelection then exit;

      // unselect dependent patterns
  {    for I := nprim+1 to nnodes do
       if not bp[i]^.indep then
         bp[ i ]^.selected := false; }

      for i := 1 to ptnnodes do
        ptbp[ i, csel ] := 1;

      setlength( termdir, ptnnodes+1 );

      for i := ptnprim + 1 to ptnnodes do
        if not ptGetprimIds( i, termdir[ i ] ) then exit;

     nunselected := 0;
     count       := 0;

     setlength( pattabarr[0], 100, 100 );
     setlength( pattabarr[1], 100, 100 );

  //  tparallel.for( ptnprim+1, ptnnodes, procedure( id : integer )
  for i := ptnprim+1 to ptnnodes do
    begin

      ptPatUpTABs( i, 0 );
      iz := -1;

      for j := ptnprim + 1 to ptnnodes do
             begin
              break; //!!
                if ( i <> j ) and ( ptbp[ j, csel ] = 1 ) and ( ptbp[ i, cn ] = ptbp[ j, cn ] ) and
                   ( ptbp[ i, clen ] <= ptbp[ j, clen ] ) then
                   if ptSeriesInSeries( pattabarr[ 0, i ], pattabarr[ 1, j ], ptbp[ i, cn ], ptbp[ j, cn ] ) then
                   begin

                      ptPatUpTABs( j, 1 );

                      ok := false;
                      m1 := 0;
                      for k := 0 to High( termdir[ i ] ) do
                      begin

                         if m1 <= high( termdir[ j ] ) then
                         for m := m1 to High( termdir[ j ] ) do
                           if termdir[ k ] = termdir[ m ] then
                             if IdentDynLists( pattabarr[ 0, k ], pattabarr[ 1, m ] ) then
                             begin
                               ok := true;
                               m1 := m+1;
                               break;
                             end;

                         if not ok then break; // no match for this coulumn in i

                      end;

                      if ok then
                      begin
                        iz := i;
                        //tinterlocked.Increment( nunselected );
                        break;
                      end;

                      end;

             end;
     end;




  {      TThread.Queue(TThread.CurrentThread,
        procedure
        begin
         if inrange( iz, ptnprim, ptnnodes ) then
          ptbp[ iz, csel ] := 0;
        end);  }

     application.processmessages;

     count := 0;
     for I := 1 to ptnnodes do
       if ptbp[ i, csel ] = 1 then
        inc( count );

      if count <> nunselected  then
       showmessage('count <> nunselected');


   except
    exit;
   end;
  result := true;
  end;

*)

function add2ptbp( i : integer; x : Tptbrancharr ) : boolean;
begin
result := false;
try

    if i > high( ptbp ) then
    begin
      setlength( ptbp, i +1 );
    end;

    ptbp[ i ] := x;

except
 exit
end;
result := true;
end;


function add2replacelist( i : integer; x : Tptbrancharr ) : boolean;
begin
result := false;
try

    if i > high( replacelist ) then
    begin
      setlength( replacelist, i +1, 0 );
    end;

    setlength( replacelist[ i ], length( replacelist[ i ] ) +1 );
    replacelist[ i, high( replacelist[ i ] ) ] := x;

except
 exit
end;
result := true;
end;

function GetNreplacelistentries: integer;
var i, m :integer;
begin
result := 0;
try

 m := 0;
 for I := ptnprim+1 to High(replacelist) do
 begin
  inc( result, length( replacelist[i] ) ) ;
 end;

except
 exit
end;

end;

(*
  function ReplaceNodes( iparam : integer ): boolean;
  var i, j, k, iw, m, w1, w2 : integer;
  begin
  result := false;
  try

   m := 0;
   for I := ptnprim+1 to High(replacelist) do
   begin
    inc( m, length( replacelist[i] ) ) ;
   end;

   m := 0;
   if length( replacelist ) > 0 then
     for I := ptnprim+1 to ptnnodes do
     if length( replacelist[ i ] ) > 0 then // there are possible replacements for i
     begin

       for j := 0 to high( replacelist[ i ] ) do
        if replacelist[ i, j, clev ] > ptbp[ i, clev ] then
         if replacelist[ i, j, iparam ] > ptbp[ i, iparam ] then
         if (i <> replacelist[ i, j, 1 ]) and ( i <> replacelist[ i, j, 2 ] ) then
         begin
           w1 := ptbp[ i, clev ];
           w2 := replacelist[ i, j, clev ];
           if w1 <> w2 then
            showmessage('ptbp[ i, clev ] <> replacelist[ i, j, clev ]');

           ptbp[ i ] := replacelist[ i, j ];
           inc ( m );
         end;

     end;

     // Note that the replacement may have a level different from the replaced....

     except
   exit
  end;
  //showmessage( 'm=' + inttostr( m ));
  result := true;
  end;


function getnonterminals( id : integer; var x : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

  if id <= nprim then exit;

  finalize( x );

  addint( x, id );

  for i := 1 to 2 do
   if ptbp[ id, i ] > nprim then
     addintifnew( x, ptbp[ id, i ] ) ;

  if length( x ) = 0 then exit;

  i := 0;
  while i <= high( x ) do
  begin

     for j := cidleft to cidright do
      if ptbp[ x[ i ], j ] > nprim then
       addintifnew( x, ptbp[ x[ i ], j ] );

     inc( i );

  end;

except
 exit
end;
result := true;
end;

*)
(*function mpmt2samplesers: boolean;
var i, j :integer;
begin
result := false;
try

  setlength( samplesers, 1 );

  setlength( samplesers[ isample ], nseries );

  for i := 1 to nseries do // data to samplesers:
  begin
    MT_to_DynArr( i, samplesers[ isample, i-1 ] );
  end;

  // data check:
  for I := 0 to High( samplesers[ isample ] ) do
   if ( mp[ i+2 ] - mp[ i+1 ] ) <> length( samplesers[ isample, i ] ) then
   begin
     showmessage('mpmt2samplesers: error ( mp[ i+1 ] - mp[ i ] +1 ) <> length( samplesers[ isample, i ] )');
     exit;
   end;

except
 exit
end;
result := true;
end;
*)

function checkdynser( x : tintegerdynarray ): boolean;
var i, dummy :integer;
begin
result := false;
try

 for I := 0 to High( x ) - 1 do
   if x[ i ] >= x[ i+1 ] then
   begin
    dummy := 0;
    exit;
   end;

except
 exit
end;
result := true;
end;


(*
  function testfinalptbranch( x : Tptbrancharr ) : boolean;
  var i, j, dummy :integer;
  begin
  result := false;
  try

      for j := 0 to high( x ) do
         if not inrange( x[ j ], 0, maxint ) then
         begin
           dummy := 1;
           exit;
         end;

      if length( samplesers[ isample, x[ cbser ]] ) <>
         length( samplesers[ isample, x[ ceser ]] ) then
         begin
           dummy := 0;
          // exit;
         end;

       for I := cbser to ceser do
        if x[ cn ] <> length( samplesers[ isample, x[ i ]] ) then
        begin
          dummy := 0;
          exit;
        end;

        for j := cbser to ceser do
          if not inrange( x[ j ], 0, high( samplesers[ isample ] )) then
          begin
            dummy := 3;
            exit;
          end;

        if not checkdynser( samplesers[ isample, cbser ] ) then
        begin
          dummy := 0;
          exit;
        end;


        if x[ cd1 ] > x[ cd2 ] then
        begin
          dummy := 3;
          exit;
        end;

    except
      exit
    end;
    result := true;
  end;


function GetMaxfoundlevlen_ptbp: integer;
var i, j, dummy :integer;
begin
result := -1;
try

 maxfoundlev := -1;
 maxfoundlen := -1;

 if ptnnodes > ptnprim then
  for I := ptnprim+1 to ptnnodes do
  begin

    if ptbp[ i, clen ] > maxfoundlen then
     maxfoundlen := ptbp[ i, clen ];

  end;
except
 exit
end;
end;

function ptCheckFinal_ptbp: boolean;
var i, j, dummy :integer;
begin
result := false;
try
  if ptnnodes > ptnprim then
  for I := ptnprim+1 to ptnnodes do
  begin

   if ( ptbp[ i, cbser ] = maxint ) or
      ( ptbp[ i, ceser ] = maxint ) then
      begin
        dummy := 0;
        exit;
      end;

   if not testfinalptbranch( ptbp[ i ] ) then
   begin
    dummy := 0;
    exit
   end;

  end;
except
 exit
end;
result := true;
end;

function ptpairexists( x : Tptbrancharr ) : integer;
var i, j :integer;
begin
result := -1;
 try

   if ptnnodes > ptnprim then
    for i := ptnprim+1 to ptnnodes  do
     if ( ptbp[ i, cbser ] = x[ cbser ] ) and
        ( ptbp[ i, ceser ] = x[ ceser ] ) then
        begin
          j := i;
          result := j;
          exit
        end;

 except
  exit
 end;
end;

function bpserpairexists : integer;
var i, j :integer;
begin
result := 0;
 try

   if ptnnodes > ptnprim then
    for i := 1 to ptnnodes-1  do
     for j := 1 to ptnnodes-1 do
      if i <> j then
       {if ( bp[ i ]^.b_ser = bp[ j ]^.b_ser ) and
          ( bp[ i ]^.e_ser = bp[ j ]^.e_ser ) then}

        if ( ptbp[ i, cbser ] = ptbp[ j, cbser ] ) and
           ( ptbp[ i, ceser ] = ptbp[ j, ceser ] ) then
        begin
          inc( result );
        end;

 except
  exit
 end;
end;


function ptInitzbp : boolean;
var i, j : integer; x : Tptbrancharr; // to hold the terminal list of each ID
begin
result := false;
try

    finalize( ptbp );

{  setlength( ptbp, 50000 );
  for i  := 0 to High( ptbp ) do
    for j  := 0 to High( ptbp[i] ) do
        ptbp[ i, j ] := -1;}

    finalize( replacelist );

{  setlength( replacelist, length( ptbp ));
  for i := 0 to High( replacelist ) do
    finalize( replacelist[ i ] ); }

  //ptnprim := length( samplesers[ isample ] );

  ptnseries := ptnprim;

  ptnnodes  := ptnprim ;

  setlength( ptbp, ptnprim + 1 );

  for i := 1 to ptnprim do
  begin

   ptbp[ i, 0 ] := length( samplesers[ isample, i-1 ] );
   ptbp[ i, cidleft ]  := i;
   ptbp[ i, cidright ] := i;
   ptbp[ i, cbser ]    := i-1;
   ptbp[ i, ceser ]    := i-1;
   ptbp[ i, cd1 ]      := -1;
   ptbp[ i, cd2 ]      := -1;
   ptbp[ i, clev ]     := 0;
   ptbp[ i, clen ]     := 1;
   ptbp[ i, cp ]       := 99;
   ptbp[ i, cburst ]   := 0;

   if bp[ i ]^.selected
    then ptbp[ i, csel ]     := 1
    else ptbp[ i, csel ]     := 0;

   ptbp[ i, clumped ]  := 0;

  end;

except
 exit
end;
result := true;
end;

function ptHasBurst( id : integer ) : boolean;
var found : boolean; topid : integer;
  procedure xx( i : integer );
  begin

    if ( i > ptnprim ) and (i <> topid) then
     if ptbp[ i, cburst ] = 1 then found := true;

    if ptbp[ i, cidleft   ] > ptnprim then xx( ptbp[ i, cidleft  ] );

    if ptbp[ i, cidright ] > ptnprim then xx( ptbp[ i, cidright ] );

  end;
begin
 found := false;
 topid := id;
 xx( id );
 result := found;
end;


function ptInitNonTermNode( ia : integer ) : boolean;
var x : Tptbrancharr;
begin
result := false;
try

  if nprim <> eventtypelist.Count then
  begin
    showmessage('InitNonTermNode (1): nprim <> eventtypelist.Count');
    exit;
  end;

  x := ptbp[ ia ];

 with bp[ ia ]^ do
 begin

    id := ia;

    selected := x[ csel ] = 1;

    lumped   := x[ clumped ] = 1;

    indep    := true;

    isburried  := false;

    error := 0;

  // from ptbp[ id ]:

    n := x[ cn ] ;

    b_ser := x[ cbser ]+1;

    e_ser := x[ ceser ]+1;

    idleft       := x[ cidleft ];
    idright      := x[ cidright ];

  //debug
    if idleft = id then
    begin
      showmessage('idleft = id');
      exit;
    end;

    if idright = id then
    begin
      showmessage('idright = id');
      exit;
    end;
  // end debug

    bd1 := x[ cd1 ];
    bd2 := x[ cd2 ];

    len  :=  x[ clen ];
    level := x[ clev ];

    node_p := x[ cp ] / maxint;

  // end from ptbp[id]


   canlumped   := true;
   leftlumped  := false;
   rightlumped := false;

   canrand     := true;

   //qexclude    := false;

   qFast       := wCItype = 1;
   qcitype     := wCItype = 1;
   qmindist    := wmindist;
   qmaxdist    := wmaxdist;
   qsigncrit   := wsigncrit;

   Burst       := x[ cburst ] = 1;
   hasbursts   := pthasburst( ia ); //or hasorisburst( idr );

   Packet      := false;
   isposassociate := false;
   isnegassociate := false;

   npositive := 0;
   nnegative := 0;

   fillchar( nodefr, sizeof( nodefr ), 0 ) ;

   ninselectedsamples := -1;

   error        := 0 ;


    if not inrange( idleft, 1, ptnnodes ) then
    begin
      showmessage('not inrange( idleft, 1, ptnnodes )');
      exit;
    end;

    if not inrange( idright, 1, ptnnodes ) then
    begin
      showmessage('not inrange( idright, 1, ptnnodes )');
      exit;
    end;

    left  := bp[ idleft ] ;

    right := bp[ idright ] ;


    if bp[ idleft ]^.n > 0  then cpf := n  /  bp[ idleft ]^.n;

    if bp[ idright ]^.n > 0 then cpb := n  /  bp[ idright ]^.n  ;

    redun := false;

    (*
     Lumper( bp[ high( bp ) ], idleft, idright, currsearchparam[ ilumpfactor ] );

       terminalno := -1;

       hasloop := HasEventTypeLoop( high( bp ) );

       isBlock := IdIsBlockBool( id );

       iscyclical := IsCyclicalBool( high( bp ) );

       ghostcycle   := false;
    {   if iscyclical then
        ghostcycle := IsIdGhostCycleBool( high( bp ) );  //Error in routine!!!!!!!!!!!!!!!}


    //   if ( level > 1 ) and  ( currsearchparam[ ihasburstcomponent ] > 0 ) then
        if not ( hasbursts = hasburst( nnodes ) ) then
          showmessage('hasbursts ERROR in InitNonTerm..');

       marked       := false;

       //nsamples := NodeInPeriods( id );

       percentsamples := round(( NodeInPeriods( id ) / getnperiods ) * 100. );

       fillchar( Nodefr, sizeof( nodefr ), 0 );

       nodefr := FRcurrent;



   nactors   := 0;
   nswitches := 0;

 end;

 {with bp[ high( bp ) ]^ do
  if not NActorsInPat( id, nactors, nswitches ) then exit; }

 {if not CheckLeftRightPointers and CheckBp then
 begin
  showmessage('InitNonTermNode: not CheckLeftRightPointers and CheckBp: error')
 end;}

except
 exit
end;
result := true;
end;
*)

(*function ptSamplesers2xtimes: boolean;
var i, j, qq, nn :integer;
begin
result := false;
try

 qq := mp[ nseries ];

 nn := nseries;

 setlength( xtimes, 200000 );
 setlength( mp, 10000 );

 for I := nn+1 to ptnseries do //length( samplesers[ isample ] ) do
 begin

   for j := 0 to serlengths[ isample, i-1 ] do //High( samplesers[ isample, i-1 ] ) do
    xtimes[ mp[ i ] + j ] := samplesers[ isample, i-1, j ];

   mp[ i+1 ] := mp[ i ] + serlengths[ isample, i-1 ]; //length( samplesers[ isample, i-1 ]) ;

   nseries := i;

 end;

 if nseries <> ptnseries {length(  samplesers[ isample ] )} then exit;


except
 exit
end;
result := true;
end;
*)






(*function UpdateBserEser: boolean;
var i, j, dummy, nsamples :integer;
begin
result := false;
 try

  nsamples := 1 ; //!!!!

  if ptnnodes > ptnprim then
    for I := ptnprim+1 to ptnnodes do
      if not SetNodeDoubleSeries( ptbp[ i ] ) then
      begin
        dummy := 0;
        exit
      end;

 except
   exit
 end;
result := true;
end; *)


end.


