unit Ufbasecharts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart,
  Buttons, vcltee.Series, types,
  FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, utypes;

type
  TFbasecharts = class(TForm)
    Panel1: TPanel;
    Xvariablecombo: TComboBox;
    Yvariablescombo: TComboBox;
    XstandardizeCheck: TCheckBox;
    YstandardizeCheck: TCheckBox;
    BitBtn1: TBitBtn;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    BitBtn2: TBitBtn;
    btOpenTable: TBitBtn;
    QuickTable: TFDTable;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DBAdvGrid1: TDBGrid;
    DataSource1: TDataSource;
    Chart1: TChart;
    procedure BitBtn2Click(Sender: TObject);
    procedure XvariablecomboSelect(Sender: TObject);
    procedure YvariablescomboSelect(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btOpenTableClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function GetVariableValues( varname : string; var values : tdoubledynarray ) : boolean;

  private
    { Private declarations }
  public
    Xvarname : string;
  end;

//function GetVariableValues( varname : string; var values : tdoubledynarray ) : boolean;

var
  Fbasecharts: TFbasecharts;

  xvals, yvals : tdoubledynarray;

implementation

uses umystatsandstrings, udatamodule, udynlists, udynstats, utabletoolsmixed, idglobal;

{$R *.dfm}

procedure TFbasecharts.btOpenTableClick(Sender: TObject);
var fname, ext : string;
begin

(*
  with od do
  if Execute then
  begin

    ext := extractfileext( filename );
    fname := justfilenames( filename );

    if pos( '.', fname ) > 0 then
     fname := copy( fname, 1, pos( '.', fname ) - 1 );

    if ext = '.txt' then
     if not DelimFile2Dat( filename, tab, true,
                           addbackslashs( extractfilepath( filename )) + fname ) then exit;


    with QuickTable do
    begin
     close;
     databasename := extractfilepath( filename );
     tablename    := fname;
     if not exists then exit
     else
     begin
       open;
        xvarname := '';
        if not active then exit;
        getfieldnames( xvariablecombo.items );
        xvariablecombo.items.Add( 'ObsNo' );
        getfieldnames( yvariablescombo.items );
     end;
    end;
   end;
*)
end;

procedure TFbasecharts.FormCreate(Sender: TObject);
begin
 pagecontrol1.Align := alclient;
 chart1.Align       := alclient;
 dbadvgrid1.align   := alclient;
 with quicktable do
 begin
   close;
   Connection := dm.FDConnection1;
   TableName  := 'basetable';
   if ConnectionTableExists(dm.FDConnection1, TableName) then
     Open;
 end;
end;

procedure TFbasecharts.FormShow(Sender: TObject);
begin
 xvarname := '';
 with QuickTable do
 begin
   if not active then exit;
   getfieldnames( xvariablecombo.items );
   getfieldnames( yvariablescombo.items );
 end;
end;

procedure TFbasecharts.YvariablescomboSelect(Sender: TObject);
var i : integer; Yvarname : string;
xn, xsum, ave, xmedian, xmode, std, xminval, xmaxval : extended;
begin

  finalize( yvals );
  with yvariablescombo do
   yvarname := Items[ itemindex ];

  if yvarname[1] = '!' then
  begin

  end
  else
   if not GetVariableValues( yvarname, yvals ) then exit;

  if YstandardizeCheck.Checked then
  begin
   if not DynArrayStats( yvals, xn, xsum, ave, xmedian, xmode, std, xminval, xmaxval ) then exit;
   if std = 0 then showmessage('Standard deviation = 0; can not standardize')
   else
   for i := 0 to high( yvals ) do
    yvals[ i ] := ( yvals[ i ] - ave ) / std;
  end;

  with chart1 do
  begin

    if seriescount < 1
     then AddSeries( TLineSeries.Create( Self ))
     else
     if series[ seriescount-1 ].Title <> yvarname
      then AddSeries( TLineSeries.Create( Self ));

    series[ seriescount-1 ].Title := yvarname;

   end;

  if ( length( xvals ) > 0 ) and ( length( yvals ) > 0 ) then
   with chart1 do
    with series[ seriescount-1 ] do
    begin
      clear;
      for i := 0 to high( xvals ) do
       addxy( xvals[ i ], yvals[ i ]);
    end;

end;

function TFbasecharts.GetVariableValues( varname : string; var values : tdoubledynarray ) : boolean;
var bmark : Tbookmark;
begin
result := false;

 finalize( values );
 with QuickTable do
 begin
  if not active then exit;
  if isempty then exit;

  try

    disablecontrols;
    bmark := getbookmark;
    first;
    while not eof do
    begin

     adddouble( values, fieldbyname( varname ).Value );

     next;
    end;

   finally
     if not isempty then
      gotobookmark( bmark );
     enablecontrols;
  end;
 end;

result := true;
end;

procedure TFbasecharts.XvariablecomboSelect(Sender: TObject);
var i : integer; xn, xsum, ave, xmedian, xmode, std, xminval, xmaxval : extended;
begin

 finalize( xvals );

 with xvariablecombo do
  xvarname := Items[ itemindex ];

 if not GetVariableValues( xvarname, xvals ) then exit;

  if XstandardizeCheck.Checked then
  begin
   if not DynArrayStats( xvals, xn, xsum, ave, xmedian, xmode, std, xminval, xmaxval ) then exit;
   if std = 0 then showmessage('Standard deviation = 0; can not standardize')
   else
   for i := 0 to high( xvals ) do
    xvals[ i ] := ( xvals[ i ] - ave ) / std;
  end;

end;

procedure TFbasecharts.BitBtn2Click(Sender: TObject);
var i : integer;
begin
with chart1 do
begin
 for i := 0 to seriescount-1 do
  series[i].Clear;

  serieslist.Clear;
end;
formshow(self);
end;

end.
