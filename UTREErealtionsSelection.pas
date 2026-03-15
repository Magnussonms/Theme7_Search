unit UTREErealtionsSelection;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  Tftreerelationsselection = class(TForm)
    BitBtn1: TBitBtn;
    RadioGroup1: TRadioGroup;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ftreerelationsselection: Tftreerelationsselection;

implementation
uses ubpfunctions, uselectiontools, ufsetscope, udatamodule, umhstools;

{$R *.dfm}

procedure Tftreerelationsselection.BitBtn1Click(Sender: TObject);
begin
{with fsetscope.ScopeRadioGroup do
case radiogroup1.itemindex of
 0 : Handler2010( ItemIndex, SelTopPatternsOnly, 2, true, false, 1 );
 1 : Handler2010( ItemIndex, SelSubPatternsOnly, 2, true, false, 1 );
end;}

try

  {with dm.MHStable do
  begin
        mastersource := dm.BaseTableSource;
        masterfields := 'dataname';
  end; }

  with fsetscope.ScopeGr do
   if not SelectTopSubPatterns( dm.MHStable, itemindex = 1, radiogroup1.itemindex ) then exit;

finally
  //dm.MHStable.MasterSource := nil;
end;
end;

procedure Tftreerelationsselection.FormCreate(Sender: TObject);
begin
 with radiogroup1.items do
 begin
   add('Top-Patterns Only');
   add('Sub-Patterns Only');
 end;
end;

end.
