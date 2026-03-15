unit ufkfile;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ExtCtrls, Vcl.DBCtrls,
  mynavigator, Vcl.Grids, Vcl.DBGrids, TdbDataSet, Vcl.StdCtrls, Vcl.Buttons;

type

tkrecord = record

  t1, t2 : integer;

  str1, str2 : string;

end;

Tkarr = array of tkrecord;

  Tfkfile = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    ComboBox1: TComboBox;
    MyDBNavigator1: TMyDBNavigator;
    DBGrid1: TDBGrid;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var

  fkfile : Tfkfile;

  klist : Tkarr;

  pofocc : extended;

implementation
uses ubintest2011, uvariables, urawdata, uddura, utypes, usertools, udatamodule;

{$R *.dfm}


procedure Tfkfile.BitBtn1Click(Sender: TObject);
var i, k, z : integer; x : Tdyndouble_Series; p : extended;
begin

//if not GetAtoBintervals2018( aidser, bidser : integer; periodsdynarr : tdynintpairs; var x : tdyndouble_series ) then exit;


{ here selects all patterns
   with one or both series occurring significantly in X
}

end;

procedure Tfkfile.BitBtn2Click(Sender: TObject);
begin
{

Presents a T-Background (db)table with a first boolean check column

Clicking Ok stores the checked intervals in x : Tdyndouble_series

Then selects all patterns with
 one or both series occurring significantly in X

}
end;

procedure Tfkfile.FormCreate(Sender: TObject);
var i : integer;
begin
 with dm.ktable do
  begin
   open;
   // replace refdiaarr with a Tdbtable
   // refdiaarr may again easily generated from the table
  end;
end;

end.
