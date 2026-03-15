unit ugroups;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Buttons, ExtCtrls,
  Grids;

type
  Tfgroups = class(TForm)
    rduration: TRadioButton;
    rlength: TRadioButton;
    rlevel: TRadioButton;
    rfrequency: TRadioButton;
    rfreqlen: TRadioButton;
    rinteract: TRadioButton;
    GroupGrid: TStringGrid;
    btClose: TBitBtn;
    Edit2: TEdit;
    btStop: TBitBtn;
    btSelectAll: TBitBtn;
    PatternsBeforeEdit: TEdit;
    Label2: TLabel;
    btSearch: TBitBtn;
    StaticText1: TStaticText;
    Label1: TLabel;
    Label3: TLabel;
    fgrouptotals: TRadioGroup;
    Edit1: TEdit;
    Edit3: TEdit;
    StaticText2: TStaticText;
    AveNonoverEdit: TEdit;
    StaticText3: TStaticText;
    procedure rdurationClick(Sender: TObject);
    procedure rlengthClick(Sender: TObject);
    procedure rlevelClick(Sender: TObject);
    procedure rfrequencyClick(Sender: TObject);
    procedure rfreqlenClick(Sender: TObject);
    procedure rinteractClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtColorMaximizeClick(Sender: TObject);
    procedure HelpClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btStopClick(Sender: TObject);
    procedure JustCheckStop;
    procedure btSelectAllClick(Sender: TObject);
    procedure ClearGrid;
    procedure btSearchClick(Sender: TObject);
    procedure btStopMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure btCloseClick(Sender: TObject);
  private
    { Private declarations }
  public
    stopsearch : boolean;
    messag : string;
    searchongoing : boolean;
  end;

var
  fgroups: Tfgroups;

implementation
uses urawdata, umhstools, uvariables, utruth, udxgroup, {udtruth, udglobal, udtreema,} Main;
 
{$R *.DFM}

procedure Tfgroups.rdurationClick(Sender: TObject);
begin
 funcnum := 1;
end;

procedure Tfgroups.rlengthClick(Sender: TObject);
begin
 funcnum := 2;
end;

procedure Tfgroups.rlevelClick(Sender: TObject);
begin
 funcnum := 3;
end;

procedure Tfgroups.rfrequencyClick(Sender: TObject);
begin
 funcnum := 4;
end;

procedure Tfgroups.rfreqlenClick(Sender: TObject);
begin
 funcnum := 5;
end;

procedure Tfgroups.rinteractClick(Sender: TObject);
begin
 funcnum := 6;
end;

procedure Tfgroups.JustCheckStop;
begin
 application.processmessages;
end;

procedure Tfgroups.FormCreate(Sender: TObject);
begin
 maximize := true;
 funcnum  := 1; 
end;

procedure Tfgroups.BtColorMaximizeClick(Sender: TObject);
begin
 maximize := not maximize;

{ if maximize then begin
   BtColorMinMax.color   := clGreen;
   BtColorMinMax.caption := 'Maximize';
  end
  else
  begin
   BtColorMinMax.color   := clYellow;
   BtColorMinMax.caption := 'Minimize';
  end;

 if not maximize then begin
   BtColorMinMax.color   := clYellow;
   BtColorMinMax.caption := 'Minimize';
  end
  else
  begin
   BtColorMinMax.color   := clGreen;
   BtColorMinMax.caption := 'Maximize';
  end;

 BtColorMaximize.color := BtColorMinMax.color; }
end;

procedure Tfgroups.HelpClick(Sender: TObject);
begin
 {fAlternationHelp.showmodal;}
end;

procedure Tfgroups.FormActivate(Sender: TObject);
begin
 rDuration.checked := true;
 maximize := true;
end;

procedure Tfgroups.ClearGrid;
begin
 with GroupGrid do begin
  cells[ 0, 0 ] := 'Patterns in Composition';
  cells[ 0, 1 ] := 'Total Duration';
  cells[ 0, 2 ] := '% of Observation Time';  
  cells[ 0, 3 ] := 'Combinations Considered';

  cells[ 1, 0 ] := '';
  cells[ 1, 1 ] := '';
  cells[ 1, 2 ] := '';
  cells[ 1, 3 ] := '';  
 end
end;

procedure Tfgroups.FormShow(Sender: TObject);
var k : integer;
begin
try
 btstop.Enabled := false;
 edit1.text := '0';
 edit3.text := '9999';
 edit2.Clear;
 PatternsBeforeEdit.Clear;
// if assigned( vtsp ) then
// begin
  GetSelectedPats;
  k := nselected;
  PatternsBeforeEdit.text := inttostr( k );
  {if k  > 150 then
   if MessageDlg('Number of selected patterns = ' +inttostr( k ) + ' is very high (>150) -- may take very long and possibly make program unstable. Continue?',
   mtConfirmation, [mbYes, mbNo], 0) = mrNo then
   begin
    showmessage('Preselection of patterns may be a solution to this problem.');
    close;
   end;}
//end;
 AveNonoverEdit.Clear;

 finally
  ClearGrid;
  btsearch.Enabled := true;
  searchongoing := false;
 end;  
end;

procedure Tfgroups.btStopClick(Sender: TObject);
begin
 stopsearch      := true;
 messag          := 'Search terminated by user';
 searchongoing   := false;
 btclose.Enabled := true;
end;

procedure Tfgroups.btSelectAllClick(Sender: TObject);
//var count : longint;
begin
mainform.SelectAllPatterns;
btsearch.Enabled := true;
//with vtsp do
//begin
 PatternsBeforeEdit.text := inttostr( CountSelectedIDs( nprim+1, nnodes ) );
//end;
end;

procedure Tfgroups.btSearchClick(Sender: TObject);
var k : integer;
begin
 btstop.Enabled      := true;
 btselectall.Enabled := false;
 btclose.Enabled     := false;
 btsearch.Enabled    := false;
 ClearGrid;

 try

  GetSelectedPats;
  k := nselected;
  PatternsBeforeEdit.text := inttostr( k );
  if k  > 150 then
   if MessageDlg(inttostr( k ) + ' is very high (>150) -- may take very long and possibly make the program unstable. Continue?',
   mtConfirmation, [mbYes, mbNo], 0) = mrNo then
   begin
    showmessage('Preselection of patterns may be a solution to this problem.');
    exit;
   end;

  messag := 'Search finished';
  searchongoing := true;

  screen.Cursor := crhourglass;

  vcgroups := TcGroups.create;
  if not vcgroups.BestCombMenu then
  begin
   close;
  end else showmessage(messag);  

 finally

   freeandnil( vcgroups );
   screen.Cursor := crdefault;

 end;

 btstop.Enabled      := false;
 btclose.Enabled     := true;
 btselectall.Enabled := true;
 searchongoing := false;
// showmessage(messag);
end;

procedure Tfgroups.btStopMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
 if searchongoing then screen.Cursor := crdefault;
end;

procedure Tfgroups.FormMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
// 22.01.2009 if searchongoing then screen.Cursor := crhourglass;
end;

procedure Tfgroups.btCloseClick(Sender: TObject);
begin
close;
end;

end.
