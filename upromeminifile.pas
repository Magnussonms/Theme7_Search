unit upromeminifile;
// independent

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons,
  inifiles;


type
  Tfpromeminifile = class(TForm)
    Memo1: TMemo;
    Memo2: TMemo;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    function  GetTimeScaleType : string;
    procedure SetTimeScaleType( timescaletype : string );
//    procedure SetYesNoRandomized( yesno : string );
//    function  GetYesNoRandomized : string;
    function  GetProjectDirectory : string;
    procedure SetTimeLimitation( value : string );
    function  GetTimeLimitation : string;
    procedure SetJoinFiles( value : string );
    function  GetJoinFiles : string;
//    function  GetFramesPerSec : string;
    function  GetClockTime : string;
//    function  GetCodingTimeRes : string;
    procedure SetCodingTimeRes( NewCodingTimeRes : string );
    procedure SetClockTime( NewClockTime : string );
    procedure SetFramesPerSec( NewFramesPerSec : string );
    
    procedure SetPatternFilterState( value : string );
//    function  GetPatternFilterState : string;

  private

  public

  end;

var
  fpromeminifile: Tfpromeminifile;

implementation
uses uvariables;

{$R *.dfm}


function Tfpromeminifile.GetTimeScaleType : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['Time_Scale'];

  MyIniFile.Free;

end;

procedure Tfpromeminifile.SetTimeScaleType( timescaletype : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['Time_Scale'] <> timescaletype then
    MyIniFile.WriteString('Data_Parameters', 'Time_Scale', timescaletype );

  Myinifile.updatefile;

  MyIniFile.Free;

end;

{function Tfpromeminifile.GetFramesPerSec : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['FramesPerSec'];

  MyIniFile.Free;

end;}

function Tfpromeminifile.GetClockTime : string;
var lines : tstringlist;
begin
lines := nil;
try

  MyIniFile := TmemIniFile.Create( projectinifile );

  lines := tstringlist.Create;

  MyIniFile.ReadSectionValues('Data_Parameters', Lines);

  result := Lines.Values['ClockTime'];

finally

  MyIniFile.Free;
  freeandnil( lines );
end;
end;

procedure Tfpromeminifile.SetClockTime( NewClockTime : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['CodingTimeRes'] <> NewClockTime then
    MyIniFile.WriteString('Data_Parameters', 'ClockTime', NewClockTime );

  Myinifile.updatefile;

  MyIniFile.Free;

end;


{function Tfpromeminifile.GetCodingTimeRes : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['CodingTimeRes'];

  MyIniFile.Free;

end;}

procedure Tfpromeminifile.SetCodingTimeRes( NewCodingTimeRes : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['CodingTimeRes'] <> NewCodingTimeRes then
    MyIniFile.WriteString('Data_Parameters', 'CodingTimeRes', NewCodingTimeRes );

  Myinifile.updatefile;

  MyIniFile.Free;

end;


procedure Tfpromeminifile.SetFramesPerSec( NewFramesPerSec : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['FramesPerSec'] <> NewFramesPerSec then
    MyIniFile.WriteString('Data_Parameters', 'FramesPerSec', NewFramesPerSec );

  Myinifile.updatefile;

  MyIniFile.Free;

end;

procedure Tfpromeminifile.SetTimeLimitation( value : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['ObsTimeLimit'] <> value then
    MyIniFile.WriteString('Data_Parameters', 'obstimelimit', value );

  Myinifile.updatefile;  

  MyIniFile.Free;

end;

procedure Tfpromeminifile.SetJoinFiles( value : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['JoinFiles'] <> value then
    MyIniFile.WriteString('Data_Parameters', 'JoinFiles', value );

  Myinifile.updatefile;  

  MyIniFile.Free;

end;

procedure Tfpromeminifile.SetPatternFilterState( value : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if Memo1.Lines.Values['PatternFilterState'] <> value then
    MyIniFile.WriteString('Data_Parameters', 'PatternFilterState', value );

  Myinifile.updatefile;  

  MyIniFile.Free;

end;

{
function Tfpromeminifile.GetPatternFilterState : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['PatternFilterState'];

  MyIniFile.Free;

end;

procedure Tfpromeminifile.SetYesNoRandomized( yesno : string );
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues( 'Data_Parameters', Memo1.Lines );

  if lowercase( Memo1.Lines.Values['Randomized'] ) <> lowercase( yesno ) then
    MyIniFile.WriteString('Data_Parameters', 'Randomized', lowercase( yesno ) );

  Myinifile.updatefile;  

  MyIniFile.Free;

end;
}


function Tfpromeminifile.GetProjectDirectory : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Project_Directory', Memo1.Lines);

  result := Memo1.Lines.Values['Directory_Name'];

  MyIniFile.Free;

end;

function Tfpromeminifile.GetTimeLimitation : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['ObsTimeLimit'];

  MyIniFile.Free;

end;

function Tfpromeminifile.GetJoinFiles : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['JoinFiles'];

  MyIniFile.Free;

end;


(*
function Tfpromeminifile.GetYesNoRandomized : string;
begin

  MyIniFile := TmemIniFile.Create( projectinifile );

  Memo1.Clear;

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  result := Memo1.Lines.Values['Randomized'];

  MyIniFile.Free;

end;
*)


procedure Tfpromeminifile.BitBtn1Click(Sender: TObject);
begin
  MyIniFile := TmemIniFile.Create( includetrailingbackslash( getcurrentdir ) + 'project.ini');

  MyIniFile.ReadSectionValues('Data_Parameters', Memo1.Lines);

  { if the entry wasn�t there before, delete it now }

  if Memo1.Lines.Values['Time_Scale'] = '' then
    MyIniFile.DeleteKey('Data_Parameters', 'Time_Scale')

  { otherwise, restore the old value }
  else
    MyIniFile.WriteString('Data_Parameters', 'Time_Scale', {Memo1.Lines.Values['Time_Scale']} 'Serialized');

  MyInifile.UpdateFile;
  MyIniFile.Free;

  memo2.Lines.LoadFromFile( includetrailingbackslash( getcurrentdir ) + 'project.ini' );
end;



end.
