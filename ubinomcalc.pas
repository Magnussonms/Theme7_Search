unit ubinomcalc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  Tfbinomcalc = class(TForm)
    Panel1: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Panel3: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    SpeedButton1: TSpeedButton;
    Edit10: TEdit;
    Label12: TLabel;
    Panel2: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label13: TLabel;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit11: TEdit;
    GroupBox1: TGroupBox;
    Label17: TLabel;
    Label14: TLabel;
    Edit12: TEdit;
    Label15: TLabel;
    Edit13: TEdit;
    Label16: TLabel;
    Edit14: TEdit;
    Label18: TLabel;
    Edit15: TEdit;
    procedure CalcEventHandler(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure ClearResults(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fbinomcalc: Tfbinomcalc;

  Ntrials, Nsuccess : integer;

  ptrial : extended;

implementation
uses udmictoo, udistandtest, ubintest2011, unormdis, esbpcsstatistics;

{$R *.dfm}

procedure Tfbinomcalc.BitBtn1Click(Sender: TObject);
begin
close;
end;

procedure Tfbinomcalc.CalcEventHandler(Sender: TObject);
var s : string; mean : extended;
begin

ntrials  := -1;
nsuccess := -1;
ptrial   := -1.;

if ( edit1.Text <> '' ) and IsPosInteger( edit1.Text )
  then ntrials  := strtoint(  edit1.text );

if ( edit2.Text <> '' ) and IsPosInteger( edit2.Text )
  then nsuccess := strtoint(  edit2.text );

s := edit3.Text;
if pos( '.', s ) > 0
 then s[ pos( '.', s ) ] := ',';

if ( edit3.Text <> '' ) and IsRealNumber( s )
  then ptrial := strtofloat( s );

 if not ((ntrials > 0) and (nsuccess >=0) and ( ptrial > 0. ) and ( ptrial <= 1. )) then
 begin
  showmessage('Error in input');
  exit;
 end;

 if ( ptrial <= 0.1 ) and ( ptrial * ntrials <= 5. ) then
 begin
  edit5.Text :=  floattostrf( POISSacc(   ntrials, nsuccess, ptrial ), fffixed, 10, 7 )
 end
 else
 begin
     if ( ( ntrials * ptrial ) >= 10 ) and ( (ntrials * ptrial) >= 10) and ( abs( ptrial - 0.5 ) < 0.2 )
      then edit6.Text :=  floattostrf( fnormdisGE( ntrials, nsuccess, ptrial ), fffixed, 10, 7 )
      else
       if ( ntrials <= 200 )
        then edit4.Text :=  floattostrf( BinProbGE(  ntrials, nsuccess, ptrial ), fffixed, 10, 7 );
    end;

 edit10.text := floattostrf( GeneralTestESBPCSDaniel(  ntrials, nsuccess, ptrial ), fffixed, 10, 7 );

 // ESBPCS routines:

  if ( ptrial <= 0.1 ) and ( ptrial * ntrials <= 5. ) then
 begin
  edit13.Text :=  floattostrf( POISSacc(   ntrials, nsuccess, ptrial ), fffixed, 10, 7 )
 end
 else
 begin
     if ( ( ntrials * ptrial ) >= 10 ) and ( (ntrials * ptrial) >= 10) and ( abs( ptrial - 0.5 ) < 0.2 ) then
      begin
       mean := ptrial * Ntrials;
       edit14.Text :=  floattostrf( NormalDistGreater ( mean, sqrt( mean * ( 1 - ptrial )), nsuccess ), fffixed, 10, 7 )
      end
      else
       if ( ntrials <= 200 )
        then edit12.Text :=  floattostrf( BinomialGreater (Ptrial, Ntrials, nsuccess ), fffixed, 10, 7 );
    end;

    NormalDistGreater ( ptrial * Ntrials, sqrt( ptrial * Ntrials * ( 1 - ptrial )), nsuccess )

end;

procedure Tfbinomcalc.clearresults(Sender: TObject);
begin
edit7.Clear;
edit8.Clear;
edit9.Clear;
end;

procedure Tfbinomcalc.Edit1Change(Sender: TObject);
begin
clearresults( self );

end;

end.
