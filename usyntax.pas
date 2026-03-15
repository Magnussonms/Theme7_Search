unit usyntax;

interface

uses types, DB;

function SelectTopSubOrMinComponentPats( ds : TDataSet; sc : byte; mincomp, val : boolean ) : boolean;

implementation
uses udatamodule, sysutils, udynlists, ubpfunctions, utabletools, utabletoolsmixed;

function ApplySelection( ds : TDataSet; widslist : tintegerdynarray; val : boolean ): boolean;
begin
result := false;
if ds = nil then exit;
try
  with ds do
  begin
    first;
    while not eof do
    begin
      if fieldbyname( 'selected' ).asboolean then
      begin
        edit;
        if inlist( widslist, fieldbyname('id').asinteger )
           then fieldbyname( 'selected' ).asboolean := val
           else fieldbyname( 'selected' ).asboolean := not val;
      end;
      next;
    end;
    filtered := false;
  end;
except
 exit
end;
result := true;
end;

function GetAllSubPats( ds : TDataSet; var subpats : tintegerdynarray ): boolean;
var xprim :integer;
begin
result := false;
try

  with ds do
  begin

    first;
    xprim := fieldbyname('id').asinteger - 1;

    finalize( subpats );

    while not eof do
    begin

      if fieldbyname( 'selected' ).asboolean then
      begin

        edit;

        if fieldbyname('idleft').asinteger > xprim then
          addintifnew( subpats, fieldbyname('idleft').asinteger );

        if fieldbyname('idright').asinteger > xprim then
          addintifnew( subpats, fieldbyname('idright').asinteger );

      end;

      next;
    end;

    filtered := false;

 end;
except
 exit
end;
result := true;
end;

function GetAllPrimaryPats( ds : TDataSet; var primarypats : tintegerdynarray ): boolean;
var xprim :integer;
begin
result := false;
try

  finalize( primarypats );

  with ds do
  begin

    first;
    xprim := fieldbyname('id').asinteger - 1;

    finalize( primarypats );

    while not eof do
    begin

      if fieldbyname( 'selected' ).asboolean then
      begin

        edit;

        if ( fieldbyname('idleft').asinteger  <= xprim ) or
           ( fieldbyname('idright').asinteger <= xprim ) then
           addintifnew( primarypats, fieldbyname('id').asinteger );

      end;

     next;
    end;

    filtered := false;

 end;
except
 exit
end;
result := true;
end;


function SelectTopSubOrMinComponentPats( ds : TDataSet; sc : byte; mincomp, val : boolean ) : boolean;
var buf : tintegerdynarray;
begin
result := false;
try

 finalize( buf );

 with dm.basetable do
 begin

  if ( not active ) or isempty then exit;

  if sc = 1 then first;

  while not eof do
  begin


    ds.Filtered := false;
    ds.Filter := 'dataname = ' + quotedstr( fieldbyname( 'dataname' ).asstring );
    ds.Filtered := true;

    if not GetAllSubPats( ds, buf ) then exit;

    if not ApplySelection( ds, buf, val ) then exit;

    if val and mincomp then
    begin
       if getAllPrimaryPats( ds, buf ) then
         if not ApplySelection( ds, buf, true ) then exit;
    end;


    if sc = 1 then next
     else
     begin
      result := true;
      exit;
     end;

  end;
 end;

except
 exit
end;
result := true;
end;
function SelectMinimumComponentSet( ds : TDataSet; sc : byte; val : boolean ) : boolean;
var buf : tintegerdynarray;
begin
result := false;
try

 finalize( buf );

 with dm.basetable do
 begin

  if ( not active ) or isempty then exit;

  if sc = 1 then first;

  while not eof do
  begin

    if not GetAllPrimaryPats( ds, buf ) then exit;

    if not ApplySelection( ds, buf, val ) then exit;

    if sc = 1 then next
     else
     begin
      result := true;
      exit;
     end;

  end;
 end;

except
 exit
end;
result := true;
end;


end.
