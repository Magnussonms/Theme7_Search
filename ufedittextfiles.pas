unit ufedittextfiles;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
 /// LMDCustomComponent,
 /// LMDVistaDialogs,
  Vcl.Buttons, Vcl.ComCtrls;

type
  TfEdittextfiles = class(TForm)
    BitBtn1: TBitBtn;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    btok: TBitBtn;
    BitBtn3: TBitBtn;
    Label3: TLabel;
    Edit3: TEdit;
    Label4: TLabel;
    BitBtn2: TBitBtn;
    ODdoublelist: TOpenDialog;
    ListBox1: TListBox;
    ListBox2: TListBox;
    ListBox3: TListBox;
    BitBtn4: TBitBtn;
    ProgressBar1: TProgressBar;
    BitBtn5: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
  private
  public
  end;

var
  fEdittextfiles: TfEdittextfiles;

implementation
uses ustringlist, udstring;

var alist, blist : tstringlist;

removecol, renamefiles : boolean;

{$R *.dfm}

procedure TfEdittextfiles.BitBtn1Click(Sender: TObject);
begin
(*
  with od do
   if ( not execute ) or ( files.Count = 0 ) then close;

  if od.Files.Count > 0 then
  begin
   edit1.Enabled := true;
   edit2.Enabled := true;
   edit3.Enabled := true;
  end;
*)
end;

procedure TfEdittextfiles.BitBtn2Click(Sender: TObject);
var i : integer; cclist : tstringlist;
begin

 edit1.Clear;
 edit3.Clear;

 listbox1.Clear;
 listbox2.Clear;
 listbox3.Clear;

 with oddoublelist do
  if execute then
  begin
    cclist := tstringlist.Create;
    listbox1.Items.LoadFromFile( filename );

    with listbox1 do
     for i := 0 to Items.Count-1 do
     if trim( items[ i ] ) <> '' then     
     begin
      if not MyExtractTokens( items[i], #9, cclist ) then exit;

      if cclist.Count = 2 then
      begin
        listbox2.Items.Add( trim( cclist[0] ));
        listbox3.Items.Add( trim( cclist[1] ));
      end
      else
      begin
       showmessage('Error in double list file' );
       showmessage('At line no:' + inttostr( i ) + '  ' + items[ i ] );
      end;

    end;
    btok.Enabled := true;
  end;
end;

procedure TfEdittextfiles.BitBtn4Click(Sender: TObject);
begin
//not finished

 edit1.Clear;
 edit3.Clear;

 removecol    := true;

 renamefiles  := false;

 btok.Enabled := true;
end;

procedure TfEdittextfiles.BitBtn5Click(Sender: TObject);
begin
 edit1.Clear;
 edit3.Clear;

 removecol := false;

 renamefiles := true;

 btok.Enabled := true;
end;

procedure TfEdittextfiles.btokClick(Sender: TObject);
var i, j, nncount, mmcount, nn, mm : integer; ww : tstringlist;
dxx : string;
begin
try
 screen.Cursor := crhourglass;

 ww := tstringlist.Create;

 nncount := 0;
 mmcount := 0;

 progressbar1.min := 0;

(*
   progressbar1.Max := od.files.Count-1;

   with od do
   if files.Count > 0 then
    for i := 0 to files.Count-1 do
    begin

      progressbar1.Position := i;

      if removecol then
      begin

        ww.LoadFromFile( files[ i ] );

        if not TXT_RemoveDataNameColumn( ww, dxx ) then
        begin
         showmessage('Failed: ' + files[ i ] );
        end
        else ww.SaveToFile( files[ i ] );

     end;


   if DeleteLinesContainingStr( files[ i ], edit3.text, mm )
     then inc( mmcount, mm )
     else showmessage( 'Event removal failed in file = ' + files[ i ] );

   if edit3.Text <> '' then
    if DeleteLinesContainingStr( files[ i ], edit3.text, mm )
     then inc( mmcount, mm )
     else showmessage( 'Event removal failed in file = ' + files[ i ] );

   if ( edit1.Text <> '' ) then
   begin
    if ReplaceStringInText( files[ i ], edit1.Text, edit2.Text, nn )
     then inc( nncount, nn )
     else showmessage( 'Replacement failed in file = ' + files[ i ] );
   end;

   if ( edit1.Text = '' ) and ( edit3.Text = '' ) then
    if listbox2.Count > 0 then
     if listbox3.Count = listbox2.count then
      for j := 0 to listbox2.Count-1 do
      begin
       if ReplaceStringInText( files[ i ], listbox2.Items[ j ], listbox3.Items[ j ], nn )
        then inc( nncount, nn )
        else showmessage( 'Replacement failed in file = ' + files[ i ] );
      end;

  end;

  if edit1.Text <> '' then
   showmessage( edit1.Text + ' replaced ' + inttostr( nncount ) + ' times' );

  if edit3.Text <> '' then
   showmessage( 'Deleted ' + inttostr( mmcount ) + ' events (lines) including string ' + edit3.text );
  *)
finally
 freeandnil( ww );
 screen.Cursor := crdefault;
end;
end;

procedure TfEdittextfiles.Edit1Change(Sender: TObject);
begin
///if od.files.Count > 0 then
  btok.enabled := edit1.Text <> '';
end;

procedure TfEdittextfiles.Edit3Change(Sender: TObject);
begin
///if od.files.Count > 0 then
  btok.Enabled:= edit3.Text <> '';
end;

procedure TfEdittextfiles.FormShow(Sender: TObject);
begin
 edit1.clear;
 edit2.clear;
 edit3.clear;

 edit1.Enabled := false;
 edit2.Enabled := false;
 edit3.Enabled := false;

 removecol   := false;
 renamefiles := false;
end;

initialization

  alist := tstringlist.Create;
  blist := tstringlist.Create;

end.
