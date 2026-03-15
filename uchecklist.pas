unit uchecklist;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, CheckLst, ExtCtrls;

type
  Tfchecklist = class(TForm)
    CheckListBox1: TCheckListBox;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    btselall: TBitBtn;
    btUnSelAll: TBitBtn;
    procedure SelAll( val : boolean );
    procedure btselallClick(Sender: TObject);
    procedure btUnSelAllClick(Sender: TObject);
    procedure CheckListBox1ClickCheck(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fchecklist: Tfchecklist;

implementation

{$R *.dfm}

procedure Tfchecklist.SelAll( val : boolean );
var i : integer;
begin
with checklistbox1 do
 for i := 0 to items.Count-1 do
 begin
  checked[i] := val;
  if val then items[i] := lowercase( items[i] )
         else items[i] := uppercase( items[i] );
 end;
end;


procedure Tfchecklist.btselallClick(Sender: TObject);
begin
 SelAll( true );
end;

procedure Tfchecklist.btUnSelAllClick(Sender: TObject);
begin
 SelAll( false );
end;

procedure Tfchecklist.CheckListBox1ClickCheck(Sender: TObject);
begin
with checklistbox1 do
 if checked[itemindex]
  then items[itemindex] := lowercase( items[itemindex] )
  else items[itemindex] := uppercase( items[itemindex] );
end;

end.
