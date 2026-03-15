unit ustatictree;

interface

uses
  System.SysUtils, Vcl.Graphics, utypes;

procedure StaticTreeDraw;
function SetShapeConnectionsColor(px: branch; xcolor: TColor): boolean;
function testSetNonTerm_Y(psety: branch; lev: integer): boolean;

implementation

procedure StaticTreeDraw;
begin
  // TeeTree-based static tree rendering removed in standard TeeChart migration.
end;

function SetShapeConnectionsColor(px: branch; xcolor: TColor): boolean;
begin
  Result := False;
end;

function testSetNonTerm_Y(psety: branch; lev: integer): boolean;
begin
  Result := False;
end;

end.
