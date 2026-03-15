unit ucharstringplot;

interface

uses types, classes, utypes, DB, FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
winapi.windows;

function Pats2Tstring( sel, overwrite : byte ) : boolean;

function DataString2Table : boolean;

function DataString2Colorgrid( var gr : TFDTable ): boolean;

function drawcharstringplot( kind : string; var list : tstringlist; var gr : TFDTable ): boolean;

implementation
uses main, uselbuftools, udyntools, udatamodule, ubpfunctions, math, udynlists, uvariables, dialogs, sysutils, {ufastinput,} urawdata;

var dynrows : tmpp;

function onepat2Tstring( id : integer; overwr : byte ) : boolean;
var i, j, k :integer; w : string;
begin
result := false;
try

w := ' ';
for I := 0 to nofnode( id )-1 do
 for j := 0 to lengthofnode( id )-1 do
 begin

  w[ 1 ] := char( bytedataarr[ dynrows[ i, j ] ] );

  w := uppercase( w );

  bytedataarr[ dynrows[ i, j ] ] := ord( w[ 1 ] );

  k := intcolorarr[ dynrows[ i, j ] ];

  case overwr of

   0 :  intcolorarr[ dynrows[ i, j ] ] := id;

   1 :  if k = 0 then
            intcolorarr[ dynrows[ i, j ] ] := id;

   2 :  if ( k > 0 ) and ( nofnode( k ) <= nofnode( id )) then
           intcolorarr[ dynrows[ i, j ] ] := id;

   3 :  if ( k > 0 ) and ( nofnode( k ) >= nofnode( id )) then
           intcolorarr[ dynrows[ i, j ] ] := id;

   4 :  if ( k > 0 ) and ( lengthofnode( k ) <= lengthofnode( id )) then
           intcolorarr[ dynrows[ i, j ] ] := id;

   5 :  if ( k > 0 ) and ( lengthofnode( k ) >= lengthofnode( id )) then
           intcolorarr[ dynrows[ i, j ] ] := id;

  end;


 end;
except
 exit
end;
result := true;
end;

function Pats2Tstring( sel, overwrite : byte ) : boolean;
var i, j :integer; w : string; x : tintegerdynarray;
begin
result := false;
try

 case sel of
  0 : begin // current pattern only:

        if not copybytedynarr( bytedataarrcopy, bytedataarr ) then exit;

        if not PatUpTabs22( currentid ) then exit;

        if not AbsTab2DynRows( nofnode( currentid ), lengthofnode( currentid ), dynrows ) then exit;

        if not onepat2Tstring( currentid, overwrite )then  exit ;

     end;

  1 : begin // add current pattern

        if not PatUpTabs22( currentid ) then exit;

        if not AbsTab2DynRows( nofnode( currentid ), lengthofnode( currentid ), dynrows ) then exit;

        if not onepat2Tstring( currentid, 0 )then  exit ;

     end;

  2 : begin // All selected patterns:

         if not copybytedynarr( bytedataarrcopy, bytedataarr ) then exit;

         CopyList2List( selectiondynintbuf, x );

         if mainform.chreverse.checked
          then ReverseIntArr( x );

          for I := 0 to high( x ) do
          begin
           j := x[ i ];
           if bp[ j ]^.selected then
           begin

             if not PatUpTabs22( j ) then exit;

             if not AbsTab2DynRows( nofnode( j ), lengthofnode( j ), dynrows ) then exit;

             if not onepat2Tstring( j, overwrite )then  exit;

           end;
         end;
       end;

  3 : begin // All selected and marked patterns:

         if not copybytedynarr( bytedataarrcopy, bytedataarr ) then exit;

         CopyList2List( selectiondynintbuf, x );

         if mainform.chreverse.checked
          then ReverseIntArr( x );

          for I := 0 to high( x ) do
          begin
           j := x[ i ];
           with bp[ j ]^ do
           if selected and marked then
           begin

             if not PatUpTabs22( j ) then exit;

             if not AbsTab2DynRows( nofnode( j ), lengthofnode( j ), dynrows ) then exit;

             if not onepat2Tstring( j, overwrite )then  exit;

           end;
         end;
       end;

   4: begin // clear patterns

         if not copybytedynarr( bytedataarrcopy, bytedataarr ) then exit;

         for I := 0 to High( intcolorarr ) do
           intcolorarr[ i ] := 0;

      end;
 end;

except
 exit
end;
result := true;
end;

function ShowDataString( var list : tstringlist ): boolean;
var i, j :integer; w : string;
begin
result := false;
try

w := '';

for I := 0 to length( bytedataarr ) do
  if i mod 255 < 254 then
   begin

     if ( char( bytedataarr[ i ] ) = 'x' ) then bytedataarr[ i ] := ord( ' ' );

     w := w + char( bytedataarr[ i ] )

   end
   else
   begin
    list.add( w );
    w := ''
   end;

 if length( w ) > 0 then
   begin
    list.add( w );
    w := ''
   end;


except
 exit
end;
result := true;
end;

function DataString2Colorgrid( var gr : TFDTable ): boolean;
begin
result := false;
try
  if not DataString2Table then exit;
  if gr = nil then
  begin
    result := true;
    exit;
  end;

  if gr = dm.TstringTable then
  begin
    if not gr.Active then
      gr.Open;
  end
  else
  begin
    gr.Close;
    gr.Connection := dm.FDConnection1;
    gr.TableName := dm.TstringTable.TableName;
    gr.Open;
  end;

except
 exit
end;
result := true;
end;


function DataString2Table : boolean;
var i, jcol : integer; w : string;
begin
result := false;
try

with dm.tstringtable do
begin
   Close;
   DisableControls;
   try
     Connection := dm.FDConnection1;
     TableName := 'colorstringtable';

     try
       dm.FDConnection1.ExecSQL('DROP TABLE ' + TableName);
     except
     end;

     FieldDefs.Clear;
     IndexDefs.Clear;
     for i := 1 to 80 do
       FieldDefs.Add('v' + IntToStr(i), ftString, 1, False);

     CreateTable;
     Open;

     jcol := 1;
     Append;
     w := ' ';

     for i := 0 to High(bytedataarr) do
     begin
       if Char(bytedataarr[i]) = 'x' then
         bytedataarr[i] := Ord(' ');

       w[1] := Char(bytedataarr[i]);
       FieldByName('v' + IntToStr(jcol)).AsString := w;
       Inc(jcol);

       if (i mod 80 = 79) and (i < High(bytedataarr)) then
       begin
         Post;
         Append;
         jcol := 1;
       end;
     end;

     if State in dsEditModes then
       Post;
   finally
     EnableControls;
   end;
 end;

except
 exit
end;
result := true;
end;

function drawcharstringplot( kind : string; var list : tstringlist; var gr : TFDTable ): boolean;
begin
result := false;
try


// add pattern(s):

{if not PatUpTabs( currentid ) then exit;

if not AbsTab2DynRows( nofnode( currentid ), lengthofnode( currentid ), dynrows ) then exit;

if not pat2Tstring( currentid ) then exit;
}

{if kind = 'list' then
  if not ShowDataString( list ) then exit;}

if kind = 'grid' then
  if not DataString2Colorgrid( gr ) then exit;

except
 exit
end;
result := true;
end;

end.
