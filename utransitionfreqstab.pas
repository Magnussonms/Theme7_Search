unit utransitionfreqstab;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, utypes;

type

Tmat = array of array of double;

  Tftransitionfreqtab = class(TForm)
    BitBtn1: TBitBtn;
    procedure GetFreqs;
    function GetMHShighestLevel : integer;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    list : tptermlist;
  public
    mat :  Tmat;

  end;

var
  ftransitionfreqtab: Tftransitionfreqtab;

implementation
uses urawdata, ubpfunctions, uvarioustools, utruth, uvariables, udaddmhs, umhs;

{$R *.dfm}

function Tftransitionfreqtab.GetMHShighestLevel : integer;
var i, maxlev : integer;
begin
maxlev := -1;
if assigned( vmhs ) then
with vmhs do
begin
  for i := nprim+1 to nnodes do
  if IsSelected(i) then
   if LevelOfNode(i) > maxlev then maxlev := LevelOfNode(i);
 end;
 result := maxlev;
end;

procedure Tftransitionfreqtab.GetFreqs;
var i, j, k, currlevel, hilevel: integer;
begin
if assigned( vmhs ) then
with vmhs do
begin
 hilevel := GetMHShighestLevel;
 setlength( mat, nprim, nprim );
 if ( nprim > 0 ) and ( nnodes > nprim ) then
 for currlevel := 1 to hilevel do
  for i := nprim+1 to nnodes do
  if IsSelected( i ) and ( LevelOfNode( i ) = currlevel ) then
  begin
    //GetIdsInPat( i, list, k );//????
    GetTermList( bp[i], list, k ); //????
    for j := 1 to k-1 do
     mat[ list[ j ]-1, list[ j+1 ]-1 ] := mat[ list[ j ]-1, list[ j+1 ]-1 ] + nofnode( i ) ;
  end;
 end;
end;

procedure Tftransitionfreqtab.FormCreate(Sender: TObject);
begin
 new( list);
end;

procedure Tftransitionfreqtab.FormDestroy(Sender: TObject);
begin
 dispose( list );
end;

end.
