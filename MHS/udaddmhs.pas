unit udaddmhs;
// independent

interface

uses udiotool, umhs, umathlog, utypes, udcommon, DB, {DBTables,} FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef;

function  ExternalAddReplace : boolean;

//Function  GetNfastInPat( id : longint ) : integer;

Function  GetImproved : longint;

function  ChangeLRids( old, new : longint ) : boolean;

//function NodeAdder( idident : longint; p : branch; xx : Tintpair; var success: boolean ) : boolean;

Procedure ChangePointers( p_old, p_new : branch; comment : string );

Procedure NodeReplacer( idident : longint;  p : branch; var success : boolean );


implementation
uses forms, urawdata, usearchparameters, unodser, utruth, udatamodule, umpmtfunctions, math, udlinkli,
usernew, umhstools, uobspertools, ubpfunctions, uvarioustools, uvariables, utcycles, graphics, ucitools,
Sysutils, udinbuf, Dialogs, udmictoo, ushowprogress, types, udynlists;

function QuoteIdentSQLite(const Ident: string): string;
begin
  Result := '"' + StringReplace(Ident, '"', '""', [rfReplaceAll]) + '"';
end;

procedure ClearTableData(table: TFDTable);
var
  conn: TFDCustomConnection;
  wasActive: Boolean;
begin
  conn := table.Connection;
  if conn = nil then
    Exit;
  wasActive := table.Active;
  if wasActive then
    table.Close;
  conn.ExecSQL('DELETE FROM ' + QuoteIdentSQLite(table.TableName));
  if wasActive then
    table.Open;
end;

Function GetImproved : longint;
begin
   GetImproved := n_replaced + n_added;
end;

{
Function GetNfastInPat( id : longint ) : integer;
var nx : integer;
Procedure xx( root : branch );
begin
if root <> nil then with root^ do begin
  if left <> nil then xx( left );
   if (id > nprim) and qcitype then inc( nx );
  if right<> nil then xx( right );
end;
end;
begin
  nx := 0;
  xx( bp[id] );
  GetNfastInPat := nx;
end;
}

Function Replaceable( pold, pnew : branch ) : boolean ;
var
    nlist : longint;
    ok : boolean;
    idl, idr : longint;
  termlist : TpTermList;
begin
result := false;
termlist := nil;
try
  New(termlist);

    {if ( pnew^.left = pold ) or ( pnew^.right = pold ) then begin
     writeln('Replaceable: new can not replace its own branch');
     exit;
    end; }

    idl := pnew^.left^.id;
    idr := pnew^.right^.id;

     ok := true;

    with pnew^ do  PatBranchList( idl, termlist, nlist );

    if InTermBuf( termlist, nlist, pold^.id ) then ok := false

     else begin

       with pnew^ do  PatBranchList( idr, termlist, nlist );

       if InTermBuf( termlist, nlist, pold^.id ) then ok := false;

     end;

  result := ok and (Max( levelofnode(idl), levelofnode(idr) ) + 1 <= currsearchparam[ imaxniveau ] );
finally
  if termlist <> nil then
    Dispose(termlist);
end;
end;


Procedure ChangePointers( p_old, p_new : branch; comment : string );
var i : longint;
begin
begin
for i := nprim+1 to nnodes do
    if bp[i]^.left  = p_old then bp[i]^.left  := p_new;

for i := nprim+1 to nnodes do
    if bp[i]^.right = p_old then bp[i]^.right := p_new;

  if not CheckLeftRightPointers then begin
    writeln( 'ChangePointers: pointer system error');
    writeln( comment );
    halt( 0 );
   end;
 end;
end;

function  ChangeLRids( old, new : longint ) : boolean;
var i : longint;
begin
result := false;
try

  for i := nprim+1 to nnodes do
  with bp[ i ]^ do
  if i <> new then
  begin

   if idleft = old  then
   begin
     idleft := new ;
     left := bp[ idleft ] ;
   end;

   if idright = old  then
   begin
     idright:= new ;
     right := bp[ idright ];
   end;

  end;
  if not CheckLeftRightPointers then
  begin
   showmessage('CheckLeftRightPointers in ChangeLRids: pointer error');
   exit;
  end;

except
  exit
end;
result := true;
end;


