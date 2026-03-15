object ftstringviewsettings: Tftstringviewsettings
  Left = 0
  Top = 0
  Caption = 'T-string View Settings '
  ClientHeight = 240
  ClientWidth = 385
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object rgOverwrite: TRadioGroup
    Left = 8
    Top = 14
    Width = 145
    Height = 161
    Caption = 'Overwrite Prorities'
    ItemIndex = 0
    Items.Strings = (
      'Always Overwrite (Default)'
      'Never Overwrite'
      'Higer Frequency '
      'Lower Frequency '
      'Longer'
      'Shorter')
    TabOrder = 0
  end
  object RadioGroup2: TRadioGroup
    Left = 192
    Top = 14
    Width = 185
    Height = 105
    Caption = 'RadioGroup2'
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 278
    Top = 200
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 2
  end
end
