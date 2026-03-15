unit ucharttools;
// independent

interface

uses Chart, TeEngine, Series, types, graphics, utypes;

type

tchartarr = array of Tchart;

function upDatachart( var tdatachart : tchart; peri1, peri2 : integer  ) : boolean;

function maxleftlabellength( chart : tchart; var maxlen, xwidth : integer ): boolean;

function Series2Chart( chart : tchart; serno : integer; x : tintegerdynarray; y, incre : integer ): boolean;

function DrawDoubleSeriesSegments( chart : tchart; serno : integer; dser : Tdyndouble_Series; y, occno, offset : integer): boolean;

function DrawDoubleSeriesGridLines( chart : tchart; serno : integer; dser : Tdyndouble_Series; y, occno, offset : integer ): boolean;

function AddChart( chartarr : tchartarr; chart : tchart ): boolean;

function AddMultipleVerticalLines( chart : tchart; xarray : tintegerdynarray; xcolor : tcolor  ): boolean;

//function Series2xChart( chart : tchart; serid, y : integer ): boolean;

implementation
uses uio24, u7fastarrays, uobspertools, urawdata, urandom2010, umpmtfunctions;

function maxleftlabellength( chart : tchart; var maxlen, xwidth : integer ): boolean;
var i : integer; s : string;
begin
result := false;
try

  maxlen := -maxint;
  with chart, LeftAxis do
  begin

   for i :=  0 to items.Count - 1 do
    if length( Items[i].text ) > maxlen then
    begin
      maxlen := length( Items[i].text );
      s      := Items[i].text ;
    end;
    xwidth := chart.Canvas.TextWidth( s );

  end;

except
 exit
end;
result := true;
end;

procedure setchart( var chart : tchart );
begin

with chart do
begin
 with leftAxis do
 begin
  with LabelsFormat do
  begin
   Font.Size := 12;
  end;
 end;
end;

 with chart do
 begin
  // Chart:
  with title do
  begin
   Caption := 'T-Data';
   with title.font do
   begin
    size := 22;
    color := clBlack;
    name := 'Times New Roman';
   end;
  end;

  // axsis
  with leftaxis do
  begin

   with title.font do
   begin
    Size   := 16;
    color  := clblack;
    name := 'Times New Roman';
   end;

   with LabelsFormat do
   begin
    Font.Size := 12;
   end;

  end;

  with bottomaxis do
  begin

   with title.font do
   begin
    Size   := 16;
    color  := clblack;
    name := 'Times New Roman';
   end;

   with LabelsFormat do
   begin
    Font.Size := 12;
   end;

  end;

 end;
end;


function upDatachart( var tdatachart : tchart; peri1, peri2 : integer  ) : boolean;
var i, j : integer; w : tintegerdynarray;
begin
result := false;
try

 setchart( tdatachart );

 setlength( w, nprim );

 for I := 0 to High( w ) do
  w[ i ] := i+1;

 if not SwaprandomizeArr( w ) then exit;

 with tdatachart do
 begin

    with BottomAxis do
    begin

     automatic := false;

     Minimum := -maxint;
     Maximum := maxint;

     Minimum := getPeriodStart( peri1 );
     Maximum := getPeriodEnd(   peri2 );

    end;

    with leftaxis do
    begin

     //automatic := false;

    // inverted:= true;

    end;

   for i := 0 to seriescount-1 do
    series[i].Clear;

   for I := 0 to nprim-1 do
    for j := 0 to high( mpsample[ i ] ) do
     series[0].AddXY( mpsample[ i, j ], i +1 );

 end;

except
 exit
end;
result := true;
end;

function Series2Chart( chart : tchart; serno : integer; x : tintegerdynarray; y, incre : integer ): boolean;
var i, k :integer;
begin
result := false;
try

k := serno;
if incre < 0 then inc( k );

with chart do
begin
  with series[ serno ] do
  begin

    with series[ k ] do
     for i := 0 to high( x ) do
     begin

       addxy( x[ i ], y + incre );

       if i = high( x )
        then addnullxy( x[ i ], y + incre );

     end;

  end;
end;

except
 exit
end;
result := true;
end;



function DrawDoubleSeriesGridLines( chart : tchart; serno : integer; dser : Tdyndouble_Series; y, occno, offset : integer ): boolean;
var i, first, last, t1, t2 :integer; lmin, lmax : double;
begin
result := false;
try

first := 0;
last  := high( dser[ 0 ] );

if occno >= 1 then
begin
 first := occno-1;
 last := first;
end;

with chart do
with series[ serno ] do
begin

   //clear;
   Pen.Width := 2;
  xvalues.order := loNone;

   lmin := leftaxis.Minimum;
   lmax := leftaxis.Maximum;

   for i := first to last do
   begin

    t1 := dser[ 0, i ];
    t2 := dser[ 1, i ];

    if ( offset >= 0 ) then
    begin
      t2 := t2 - t1 + offset;
      t1 := offset;
    end;

    addxy(     t1, lmin );
    addxy(     t1, lmax );
    addnullxy( t1, lmax );

    addxy(     t2, lmin );
    addxy(     t2, lmax );
    addnullxy( t2, lmax );

   end;

end;

except
 exit
end;
result := true;
end;


function DrawDoubleSeriesSegments( chart : tchart; serno : integer; dser : Tdyndouble_Series; y, occno, offset : integer ): boolean;
var i, first, last, t1, t2 :integer;
begin
result := false;
try

first := 0;
last  := high( dser[ 0 ] );

if occno >= 1 then
begin
 first := occno-1;
 last := first;
end;

with chart do
with series[ serno ] do
begin

   //clear;
   Pen.Width := 2;
  xvalues.order := loNone;

   for i := first to last do
   begin

    t1 := dser[ 0, i ];
    t2 := dser[ 1, i ];

    if ( offset >= 0 ) then
    begin
      t2 := t2 - t1 + offset;
      t1 := offset;
    end;

    addxy( t1, y  );
    addxy( t2, y  );
    addnullxy( t2, y );

   end;

end;

except
 exit
end;
result := true;
end;

function AddChart( chartarr : tchartarr; chart : tchart ): boolean;
begin
result := false;
try

 setlength( chartarr, length( chartarr ) +1 );
 chartarr[ high( chartarr ) ] := chart;

except
 exit
end;
result := true;
end;      

function AddMultipleVerticalLines( chart : tchart; xarray : tintegerdynarray; xcolor : tcolor ): boolean;
//Assumes that chart has one non-empty point series (0) 
var i : integer;
 tmplineSeries1: TlineSeries;
begin
result := false;

if not assigned( xarray ) then exit;

 With chart do
 begin

   tmpLineSeries1 := TlineSeries.Create(Chart);
   AddSeries(tmplineSeries1);

   series[ serieslist.count-1 ].clear;
   series[ serieslist.count-1 ].color := xcolor;

  // leftaxis.automatic := false;

   {leftaxis.Minimum := -1;
   leftaxis.Maximum := ymax * 1.05;
   leftaxis.Minimum := ymin * 0.95; }

   series[ serieslist.count-1 ].Pen.Width := 2;
 //  series[ serieslist.count-1 ].Pen.color := xcolor;

   for i := 0 to high( xarray ) do
   begin

     series[ serieslist.count-1 ].addxy( xarray[ i ], leftaxis.Minimum );
     series[ serieslist.count-1 ].addxy( xarray[ i ], leftaxis.Maximum  );

     series[ serieslist.count-1 ].addnullxy( xarray[ i ], leftaxis.Maximum );

   end;
 end;

result := true;
End;

end.
