unit usetseldefaults;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.CheckLst;

type
  Tfsetseldefaults = class(TForm)
    btOK: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox1: TGroupBox;
    CheckListBox1: TCheckListBox;
    BitBtn3: TBitBtn;
    procedure btOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fsetseldefaults: Tfsetseldefaults;


implementation
uses uvariables, utypes, umystatsandstrings;

var list : tstringlist; s : string;
 ii : integer;

{$R *.dfm}

procedure Tfsetseldefaults.btOKClick(Sender: TObject);
var i : integer;
begin

list.Clear;

with checklistbox1 do
begin

  for I := 0 to count-1 do
  begin
   seldefaults[ i ] := checked[i];
   if checked[i]
    then list.Add( 'true' )
    else list.Add( 'false' );
  end;

  list.SaveToFile(s);

end;

end;

procedure Tfsetseldefaults.FormCreate(Sender: TObject);
begin
with checklistbox1 do
begin
  checked[0] := selindependent;
  checked[1] := selnotburried;
end;

end;

procedure Tfsetseldefaults.FormShow(Sender: TObject);
var i : integer;
begin
with checklistbox1 do
begin

 for I := 0 to High( seldefaults ) do
   checked[ i ] := seldefaults[ i ];

end;
end;

initialization

 seldefaults[ 0 ]  := selindependent;

 seldefaults[ 1 ] :=  selnotburried;

 s := addbackslashs( projectname ) + sysdirname + '/' + 'patdefaultsel.sys';

 list := tstringlist.Create;

 if fileexists( s ) then
  list.LoadFromFile( s );

 for ii := 0 to list.Count-1 do
    if list[ii] = 'true'
     then seldefaults[ii] := true
     else seldefaults[ii] := false;

end.
