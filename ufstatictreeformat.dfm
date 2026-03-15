object fstatictreeformat: Tfstatictreeformat
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Static Tree'
  ClientHeight = 287
  ClientWidth = 264
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormShow
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Treeformatgroup: TRadioGroup
    Left = 8
    Top = 139
    Width = 168
    Height = 76
    Caption = 'T-Pattern Tree Format'
    ItemIndex = 1
    Items.Strings = (
      'Special T-Pattern Format'
      'Classical Tree Format')
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 156
    Top = 238
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 1
  end
  object LinesDefault: TGroupBox
    Left = 8
    Top = 8
    Width = 241
    Height = 72
    Caption = 'Lines '
    TabOrder = 2
    object Label1: TLabel
      Left = 22
      Top = 18
      Width = 28
      Height = 13
      Caption = 'Width'
    end
    object Label2: TLabel
      Left = 107
      Top = 18
      Width = 25
      Height = 13
      Caption = 'Color'
    end
    object TreeLwSpin: TSpinEdit
      Left = 15
      Top = 38
      Width = 41
      Height = 22
      MaxValue = 10
      MinValue = 1
      TabOrder = 0
      Value = 1
    end
    object StaticTreeLineColorBox: TColorBox
      Left = 78
      Top = 38
      Width = 145
      Height = 22
      Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
      TabOrder = 1
    end
  end
  object BitBtn2: TBitBtn
    Left = 8
    Top = 98
    Width = 117
    Height = 25
    Caption = 'Set Terminal Font'
    TabOrder = 3
    OnClick = BitBtn2Click
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Left = 208
    Top = 96
  end
end
