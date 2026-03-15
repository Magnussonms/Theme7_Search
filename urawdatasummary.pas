unit urawdatasummary;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons,
  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Phys,
  Vcl.Grids,
  {$IFDEF NO_TMS}
  Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet
  {$ELSE}
  AdvUtil, AdvObj, BaseGrid, AdvGrid, DBAdvGrid
  {$ENDIF};

type
  Tfrawdatasummary = class(TForm)
    BitBtn1: TBitBtn;
    EventTypesBox: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Edit4: TEdit;
    EventsBox: TGroupBox;
    Label2: TLabel;
    Label7: TLabel;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit5: TEdit;
    DurationBox: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Edit9: TEdit;
    Edit10: TEdit;
    TotalsBox: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    Label8: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit8: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Edit13: TEdit;
    Label16: TLabel;
    Edit14: TEdit;
    Label17: TLabel;
    Edit15: TEdit;
    Label18: TLabel;
    Edit16: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit24: TEdit;
    Label12: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label11: TLabel;
    Edit25: TEdit;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    Edit26: TEdit;
    Label21: TLabel;
    Edit28: TEdit;
    Label23: TLabel;
    Label24: TLabel;
    Edit17: TEdit;
    Label25: TLabel;
    Edit18: TEdit;
    Label26: TLabel;
    Edit19: TEdit;
    {$IFNDEF NO_TMS}
    DBAdvGrid1: TDBAdvGrid;
    {$ENDIF}
    TdbTable1: TFDTable;
    DataSource1: TDataSource;
    Edit20: TEdit;
    Edit21: TEdit;
    procedure FormShow(Sender: TObject);
    function initedits( ): boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frawdatasummary: Tfrawdatasummary;

implementation

uses types, math, udatamodule, utypes, utabletoolsmixed;

{$R *.dfm}

function Tfrawdatasummary.initedits( ): boolean;
var i, j :integer;
begin
result := false;
try

  totalsbox.Enabled     := false;
  eventtypesbox.Enabled := false;
  eventsbox.Enabled     := false;
  durationbox.Enabled   := false;

  edit1.clear;

  edit2.clear;

  edit3.clear;

  edit4.clear;
  edit5.clear;
  edit11.clear;
  edit12.clear;

  edit6.clear;
  edit7.clear;
  edit13.clear;
  edit14.clear;

  edit8.clear;
  edit9.clear;
  edit10.clear;
  edit15.clear;
  edit16.clear;

except
 exit
end;
result := true;
end;


procedure Tfrawdatasummary.FormShow(Sender: TObject);
var buf : TDoubleDynArray;
begin
try
try

  screen.Cursor := crhourglass;
  dm.basetable.disablecontrols;

  if not Initedits then exit;

  if not dm.basetable.active then exit;
  if dm.BaseTable.isEmpty then exit;

  totalsbox.Enabled := true;

  edit1.text := inttostr( dm.BaseTable.recordcount );

  edit2.text := inttostr( dm.EventTypeTable.recordcount );

  if not TableColumn2DoubleDynarr( dm.basetable, 'DataPoints', buf, true, false) then exit;
    edit3.Text := inttostr( round( sum( buf )) );

  if not TableColumn2DoubleDynarr( dm.basetable, 'Obstime', buf, true, false) then exit;
    edit8.Text := inttostr( round( sum( buf )) );

 // if dm.BaseTable.recordcount < 2 then exit;

  if not TableColumn2DoubleDynarr( dm.basetable, 'EventTypes', buf, true, false) then exit;
    Eventtypesbox.Enabled := true;
    if length( buf ) > 0 then
    if length(buf) = 1 then
    begin
     edit4.text  := floattostr( buf[ 0 ] );
     edit5.text  := '0';
     edit11.text := floattostr( buf[ 0 ] );
     edit12.text := floattostr( buf[ 0 ] );
    end
    else
    begin
     edit4.text  := floattostrf( mean( buf ),     fffixed, 7, 2 );
     edit5.text  := floattostrf( stddev( buf ),   fffixed, 7, 2 );
     edit11.text := inttostr( round( minvalue( buf )));
     edit12.text := inttostr( round( maxvalue( buf )));
    end;

  if not TableColumn2DoubleDynarr( dm.basetable, 'DataPoints', buf, true,false ) then exit;
    Eventsbox.Enabled := true;
    if length( buf ) > 0 then
    if length(buf) = 1 then
    begin
      edit6.text  := floattostr( buf[ 0 ] );
      edit7.text  := '0';
      edit13.text := floattostr( buf[ 0 ] );
      edit14.text := floattostr( buf[ 0 ] );
    end
    else
    begin
      edit6.text  := floattostrf( mean( buf ), fffixed, 7, 2 );
      edit7.text  := floattostrf( stddev( buf ), fffixed, 7, 2 );
      edit13.text := inttostr( round( minvalue( buf )));
      edit14.text := inttostr( round( maxvalue( buf )));
    end;

  if not TableColumn2DoubleDynarr( dm.basetable, 'ObsTime', buf, true, false ) then exit;
    Durationbox.Enabled := true;
    if length( buf ) > 0 then
    if length(buf) = 1 then
    begin
      edit8.Text  := floattostr( buf[ 0 ] );
      edit9.text  := floattostr( buf[ 0 ] );
      edit10.text := '0';
      edit15.text := floattostr( buf[ 0 ] );
      edit16.text := floattostr( buf[ 0 ] );
    end
    else
    begin
      edit8.Text  := inttostr( round( sum( buf )) );
      edit9.text  := floattostrf( mean( buf ), fffixed, 7, 2 );
      edit10.text := floattostrf( stddev( buf ), fffixed, 7, 2 );
      edit15.text := inttostr( round( minvalue( buf )));
      edit16.text := inttostr( round( maxvalue( buf )));
    end;

//Patterns:

  if not TableColumn2DoubleDynarr( dm.basetable, 'PatDiff', buf, true, false ) then exit;
    if length( buf ) > 0 then
    if length(buf) = 1 then
    begin
      edit22.text := floattostr( buf[ 0 ] );
      edit26.text := floattostr( buf[ 0 ] );
      edit24.text := floattostr( buf[ 0 ] );
      edit25.text := floattostr( buf[ 0 ] );
      edit23.text := '0';
    end
    else
    begin
      edit22.text := inttostr( round( sum( buf )));
      edit26.text := floattostrf( mean( buf ),     fffixed, 7, 2 );
      edit24.text := inttostr( round( minvalue( buf )));
      edit25.text := inttostr( round( maxvalue( buf )));
      edit23.text := floattostrf( stddev( buf ),   fffixed, 7, 2 );
    end;

  if not TableColumn2DoubleDynarr( dm.basetable, 'length_max', buf, true, false ) then exit;
    if length( buf ) > 0 then
    if length(buf) = 1 then
    begin
      edit28.text := floattostr( buf[ 0 ] );
      edit17.text := floattostr( buf[ 0 ] );
      edit18.text := floattostr( buf[ 0 ] );
      edit19.text := '0';
    end
    else
    begin
      edit28.text := floattostrf( mean( buf ),     fffixed, 7, 2 );
      edit17.text := inttostr( round( minvalue( buf )));
      edit18.text := inttostr( round( maxvalue( buf )));
      edit19.text := floattostrf( stddev( buf ),   fffixed, 7, 2 );
    end;

finally
  dm.basetable.enablecontrols;
  screen.Cursor := crdefault;
end;
except
 exit;
end;

end;

end.

