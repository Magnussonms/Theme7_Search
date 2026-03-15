unit ustatisticalsampleselection;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, utypes;

type
  Tfstatisticalsamapleselection = class(TForm)
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Edit2: TEdit;
    Label1: TLabel;
    Label3: TLabel;
    Edit4: TEdit;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fstatisticalsamapleselection: Tfstatisticalsamapleselection;

 // arr : Tdynintpair;

  signcrit : extended;

  sampledur : integer;

implementation
uses udstring, udistandtest, {ubintest2011,} urawdata, utruth, uvariables, math, uobspertools,
umpmtfunctions, umhstools, ufsetscope, uforalltsps, uselbuftools, uio24, ubpfunctions,
  udatamodule, uobsperiods;

{$R *.dfm}

function GetSamplesRangeDur( i1, i2 : integer ): integer;
var i, k :integer;
begin
result := 0;
try

  for i := i1 to i2 do
  begin
   k := getperiodend(  i ) - getperiodstart( i ) + 1;
   inc( result, k );
  end;

except
 exit
end;
end;

function getsum( arr : Tdynintpair ) : integer;
var i, k : integer;
begin
result := 0;
  if length( arr ) = 0 then exit;
  for i := 0 to high( arr ) do
  begin
   k := getperiodend( arr[ i, 1 ] ) - getperiodstart( arr[ i, 0 ] ) + 1;
   inc( result, k );
  end;
end;

Function StatisticalFilterBySample( i1, i2 : integer ) : boolean;
var id, i, j, k, count, T : integer; pp, psuccess : extended;
begin
result := false;
try

// if not assigned( arr ) then exit;

 T := fgetobstime;
 psuccess := sampledur / T;

 k := 0;
 for id := nprim+1 to nnodes do
 if IsSelected( id ) then
 begin
   count := 0;
   with bp[ id ]^ do
        for j := 1 to n do
          if inrange( inpernum( sert( b_ser, j )), i1, i2  ) then
          begin
            inc( count );
          end;

   pp := GeneralTestESBPCSDaniel( bp[ id ]^.n, count, psuccess );

   if pp > signcrit then
   begin
    unselect( id );
    inc( k );
   end;
 end;
// showmessage('Unselected=' + inttostr( k ));

 if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
except
 exit;
end;
result := true;
end;

procedure Tfstatisticalsamapleselection.BitBtn1Click(Sender: TObject);
begin

 signcrit := strtofloat( edit2.text );

 if ( signcrit >= 1 ) or ( signcrit < 0 ) then
 begin
  showmessage('Significance Level Must Be Between 0 and 1');
  exit;
 end;

 //GetAllPairs( edit1.text, arr );

 //finalize( arr );
// arr[ 0, 1 ] :=

 sampledur := GetSamplesRangeDur( strtoint( edit1.text ), strtoint( edit4.text ) );                //getsum( arr);

try
  screen.cursor := crhourglass;

  if not StatisticalFilterBySample( strtoint( edit1.text ), strtoint( edit4.text )) then exit;

  finally
    screen.cursor := crdefault;
  end;
end;

procedure Tfstatisticalsamapleselection.FormCreate(Sender: TObject);
begin
 edit2.text:= floattostr( 0.05 );
end;

end.
