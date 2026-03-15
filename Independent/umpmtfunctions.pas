unit umpmtfunctions;

interface

uses utypes, types;

//function CheckXtimes: boolean;

//function EtMPoccs2Intarray( var A : Tintegerdynarray ) : boolean;

//Procedure SetT( serid, i : integer; value : integer );
//Procedure SetTime( idnode, be, i, value : longint );

//Procedure AssE( i, v : integer);

//Procedure GetMinMaxTime;

//function Devide_MT_by( Devider : integer ) : boolean;

Function IndexInSeries22( SerNum , time : integer ): integer ;

//Function Other_End( ThisEnd : char ; p : branch ; Time : integer ): integer;


function NofSer( serid : integer ): integer;
Function SerT( serid, i : integer ): integer;
Function GetNseries : integer;

Function DoubleProIdentSer( serid : integer; dseries : Tdyndouble_Series; col : integer) : integer;

//function IsOkSeries( serid : integer ) : boolean;

Function Other_End22( const ThisEnd : char ; const p : branch ; const Time : integer ) : integer;


implementation
uses uio24, u7fastarrays, urawdata, ubpfunctions, dialogs, sysutils, uvariables, uvarioustools, udynlists,
usertools, udcommon, math;

Function IndexInSeries22( SerNum , time : integer ): integer ;
var i : integer;
begin
result := -1 ;
try

  for  i := 0 to high( SerNum ) do
  begin
   if mpsample[ SerNum, i ] = Time  then
   begin
    result := i ;
    exit ;
   end;
  end;

 showmessage('IndexInSeries: error  ' + inttostr( time ) + ' NOT in series no ' +
    inttostr( SerNum ));

except
  exit
end;
end;

Function Other_End22( const ThisEnd : char ; const p : branch ; const Time : integer ) : integer;
var k, t, q, w : integer;
begin
result := -1;
t := -7;
if time < 0 then
begin
 showmessage('Other_End: negative Time=' + inttostr( time ));
 exit;
end;
try
{ showmessage(sk,'Other_End:  ThisEnd, Time =',thisend,'  ',time ); }
with p^ do
 if  ThisEnd in ['F','f','B','b'] then
 begin
  q := b_ser;
  w := e_ser;
 end
 else
 begin
  q := e_ser;
  w := b_ser;
 end;

  k := IndexInSeries22( q, Time ) ;

  t := mpsample[ w, k ];

except
 exit
end;
result := t;
end;

(*
  function EtMPoccs2Intarray( var A : Tintegerdynarray ) : boolean;
  var i : integer;
  begin
  result := false;
  try

    finalize( A );
    for i := 1 to high( mp ) -1 do
     if not addint( A, mp[ i+1 ] - mp[ i ]) then exit;

  except
   exit;
  end;
  result := true;
  end;
*)




Function DoubleProIdentSer( serid : integer; dseries : Tdyndouble_Series; col : integer ) : integer;
var i, j, k, m, nli, t1, t2 : integer;
begin
result:= -1;
nli := 0;
if length( dseries[ 0 ] ) < 1 then exit;
(*
  if not inrange( col, 0, 1 ) then exit;
  try

     if ( length( dseries[ col ] ) > n_of_ser( serid ) ) or ( ( length( dseries[ col ] ) < 1 )) then exit;

     nli := 0;
     m := 0;
     for i := mp[ serid ] to mp[ serid+1 ]-1 do
     begin
       k := m;
       for j := k to high( dseries[ col ] ) do
       begin

          t1 := xtimes[ i ];

          t2 := dseries[ col, j ];

          if ( t1 = t2 ) then
          begin
           inc( nli );
           m := j + 1;
           break;
          end;

       end;
     end;


except
 showmessage('DoubleProIdentSer: exception');
 exit
end;
*)
result := round( ( nli / length( dseries[ 0 ] ) ) * 100.0 ) ;
end;




function NofSer( serid : integer ): integer;
begin
result := -1;
if inrange( serid, 0, high( mpsample ) )
 then result := length( mpsample[ serid ])
 else showmessage('NofSer err: idser=' + inttostr( serid ));
end;

Function GetNseries : integer;
begin
  result := nseries;
end;

Function SerT( serid, i : integer ): integer;
begin
result := 0;
if inrange( serid, 0, high( mpsample )) then
 result := mpsample[ serid, i - 1 ];

end;

end.
