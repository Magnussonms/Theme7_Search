unit urecordcounters;
// INdependent

interface

uses udatamodule;

function Get_N_of( x : byte ) : integer;

implementation
uses TdbDataSet, DB, variants;

function Get_N_of( x : byte ) : integer;
var n : integer;  saveplace : tbookmark;
begin
// x = 0 counts full pattern sets
// x = 1 counts pattern sub sets
// x = 2 counts non empty pattern subsets (have patterns but all unselected)

 n := 0;
try

 with dm.BaseTable do
 try

    saveplace := getbookmark;
    if not active then exit;
    if isempty then exit;
    disablecontrols;

    first;
    while not eof do
    begin
     case x of
       0 : if fieldbyname('FullSet').AsString  = 'Y' then inc( n );
       1 : if fieldbyname('FullSet').AsString  = 'N' then inc( n );
       2 : if ( fieldbyname('FullSet').value  <> null ) and
              ( fieldbyname('PatDiff').AsInteger >  0  ) then inc( n );
     end;
     next;
    end;

    finally
     enablecontrols;
     if not isempty then
      gotobookmark( saveplace );   
    end;

finally

 result := n;

end;
end;


end.
