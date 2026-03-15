unit ufrpaths2010;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, vcltee.TeEngine, vcltee.Series, ExtCtrls, vcltee.TeeProcs, vcltee.Chart, ComCtrls,
  StdCtrls, utypes;

type
  Tfrpaths2010 = class(TFrame)
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    Pathlen: TLabel;
    CheckBox4: TCheckBox;
    CheckBox6: TCheckBox;
    chart1: TChart;
    Series1: TPointSeries;
    Series2: TPointSeries;
    Series3: TLineSeries;
    Series4: TPointSeries;
    Series5: TPointSeries;
    Series6: TPointSeries;
    function ShowPathGrid(  kind : byte; chart : tchart ) : boolean;
    procedure FrameResize(Sender: TObject);
    function GetXYofEventType( etname : string; kind : byte; var numrec : integer ): tpoint;
    function ShowPatternPath( id : integer; chart : tchart; kind : byte ): boolean;
    function GetPathLength( id : integer; kind : byte; var pathlength : extended ): boolean;
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure CheckBox6Click(Sender: TObject);

  private
    { Private declarations }
  public

  end;

function DrawStartStopPoints( chart : tchart; ind : byte; visib : boolean ): boolean;

implementation
uses ushowprogress, utruth, uvariables, math, udynlists, ubpfunctions, urawdata, udatamodule, udyntools,
types, idglobal, udirectorytools, db,  TdbDataSet, Main;

{$R *.dfm}



procedure Tfrpaths2010.FrameResize(Sender: TObject);
var i : integer; xlen : extended;
begin
try

 chart1.Align := alclient;
 chart1.hide;
 screen.Cursor := crhourglass;

 if length( pathposcountarr ) < 1 then exit;

 if not InitializePathPosCounts( pathposcountarr, 0 ) then exit;

 if patternsfound then
 begin

  if currentonly then
  begin
     ShowPathGrid( 1, chart1 );
     ShowPatternPath( currentid, chart1, 1 );
     GetPathLength( currentid, 1, xlen );
     pathlen.Caption := 'Path Length = ' + floattostrf( xlen, fffixed, 9,2 );
     pathlen.Visible := true
  end
  else
  begin

     ShowPathGrid( 1, chart1 );

     pathlen.Visible := false;

     with fshowprogress do
     begin
      init;
      label1.Caption := currentdataname;
      label2.Caption := 'Drawing Path Graph';
      ProgressBar1.min := 0 ;
      ProgressBar1.Min := nprim;
      ProgressBar1.max := nnodes +1;
      //show;
     end;

     application.processmessages;

     for i := nprim+1 to nnodes do
     begin
       fshowprogress.ProgressBar1.Position := i;
       if isselected( i ) then
        if not ShowPatternPath( i, chart1, 1 ) then exit;
     end;
  end;

  DrawStartStopPoints( chart1, 0, checkbox4.checked );
//  DrawStartStopPoints( chart1, 1, checkbox5.checked );
  DrawStartStopPoints( chart1, 2, checkbox6.checked );

  fshowprogress.Hide;

 end;
finally
  chart1.Show;
  application.processmessages;
  screen.Cursor := crdefault;
end;
end;

function Tfrpaths2010.GetXYofEventType( etname : string; kind : byte; var numrec : integer ): tpoint;
//var i, j :integer;
begin
result.X := -1;
result.Y := -1;
try

  with dm.PathTable do
  begin
    if locate( 'eventtype', etname, [ locaseinsensitive ] ) then
    begin
      case kind of
        1 : begin
             result.X := fieldbyname('x1').asinteger;
             result.Y := fieldbyname('y1').asinteger;
            end;
        2 : begin
             result.X := fieldbyname('x2').asinteger;
             result.Y := fieldbyname('y2').asinteger;
            end;
      end;
      numrec := recno;
    end;
  end;

except
 exit
end;
end;

function Tfrpaths2010.ShowPathGrid( kind : byte; chart : tchart ): boolean;
var i, j :integer; s : string;
begin
result := false;
try

  with chart1 do
    for I := 0 to seriescount - 1 do
      series[i].clear;

  with dm.PathTable do
  begin

     if not active then exit;

     try

        disablecontrols;

        first;

        with chart do
        begin

          series[0].color := clyellow;

          series[0].marks.Visible := checkbox2.Checked;

          with series[ 0 ] as tpointseries do
           with pointer do
           begin
            Style := pscircle;
            HorizSize := 4;
            VertSize := 4;
            brush.Color := clyellow;
           end;

          series[0].Clear;
          series[1].Clear;

          while not eof do
          begin

             s := fieldbyname('eventtype').asstring;

             if kind = 1
                 then series[0].addxy( fieldbyname('x1').AsInteger, fieldbyname('y1').AsInteger, s );

             if kind = 2
                 then series[0].addxy( fieldbyname('x2').AsInteger, fieldbyname('y2').AsInteger, s );

            next;
          end;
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

