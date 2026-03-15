unit uindepvarstable;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, ExtCtrls;

type
  Tfindepvarstable = class(TForm)
    SG: TStringGrid;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    btCreateTable: TBitBtn;
    BitBtn4: TBitBtn;
    SpeedButton1: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure CreateIndepVarsTable;
    procedure btCreateTableClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure AddSGVars2Base;
    procedure AddSGvarValues2Base;
    procedure Memo1Change(Sender: TObject);

  private
   fieldnames, addvarslist : Tstringlist ;
  public
    dnameslist : tstringlist;
  end;

var
  findepvarstable: Tfindepvarstable;

implementation
uses utypes, udatamodule, ubase, ustringgrid, udstring, DB, idglobal, utabletools, utabletoolsmixed;

{$R *.dfm}

procedure Tfindepvarstable.CreateIndepVarsTable;
var i : integer;
begin
 if not BaseDataNames2List( dnameslist, false ) then exit;
 with SG do
 begin
//  colcount := indepvarslist.count+1;
  rowcount  := dnameslist.count+1;
  cells[ 0, 0 ] := 'dataname';
  for i := 0 to 4 do cells[ 1+i, 0 ] := 'VAR' + inttostr( i );
  for i := 0 to dnameslist.count-1 do cells[ 0, 1+i ]    := dnameslist[i];
 end;      
end;


procedure Tfindepvarstable.FormCreate(Sender: TObject);
begin
 dnameslist := Tstringlist.create;
 fieldnames := Tstringlist.create;
// memo1.Clear;
end;

procedure Tfindepvarstable.FormDestroy(Sender: TObject);
begin
 freeandnil( dnameslist );
 freeandnil( fieldnames );
 freeandnil( addvarslist ); 
end;

procedure Tfindepvarstable.btCreateTableClick(Sender: TObject);
begin
 CreateIndepVarsTable;
 FillRandomSG( sg, 1, 1, 'ABCDEFGHIJ' );
end;

procedure Tfindepvarstable.BitBtn1Click(Sender: TObject);
var list : tstringlist;
begin
list := nil;
try
 list := tstringlist.Create;

 if not CheckSGisComplete( sg ) then
 begin
  showmessage('Table has missing values; all cells must have a value');
  exit;
 end;

 list := tstringlist.create;
 if not SaveStringGrid2DelimList( sg, tab, list ) then exit;
 list.SaveToFile( 'Indepvarstable.txt' );

 if fileexists( 'indepvarstable.txt') then
 begin
  dm.IndepVarsTable.Close;
  if not DelimFile2Dat( 'indepvarstable.txt', tab, true, 'indepvarstable' ) then exit;
  // FireDAC: open the table directly via the shared connection
  dm.IndepVarsTable.TableName := 'indepvarstable';
  dm.IndepVarsTable.Open;
 end;

finally
 list.Free;
end;

end;

procedure Tfindepvarstable.FormShow(Sender: TObject);
var w : tstringlist;
begin

ClearStringGrid( sg );

w := tstringlist.create;

if not fileexists( 'indepvarstable.txt' ) then
begin
 CreateIndepVarsTable;
 FillRandomSG( sg, 1, 1, 'ABCDEFGHIJ' )
end
else
begin
  LoadStringGridFromDelimFile( SG, 'Indepvarstable.txt', TAB );

  if not StringGridHeadings2List( sg, w ) then exit;

  if w.Count > 0 then
   if lowercase( w[0] ) <> 'dataname'
    then showmessage('Indepvarstable.txt error: dataname column missing')
    else w.Delete( 0 );

//  if w.Count > 1 then memo1.Lines.Assign( w );
end;

Memo1Change(self);
end;

procedure Tfindepvarstable.Memo1Change(Sender: TObject);
begin
// btcreatetable.Enabled := ( memo1.Lines.Count > 0 );
{ if ( memo1.Lines.Count = 1 ) and ( memo1.Lines[0] = '' ) then
   btcreatetable.Enabled := false;}
end;

procedure Tfindepvarstable.SpeedButton1Click(Sender: TObject);
var i, j : integer;
begin
with sg do
begin
 for i := 1 to rowcount-1 do
  for j := 1 to colcount-1 do
  begin
    cells[ j, i ] := inttostr( random( 1000 ));

  end;

end;
end;

procedure Tfindepvarstable.AddSGVars2Base;
var i : integer; dtypes : tstringlist;
begin
addvarslist := Tstringlist.create;
dtypes := tstringlist.create;
with dm.BaseTable do if active then
begin

  getfieldnames( fieldnames );
  for i := 0 to fieldnames.count-1 do fieldnames[i] := lowercase( fieldnames[i] );

  with sg do
  for i := 0 to colcount-1 do
    if fieldnames.IndexOf( lowercase(trim( cells[ i, 0 ])) ) = -1
     then addvarslist.Add( lowercase(trim( cells[ i, 0 ])) );

  if addvarslist.Count > 0 then
  begin
   //here add any missing variables to BASEtable
   AddBaseColumns( addvarslist, dtypes );
  end;
end;
freeandnil( addvarslist );
freeandnil( dtypes );
end;

procedure Tfindepvarstable.AddSGvarValues2Base;
var j, i : integer;
begin
with dm.BaseTable do
begin
 if active then
 begin
  getfieldnames( fieldnames );
  for i := 0 to fieldnames.count-1 do fieldnames[i] := lowercase( fieldnames[i] );
  with sg do
   for j := 1 to colcount-1 do
    if fieldnames.IndexOf( lowercase(trim( cells[ j, 0 ])) ) > -1 then
    for i := 1 to rowcount-1 do
     if Locate('DATANAME', (trim(cells[ 0, i ])), [loCaseInsensitive] ) then
     begin
      edit;
      fieldbyname( trim( cells[ j, 0 ] ) ).AsString := trim( cells[ j, i ] );
     end;
 end;
 if state in [dsEdit, dsinsert] then post;
 end;
end;


procedure Tfindepvarstable.BitBtn4Click(Sender: TObject);
var i, j : integer;
begin

AddSGVars2Base;
AddSGvarValues2Base;

end;

end.
