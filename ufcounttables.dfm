object fcounttables: Tfcounttables
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Select Tables'
  ClientHeight = 225
  ClientWidth = 211
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object CheckBox1: TCheckBox
    Left = 24
    Top = 32
    Width = 153
    Height = 17
    Caption = 'Item Occurrences in Files'
    TabOrder = 0
  end
  object CheckBox2: TCheckBox
    Left = 24
    Top = 80
    Width = 153
    Height = 17
    Caption = 'Class Occurrences in Files'
    TabOrder = 1
  end
  object CheckBox3: TCheckBox
    Left = 24
    Top = 128
    Width = 177
    Height = 17
    Caption = 'EventType Occurrences in Files'
    TabOrder = 2
  end
  object BitBtn1: TBitBtn
    Left = 56
    Top = 176
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 3
    OnClick = BitBtn1Click
  end
end
