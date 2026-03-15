unit uSelFrameFramed;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, OKCANCL1;

type
  Tfselframeframed = class(TOKBottomDlg)
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    one2onecheck: TCheckBox;
    procedure HelpBtnClick(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fselframeframed: Tfselframeframed;

implementation
uses urawdata, utframes, uvariables, umhstools, udatamodule, udmictoo,
utypes, ufsetscope, uforalltsps;

{$R *.dfm}

procedure Tfselframeframed.FormShow(Sender: TObject);
begin
  inherited;

with radiogroup1, items do
begin
  clear;
  if not currentonly then
  begin
   add( 'T-Frame' );
   add( 'Not T-Frame' );
   add( 'Either' )
  end
  else
  begin
   add( 'T-Frame Of' );
   add( 'Not T-Frame Of' );
   add( 'Either' )
  end;
  itemindex := 0;
end;

with radiogroup2, items do
begin
  clear;
  if not currentonly then
  begin
   add( 'T-Framed' );
   add( 'Not T-Framed' );
   add( 'Either' )
  end
  else
  begin
   add( 'T-Framed By' );
   add( 'Not T-Framed By' );
   add( 'Either' )
  end;
  itemindex := 1;
end;
end;

procedure Tfselframeframed.HelpBtnClick(Sender: TObject);
begin
  Application.HelpContext(HelpContext);
end;

procedure Tfselframeframed.OKBtnClick(Sender: TObject);
var s : string;
begin
  inherited;
try

  screen.cursor := crhourglass;

  {if xyzonetoone <> one2onecheck.checked
   then} Initialize2SideDir( framedir );

  xyzonetoone := one2onecheck.checked;

  Tframeindex  := radiogroup1.itemindex;
  Tframedindex := radiogroup2.itemindex;

  if not FrameTableSelection( dm.mhstable, fsetscope.ScopeGr.ItemIndex ) then exit;

  if not dm.mhsrandomtable.isempty then
   if not FrameTableSelection( dm.mhsrandomtable, fsetscope.ScopeGr.ItemIndex ) then exit;

  {if fsetscope.ScopeGr.ItemIndex = 0 then
  begin
    if not ExecFrameSelection( dm.mhstable, 'dataname = ' + quotedstr( currentdataname )) then exit;
  end;}

finally
 screen.cursor := crdefault;
end;
end;

end.
 