Procedure NodeReplacer( idident : longint;  p : branch; var success : boolean );
var ptemp : branch;
{ first replace the old by the new
  then test if everything is ok
  if not de the reverse ( replace new by old )
}
begin
if stopprocessing then exit;

    success := true;

    {new( ptemp ); nov '97}
    ptemp         := bp[ idident ];  { store copy of bp[ ident ] original }
    bp[ idident ] := p;              { bp[ idident ] now points to new node }
    ChangePointers( ptemp, p ,'In NodeReplacer 1');

    if not TestCommon( commontermlist ) then exit;
    if length( commontermlist ) > 0 then
    begin
      bp[ idident ] := ptemp;
      ChangePointers( p, bp[ idident ], 'In NodeReplacer reverse');
      success := false;
    end;

    if success and ( currsearchparam[ imaxniveau ] <> cOFFmaxlevels ) then
    begin
     UpLevLenLeftRightPointers;
     if getmaxmhslevel > currsearchparam[ imaxniveau ] then
     begin
      bp[ idident ] := ptemp;
      ChangePointers( p, bp[ idident ], 'In NodeReplacer reverse');
      success := false;
     end;
     UpLevLenLeftRightPointers;
    end;

    inc( n_replaced );

end;

(*
function NodeAdder( idident : longint; p : branch; xx : Tintpair; var success: boolean ) : boolean;
begin
result := false;
try

 inc( nnodes );

 p^.id := nnodes;

 addtobp( nnodes );
 bp[ nnodes ] := p;    { the new node is added to system }

 if not patuptabs( nnodes )  then
 begin
   showmessage('patuptabs error in NodeAdder');
   exit;
 end;

 if not ChangeLRids( idident, nnodes ) then exit;  { pointers to old now to new }

 if not TestCommon( commontermlist ) then exit;                 { check if ok }

 if ( detecpars.maxniveau <> cOFFmaxniveau ) then UpLevLenLeftRightPointers;

 if (( detecpars.maxniveau <> cOFFmaxniveau ) and (getmaxmhslevel > detecpars.maxniveau)) then
 begin
   ChangeLRids( nnodes, idident );   { undo adding node }
   dec( nnodes )
 end
 else
 begin
   if not NodeDirUpdate( xx, nnodes ) then exit;
   showmessage('External Node Added');
   if not patuptabs( bp[ nnodes ]^.idleft ) then exit;
   if not patuptabs( bp[ nnodes ]^.idright ) then exit;
   if not patuptabs( nnodes ) then exit;
   inc( n_added );
 end;

 If not CheckLeftRightPointers then exit;

except
 exit
end;
result := true;
end;
*)

function ExternalAddReplace : boolean;
var i, ix, id, xidident, xlevel, lid, rid : longint;
p : branch ; xx : tintpair;
xd1, xd2 : longint; idl, idr : longint;
ndseries, count : longint;
xp : real;
ok, xreplace, add : boolean;
xfastci : boolean;
//intxfastci : longint;

begin
result := false;
try

 if stopprocessing then exit;

 n_replaced := 0;
 n_added    := 0;

 // data checking:
   If not CheckLeftRightPointers then exit;

try

   with dm.tsntable do
   begin

       if not active then exit;
       if isempty then
       begin
         result := true;
         exit;
       end;

       with fshowprogress do
       begin
        label1.Show;
        label2.Show;
        label1.caption := '';
        label2.Caption := 'Replacements=' + inttostr( n_replaced );
        label3.Caption := 'Progress:';
        label4.Caption := '';
        progressbar1.Position := 0;
        progressbar1.max      := dm.tsntable.RecordCount;
      end;

      application.processmessages;

      first;

      while not eof do
      begin

          with fshowprogress do
          begin
           label2.Caption := 'Replacements=' + inttostr( n_replaced );
           progressbar1.Position := recno;
          end;

          with dm.tsntable do
          begin
            xidident := fieldbyname('idident').AsInteger;
            idl      := fieldbyname('idl').AsInteger;
            idr      := fieldbyname('idr').AsInteger;
           // xx[1]    := fieldbyname('zz1').AsInteger;
           // xx[2]    := fieldbyname('zz2').AsInteger;
           // ndseries := fieldbyname('ndseries').AsInteger;
          end;

          xd1 := 0;
          xlevel := max( bp[ idl ]^.level, bp[ idr ]^.level ) +1;
          if ( xlevel <= currsearchparam[ imaxniveau ] ) and ( bp[ idl ]^.len + bp[ idr ]^.len > bp[ xidident ].len ) then
          begin

             if not ( IdInPat( bp[ idl ], xidident ) or  IdInPat( bp[ idr ], xidident )) then
             if not (( xd1 = 0 ) and CommonTerminal( idl, idr )) then
             begin
              with bp[ xidident ]^ do
              begin
                left   := bp[ idl ];
                right  := bp[ idr ];
                idleft := idl;
                idright:= idr;
                len   := bp[ idl ]^.len + bp[ idr ]^.len;
                level := max( bp[ idl ]^.level, bp[ idr ]^.level ) +1;
                with dm.tsntable do
                begin
                 bd1      := fieldbyname('xd1').AsInteger;
                 bd2      := fieldbyname('xd2').AsInteger;
                 node_p  := fieldbyname('p').Asfloat;
                 qcitype  := fieldbyname('xfastci').Asboolean;
                end;

                inc( n_replaced );

              end;
              if not Uplevlenleftrightpointers then exit ;
             end;

          end;

          next;

    end;

    if not Uplevlenleftrightpointers then exit ;

    if not CheckLeftRightPointers then exit;

 end;

 finally

   with dm.tsntable do
    if active then
     ClearTableData(dm.tsntable);

   with fshowprogress do
   begin
    label2.Caption := 'Replacements=' + inttostr( n_replaced );
   end;
   application.processmessages;

 end;

except
  exit
end;
result := UpLevLenLeftRightPointers;
end;

end.


