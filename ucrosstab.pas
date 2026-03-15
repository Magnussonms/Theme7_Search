unit ucrosstab;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids;

type
  Tfcrosstab = class(TForm)
    BitBtn1: TBitBtn;
    StringGrid1: TStringGrid;
    procedure BitBtn1Click(Sender: TObject);

    procedure CrossIdsSections;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fcrosstab: Tfcrosstab;

implementation
uses urawdata, uobspertools, utruth, uvariables, utimeoverlaps, uio24, uddura,
udistandtest {ubintest2011};

{$R *.dfm}

procedure Tfcrosstab.CrossIdsSections;
var i, j, k, overlap, nover, sec, Adiff, Bdiff, nx, durA, durB : integer;
p, c : extended;
begin

 k := 0;

 stringgrid1.colcount := 9; 
 stringgrid1.ColWidths[8] := 192;

//With vtsp do
//begin

 for i := nprim+1 to nnodes do
 if IsSelected(i) then
 begin

   durA := PatDuration( i );

  for j := i+1 to nnodes do
  if IsSelected(j) then
  begin

    durB := PatDuration( j );
    p := durB / fgetobstime;

    overlap := IdOverlapSum( i, j, nover );

    c := GeneralTestESBPCSDaniel( durA, overlap, p );

    if (c < 0.05) and ( ( overlap / durA ) > 0.75 ) or ( ( overlap / durB ) > 0.75 ) then
    with stringgrid1 do
    begin

     inc( k );

     rowcount := k+1;

     cells[ 1, 0 ] := 'i';
     cells[ 2, 0 ] := 'j';
     cells[ 3, 0 ] := 'durA';
     cells[ 4, 0 ] := 'durB';
     cells[ 5, 0 ] := 'overlap';
     cells[ 6, 0 ] := '%A';
     cells[ 7, 0 ] := '%B';
     cells[ 8, 0 ] := 'c';

     cells[ 0, k ] := inttostr( k );     
     cells[ 1, k ] := inttostr(i);
     cells[ 2, k ] := inttostr(j);
     cells[ 3, k ] := inttostr(durA);
     cells[ 4, k ] := inttostr(durB);
     cells[ 5, k ] := inttostr(overlap);
     cells[ 6, k ] := inttostr( round(( overlap / durA ) * 100 ));
     cells[ 7, k ] := inttostr( round(( overlap / durB ) * 100 ));
     cells[ 8, k ] := floattostr( c );


     {listbox1.items.add(
                 'IdA=' +    inttostr(i) + '  ' +
                 '    IdB=' +    inttostr(j) + '  ' +
                 '    durA=' +    inttostr(durA) + '  ' +
                 '    durB=' +    inttostr(durB) + '  ' +
                 '    overlap=' + inttostr( overlap ) +
                 '    %A=' + inttostr( round(( overlap / durA ) * 100 ) ) + '% ' +
                 '    %B=' + inttostr( round(( overlap / durB ) * 100 ) ) + '% ' +
                 '    c=' + floattostr( c ));   }
     end;

    //----------------------------
    if (overlap > durA) or  ( overlap > durB ) then
    begin

     sec := IdOverlapSum( i, i, nx );
     Adiff := sec - durA;

     sec := IdOverlapSum( j, j, nx );
     Bdiff := sec - durB;

     if ( Adiff = 0 ) and ( Bdiff = 0 ) then
      showmessage('Overlap error without self overlap');
     //----------------------------

    end;

  end;
 end;
//end;
end;


procedure Tfcrosstab.BitBtn1Click(Sender: TObject);
begin
CrossIdsSections
end;

end.
