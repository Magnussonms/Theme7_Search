UNIT udpdirec;
// independent

INTERFACE

Uses utypes, udlinkli, types;

Procedure sDirSection(    p : TpLLnode;
                       xval : longint;
               var xsection : Tintegerdynarray;
               var        n : longint );

Procedure ToLLDirec( var  p : TpLLnode; xval, occ : longint;
                                        var index : longint;
                                          NewOnly : boolean );

Procedure OutLLDir( p : TpLLnode );
procedure DeleteLLdir( var p : TpLLnode ); 

IMPLEMENTATION   

Procedure FindSection(   p : TpLLnode;
                      xval : longint ;
               var  pfirst : Tplinkrec );
begin

pfirst := nil;

if p <> nil then with p^ do begin
{   writeln( xval, ' ',val );}
   if xval = value then begin
                        {writeln( xval,'  ',val );
                        writeln('-- section found --');}
                        pfirst := plink;
                        exit;
                      end;

   if xval < value then FindSection( plow , xval, pfirst );
   if xval > value then FindSection( phigh, xval, pfirst );

  end;
end;

procedure DeleteLLdir( var p : TpLLnode );
begin
  if p <> nil then
  with p^ do
  begin
    deletelinklist( plink );
    if plow  <> nil then DeleteLLdir( plow );
    if phigh <> nil then DeleteLLdir( phigh );
    dispose( p );
    p := nil;
   end;
end;


Function Inra( v1, v2, v3 : longint) : boolean;
begin
Inra := false;
 if (v1 >= v2 ) and ( v1 <= v3 ) then Inra := true;
end;


Function IndSection( plink : Tplinkrec ; Atom : longint ) : longint;
var n  : longint;
var px    : Tplinkrec;
begin

IndSection := -1 ;

n := 0;
px := plink;

if px <> nil then
repeat
   inc( n );
   {writeln(  px^.value );}
   if px^.value = Atom then begin
                              IndSection := n ;
                              exit;
                            end;
   px := px^.nextp;
until  ( px = nil );
end;

Function AtomOfIndex( plink : Tplinkrec; index : longint ) : longint ;
var i : longint;
var px : Tplinkrec;
begin
i := 0;
px := plink;
AtomOfINdex := -999;
if px <> nil then
repeat
   inc( i );
   if i = index then begin
                        AtomOfIndex := px^.value;
                        Exit;
                      end;
   px := px^.nextp;
until  px = nil;
end;


Procedure ToLLDirec( var  p : TpLLnode; xval, occ : longint;
                     var index : longint; newonly : boolean );
begin
{writeln( 'ToLLdirec');}

if p = nil then
begin
 new( p );
 with p^ do
 begin
  value := xval;
  plow := nil; phigh := nil; plink := nil;
 end;
end;

with p^ do
begin

   if  xval = value then
   begin
     if newonly then
     begin
      AddDifLink( plink, occ );
      n_ll_node := LinkIndex( plink, occ );
     end
     else
     begin
      AddLink( plink, occ );
      n_ll_node := ListLength( plink );
      exit;
     end
   end;

   if ( xval < value ) then ToLLDirec( plow , xval, occ, index , newonly );

   if ( xval > value ) then ToLLDirec( phigh, xval, occ, index , newonly );

 end;
end;

Procedure OutLLDir( p : TpLLnode );
var  n: longint;
 px   : Tplinkrec;
begin

if p <> nil then with p^ do begin

 if plow  <> nil then begin
                       {writeln('<');}
                       OutLLDir( plow );
                      end;

 writeln( value );

 writeln( n_ll_node );

 px := plink;

 if px <> nil then
 begin
  n := 0;
  repeat
   inc( n );
   write( px^.value :7 ); if n mod 10 = 0 then writeln;
   px := px^.nextp;
  until  px = nil;
   if n mod 10 <> 0 then writeln;
 end;

 if phigh <> nil then begin
                       {writeln('>');}
                       OutLLdir( phigh );
                      end;
end;end;

Function FindAtom( var   p  : TpLLnode;
                      xval  : longint;
                      atom  : longint;
                var   index : longint ) : boolean;
var px : Tplinkrec;
begin
FindAtom := false;
Index := -9;
FindSection( p, xval, px );
if px <> nil then
begin
  Index := IndSection( px, atom ) ;
  If Index > 0 then FindAtom := true;
end;
end;

Procedure sDirSection(    p : TpLLnode;
                      xval  : longint;
               var xsection : Tintegerdynarray;
               var        n : longint );
var px : Tplinkrec;

begin

 n := 0 ;

 FindSection( p, xval, px );
 
 if px <> nil then GetLinkList( px, xsection ) ;

end;


end.
