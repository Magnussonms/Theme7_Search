unit uinstancesampleselection;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons,
  utypes;

type
  Tfinstancesampleselection = class(TForm)
    Edit1: TEdit;
    Label1: TLabel;
    btok: TBitBtn;
    BitBtn1: TBitBtn;
    RadioGroup1: TRadioGroup;
    procedure btokClick(Sender: TObject);
  private
    { Private declarations }
  public
  end;

var
 finstancesampleselection: Tfinstancesampleselection;

implementation
uses udataiotools, uvarioustools, udstring, upattools, udatamodule, ufsetscope, uforalltsps;

{$R *.dfm}
                                             
procedure Tfinstancesampleselection.btokClick(Sender: TObject);
var nam : string;
begin

(*
   keepselected := radiogroup1.ItemIndex = 0;

   finalize( sampleinstanceselarr );
   GetAllPairs( edit1.text, sampleinstanceselarr );

  try

   screen.cursor := crhourglass;
  // fsetscope := tfsetscope.create(self);
   fsetscope.ShowModal;
   screen.cursor := crhourglass;

   if fsetscope.ModalResult = mrok then
   begin

     if fsetscope.ScopeGr.itemindex = 0 then
     begin
      if forallselectedids( SampleInstanceFilter ) = 0 then
      begin
       outtsp( dm.BaseTable.fieldbyname('dataname').asstring );
      end;
     end
     else
     begin
      foralltsps( forallselectedids, SampleInstanceFilter, true );
     end;

   end;
   finally
    screen.cursor := crdefault;
   // freeandnil( fsetscope );
   end;

*)
end;

end.
