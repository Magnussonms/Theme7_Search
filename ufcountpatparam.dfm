object fcountpatparam: Tfcountpatparam
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Pattern Parameters Per Sample'
  ClientHeight = 196
  ClientWidth = 263
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object RadioGroup1: TRadioGroup
    Left = 15
    Top = 16
    Width = 186
    Height = 129
    Caption = 'RadioGroup1'
    ItemIndex = 0
    Items.Strings = (
      'Lengths'
      'Levels'
      'N Actors'
      'N Actor Switches')
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 123
    Top = 160
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 1
  end
  object BitBtn2: TBitBtn
    Left = 17
    Top = 160
    Width = 75
    Height = 25
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 2
  end
end
