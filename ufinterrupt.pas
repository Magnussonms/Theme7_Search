unit ufinterrupt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  Tfinterrupt = class(TForm)
    Label3: TLabel;
    Label4: TLabel;
    GR: TRadioGroup;
    HigherLowerRadioGroup: TRadioGroup;
    Edit3: TEdit;
    EventTypeCombo: TComboBox;
    Label1: TLabel;
    Panel1: TPanel;
    OKBtn: TButton;
    CancelBtn: TButton;
    Edit1: TEdit;
    RadioGroup1: TRadioGroup;
    procedure Edit1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure GRClick(Sender: TObject);
    procedure EventTypeComboChange(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

function P_of_Effect( increasing : boolean; t, id : integer; crit : extended; shortest : boolean; var len : integer   ): extended;

var
  finterrupt: Tfinterrupt;

implementation
uses uobspertools, umpmtfunctions, ubpfunctions, utruth, uvariables, udmictoo,
udistandtest, {ubintest2011,} urawdata, uobsperiods;

{$R *.dfm}

function N_beforeT( i_first, idser, t : integer; var i_last : integer): integer;
var i, dt, nw : integer;
begin
result := 0;
nw     := 0;
try

 if i_first > NofSer( idser ) then exit;

// with vtsp do
  for i := i_first to NofSer( idser ) do
  begin
    if SerT( idser, i ) <= t then
    begin
      inc( nw );
      i_last := i;
    end
    else exit;
  end;
finally
 result := nw;
end;
end;


function P_of_Effect( increasing : boolean; t, id : integer; crit : extended; shortest : boolean; var len : integer  ): extended;
var nn, i, dur_before, ntrials, nx, tp, lastlen, i_last, idummy : integer; pp, pq, pu_before, pNotBefore : extended;
begin
try
 nn := 0;
 nx := 0;
 pq := 99.;
 pp := 99;
 lastlen := -1;

 nn := NofNode(id);

//  dur_before := (t - vtsp.getPeriodStart(1));

  N_beforeT( 1, bp[id]^.b_ser, t, i_last );

  //  pu_before := n_before / dur_before ;

  for i := i_last+1 to nn+1 do
  begin

      ntrials := i;

      tp  := sert( bp[id]^.b_ser, i ) - getPeriodStart(1);
      len := tp - t;

      if i <= nn then len := tp - t
                 else len := getPeriodEnd(1) - t +1;

      if i <= nn then
       nx := i - i_last;

{      if increasing then pp := GeneralTestGEnew( len, nx, pu_before )
                    else pp := GeneralTestGEnew( len-1, (len-1) - (nx-1), 1 - pu_before );}

      if increasing then pp := GeneralTestESBPCSDaniel( i, nx, len / tp )
                    else pp := GeneralTestESBPCSDaniel( i-1, i_last, (tp-len-1) / tp );

      if shortest and ( pp <= crit )
       then exit;

      if ( pq <= crit ) and ( pp > crit ) then
      begin
       len := lastlen;
       exit;
      end;

      pq := pp;
      lastlen := len;
    end;

finally

  if pp < pq
   then result := pp
   else result := pq;

  if result < 0
   then result := 99;

 end;
end;

procedure Tfinterrupt.EventTypeComboChange(Sender: TObject);
begin
//with vtsp do
 edit1.text := inttostr( sert( bp[ eventtypecombo.ItemIndex+1 ]^.b_ser, 1 ));
end;

procedure Tfinterrupt.OKBtnClick(Sender: TObject);
var scrit : extended; t, i, lenx : integer;
begin
//if not assigned( vtsp ) then exit;

if GetNPeriods > 1 then
begin
  showmessage( 'More than one period (sample) in this file; assumed to be immediate continuations.');
  //exit;
 end;

scrit := strtofloat(edit3.Text);
    t := strtoint( edit1.Text );

CASE gr.ItemIndex of

   0 : //with vtsp do
        for i := nprim+1 to nnodes do
         if IsSelected( i ) then
         if P_of_Effect( HigherLowerRadioGroup.itemindex = 0, t, i, scrit, radiogroup1.ItemIndex = 0, lenx ) > scrit then
         begin
          unselect( i );
          //showmessage('len=' + inttostr( lenx ));
         end;

 end;
 
end;

procedure Tfinterrupt.GRClick(Sender: TObject);
begin
 if gr.itemindex > 0 then
 begin
  eventtypecombo.Enabled := false;
  label3.Enabled    := false;
  edit1.Enabled      := true;
  label1.Enabled    := true;
 end;
end;

procedure Tfinterrupt.FormCreate(Sender: TObject);
begin
 edit3.Text := floattostr( 0.05 );
end;

procedure Tfinterrupt.FormShow(Sender: TObject);
begin
edit1.clear;
okbtn.Enabled := false;
//if not assigned( vtsp ) then exit;
//with vtsp do
//begin
  eventtypecombo.Items.Assign( eventtypelist );
  eventtypecombo.Text := 'Event-type list';
//end;
end;

procedure Tfinterrupt.Edit1Change(Sender: TObject);
begin
   okbtn.Enabled := Numeric( edit1.text );
end;

end.