function Tfrpaths2010.ShowPatternPath( id : integer; chart : tchart; kind : byte ): boolean;
var i, j :integer; w : Tintegerdynarray; c : tcolor; xylast : tpoint;
begin
result := false;
try

  GetTerminalIdsList( id, w );

  with chart, series[1] do
  begin

     if currentonly then
     begin
      series2.clear;
      series3.clear;
     end;

     marks.Visible := checkbox1.Checked;

     series2.xvalues.order := loNone;
     series2.yvalues.order := loNone;

     series3.xvalues.order := loNone;
     series3.yvalues.order := loNone;

     with series[ 1 ]as tpointseries do
      with pointer do
        begin

          HorizSize := 4;
          VertSize := 4;
          brush.Color := clwhite;

        end;

     for i := 0 to high( w ) do
     with GetXYofEventType( eventtypelist[ w[ i ] -1 ], kind, j ) do
     begin

       c := clyellow;

       pathposcountarr[ j-1, 3 ] := x;
       pathposcountarr[ j-1, 4 ] := y;

       if i = 0 then
       begin
        inc( pathposcountarr[ j-1, 0 ] );
       end;

       if ( i > 0 ) and (i < high( w )) then
       begin
        inc( pathposcountarr[ j-1, 1 ] );
       end;

       if i = high( w ) then
       begin
        inc( pathposcountarr[ j-1, 2 ] );

        xylast.X := x;
        xylast.Y := y;
       end;

       series2.addxy( x, y, inttostr( i + 1 ) + '. ' + eventtypelist[ w[ i ] -1 ] );

       series3.addxy( x, y );

     end;

     with xylast do
      series2.addnullxy( x, y );

  end;

except
 exit
end;
result := true;
end;

function DrawStartStopPoints( chart : tchart; ind : byte; visib : boolean ): boolean;
var i :integer; colo : tcolor;
begin
result := false;
try

  colo := clblack;
  case ind of
    0 : colo := clgreen;
    1 : colo := clgray;
    2 : colo := clred;
  end;

  with chart, series[ 3 + ind ] do
  begin

    clear;
    series[ 3 + ind ].visible := visib;

    with series[ 3 + ind ]as tpointseries do
    with pointer do
    begin

      case ind of           
        0 : style := pstriangle;
        1 : style := psdiamond;
        2 : style := psdowntriangle;
      end;

      HorizSize := 8;
      VertSize := 8;
      brush.Color := colo;
    end;

    for i := 0 to high( pathposcountarr ) do
     if pathposcountarr[ i, ind ] > 0 then
       addxy( pathposcountarr[ i, 3 ], pathposcountarr[ i, 4 ], '', colo );

  end;

except
 exit
end;
result := true;
end;


function Tfrpaths2010.GetPathLength( id : integer; kind : byte; var pathlength : extended ): boolean;
var i, qq :integer; w : Tintegerdynarray; q : tpointdynarray;
begin
result := false;
try

  pathlength := 0;
  finalize( q );

  GetTerminalIdsList( id, w );

  if length( w ) > 1 then
  begin

   for i := 0 to high( w ) do
      if not addpoint( q, GetXYofEventType( eventtypelist[ w[ i ] -1 ], kind, qq )) then exit;

   for i := 1 to high( q ) do
     pathlength := pathlength + sqrt( intpower( q[ i-1 ].x - q[ i ].x , 2 ) + intpower( q[ i-1 ].y - q[ i ].y, 2 ));

  end;

except
 exit
end;
result := true;
end;

procedure Tfrpaths2010.CheckBox1Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;
  application.processmessages;

 chart1.Series[1].Marks.visible := checkbox1.Checked ;

finally
  application.processmessages;
  screen.Cursor := crdefault;
end;
end;

procedure Tfrpaths2010.CheckBox2Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;
  application.processmessages;

 chart1.series[0].marks.Visible := checkbox2.Checked;

finally
  application.processmessages;
  screen.Cursor := crdefault;
end;
end;

procedure Tfrpaths2010.CheckBox4Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;
  application.processmessages;
  with sender as tcheckbox do
   DrawStartStopPoints( chart1, 0, Checked );

finally
  application.processmessages;
  screen.Cursor := crdefault;
end;
end;

procedure Tfrpaths2010.CheckBox5Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;
  application.processmessages;
  with sender as tcheckbox do
   DrawStartStopPoints( chart1, 1, Checked );

finally
  application.processmessages;
  screen.Cursor := crdefault;
end;
end;

procedure Tfrpaths2010.CheckBox6Click(Sender: TObject);
begin
try
  screen.Cursor := crhourglass;
  application.processmessages;
  with sender as tcheckbox do
   DrawStartStopPoints( chart1, 2, Checked );

finally
  application.processmessages;
  screen.Cursor := crdefault;
end;
end;

end.
