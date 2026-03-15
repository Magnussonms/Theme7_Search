object fburstformat: Tfburstformat
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Bursts'
  ClientHeight = 351
  ClientWidth = 250
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  end
  object Label5: TLabel
    Left = 17
    Top = 101
    Width = 71
    Height = 13
    Caption = 'Tree Line Style'
  end
  object cbtreenodecolor: TColorBox
    Left = 103
    Top = 29
    Width = 123
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 0
  end
  object SpinEdit1: TSpinEdit
    Left = 103
    Top = 64
    Width = 40
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 1
    Value = 0
  end
  object ColorBox2: TColorBox
    Left = 103
    Top = 206
    Width = 123
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 2
  end
  object ColorBox3: TColorBox
    Left = 103
    Top = 237
    Width = 123
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 3
  end
  object BitBtn1: TBitBtn
    Left = 151
    Top = 288
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 4
  end
  object penstylecombo: TComboBox
    Left = 103
    Top = 98
    Width = 123
    Height = 21
    TabOrder = 5
    Text = 'penstylecombo'
  end
  object Button1: TButton
    Left = 17
    Top = 144
    Width = 209
    Height = 25
    Caption = 'Set Tree Nde Font'
    TabOrder = 6
    OnClick = Button1Click
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Left = 72
    Top = 272
  end
end
