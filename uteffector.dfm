object fteffector: Tfteffector
  Left = 0
  Top = 0
  Caption = 'T-Effector Detection and Selection'
  ClientHeight = 319
  ClientWidth = 316
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = RadioGroup1Click
  TextHeight = 13
  object Label1: TLabel
    Left = 149
    Top = 173
    Width = 69
    Height = 13
    Caption = 'Max p value ='
  end
  object Label2: TLabel
    Left = 106
    Top = 172
    Width = 11
    Height = 13
    Caption = '%'
  end
  object OKbtn: TBitBtn
    Left = 85
    Top = 287
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 0
  end
  object BitBtn2: TBitBtn
    Left = 199
    Top = 287
    Width = 75
    Height = 25
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 1
  end
  object ComboBox1: TComboBox
    Left = 18
    Top = 249
    Width = 289
    Height = 21
    Sorted = True
    TabOrder = 2
    Text = 'Select Event-Type'
    OnClick = RadioGroup1Click
  end
  object RadioGroup1: TRadioGroup
    Left = 18
    Top = 14
    Width = 289
    Height = 145
    Caption = 'Set Effector Time Point '
    ItemIndex = 2
    Items.Strings = (
      'As Absolute Elapsed Time'
      'As Percent of Observation Duration'
      'As the First Occurrence Time of an Event-Type ')
    TabOrder = 3
    OnClick = RadioGroup1Click
  end
  object Edit2: TEdit
    Left = 220
    Top = 170
    Width = 83
    Height = 21
    TabOrder = 4
    OnChange = RadioGroup1Click
  end
  object Edit3: TEdit
    Left = 18
    Top = 170
    Width = 82
    Height = 21
    TabOrder = 5
    OnChange = Edit3Change
  end
end
