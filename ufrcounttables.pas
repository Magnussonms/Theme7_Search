unit ufrcounttables;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ComCtrls, Grids, DBGrids, udatamodule,
  Data.DB, FireDAC.Comp.Client;

type
  Tfrcounttables = class(TFrame)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    PageControl2: TPageControl;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    PageControl3: TPageControl;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    TabSheet9: TTabSheet;
    DBGrid2: TDBGrid;
    DBGrid1: TDBGrid;
    DBGrid3: TDBGrid;
    DBGrid4: TDBGrid;
    DBGrid5: TDBGrid;
    DBGrid6: TDBGrid;
    DBGrid7: TDBGrid;
    procedure FrameResize(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure PageControl3Change(Sender: TObject);
  private

  public
    xxtable : TFDTable;
  end;

implementation
uses ubpfunctions, uvariables, idglobal, utabletools;


{$R *.dfm}

procedure Tfrcounttables.FrameResize(Sender: TObject);
begin
 pagecontrol1.align := alclient;
 //pagecontrol1.pages[0].tabvisible := assigned( projecteventtypes ) and ( projecteventtypes.count > 0 );
 pagecontrol1.pages[1].tabvisible := patternsfound;

 with pagecontrol1 do
   if not patternsfound
    then activepage := tabsheet1
    else activepage := tabsheet2;

 dbgrid1.columns[0].visible := false;
 dbgrid2.columns[0].visible := false;
 dbgrid3.columns[0].visible := false;
 if patternsfound then
 begin
  dbgrid4.columns[0].visible := false;
  dbgrid5.columns[0].visible := false;
  dbgrid6.columns[0].visible := false;
  dbgrid7.columns[0].visible := false;
 end;

end;

procedure Tfrcounttables.PageControl2Change(Sender: TObject);
begin
with dm, pagecontrol2 do
begin
//  if activepage = tabsheet3 then xxtable := etrawcountstable;
  if activepage = tabsheet4 then xxtable := itemrawdifftable;;
  if activepage = tabsheet5 then xxtable := itemrawoccstable;
 end;
end;

procedure Tfrcounttables.PageControl3Change(Sender: TObject);
begin
with dm, pagecontrol3 do
begin
//  if activepage = tabsheet4 then xxtable := etdiffpatstable;
//  if activepage = tabsheet5 then xxtable := etpatoccstable;
//  if activepage = tabsheet6 then xxtable := itemdiffpatstable;
//  if activepage = tabsheet7 then xxtable := itempatoccstable;
 end;
end;

end.
