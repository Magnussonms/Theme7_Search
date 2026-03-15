object ftzones: Tftzones
  Left = 0
  Top = 0
  Caption = 'Detect T-zones'
  ClientHeight = 304
  ClientWidth = 234
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 206
    Width = 93
    Height = 13
    Caption = 'Maximum p value ='
  end
  object Edit1: TEdit
    Left = 123
    Top = 203
    Width = 86
    Height = 21
    TabOrder = 0
    Text = 'Edit1'
  end
  object RadioGroup1: TRadioGroup
    Left = 24
    Top = 12
    Width = 185
    Height = 165
    Caption = 'Set Targets'
    ItemIndex = 1
    Items.Strings = (
      'Event-Types'
      'Patterns'
      'Both')
    TabOrder = 1
    OnClick = RadioGroup1Click
  end
  object BitBtn1: TBitBtn
    Left = 38
    Top = 261
    Width = 75
    Height = 25
    DoubleBuffered = True
    Kind = bkOK
    ParentDoubleBuffered = False
    TabOrder = 2
  end
  object BitBtn2: TBitBtn
    Left = 134
    Top = 261
    Width = 75
    Height = 25
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 3
  end
end
