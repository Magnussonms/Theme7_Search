unit ufselecttabletypes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  Tfselecttabletypes = class(TForm)
    btOk: TButton;
    Button2: TButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    ComboA: TComboBox;
    ComboB: TComboBox;
    CheckSingleFilePerTableType: TCheckBox;
    GroupBox2: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    GroupBox3: TGroupBox;
    CheckWritePatternTable: TCheckBox;
    CheckPatternDurationTables: TCheckBox;
    checkterminalstrings: TCheckBox;
    checkintervalselection: TCheckBox;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    ComboBox3: TComboBox;
    procedure checkintervalselectionClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function SetParam : boolean;
    procedure CheckWritePatternTableClick(Sender: TObject);
    procedure CheckPatternDurationTablesClick(Sender: TObject);
    procedure checkterminalstringsClick(Sender: TObject);
    procedure ComboASelect(Sender: TObject);
    procedure ComboBSelect(Sender: TObject);
    procedure CheckSingleFilePerTableTypeClick(Sender: TObject);
    procedure btOkClick(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    function  ChoiceEventHandler: boolean;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fselecttabletypes: Tfselecttabletypes;

implementation
uses urawdata, ubpfunctions, ufsetscope, umpmtfunctions, udatamodule, udirectorytools, uvariables, upattools;

{$R *.dfm}

function ProIdofString( s : string ): integer;
begin
try

  result := projecteventtypes.indexof( s ) + 1;

except
 exit
end;
end;

function FileIdofString( s : string ): integer;
begin
try

  result := eventtypelist.indexof( s ) + 1;

except
 exit
end;
end;

function SetIntervalIds( etname1, etname2 : string; var id1, id2 : integer) : boolean;
var s : string; id : integer;
begin
result := false;
if nnodes <= nprim then exit;
try

  try
      id1 := eventtypelist.IndexOf( etname1 ) + 1 ;

      if id1 < 1 then exit;

  except
    showmessage('Error specifying first limiting series id');
    exit;
  end;

  try

      id2 := eventtypelist.IndexOf( etname2 ) + 1 ;

      if id2 < 1 then exit;

  except
    showmessage('Error specifying second limiting series id');
    exit;
  end;
except
  exit;
end;
end;

function Tfselecttabletypes.SetParam : boolean;
var s : string; id : integer;
begin
result := false;
if nnodes <= nprim then exit;
try

  try
     with comboA do
     if itemindex >= 0 then
     begin
      s := items[ itemindex ];
      intervallimitID1 := eventtypelist.IndexOf( s ) + 1 ;
      if intervallimitID1 < 1 then exit;
     end;
  except
    showmessage('Error specifying first limiting series id');
    exit;
  end;

  try
     with comboB do
     if itemindex >= 0 then
     begin
      s := items[ itemindex ];
      intervallimitID2 := eventtypelist.IndexOf( s ) + 1 ;
      if intervallimitID2 < 1 then exit;
     end;
  except
    showmessage('Error specifying second limiting series id');
    exit;
  end;

  try
     split := -1;
     with combobox3 do
     if itemindex >= 0 then
     begin
      s := items[ itemindex ];
      id := eventtypelist.IndexOf( s ) + 1 ;
      if id < 1 then exit;
      split := sert( bp[ id ]^.b_ser, 1 );
     end;
  except
   showmessage('Error specifying split time point');
   exit;
  end;

except
 exit
end;

result := true;
end;


procedure Tfselecttabletypes.btOkClick(Sender: TObject);
begin
 includeets   := checkbox1.Checked;
 includepats  := checkbox2.Checked;
 singlefile   := checksinglefilepertabletype.Checked;
 readpatterns := checkbox2.Checked;
end;

procedure Tfselecttabletypes.CheckBox2Click(Sender: TObject);
begin
   readpatterns := checkbox2.Checked;
end;

procedure Tfselecttabletypes.checkintervalselectionClick(Sender: TObject);
var olddir : string;
begin
with sender as tcheckbox do
begin

 if checked then
 try

     btOK.Enabled   := false;

     groupbox1.Enabled := true;

     screen.Cursor := crhourglass;

     ETsFoundInAllFiles.Clear;

     olddir := getcurrentdir;
     if not SetSysDir then exit;

     currentdataname := dm.basetable.fieldbyname( 'dataname' ).AsString;

     if currentdataname = '' then exit;

     if scopeindex = 0 then
     begin

        comboA.Items.Assign( eventtypelist );
        comboB.Items.Assign( eventtypelist );
        combobox3.Items.Assign( eventtypelist )

     end
     else
     begin

        if not UpProjectCommonEventTypes then exit;

        comboA.Items.Assign( ETsFoundInAllFiles );
        comboB.Items.Assign( ETsFoundInAllFiles );
        combobox3.Items.Assign( ETsFoundInAllFiles )

     end;

  finally
    screen.Cursor := crdefault;
    setcurrentdir( olddir );
  end;

  groupbox1.Enabled := checked;
  label1.enabled    := checked;
  label2.enabled    := checked;
  label3.enabled    := checked;
  comboA.enabled    := checked;
  comboB.enabled    := checked;
  if not checked then
   combobox3.Enabled := false;

end;

btOK.Enabled   := ChoiceEventHandler;;
end;

function Tfselecttabletypes.ChoiceEventHandler: boolean;
begin

 result := CheckWritePatternTable.checked or CheckPatternDurationTables.checked or
           checkterminalstrings.checked;

 if checkintervalselection.checked then
  result := ( comboA.itemindex > -1 ) and (comboB.itemindex > -1 );

end;

procedure Tfselecttabletypes.CheckPatternDurationTablesClick(Sender: TObject);
begin
  btOK.Enabled   := ChoiceEventHandler;
end;

procedure Tfselecttabletypes.CheckSingleFilePerTableTypeClick(Sender: TObject);
begin
 singlefile := ChoiceEventHandler;
end;

procedure Tfselecttabletypes.checkterminalstringsClick(Sender: TObject);
begin
  btOK.Enabled   := ChoiceEventHandler;
end;

procedure Tfselecttabletypes.CheckWritePatternTableClick(Sender: TObject);
begin
  btOK.Enabled   := ChoiceEventHandler;
end;

procedure Tfselecttabletypes.ComboASelect(Sender: TObject);
begin
with sender as tcombobox do
begin
  btOK.Enabled := ( comboA.itemindex >= 0 ) and ( comboB.itemindex >= 0 );

  if btOK.Enabled then
  begin
   combobox3.Enabled := true;
   label3.Enabled    := true;
  end;
 end;
end;

procedure Tfselecttabletypes.ComboBSelect(Sender: TObject);
begin
with sender as tcombobox do
begin
  btOK.Enabled := ( comboA.itemindex >= 0 ) and ( comboB.itemindex >= 0 );

  if btOK.Enabled then
  begin
   combobox3.Enabled := true;
   label3.Enabled    := true;
  end;
 end;
end;

procedure Tfselecttabletypes.FormShow(Sender: TObject);
begin

   btOK.Enabled   := false;
   groupbox1.Enabled := false;
   label1.enabled    := false;
   label2.enabled    := false;
   label3.enabled    := false;
   comboA.enabled := false;
   comboB.enabled := false;
   combobox3.enabled := false;

   CheckSingleFilePerTableType.Enabled := fsetscope.ScopeGr.ItemIndex = 1;

   includeets   := checkbox1.Checked;
   includepats  := checkbox2.Checked;
   singlefile   := checksinglefilepertabletype.Checked;
   readpatterns := checkbox2.Checked;

end;

end.
