object fpromeminifile: Tfpromeminifile
  Left = 223
  Top = 194
  Caption = 'fpromeminifile'
  ClientHeight = 502
  ClientWidth = 775
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Memo1: TMemo
    Left = 0
    Top = 0
    Width = 185
    Height = 502
    Align = alLeft
    Lines.Strings = (
      'Memo1')
    TabOrder = 0
  end
  object Memo2: TMemo
    Left = 590
    Top = 0
    Width = 185
    Height = 502
    Align = alRight
    Lines.Strings = (
      'Memo2')
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 304
    Top = 168
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 2
    OnClick = BitBtn1Click
  end
end
