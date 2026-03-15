unit udintdir;

interface

uses utypes, SysUtils, Classes,

{$IFDEF MSWINDOWS}

  Windows, Messages, Graphics,  Forms, Dialogs, types;

{$ELSE}

  QForms, QControls;

{$ENDIF}

type
  Tfintdir = class(TForm)
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure initIntdir;
    procedure addsection( section : tintegerdynarray );
    function InSection( numsec, value : longint ) : boolean;
  private
    { Private declarations }
    indexarr : tpidsarray;
    arr : TpRawarr;
    lastindex : longint;
  public
    { Public declarations }
  end;

var
  fintdir: Tfintdir;

implementation


{$R *.dfm}

procedure Tfintdir.FormCreate(Sender: TObject);
begin
 new( indexarr );
 new( arr );
end;

procedure Tfintdir.FormDestroy(Sender: TObject);
begin
 dispose( indexarr );
 dispose( arr );
end;

procedure Tfintdir.initIntdir;
var i : longint;
begin
 for i := 1 to maxids2017 do indexarr^[i] := 0;
 indexarr[1] := 1;
 lastindex := 1;
end;

procedure Tfintdir.addsection( section : tintegerdynarray );
var i : longint;
begin

 for i := 0 to high( section ) do
 begin
  arr^[ indexarr^[ lastindex ]-1 +i ] := section[ i ];
 end;

 inc( lastindex );
 indexarr[ lastindex ] := indexarr[ lastindex-1 ] + length( section );

end;

function Tfintdir.InSection( numsec, value : longint ) : boolean;
var i : longint;
begin

 InSection := true;

 for i := indexarr[ numsec ] to indexarr[ numsec+1 ]-1 do
  if arr^[ i ] = value then exit;

 InSection := false;

end;


end.
