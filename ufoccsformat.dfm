object Foccsformat: TFoccsformat
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Occurrences'
  ClientHeight = 239
  ClientWidth = 206
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 11
    Top = 24
    Width = 50
    Height = 13
    Caption = 'Line Width'
  end
  object Label2: TLabel
    Left = 11
    Top = 72
    Width = 47
    Height = 13
    Caption = 'Line Color'
  end
  object SpinEdit1: TSpinEdit
    Left = 75
    Top = 21
    Width = 113
    Height = 22
    MaxValue = 10
    MinValue = 1
    TabOrder = 0
    Value = 1
  end
  object cbOccurrences: TColorBox
    Left = 75
    Top = 69
    Width = 113
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 1
    OnClick = CheckBox1Click
  end
  object CheckBox1: TCheckBox
    Left = 8
    Top = 97
    Width = 129
    Height = 17
    Caption = 'Show Bottom Axis'
    TabOrder = 2
    OnClick = CheckBox1Click
  end
  object CheckBox2: TCheckBox
    Left = 8
    Top = 120
    Width = 97
    Height = 17
    Caption = 'Show Left Axis'
    TabOrder = 3
    OnClick = CheckBox2Click
  end
  object BitBtn1: TBitBtn
    Left = 8
    Top = 200
    Width = 180
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 4
  end
end
