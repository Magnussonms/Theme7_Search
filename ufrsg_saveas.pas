unit ufrsg_saveas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, vcltee.DbChart, Buttons, ExtCtrls, DBGrids;

type
  Tfrsg_saveas = class(TFrame)
    SGsaveas: TStringGrid;
  public
    dblcl : boolean;
    z1, z2 : string;
    dblclcol : integer;
    gridreadonly : boolean;
    constructor Create(AOwner: TComponent); override;
    procedure ClearGrid;
    procedure FrameResize(Sender: TObject);
//    function  AdvAdjustStringGrid( extraspace, minw : integer ): boolean ;
    function SaveSgToFile( filename : string; delim : char  ) : boolean;
    function LoadSgFromFile( filename : string; delim : char ): boolean;
    procedure SGsaveasDblClick(Sender: TObject);
    procedure SGsaveasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  end;

implementation

uses idglobal, ustringgrid, Clipbrd;

{$R *.dfm}

constructor Tfrsg_saveas.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  sgsaveas.OnDblClick := SGsaveasDblClick;
  sgsaveas.OnKeyDown := SGsaveasKeyDown;
  Self.OnResize := FrameResize;
end;

procedure Tfrsg_saveas.ClearGrid;
begin
  ClearStringGrid2012(sgsaveas);
end;

function Tfrsg_saveas.SaveSgToFile( filename : string; delim : char ) : boolean;
var list : tstringlist;
begin
  list := tstringlist.Create;
  result := SaveStringGrid2Delimlist( sgsaveas, delim, list );
  list.SaveToFile(filename);
  freeandnil( list );
end;

function Tfrsg_saveas.LoadSgFromFile( filename : string; delim : char ): boolean;
begin
  result := LoadStringGridFromDelimited( sgsaveas, filename, delim );
end;

procedure Tfrsg_saveas.FrameResize(Sender: TObject);
begin
  sgsaveas.Align := alclient;
  sgsaveas.Show;
// if not AdvAdjustTableAndColWidth( sgsaveas, 50, 16 ) then exit;
end;

procedure Tfrsg_saveas.SGsaveasDblClick(Sender: TObject);
begin
  with sgsaveas do
    if dblcl and ( dblclcol = col ) and ( gridreadonly = false ) then
    begin
      if trim( lowercase( cells[ col, row ] ) ) = z1
        then cells[ col, row ] := z2
        else cells[ col, row ] := z1;
    end;
end;

procedure Tfrsg_saveas.SGsaveasKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  x,y                     : Integer;
  Left_cell,Right_cell    : Integer;
  Bottom_cell, Top_cell   : Integer;
  Text2copy               : WideString;
  Selection               : TGridRect;

begin
  if (Shift = [ssCtrl]) and ((Key = ord('a')) or (Key = ord('A'))) then
  begin
    Selection.Left := 0;
    Selection.Top := 0;
    Selection.Right := sgsaveas.colcount-1;
    Selection.Bottom := sgsaveas.Rowcount-1;

    sgsaveas.Selection  := Selection;
  end;

  //
  if (Shift = [ssCtrl]) and ((Key = ord('c')) or (Key = ord('C'))) then
  begin

    Left_cell   := sgsaveas.Selection.Left;
    Right_cell  := sgsaveas.Selection.Right;
    Top_cell    := sgsaveas.Selection.Top;
    Bottom_cell := sgsaveas.Selection.Bottom;
    Text2copy := '';


    for y := Top_cell to Bottom_cell do begin
      for x := Left_cell to Right_cell do begin
        if x = Left_cell then //Starting a line
          Text2copy := Text2copy + sgsaveas.Cells[x,y]
        else
          Text2copy := Text2copy + #09 + sgsaveas.Cells[x,y];
      end;
      Text2copy := Text2copy + #13#10; //Ending a line
    end;

    Clipboard.AsText := Text2copy;

  end;  //End Ctrl C copy part
end;

end.
