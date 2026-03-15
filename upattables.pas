unit upattables;

interface
uses utypes, classes, Grids, ExtCtrls, Windows, Messages,
SysUtils, Graphics, Forms, Dialogs;

Procedure NonTermParam2SG( id : longint; xname : string;
                                        sg1 : Tstringgrid; row : integer );

function GetTabValue( ptab : Tppattab; Rowlen, colnum, occnum : longint ) : longint ;

function PatColsOutGrid( id : longint; var SGrid : TstringGrid; abs : boolean) : boolean;

var
     valuelist : Tstringlist;
     xci : boolean;
     xprimno : boolean;

implementation
uses uvariables, math, urawdata, ubpfunctions, udintout, uobspertools;

function GetTabValue( ptab : Tppattab; Rowlen, colnum, occnum : longint ) : longint ;
begin {first call PatUpTabs( id ) }
   result :=  PTab^[ ( (occnum-1) * rowlen ) + colnum ] ;
end;

function PatColsOutGrid( id : longint; var SGrid : TstringGrid; abs : boolean) : boolean;
var  i, j, numper, t0, rlen, noccs :  longint;  ptab : Tppattab; prefix : string;
begin
result := false;
try

  SGrid.hide;

  rlen := LengthOfNode(id);

  noccs := nofnode( id );

  sgrid.RowCount := noccs;

  if abs then ptab := patabstab else ptab := patinttab;

  if not abs then rlen  := rlen -1;

  with sgrid do
  begin

   RowCount := noccs +1;
   ColCount := rlen + 2;

   if abs then prefix := 'L' else prefix := 'I';

   cells[ 0, 0 ] := 'Sample';
   cells[ 1, 0 ] := 'Occur';

   for j := 1 to rlen do cells[ 1+j, 0 ] := prefix + inttostr( j );

  end;

  for i := 1 to noccs do
  begin

   numper := inpernum( GetTabValue( patabstab, LengthOfNode( id ), 1, i ) );

   {if abs then t0 := vtsp.getPeriodStart( numper ) else} t0 := 0;

   Sgrid.cells[ 0, i ] := inttostr( numper );
   Sgrid.cells[ 1, i ] := inttostr( i ) ;

   for j := 1 to rlen do
    Sgrid.cells[ j+1, i ] := inttostr( GetTabValue( pTab, rlen, j, i ) - t0 );

  end;

except
 exit;
end;
result := true;
end;

Procedure NonTermParam2ValueList( px : branch; xname : string );
var s : string;
begin
try
 if px <> nil then
 with px^ do
 begin

  s := '';

  if px^.left <> nil then NonTermParam2ValueList( px^.left, xname );

  if ID > Nprim then
  begin

   if ( xname = lowercase('p')) and ( bp[ id ]^.node_p > 0 )
    then s := floattostrf( log10(  bp[ id ]^.node_p ), ffFixed, 7,3 )
    else s := floattostrf( 0, ffFixed, 7, 0 );

   if xname = lowercase('d1')  then s := inttostr( bp[ id ]^.bd1 );
   if xname = lowercase('d2')  then s := inttostr( bp[ id ]^.bd2 ) ;

   if xname = lowercase('cpf') then
      s := floattostrf( bp[ id ]^.cpf, ffFixed, 7, 2);

   if xname = lowercase('cpb') then
      s := floattostrf( bp[ id ]^.cpb, ffFixed, 7, 2 );

   if s <> '' then valuelist.add( s );

  end;

  if px^.right <> nil then NonTermParam2ValueList( px^.right, xname );

 end;
except
 exit;
end;
end;

procedure ValueList2StringGrid( sg : Tstringgrid; Startcol, row : integer);
var i : integer;
begin
 if valuelist.count = 0 then exit;

 Sg.colcount := valuelist.count+1;

 for i := 0 to valuelist.count-1 do
      sg.cells[ Startcol+ i, row ] := valuelist[ i ];
end;

Procedure NonTermParam2SG( id : longint; xname : string; sg1 : Tstringgrid; row : integer );
var s : string;
begin
 sg1.colcount := 2;
 s := xname;
 if s = 'p' then s := 'log10(p)';
 
 Sg1.cells[ 0, row ] := s + '=' ;

 valuelist.clear;

 NonTermParam2ValueList( bp[id], xname );
 valuelist2stringgrid( sg1, 1, row );
end;

initialization

  valuelist := Tstringlist.create;

finalization

 freeandnil( valuelist );

end.
