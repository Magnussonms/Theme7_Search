Unit Udxgroup;

Interface

uses dialogs,  utypes, udiotool,
 udallcom, udstring;

Const

 MaxGs = 20;
 MaxFs = 20;

 xincrement = 10000;

Type

TgList = array[ 1..MaxGs ] of TboolTwoInt;
TgCrits= array[ 1..MaxGs ] of boolean;

TfList = array[ 1..MaxFs ] of TfuncOneInt;


TcGroups = class( TcAllcomb )

   Constructor create;
   Destructor  destroy; override;

   Procedure Add2E( id : longint ); virtual;
   procedure SortE( f : TfuncOneInt ); virtual;
   procedure OppositSort( f : TfuncOneInt ); virtual;

   Procedure InitE; virtual;
   Procedure OutSortedList( f : tfunconeint ); virtual;

   function MakeWeightedCompatDir( gnum, fnum : longint) : boolean;

   Procedure OutGroup( comb : tcomb; n : longint ); virtual;

   Procedure SelectGroup( group : tcomb; n : longint ); virtual;

   Procedure OutAll; virtual;

   {Function FunctionMenu( var num : byte; var maximize : boolean ) : boolean;virtual;}

 { Menus }

   function BestCombMenu : boolean; virtual;

   Private

    E : TpTimexArray;
    Nelements : longint;

    dx, fdx : TpTimExArray;
     x : TDynSmallIntArray;

     fList : Tflist;
     fnames : array[ 1..10 ] of string[25];

     gList : TgList;
     gCrits: TgCrits;
     gnames : array[ 1..10 ] of string[25];

end;

   Function TimeExclusive( x, y : integer) : boolean;

   Procedure WriteTpTimExArray( var tx : text;  pa : TpTimExArray; n : longint );
   Procedure WriteTDynSmallIntArray( var tx : text;  pa : TDynSmallIntArray; n : longint );

var funcnum : byte;
    maximize : boolean;
    
    vcGroups : TcGroups;

Implementation
uses urawdata, ubpfunctions, uselbuftools, umpmtfunctions, utruth, uvariables, udoubleseries, forms, Controls, main, upatfunctions, ugroups, uddura;

Function TimeExclusive( x, y : integer) : boolean;
var i, ib, ie, j, jeser, jbser, jb, je, nx : integer;
begin
//if not assigned( vtsp ) then exit;
//with vtsp do
//begin

 result := false;

 j := 1;

 jbser := bp[ y ]^.b_ser;
 jeser := bp[ y ]^.e_ser ;

 nx := nofnode( x );

 If ( nofnode( x ) > 0 ) and ( nofnode( y ) > 0 ) then
  For i := 1 to nx do
  begin

   While ( j < nofnode( y ) ) and ( SerT( jeser ,j ) < SerT( bp[ x ]^.b_ser,i )) do inc(j);

   If not ( SerT( bp[ x ]^.e_ser, i ) < SerT( jbser, j ) ) then begin

      ib := SerT( bp[ x ]^.b_ser, i );  ie := SerT( bp[ x ]^.e_ser, i );
      jb := SerT( jbser, j );  je := SerT( jeser, j ) ;

      if ( ib >= jb ) and ( ib <= je ) then exit;
      if ( ie >= jb ) and ( ie <= je ) then exit;

      if ( jb >= ib ) and ( jb <= ie ) then exit;
      if ( je >= ib ) and ( je <= ie ) then exit;

   end;

  end;

  result := true;

// end;
end;



Constructor TcGroups.create;
var i : longint;
begin
 inherited create;

 new( E );

 new( dx ); new( fdx );

 setlength( x, xincrement );

{ Gs :  Boolean relations between Ids : }

  gList[ 1 ] := TimeExclusive; //{or not}  {illegal procedure ref TPW!!}

{ gList[ 2 ] := TimeFullyIncluded; or not
 gList[  3] := CommonPrimInstances; or not}

 for i := 1 to MaxGs do gCrits[ i ] := true;

 gnames[ 1 ] := 'TimeExclusive';
{ gnames[ 3 ] := 'TimeFullyIncluded';
 gnames[ 5 ] := CommonPrimInstances; }

{ Fs : Values or Weights or Parameters of Single Ids : }


 fList[1] := xPatDuration;
 fList[2] := xLengthOfNode;
 fList[3] := xLevelOfNode;
 fList[4] := xNofNode;
 fList[5] := xFreqLenOfNode; {PrimInstancesOfNode}
 fList[6] := xInterOrder;

 fnames[ 1 ] := 'DURATION';
 fnames[ 2 ] := 'LENGTH';
 fnames[ 3 ] := 'LEVEL';
 fnames[ 4 ] := 'FREQUENCY';
 fnames[ 5 ] := 'FREQUENCY*LENGTH';
 fnames[ 6 ] := 'INTERACTIVENESS';


end;

