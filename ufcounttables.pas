unit ufcounttables;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  Tfcounttables = class(TForm)
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fcounttables: Tfcounttables;

implementation

uses umystatsandstrings, utypes, udynlists, uetcounts, udirectorytools, udatamodule, utabletools,
  idglobal;
{$R *.dfm}

function ExecFileBoolFunctions(bfa: tboolfunctionarray): boolean;
var
  i, j: integer;
begin
  result := false;
  try

    for i := 0 to high(bfa) do
    begin

      if not bfa[i] then
        exit;

      SetGenTablesDir;
      if not Dat2DelimFile(dm.TempCountTable, tab, true,
        changefileext(dm.TempCountTable.tablename, '.txt')) then
        exit;

    end;

  except
    exit
  end;
  result := true;
end;

procedure Tfcounttables.BitBtn1Click(Sender: TObject);
var
  i: integer;
  x: tboolfunctionarray;
 // olddir: string;
  w: tstringlist;
  q: string;
begin
  try
    try

      screen.Cursor := crhourglass;
      //olddir := getcurrentdir;

      finalize(x);

      w := tstringlist.create;

      if CheckBox1.Checked then
      begin
        addboolfunction(x, GenItemsFileCountTable);
        w.add('ItemsFileCountTable.txt');
      end;

      if CheckBox2.Checked then
      begin
        addboolfunction(x, GenClassFileCountTable);
        w.add('ClassFileCountTable.txt');
      end;

      if CheckBox3.Checked then
      begin
        addboolfunction(x, GenEventTypeFileCountTable);
        w.add('EventTypeFileCountTable.txt');
      end;

      if w.count = 0 then
        exit;

      q := '';
      for i := 0 to w.count - 1 do
      begin
        q := q + w[i] + ', ';
      end;
      if length(q) > 0 then
        delete(q, length(q), 1);

      if length(x) = 0 then
        exit;

      for i := 0 to high(x) do
      begin

        if not x[i] then
          exit;

        if not Dat2DelimFile( dm.TempCountTable, tab, true, addbackslashs( projectpath ) + w[i] ) then
          exit;

      end;

      showmessage('Table(s) ' + q + ' stored in ' + projectpath);

    finally
      freeandnil(w);
      screen.Cursor := crhourglass;
   //   setcurrentdir(olddir);
    end;
  except
    exit;
  end;

end;

end.
