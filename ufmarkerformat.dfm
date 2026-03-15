object fmarkerformat: Tfmarkerformat
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Markers'
  ClientHeight = 342
  ClientWidth = 274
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 24
    Width = 53
    Height = 13
    Caption = 'Node Color'
  end
  object Label2: TLabel
    Left = 16
    Top = 80
    Width = 88
    Height = 13
  end
  object Label3: TLabel
    Left = 16
    Top = 136
    Width = 49
    Height = 13
    Caption = 'Line Style'
  end
  object Label4: TLabel
    Left = 16
    Top = 176
    Width = 54
    Height = 13
    Caption = 'Line Width'
  end
  object MarkerColorBox: TColorBox
    Left = 115
    Top = 21
    Width = 145
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 0
    OnChange = MarkerColorBoxChange
  end
  object penstylecombo: TComboBox
    Left = 115
    Top = 133
    Width = 145
    Height = 21
    TabOrder = 1
    Text = 'Select Line Style'
    OnSelect = penstylecomboSelect
  end
  object cbMarkerlines: TColorBox
    Left = 115
    Top = 77
    Width = 145
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 2
  end
  object SpinEdit1: TSpinEdit
    Left = 113
    Top = 173
    Width = 45
    Height = 22
    MaxValue = 10
    MinValue = 1
    TabOrder = 3
    Value = 1
    OnChange = SpinEdit1Change
  end
  object Panel1: TPanel
    Left = 16
    Top = 217
    Width = 244
    Height = 25
    Caption = 'Click to Change Font'
    Color = clGreen
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
    OnClick = Panel1Click
  end
  object btok: TBitBtn
    Left = 16
    Top = 275
    Width = 244
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 5
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Left = 128
    Top = 264
  end
end
