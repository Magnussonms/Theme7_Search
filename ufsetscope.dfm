object fsetscope: Tfsetscope
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = 'Set Scope'
  ClientHeight = 176
  ClientWidth = 254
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
  object ScopeGr: TRadioGroup
    Left = 8
    Top = 8
    Width = 235
    Height = 113
    Caption = 'Files To Be Analyzed '
    ItemIndex = 0
    Items.Strings = (
      'Current File Only'
      'All Files in Project')
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 48
    Top = 135
    Width = 75
    Height = 25
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 1
  end
  object BitBtn2: TBitBtn
    Left = 168
    Top = 135
    Width = 75
    Height = 25
    DoubleBuffered = True
    Kind = bkOK
    ParentDoubleBuffered = False
    TabOrder = 2
    OnClick = BitBtn2Click
  end
end
