unit ushapes;

interface

uses ExtCtrls, Classes;

type

TshapesArr = array of tshape;

TmyShapesClass = class
  constructor Create( nshapes : integer; refshape : Tshape; Aowner : Tcomponent );
  destructor Destroy; override;

  function  CreateShapesArr( nshapes : integer;  Aowner : Tcomponent ): boolean;
  Procedure CopyProperties2All( refshape : tshape );

public

  shapesarr : Tshapesarr;

end;

procedure CopyProperties( refshape, xshape : tshape );

implementation
uses sysutils, dialogs;

constructor TmyShapesClass.Create( nshapes : integer; refshape : Tshape; Aowner : Tcomponent );
begin
 inherited create;
 if CreateShapesArr( nshapes, Aowner )
  then CopyProperties2All( refshape )
  else showmessage('Error creating shapesarr');
end;

destructor TmyShapesClass.Destroy;
begin
  inherited destroy;
  finalize( shapesarr );
end;

function TmyShapesClass.CreateShapesArr( nshapes : integer;  Aowner : Tcomponent ): boolean;
var i : integer;
begin
result := false;
try
 setlength( shapesarr, nshapes );
 for i := 0 to high( shapesarr ) do shapesarr[ i ] := Tshape.create(Aowner);
except
 exit;
 end;
 result := true;
end;

procedure CopyProperties( refshape, xshape : tshape );
begin
with refshape do
begin
 xshape.Parent      := parent;
 xshape.Brush       := Brush;
 xshape.Pen         := pen;
 xshape.left        := left;
 xshape.top         := top;
 xshape.Enabled     := enabled;
 xshape.Shape       := shape;
 xshape.ShowHint    := showhint;
 xshape.Visible     := visible;
 xshape.OnMouseDown := OnMouseDown;
 xshape.OnMouseMove := OnMouseMove;
 xshape.OnMouseUp   := OnMouseUp;
 xshape.Height      := height;
 xshape.Width       := width;
end;
end;

Procedure TmyShapesClass.CopyProperties2All( refshape : tshape );
var i : integer;
begin
for i := 0 to high( shapesarr ) do CopyProperties( refshape, shapesarr[ i ] );

end;

end.
