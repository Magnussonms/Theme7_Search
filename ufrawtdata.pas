unit ufrawtdata;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  Tfshowrawdata = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    ListBox1: TListBox;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fshowrawdata: Tfshowrawdata;

implementation
uses uvariables, utypes, udynpattools, ubpfunctions, udstring, udynlists;

{$R *.dfm}

procedure Tfshowrawdata.BitBtn1Click(Sender: TObject);
var i, j, k : integer; x : tmpp; w : tstringlist;
begin
if not fileexists(projectpath + currentdataname + '.txt') then
begin
 showmessage('File not found:' + projectpath + currentdataname + '.txt' );
 exit;
end;

if not UpDynAbsTab22( currentid, x ) then exit;

GetTerminalStringList( currentid );

w := tstringlist.Create;

with {lmd}listbox1 do
  begin

   items.LoadFromFile(projectpath + currentdataname + '.txt');

   align := alclient;
   MultiSelect        := true;
//   SelectedColor      := clyellow;
//   selectedfontcolor  := clgreen;

 //  Selected[ 5 ] := true;
 //  Selected[ 9 ] := true;

//   selectedfontstyle  := [fsbold];

   for I := 1 to count-1 do
   if trim( items[ i ] ) <> '' then
   begin
    if not myextracttokens( trim( items[ i ] ), #9, w ) then exit;
    begin
      j := terminalstringlist.IndexOf( w[1] );
      if ( j > -1 ) then
      begin
       k := indexinlist( x[ j ], strtoint( w[ 0 ] ) );
       if k > -1 then
        begin
          selected[ i ] := true;
          items[ i ]    := items[ i ] + ' (' + inttostr( j+1 ) + ', ' + inttostr( k+1 ) + ')';
          selected[ i ] := true;
        end;
      end;
    end;
  end;
  itemindex := 1;
  update;
  application.ProcessMessages;
end;
end;

end.
