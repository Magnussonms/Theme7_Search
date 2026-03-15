unit Udmusic;

interface

uses classes, types, utypes, udiotool {udsertoo, udvariab, udglobal, udevent, udbvvt};


Procedure WriteBehaviourMusic( behaviordatatype, musicdatatype : byte );

var musicdatalist : tstringlist;

implementation
uses umystatsandstrings, dialogs, sysutils, urawdata, ubpfunctions, umpmtfunctions, uvariables; //udetlist, uftdata, udfilnam;

var tim : longint;


Procedure xxx( n, x : real; var octave, note : longint);
var r, z, d : real;
begin

 r := (x / 8) ;

  z := int(n / r);
  octave := round( z +4 );

  d := ( n / r ) - z;

  note := round( int( d * 12. ) );

end;

Procedure yyy( n, x : real; var absnote : longint);
begin
  absnote  := round( ( n / x ) * 96 ) +12 ;
end;

Procedure WriteBehaviourMusic( behaviordatatype, musicdatatype : byte );
var
  attund, nota, first, last  : longint;
  tx   : text;
  prim : boolean;
  ch   : char;
  x, maxtonfreq : real;
  filnam : string; s : string;
 Procedure EqualTemperament;
 var i, id : longint;
 begin
 filnam := currentdataname + '.EQ';

 for id := first to last do
   with bp[ id ]^ {, ftdata} do
   for i := 1 to n do
   begin

    xxx( n, x, attund, nota );

    if prim
     then s := 'i1  ' + inttostr(SerT( b_ser, i )) + '  1 ' + inttostr( attund) + '.' + inttostr(nota)
     else s := 'i1  ' + inttostr( SerT( b_ser, i )) + '  ' + inttostr( SerT( e_ser, i ) - sert( b_ser, i ) +1 )  + ' ' + inttostr( attund ) + '.' + inttostr(nota);

    musicdatalist.Add( s );

   { if prim then writeln( tx, 'i1  ', SerT( b_ser, i ) , '  1 ', attund, '.',nota)
            else writeln( tx, 'i1  ', SerT( b_ser, i ) , '  ' ,
                                      SerT( e_ser, i ) - sert( b_ser, i ) +1,
                                      ' ',attund, '.', nota); }

   end;
 end;

 Procedure Herz;
 var i, id : longint;
 begin

 filnam := currentdataname + '.Hz' ;

 for id := first to last do
 with bp[ id ]^ do
 for i := 1 to n do
 begin

 { if prim then writeln( tx, 'i1  ', SerT( b_ser, i ) , '  1 ',30. + ((n / x)*4000)  :9:4 )
          else writeln( tx, 'i1  ', SerT( b_ser, i ) , '  ' ,
                                    SerT( e_ser, i ) - sert( b_ser, i ) +1, ' ',
                                    30. + ((n / x)*4000) :9:4); }

  if prim then s := 'i1  ' + inttostr( SerT( b_ser, i )) + '  1 ' + floattostr( 30. + ((n / x)*4000) {, 9,4} )
          else s := 'i1  ' + inttostr( SerT( b_ser, i )) + '  ' + inttostr( SerT( e_ser, i ) - sert( b_ser, i ) +1) + ' ' +
                                    floattostr( 30. + ((n / x)*4000) {, 9:4});

   musicdatalist.Add(s);

 end;
 end;

 
Function MaxFreq( start, stop : longint) : longint;
var i, fmax : longint;
begin
Maxfreq := -1;
fmax := -9999;

for i := start to stop do if bp[i]^.n > fmax then fmax := bp[i]^.n;

MaxFreq := fmax;

end;


 Procedure MaxFormatAbsolutNodes;
 var i, id, instrument : longint;
     fevent : tevent;
 begin

 filnam := currentdataname + '.MAX' ;

 for id := first to last do
 with bp[ id ]^ do
 begin

 // This commentent line is to find the actor as specified by fevent[1] and is only used in
 // once below
 //!!! 2006 Agust
 // if prim then fdbvvt.TEventListEvent( id, fevent ); //byte event; here to the actor
 // end 2006 August

 for i := 1 to n do
 begin

   yyy( n, x, nota );

   if prim then
   begin

     tim := 1000 * longint( SerT( b_ser, i ) -mintime );

     instrument := 143 + fevent[1];

 //    writeln( tx, tim, ' ', instrument,' ', nota, ' 70;' );

     s := inttostr( tim ) + ' ' + inttostr( instrument ) + ' ' + inttostr( nota ) + ' 70;';

     tim := (1000 * longint( SerT( b_ser, i ) -mintime ) ) +500;

 //    writeln( tx, tim, ' ', instrument,' ', nota, '  0;' );

     s := inttostr( tim ) + ' ' + inttostr( instrument ) + ' ' + inttostr( nota ) + ' 0;';

   end
   else
   begin

      tim := 1000* longint( SerT( b_ser, i ) -mintime );
      //writeln( tx, tim,  ' 144 ', nota, '70;' );
      s := inttostr( tim ) +  ' 144 ' + inttostr( nota ) + '70;';

      tim := 1000* longint( SerT( e_ser, i ) -mintime );
      //writeln( tx, tim,   ' 144 ', nota, ' 0;' );
      s := inttostr( tim ) +  ' 144 ' + inttostr( nota ) + '0;';
      
   end;

   musicdatalist.Add(s)

  end;
 end;
 end;

begin

maxtonfreq := 4000;

musicdatalist.Clear;

{write(' 1  Primitives only ');
write(' 2  Patterns only' ); }

//repeat  ch := readkey until ch in ['1'..'2'] ;

//ch := '1'; //temporary 7.9.2016

case behaviordatatype of
  0 : begin
        prim  := true;
        first := 1;
        last  := nprim;
      end;
  1 : begin
        prim  := false;
        first := nprim + 1;
        last  := nnodes;
      end;
end;

{if ch = '1' then
begin

  prim  := true;
  first := 1;
  last  := nprim;

 end else begin

 prim  := false;
 first := nprim + 1;
 last  := nnodes;

end;}

 filnam := currentdataname + '.EQ';

x := maxfreq( first, last );

{write(' 1  Csound Equal temperament (pch)');
write(' 2  Csound Herz' );
 write(' 3  Program Max format - SEQ object'); }

//repeat  ch := readkey until ch in ['1'..'3'] ;}

// ch := '1'; //temporary

{
CASE ch OF

  '1' : EqualTemperament;

  '2' : Herz;

  '3' : MaxFormatAbsolutNodes;

end;
}

CASE musicdatatype OF

  0 : EqualTemperament;

  1 : Herz;

  2 : MaxFormatAbsolutNodes;

end;

//close( tx );

s := addbackslashs( projectpath ) + filnam;

musicdatalist.SaveToFile(s);

showmessage('Data Saved To :' + s );

end;

initialization

musicdatalist := tstringlist.create;

Finalization

musicdatalist.Clear;

end.
