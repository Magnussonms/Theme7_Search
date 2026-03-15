unit urawdataprocs;

interface

procedure RawData2Table( tablenam : string );

implementation
uses ubpfunctions, utypes, umpmtfunctions, uvariables, upromeminifile, urawdata,
uproject, udatamodule, db,SysUtils;

procedure RawData2Table( tablenam : string );
var i, j : integer;
begin
with dm.worktable do
begin
  close;
  disablecontrols;
  // FireDAC: bind table to shared connection instead of path
  Connection := dm.FDConnection1;
  tablename    := tablenam;
  with fielddefs do
  begin
   clear;
   add( 'Y', ftinteger, 0, true );
   add( 'X', ftinteger, 0, true );
  end;
  createtable;
  open;

  etnameslist.clear;
//  with vtsp do
   for i := 1 to nprim do
   begin
    with bp[i]^ do
    for j := 1 to n do
    begin
     AppendRecord( [i, sert( b_ser, j )]);
    end;
    etnameslist.add( inttostr(i) + ' = '  +  EventTypeList[ i-1 ] );
   end;

   if state in [dsedit, dsinsert] then post;    

  enablecontrols;
 end; 
end;

end.
