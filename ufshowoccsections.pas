unit ufshowoccsections;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids;

type
  Tfshowoccsections = class(TForm)
    Grid: TStringGrid;
    function GetOccurrenceDataSections( id : integer ): boolean;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fshowoccsections: Tfshowoccsections;

implementation
uses uvariables, udatamodule, uobspertools, urawdata, math, umpmtfunctions;

{$R *.dfm}

procedure Tfshowoccsections.FormShow(Sender: TObject);
begin
GetOccurrenceDataSections( currentid );
end;

function Tfshowoccsections.GetOccurrenceDataSections( id : integer ): boolean;
var i, j, t, sample :integer; s : string;
begin
result := false;

if not inrange( id, nprim + 1, nnodes ) then exit;

try

   with dm.rawdatatable do
   begin
    try
      disablecontrols;
      filtered := false;
      indexfieldnames := 'dataname;time;eventtype';
      grid.rowcount := 1;
      with bp[ id ]^ do
       for i := 1 to N do
       begin
         first;
         while not eof do
         begin
           t :=  fieldbyname('time').AsInteger ;
           sample := inpernum( fieldbyname('time').AsInteger );
           if inrange( t, sert( b_ser, i ), sert( e_ser, i )) and ( sample > -1 )then
           begin
            grid.rowcount := grid.RowCount + 1;
            grid.Cells[ 0, grid.RowCount-1 ] := L_samplenames[ sample ] ;
            grid.Cells[ 1, grid.RowCount-1 ] := inttostr( t );
            grid.Cells[ 2, grid.RowCount-1 ] := fieldbyname('eventtype').Asstring;
           end;
          next;
         end;
        grid.rowcount := grid.RowCount + 1;
      end;
     finally
       filtered := false;
       enablecontrols;
     end;
   end;
except
 exit
end;
result := true;
end;



end.
