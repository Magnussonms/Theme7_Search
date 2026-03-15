unit ufindinpats;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, types,
  Vcl.ExtCtrls;

type
  Tffindinpats = class(TForm)
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Eventtypecombo: TComboBox;
    ItemsCombo: TComboBox;
    BitBtn3: TBitBtn;
    OrAndGroup: TRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure EventtypecomboSelect(Sender: TObject);
    procedure Selectionhandler(Sender: TObject);
    procedure ClasscomboSelect(Sender: TObject);
    procedure ItemsComboSelect(Sender: TObject);
    function  LimitHandler( w : integer ) : boolean;
    function  FindNextMatch( w : integer ) : boolean;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

  private
    { Private declarations }
  public
    idslist : tintegerdynarray;
    ind : integer;

  end;

var
  ffindinpats: Tffindinpats;

implementation
uses upatout, uselbuftools, udynlists, urawdata, uvariables, uvvttools,
ustringlist, Main;

var list : tstringlist;

{$R *.dfm}

function Tffindinpats.LimitHandler( w : integer ) : boolean;
var found : boolean;
begin
result := false;

  if edit1.text = '' then exit;

  found := FindNextMatch( w );

  if ind <= 0
   then bitbtn1.Enabled := false
   else bitbtn1.Enabled := true;

  if ind >= high( idslist )
   then bitbtn2.Enabled := false
   else bitbtn2.Enabled := true;

result := found;
end;

function Tffindinpats.FindNextMatch( w : integer ) : boolean;
var s : string;
  i, j, k : Integer;
begin
 result := false;

 if ( ind = -1 ) then exit;
 if edit1.Text = '' then exit;
 if length( idslist ) < 1 then exit;

 i := ind;
 while ( i >= 0 ) and ( i < High( idslist ) ) do
 begin

   PatEleString( true, idslist[ i ], false, false, s );

   if OrAndGroup.itemindex = 0 then
   begin // OR:
     result := false;
     for j := 0 to list.Count-1 do
      if pos( list[ j ], s ) > 0 then
      begin
       ind := i;
       result := true;
       exit;
      end;
   end;

   if OrAndGroup.itemindex = 1 then
   begin // AND
       result := false;
       if ListInString( list, s  ) then
      begin
       ind := i;
       result := true;
       exit;
      end;
   end;

   i := i + w;

 end;
 showmessage('Match not found');
 ind := ind - w;
 result := false;
end;

procedure Tffindinpats.BitBtn1Click(Sender: TObject);
begin
 if ind <= 0 then
 begin
  bitbtn1.Enabled := false;
  exit;
 end;

 if ind > 0 then dec( ind );

 LimitHandler( -1 );

end;

procedure Tffindinpats.BitBtn2Click(Sender: TObject);
begin
 if ind > length( idslist ) then
 begin
  bitbtn2.Enabled :=false;
  exit;
 end;

 if ind < length( idslist ) then  inc( ind );

 LimitHandler( 1 );

end;

procedure Tffindinpats.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 edit1.Clear;
end;

procedure Tffindinpats.FormShow(Sender: TObject);
var
  I: Integer;
begin
  finalize( idslist );
  edit1.Clear;
  for I := 0 to high( selectiondynintbuf ) do
   if not addint( idslist, selectiondynintbuf[ i ] ) then exit;

  eventtypecombo.Items.Assign( eventtypelist );

  if not VarVal2ItemsList( itemscombo.Items ) then exit;

  ind := -1;
  LimitHandler( 1 );
end;



procedure Tffindinpats.Selectionhandler(Sender: TObject);
var s : string;
var
  I: TComboBox;
begin
  with sender as tcombobox do
  begin
   edit1.Text := edit1.Text + ' ' + items[ itemindex ];
   string2list( edit1.Text, ' ', list, false );

 end;
end;

procedure Tffindinpats.EventtypecomboSelect(Sender: TObject);
begin
  Selectionhandler( Sender );
end;

procedure Tffindinpats.ClasscomboSelect(Sender: TObject);
begin
  Selectionhandler( Sender );
end;

procedure Tffindinpats.ItemsComboSelect(Sender: TObject);
begin
  Selectionhandler( Sender );
end;

initialization

  list := tstringlist.Create;

finalization

  freeandnil( list );

end.
