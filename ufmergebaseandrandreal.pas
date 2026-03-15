unit ufmergebaseandrandreal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  Tfmergebaseandrandreal = class(TForm)
    MergeCheck: TCheckBox;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    JoinBox: TGroupBox;
    RandTypeGroup: TRadioGroup;
    PatternParamGroup: TRadioGroup;
    StatisticsTypeGroup: TRadioGroup;
    procedure BitBtn2Click(Sender: TObject);
    procedure MergeCheckClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
   function   FileNaming : string;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmergebaseandrandreal: Tfmergebaseandrandreal;

implementation
uses udatamodule, utableMergeAndConcatenate, umystatsandstrings,
utypes, urandrealstats, utabletoolsmixed, utabletools, uvariables;

{$R *.dfm}

function Tfmergebaseandrandreal.FileNaming: string;
var s : string;
begin
try

s := '';

   case randtypegroup.itemindex  of
     0 : s := 'Shuffle';
     1 : s := 'Rotation'
   end;

   case patternparamgroup.itemindex of
     0 : s := s + '_Length';
     1 : s := s + '_Level';
//   2 : filter := filter + ' AND PatParam = ' + quotedstr( '2' );
   end;

   case statisticstypegroup.itemindex of
     0 : s := s + '_Difference';
     1 : s := s + '_StandardizedDiff';
     2 : s := s + '_Percentage';
   end;

except
 exit
end;
result := s;
end;


procedure Tfmergebaseandrandreal.BitBtn2Click(Sender: TObject);
var s : string;
begin
try

// Here all statistics are calculated for all rantype(s) etc.

//The selections

 screen.Cursor := crhourglass;

 if not UpRandRealTable then exit;

 with dm.RandomRealStatsTable do
 begin
   if not active then exit;
   if isempty    then exit;

   first;
   filtered := false;

   filter := '';

   case randtypegroup.itemindex  of
     0 : filter := 'RandKind = ' + quotedstr( '1' );
     1 : filter := 'RandKind = ' + quotedstr( '2' );
   end;

   case patternparamgroup.itemindex of
     0 : filter := filter + ' AND PatParam = ' + quotedstr( '0' );
     1 : filter := filter + ' AND PatParm = '  + quotedstr( '1' );
     2 : filter := filter + ' AND PatParam = ' + quotedstr( '2' );
   end;

   case statisticstypegroup.itemindex of
     0 : filter := filter + '  AND StatKind = ' + quotedstr( '0' );
     1 : filter := filter + '  AND StatKind = ' + quotedstr( '1' );
     2 : filter := filter + '  AND StatKind = ' + quotedstr( '2' );
   end;

   filtered := true;

  if mergecheck.Checked then
  begin

     s := 'rr_' + filenaming + '_comb';

     {if MergeByCaseName2Txt( dm.BaseTable, dm.RandomRealStatsTable, addbackslashs( projectpath ) + s + '.txt' )
      then showmessage('Combined Tables Stored in ' + addbackslashs( projectpath ) + s )
      else
      begin
       showmessage('Combining Tables Failed');
       exit;
      end; }

    if length( projectname ) > maxprojectnamelength then
    begin
      showmessage( 'Error: Project name length exceeds maximum length = ' + inttostr( maxprojectnamelength ) + ' characters.');
      exit;
    end;
    if not MergeByCaseName2Dat( dm.BaseTable, dm.RandomRealStatsTable, dm.worktable, s, projectname ) then exit;

    // Export using TFD-compatible routine
    if not Dat2DelimFileFD( dm.worktable, #9, true, addbackslashs( projectpath ) + s + '.txt' ) then exit;

  end;

 end;
finally
  screen.Cursor := crdefault;
end;
end;

procedure Tfmergebaseandrandreal.FormShow(Sender: TObject);
begin
 joinbox.Enabled             := mergecheck.Checked;
 RandTypeGroup.Enabled       := mergecheck.Checked;
 PatternParamGroup.Enabled   := mergecheck.Checked;
 StatisticsTypeGroup.Enabled := mergecheck.Checked;
end;

procedure Tfmergebaseandrandreal.MergeCheckClick(Sender: TObject);
begin
 joinbox.Enabled             := mergecheck.Checked;
 RandTypeGroup.Enabled       := mergecheck.Checked;
 PatternParamGroup.Enabled   := mergecheck.Checked;
 StatisticsTypeGroup.Enabled := mergecheck.Checked;
end;

end.