Destructor TcGroups.destroy;
begin

 dispose( dx ); dx := nil;
 dispose( fdx ); fdx := nil;
 finalize( x );
 x := nil;

 dispose( E ); E := nil;

 inherited destroy;

end;

 
Procedure TcGroups.Add2E( id : longint );
begin

 inc( Nelements );

 {fgroups.panel1.caption := 'Ne=' + int2str(Nelements);
 fgroups.panel1.show;}

 if Nelements > MaxIds2017 then begin

   showmessage( 'UDxGroup: Nelements > TIdsArray' );
   halt;

 end;

 E^[ Nelements ] := id;

end;

procedure TcGroups.SortE( f : TfuncOneInt );
var
   J, K      : longint;
   ThisValue : longint ;                                    {Mod. #1}
   ThisId    : longint;
   worklist  : TpTimExArray;
begin

{writeln('Begin SortSIR:  Ne=', Nelements ); }        {Mod. #3}

new( worklist );

{writeln(maxavail); readln;}

{for j := 1 to Nelements do begin
 worklist^[j] := f( E^[j] );
 writeln( E^[j], ' ', worklist^[j] );
end;
readln;}

   if Nelements <= 1 then exit;                             {Mod. #2}
   for J := 2 to Nelements do
      begin
         ThisValue := worklist^[J] ;
         ThisId    := E^[ j ] ;
         K := J - 1;
         while (K > 0) and (ThisValue > worklist^[K] )  do            {Mod. #4}
            begin
               workList^[K + 1] := workList^[K];
               E^[K + 1] := E^[K];
               K := K - 1
            end;
         E^[ K + 1 ] := thisId;
         WorkList^[ k+1 ]  := thisvalue;
      end;
 {writeln(Nelements, ' entries sorted') ;}                   {Mod. #3}
 dispose( worklist ); worklist := nil;
end;

procedure TcGroups.oppositSort( f : TfuncOneInt );
var
   J, K      : longint;
   ThisValue : longint ;                                    {Mod. #1}
   ThisId    : longint;
   worklist  : TpTimExArray;
begin
{writeln('Begin SortSIR:  Ne=', Nelements ); }        {Mod. #3}

New( worklist );

{writeln(maxavail); readln;}

for j := 1 to Nelements do worklist^[j] := f( E^[j] );

   if Nelements <= 1 then exit;                             {Mod. #2}
   for J := 2 to Nelements do
      begin
         ThisValue := worklist^[J] ;
         ThisId    := E^[ j ] ;
         K := J - 1;
         while (K > 0) and (ThisValue < worklist^[K] )  do            {Mod. #4}
            begin
               workList^[K + 1] := workList^[K];
               E^[K + 1] := E^[K];
               K := K - 1
            end;
         E^[ K + 1 ] := thisId;
         WorkList^[ k+1 ]        := thisvalue;
      end;
 {writeln(Nelements, ' entries sorted') ; }                  {Mod. #3}
 dispose( worklist );
end;


Procedure TcGroups.InitE;
var id : longint;
begin

 Nelements := 0;
//with vtsp do
 for id := nprim+1 to nnodes do
  if isselected( id ) then Add2E( id );

{ OutSortedList( f ); readln;}
end;

Procedure TcGroups.OutSortedList( f : tfunconeint );
var i : longint; z : string;
begin
 z := '';
 for i := 1 to Nelements do z := z +  int2str( E^[ i ] ) +  '   '  + int2str( f( E^[i]) );
end;

Procedure WriteTDynSmallIntArray( var tx : text;  pa : TDynSmallIntArray; n : longint );
var i , ix: longint;
begin
{writeln('WriteTDynSmallIntArray'); readln;}
 ix := 0;
 writeln( tx, n );
 for i := 1 to n do begin
   ix := i;
   write( tx, pa[i] :7 );
   if ix mod 10 = 0 then writeln(tx);
 end;
 if ix mod 10 <> 0 then writeln(tx);
end;


Procedure WriteTpTimExArray( var tx : text;  pa : TpTimExArray; n : longint );
var i, ix : longint;
begin
{writeln('WriteTpTimExArray'); readln;}
  ix := 0;
 writeln( tx, n );
 for i := 1 to n do begin
   ix := i;
   write( tx, pa^[i] :7 );
   if ix mod 10 = 0 then writeln(tx);
 end;
 if ix mod 10 <> 0 then writeln(tx);
end;


Procedure TcGroups.OutAll;
var tx : text;
begin
{writeln('OutAll'); readln;}

OpTextWrite( tx, 'dx.x' );

{ WriteTpTimExArray( tx, E, Ne );}

 WriteTpTimExArray( tx, fdx, Nelements );

 WriteTpTimExArray( tx, dx, Nelements+1 );

 WriteTDynSmallIntArray( tx, x, dx^[ Nelements+1 ] );

closefile( tx );

{writeln('Out of OUTALL'); readln;}
end;

function IsSizeOk( kk, nn : integer ) : boolean ;
begin
result := false;
 if kk div nn > 50 then
  if MessageDlg(int2str(kk div nn) + ' is very high (>50) -- may take very long or possibly make the program unstable. Continue?',
  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
  begin
   screen.cursor := crdefault;   
   exit;
  end; 
result := true;
end;


function TcGroups.MakeWeightedCompatDir( gnum, fnum : longint) : boolean;
var i, j, k, lastcount : longint;
begin
result := false;

dx^[1] := 1;

k := 0;
lastcount := 1;

 for i := 1 to Nelements do
 begin

   k := dx^[i];

   for j := 1 to Nelements do
    if {glist[gnum]( E^[i], E^[j] ) feb95} timeexclusive( E^[i], E^[j] ) = gcrits[ gnum ] then
    begin

     if ( k >= high( x )) then 
     begin
       try
        setlength( x, length( x ) + xincrement );
       except
        showmessage( 'Job too big: No more memory available.' );
        showmessage( 'Try to start with a smaller selection of your patterns.');
        exit;
       end;
      end;

     x[ k ] := j;      

     inc( k );

     if (( k div nelements ) > 50 ) and (( k div nelements ) > round( lastcount * 1.25 )) then
     begin
       lastcount := k div nelements;
       if not IsSizeOk( k, nelements ) then exit;
     end;  


   end;

   dx^[ i+1 ] := k ;
   x[ k ] := -99;
 end;

 for i := 1 to Nelements do fdx^[i] := flist[ fnum ]( E^[i] );

//  showmessage(int2str( nelements ) + ' patterns each COMPATIBLE with AVE. ' + int2str(k div Nelements) + '  others');
  fgroups.AveNonoverEdit.text := int2str(k div Nelements);

  fgroups.refresh;

 if k div Nelements > 50 then
  if MessageDlg(int2str(k div Nelements) + ' is very high (>50) -- may take very long or possibly make program unstable. Continue?',
  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
  begin
   screen.cursor := crdefault;   
   exit;
  end;

  OutAll;

result := true;  

end;


Procedure TcGroups.OutGroup( comb : tcomb; n : longint );
var i, lin : longint;  z : string;
begin
lin := 50;
z := '';

  for i := 1 to n do begin

    z := z + int2str( E^[ comb[ i ] ] );

  end;
  inc( lin, 30 );
end; 

Procedure TcGroups.SelectGroup( group : tcomb; n : longint );
var i : longint;   z : string;
begin
//with vtsp do
//begin
{showmessage('Ids of patterns in the group: ');}
z := 'Group IDs :';

for i := 1 to n do z := z + int2str( E^[i]) + ' ' ;

InitNodeSelection( nnodes, false );

 for i := 1 to n do select( E^[ Group[ i ] ] );

 BPselection2SortedArr( nprim+1, nnodes );

//end;
end;


{Procedure MinMaxFunction( var ch : char );
begin
Setmenu_Window; Clrscr;
 writeln;
 writeln( 'FOR PATTERN PARAMETER CHOSEN');
 writeln;
 writeln;
 writeln( ' 1  Find combination with MIN SUM for the parameter ');
 writeln;
 writeln( ' 2  Find combination with MAX SUM for the parameter ');
 writeln;
 writeln ;
 write( ' ESC to quit this menu');

 Repeat  ch := UpCase( readkey ); until ch in ['1'..'2', #27 ] ;

end;
 }
 (*
Function TcGroups.FunctionMenu( var num : byte; var maximize : boolean ) : boolean;
var ch : char;
    minmax, aspect: string[10];
begin

aspect := 'none';

minmax := 'MAXIMIZE' ;
maximize := true;

if ch in ['1'..'6'] then begin
   aspect := fnames[ pos( ch, '123456789') ];
   num    := pos( ch, '123456789');
 end;

 if ch = 'C' then FunctionMenu := true
             else FunctionMenu := false;

end;
*)

function TcGroups.BestCombMenu : boolean;
var
    BestComb, fBestComb : Tcomb;
    BestLen : longint;
begin
result := false;
try

 if funcnum in [1..6] then
 begin

     InitE;

     {glist[ 1 ] := TimeExclusive;} {!!!!! invalid procedure reference , TPW !!!!!}

     gcrits[1 ] := true;

     try
      screen.cursor := crhourglass;
      if not MakeWeightedCompatDir( 1, funcnum ) then
      begin
       screen.cursor := crdefault;
       exit;
      end;
      finally
       screen.cursor := crdefault;
      end;

     FindBestComb( dx, fdx , nelements , X, BestComb, fBestComb, BestLen );

     SelectGroup( BestComb, BestLen );

     fgroups.groupgrid.cells[ 1, 0 ] := int2str( bestlen );

  end;

except
 exit
end;
result := true;
end;



end.
