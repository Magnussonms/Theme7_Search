unit umy_midi;

interface

uses
  System.Classes,
  Vcl.Forms;

procedure OpenMidiOut(AOwner: TComponent);
procedure CloseMidiOut;
procedure TurnOnMidiNote(NoteNumber, Instrument, Velocity, Channel, Panning: Integer);
procedure TurnOffSingleMidiNote(NoteNumber, Channel: Integer);
function NoteEvent2pitch(const NoteName, OctaveText: string): Integer;

implementation

uses
  System.SysUtils;

procedure OpenMidiOut(AOwner: TComponent);
begin
  // Compatibility stub: no-op on environments without legacy MIDI helper.
end;

procedure CloseMidiOut;
begin
  // Compatibility stub: no-op on environments without legacy MIDI helper.
end;

procedure TurnOnMidiNote(NoteNumber, Instrument, Velocity, Channel, Panning: Integer);
begin
  // Compatibility stub: no-op on environments without legacy MIDI helper.
end;

procedure TurnOffSingleMidiNote(NoteNumber, Channel: Integer);
begin
  // Compatibility stub: no-op on environments without legacy MIDI helper.
end;

function NoteNameToSemitone(const S: string): Integer;
var
  U: string;
begin
  U := UpperCase(Trim(S));
  if (U = 'C') then Exit(0);
  if (U = 'C#') or (U = 'DB') then Exit(1);
  if (U = 'D') then Exit(2);
  if (U = 'D#') or (U = 'EB') then Exit(3);
  if (U = 'E') then Exit(4);
  if (U = 'F') then Exit(5);
  if (U = 'F#') or (U = 'GB') then Exit(6);
  if (U = 'G') then Exit(7);
  if (U = 'G#') or (U = 'AB') then Exit(8);
  if (U = 'A') then Exit(9);
  if (U = 'A#') or (U = 'BB') then Exit(10);
  if (U = 'B') then Exit(11);
  Result := 0;
end;

function NoteEvent2pitch(const NoteName, OctaveText: string): Integer;
var
  Octave, Semi: Integer;
begin
  Octave := StrToIntDef(Trim(OctaveText), 4);
  Semi := NoteNameToSemitone(NoteName);
  Result := ((Octave + 1) * 12) + Semi;
  if Result < 0 then Result := 0;
  if Result > 127 then Result := 127;
end;

end.
