unit uprogress;

interface

procedure StatuslineText( panelno : integer; thestring : string );

procedure MyprogressBar( panelno, procent : integer );

function ProCentProgressBar( value, maxvalue : integer ) : string;

implementation
uses main, Forms, Types, Graphics, SysUtils;

function ProCentProgressBar( value, maxvalue : integer ) : string;
const len = 10;
var i, k : integer; s : string;
begin
result := '';
if ( value >= 0 ) and ( value <= maxvalue ) and ( maxvalue > 0 ) then
begin
 s := '';
 k := round(( value / maxvalue ) * 100 );
// for i := 1 to k  do s := s + '.';
 result := inttostr(k) + '%'; //'Wait' + s;
end;
end;

procedure StatuslineText( panelno : integer; thestring : string );
begin
//  mainform.StatusLine.Panels[panelno].Text := thestring;
// application.ProcessMessages;
end;

procedure MyprogressBar( panelno, procent : integer );
var xoffset, i : integer;
begin
{xoffset := 4;
if procent > 100 then procent := 100;

with mainform do
begin

  with statusline do
  for i := 0 to panelno-1 do
    xoffset := xoffset + panels[i].Width;

    with statusline.Canvas do
    begin
     brush.color := statusline.Color;

     FillRect( rect( xoffset, 2, xoffset +
               round( procent * ((statusline.Panels[panelno].width-4) / 100) ),
               statusline.Height-2 ) );

     brush.color := clBlue;

     FillRect( rect( xoffset, 2, xoffset +
               round( procent * ((statusline.Panels[panelno].width-4) / 100) ),
               statusline.Height-2 ) );
    end;
    application.ProcessMessages;
 end;}
end;


end.
