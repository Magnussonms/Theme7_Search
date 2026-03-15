object fMusic2021: TfMusic2021
  Left = 0
  Top = 0
  Caption = 'Music 2021'
  ClientHeight = 226
  ClientWidth = 598
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 8
    Top = 103
    Width = 57
    Height = 13
    Caption = 'VVT Classes'
  end
  object Label3: TLabel
    Left = 112
    Top = 106
    Width = 52
    Height = 13
    Caption = 'VVT Values'
  end
  object Lduration: TLabel
    Left = 31
    Top = 26
    Width = 59
    Height = 13
    Caption = 'Set duration'
  end
  object Label1: TLabel
    Left = 191
    Top = 26
    Width = 39
    Height = 13
    Caption = 'seconds'
  end
  object ComboBox1: TComboBox
    Left = 288
    Top = 69
    Width = 145
    Height = 21
    TabOrder = 0
    Text = 'Instruments'
    Items.Strings = (
      'Acoustic Grand Piano'
      'Bright Acoustic Piano'
      'Electric Grand Piano'
      'Honky-tonk Piano'
      'Electric Piano 1'
      'Electric Piano 2'
      'Harpsichord'
      'Clavi'
      'Celesta'
      'Glockenspiel'
      'Music Box'
      'Vibraphone'
      'Marimba'
      'Xylophone'
      'Tubular Bells'
      'Dulcimer'
      'Drawbar Organ'
      'Percussive Organ'
      'Rock Organ'
      'Church Organ'
      'Reed Organ'
      'Accordion'
      'Harmonica'
      'Tango Accordion'
      'Acoustic Guitar (nylon)'
      'Acoustic Guitar (steel)'
      'Electric Guitar (jazz)'
      'Electric Guitar (clean)'
      'Electric Guitar (muted)'
      'Overdriven Guitar'
      'Distortion Guitar'
      'Guitar harmonics'
      'Acoustic Bass'
      'Electric Bass (finger)'
      'Electric Bass (pick)'
      'Fretless Bass'
      'Slap Bass 1'
      'Slap Bass 2'
      'Synth Bass 1'
      'Synth Bass 2'
      'Violin'
      'Viola'
      'Cello'
      'Contrabass'
      'Tremolo Strings'
      'Pizzicato Strings'
      'Orchestral Harp'
      'Timpani'
      'String Ensemble 1'
      'String Ensemble 2'
      'SynthStrings 1'
      'SynthStrings 2'
      'Choir Aahs'
      'Voice Oohs'
      'Synth Voice'
      'Orchestra Hit'
      'Trumpet'
      'Trombone'
      'Tuba'
      'Muted Trumpet'
      'French Horn'
      'Brass Section'
      'SynthBrass 1'
      'SynthBrass 2'
      'Soprano Sax'
      'Alto Sax'
      'Tenor Sax'
      'Baritone Sax'
      'Oboe'
      'English Horn'
      'Bassoon'
      'Clarinet'
      'Piccolo'
      'Flute'
      'Recorder'
      'Pan Flute'
      'Blown Bottle'
      'Shakuhachi'
      'Whistle'
      'Ocarina'
      'Lead 1 (square)'
      'Lead 2 (sawtooth)'
      'Lead 3 (calliope)'
      'Lead 4 (chiff)'
      'Lead 5 (charang)'
      'Lead 6 (voice)'
      'Lead 7 (fifths)'
      'Lead 8 (bass + lead)'
      'Pad 1 (new age)'
      'Pad 2 (warm)'
      'Pad 3 (polysynth)'
      'Pad 4 (choir)'
      'Pad 5 (bowed)'
      'Pad 6 (metallic)'
      'Pad 7 (halo)'
      'Pad 8 (sweep)'
      'FX 1 (rain)'
      'FX 2 (soundtrack)'
      'FX 3 (crystal)'
      'FX 4 (atmosphere)'
      'FX 5 (brightness)'
      'FX 6 (goblins)'
      'FX 7 (echoes)'
      'FX 8 (sci-fi)'
      'Sitar'
      'Banjo'
      'Shamisen'
      'Koto'
      'Kalimba'
      'Bag pipe'
      'Fiddle'
      'Shanai'
      'Tinkle Bell'
      'Agogo'
      'Steel Drums'
      'Woodblock'
      'Taiko Drum'
      'Melodic Tom'
      'Synth Drum'
      'Reverse Cymbal'
      'Guitar Fret Noise'
      'Breath Noise'
      'Seashore'
      'Bird Tweet'
      'Telephone Ring'
      'Helicopter'
      'Applause'
      'Gunshot'
      '35 Acoustic Bass Drum'
      '36 Bass Drum 1'
      '37 Side Stick'
      '38 Acoustic Snare'
      '39 Hand Clap'
      '40 Electric Snare'
      '41 Low Floor Tom'
      '42 Closed Hi Hat'
      '43 High Floor Tom'
      '44 Pedal Hi-Hat'
      '45 Low Tom'
      '46 Open Hi-Hat'
      '47 Low-Mid Tom'
      '48 Hi Mid Tom'
      '49 Crash Cymbal 1'
      '50 High Tom'
      '51 Ride Cymbal 1'
      '52 Chinese Cymbal'
      '53 Ride Bell'
      '54 Tambourine'
      '55 Splash Cymbal'
      '56 Cowbell'
      '57 Crash Cymbal 2'
      '58 Vibraslap'
      '59 Ride Cymbal 2'
      '60 Hi Bongo'
      '61 Low Bongo'
      '62 Mute Hi Conga'
      '63 Open Hi Conga'
      '64 Low Conga'
      '65 High Timbale'
      '66 Low Timbale'
      '67 High Agogo'
      '68 Low Agogo'
      '69 Cabasa'
      '70 Maracas'
      '71 Short Whistle'
      '72 Long Whistle'
      '73 Short Guiro'
      '74 Long Guiro'
      '75 Claves'
      '76 Hi Wood Block'
      '77 Low Wood Block'
      '78 Mute Cuica'
      '79 Open Cuica'
      '80 Mute Triangle'
      '81 Open Triangle')
  end
  object ComboBox2: TComboBox
    Left = 8
    Top = 122
    Width = 75
    Height = 21
    TabOrder = 1
    Text = 'VVT Classes'
  end
  object ComboBox3: TComboBox
    Left = 104
    Top = 122
    Width = 73
    Height = 21
    TabOrder = 2
    Text = 'VVT Values'
  end
  object SpinEdit1: TSpinEdit
    Left = 256
    Top = 23
    Width = 65
    Height = 22
    MaxValue = 100
    MinValue = 1
    TabOrder = 3
    Value = 10
  end
  object sDuration: TSpinEdit
    Left = 96
    Top = 23
    Width = 89
    Height = 22
    MaxValue = 360000
    MinValue = 1
    TabOrder = 4
    Value = 60
    OnChange = sDurationChange
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 170
    Width = 598
    Height = 17
    Align = alBottom
    TabOrder = 5
    ExplicitLeft = 16
    ExplicitTop = 168
    ExplicitWidth = 577
  end
  object ComboBox5: TComboBox
    Left = 352
    Top = 23
    Width = 145
    Height = 21
    TabOrder = 6
    Text = 'Instruments'
    Items.Strings = (
      'Acoustic Grand Piano'
      'Bright Acoustic Piano'
      'Electric Grand Piano'
      'Honky-tonk Piano'
      'Electric Piano 1'
      'Electric Piano 2'
      'Harpsichord'
      'Clavi'
      'Celesta'
      'Glockenspiel'
      'Music Box'
      'Vibraphone'
      'Marimba'
      'Xylophone'
      'Tubular Bells'
      'Dulcimer'
      'Drawbar Organ'
      'Percussive Organ'
      'Rock Organ'
      'Church Organ'
      'Reed Organ'
      'Accordion'
      'Harmonica'
      'Tango Accordion'
      'Acoustic Guitar (nylon)'
      'Acoustic Guitar (steel)'
      'Electric Guitar (jazz)'
      'Electric Guitar (clean)'
      'Electric Guitar (muted)'
      'Overdriven Guitar'
      'Distortion Guitar'
      'Guitar harmonics'
      'Acoustic Bass'
      'Electric Bass (finger)'
      'Electric Bass (pick)'
      'Fretless Bass'
      'Slap Bass 1'
      'Slap Bass 2'
      'Synth Bass 1'
      'Synth Bass 2'
      'Violin'
      'Viola'
      'Cello'
      'Contrabass'
      'Tremolo Strings'
      'Pizzicato Strings'
      'Orchestral Harp'
      'Timpani'
      'String Ensemble 1'
      'String Ensemble 2'
      'SynthStrings 1'
      'SynthStrings 2'
      'Choir Aahs'
      'Voice Oohs'
      'Synth Voice'
      'Orchestra Hit'
      'Trumpet'
      'Trombone'
      'Tuba'
      'Muted Trumpet'
      'French Horn'
      'Brass Section'
      'SynthBrass 1'
      'SynthBrass 2'
      'Soprano Sax'
      'Alto Sax'
      'Tenor Sax'
      'Baritone Sax'
      'Oboe'
      'English Horn'
      'Bassoon'
      'Clarinet'
      'Piccolo'
      'Flute'
      'Recorder'
      'Pan Flute'
      'Blown Bottle'
      'Shakuhachi'
      'Whistle'
      'Ocarina'
      'Lead 1 (square)'
      'Lead 2 (sawtooth)'
      'Lead 3 (calliope)'
      'Lead 4 (chiff)'
      'Lead 5 (charang)'
      'Lead 6 (voice)'
      'Lead 7 (fifths)'
      'Lead 8 (bass + lead)'
      'Pad 1 (new age)'
      'Pad 2 (warm)'
      'Pad 3 (polysynth)'
      'Pad 4 (choir)'
      'Pad 5 (bowed)'
      'Pad 6 (metallic)'
      'Pad 7 (halo)'
      'Pad 8 (sweep)'
      'FX 1 (rain)'
      'FX 2 (soundtrack)'
      'FX 3 (crystal)'
      'FX 4 (atmosphere)'
      'FX 5 (brightness)'
      'FX 6 (goblins)'
      'FX 7 (echoes)'
      'FX 8 (sci-fi)'
      'Sitar'
      'Banjo'
      'Shamisen'
      'Koto'
      'Kalimba'
      'Bag pipe'
      'Fiddle'
      'Shanai'
      'Tinkle Bell'
      'Agogo'
      'Steel Drums'
      'Woodblock'
      'Taiko Drum'
      'Melodic Tom'
      'Synth Drum'
      'Reverse Cymbal'
      'Guitar Fret Noise'
      'Breath Noise'
      'Seashore'
      'Bird Tweet'
      'Telephone Ring'
      'Helicopter'
      'Applause'
      'Gunshot')
  end
  object Panel1: TPanel
    Left = 0
    Top = 187
    Width = 598
    Height = 39
    Align = alBottom
    Caption = 'Panel1'
    TabOrder = 7
    ExplicitLeft = -5
    ExplicitTop = 264
    object BitBtn1: TBitBtn
      Left = 488
      Top = 7
      Width = 75
      Height = 25
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 0
    end
    object Button1: TButton
      Left = 16
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Testing'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Button3: TButton
      Left = 128
      Top = 7
      Width = 145
      Height = 25
      Caption = 'Play Raw Data'
      TabOrder = 2
      OnClick = Button3Click
    end
    object Button2: TButton
      Left = 279
      Top = 7
      Width = 145
      Height = 25
      Caption = 'Play Current Pattern'
      TabOrder = 3
      OnClick = Button2Click
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 496
    Top = 104
  end
end
