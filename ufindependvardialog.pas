unit ufindependvardialog;
// INdependent

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, Grids;

type
  Tfindependvardialog = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    sg1: TStringGrid;
    sg2: TStringGrid;
    btclear: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure sg1Click(Sender: TObject);
    procedure btclearClick(Sender: TObject);
    procedure sg2Click(Sender: TObject);
    function IsSelected( xrow : integer ) : boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  findependvardialog: Tfindependvardialog;

implementation
uses ubase, dialogs, ustringgrid;

{$R *.dfm}

procedure Tfindependvardialog.FormShow(Sender: TObject);
var i : integer;
begin
 ClearStringGrid2012( sg2 );
 sg1.ColWidths[0] := 96;
 sg1.ColWidths[1] := 96; 
 with sg1 do for i := 0 to colcount-1
  do sg2.ColWidths[i] := colWidths[i];

 sg1.Width := sg1.colwidths[0] + sg1.colwidths[1] + 5;
 sg2.Width := sg1.Width;
 sg2.Left := sg1.Left + sg1.Width + 10;
 width := sg1.Width + sg2.Width +30;
 sg2.RowCount := -1;
   
 if IndepVarVals2SG( sg1 ) then
 begin

 end
 else
 begin
  showmessage('No independent variables in project' );
 end;
 
end;

function Tfindependvardialog.IsSelected( xrow : integer ) : boolean;
var i, j : integer; sel : boolean;
begin
result := false;
sel := false;
with sg2 do
for i := 0 to rowcount-1 do
begin
 sel := true;
 for j := 0 to colcount-1 do
 begin
   if cells[ j, i ] <> sg1.cells[ j, xrow ] then sel := false;
 end;
 result := sel;
 if sel then exit;
end;
result := sel;
end;

procedure Tfindependvardialog.sg1Click(Sender: TObject);
var i : integer;
begin
with tstringgrid( sender ) do
begin

 if IsSelected( row ) then exit;
 for i := 0 to colcount-1 do
 begin
  sg2.Cells[ i, sg2.RowCount-1 ] := cells[ i, sg1.row ];
 end;

 sg2.rowcount := sg2.rowcount +1; 

end;
end;

procedure Tfindependvardialog.btclearClick(Sender: TObject);
begin
ClearStringGrid2012( sg2 );
sg2.RowCount := 1;
end;

procedure Tfindependvardialog.sg2Click(Sender: TObject);
var i, j, k : integer;
begin
with tstringgrid( sender ) do
begin
 for j := 0 to colcount-1 do
 begin
  Cells[ j, RowCount-1 ] := '';
 end;

 k := -1;
 for i := 0 to rowcount-1 do
 begin
  if cells[ 0, i ] <> '' then
  begin
   inc( k );
   for j := 0 to colcount-1 do
    cells[ j, k ] := cells[ j, i ];
  end;
 end;
 rowcount := k;
end;
end;

end.
