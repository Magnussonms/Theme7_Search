unit ufselectclasses;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids,
//  LMDGrid, LMDDBGrid,
  StdCtrls, Buttons, ExtCtrls, types, FireDAC.Comp.Client;

type
  Tfselectclasses = class(TForm)
    Panel1: TPanel;
    btOK: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    sbselunsel: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
    procedure sbselunselClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fselectclasses: Tfselectclasses;

  boolcopy : tbooleandynarray;


implementation
uses uio24, utypes, utabletools, udatamodule, uvariables, DB, utabletoolsmixed, uboolean;

{$R *.dfm}

function BhasNonA( a, b : tbooleandynarray ): boolean;
var i : integer;
begin
result := false;
try

  if length( a ) < 1 then exit;

  if length( a ) <> length( b ) then exit;

  for i := 0 to high( a ) do
    if ( not a[ i ] ) and b[ i ] then
    begin
     result := true;
     exit;
    end;

except
 exit
end;
end;

function ConnectionTableExists(const Conn: TFDConnection; const TableName: string): Boolean;
var
  names: TStringList;
begin
  names := TStringList.Create;
  try
    Conn.GetTableNames('', '', TableName, names);
    Result := names.Count > 0;
  finally
    names.Free;
  end;
end;

function SetAllYNFD(Table: TFDTable; const ColName, Val: string): Boolean;
begin
  Result := False;
  try
    if not Table.Active then
      Table.Open;

    if not Table.IsEmpty then
    begin
      Table.DisableControls;
      try
        Table.First;
        while not Table.Eof do
        begin
          Table.Edit;
          Table.FieldByName(ColName).AsString := Val;
          Table.Next;
        end;

        if Table.State in [dsEdit, dsInsert] then
          Table.Post;
      finally
        Table.EnableControls;
      end;
    end;
  except
    Exit;
  end;

  Result := True;
end;

procedure Tfselectclasses.btOKClick(Sender: TObject);
begin
if not GetClassSelection then
   showmessage('Error: Class Selection Array Not read');

if IndentBool( boolcopy, classselectionarr ) then
begin
 modalresult := mrcancel;
 exit;
end;

//subset or class selection extended?
if BhasNonA( boolcopy, classselectionarr ) then
begin
  //classes added (i.e., not a simple subset)
  //origina data must be resotred first
  try
     showmessage('Previously excluded classes added - original data will first be restored');
     screen.Cursor := crhourglass;
     if not RestoreBackUpRawData then exit;
  finally
     screen.Cursor := crdefault;
  end;
end;

modalresult := mrok;
end;

procedure Tfselectclasses.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 if not IndentBool( boolcopy, classselectionarr )  then
  if not GetClassSelection then
   showmessage('Error: Class Selection Array Not read');
end;

procedure Tfselectclasses.FormShow(Sender: TObject);
var i : integer;
begin

with dm.Classselectiontable do
begin
 close;
 Connection := dm.FDConnection1;
 TableName := 'classselectiontable';
 if not ConnectionTableExists(dm.FDConnection1, TableName) then
  if not dm.CreateclassSelectionTable then exit;
 if not active then open;
 while controlsdisabled do enablecontrols;
end;

if not GetClassSelection then
   showmessage('Error: Class Selection Array Not read');

boolcopy  := copy( classselectionarr, 0, length( classselectionarr ));

end;

procedure Tfselectclasses.sbselunselClick(Sender: TObject);
begin
 with sender as tspeedbutton do
 begin
  if hint = 'Select All' then
  begin
    if not SetAllYNFD( dm.Classselectiontable, 'selected', 'Y' ) then exit;
   hint := 'Unselect All'
  end
  else
  begin
    if not SetAllYNFD( dm.Classselectiontable, 'selected', 'N' ) then exit;
   hint := 'Select All';
  end;
 end;

end;

end.
