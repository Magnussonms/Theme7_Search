object floopsformat: Tfloopsformat
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Loops'
  ClientHeight = 310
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
    Top = 65
    Width = 52
    Height = 13
    Caption = 'Line Colors'
  end
  object Label3: TLabel
    Left = 16
    Top = 109
    Width = 46
    Height = 13
    Caption = 'Line Style'
  end
  object Label4: TLabel
    Left = 16
    Top = 153
    Width = 50
    Height = 13
    Caption = 'Line Width'
  end
  object BitBtn1: TBitBtn
    Left = 185
    Top = 272
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 0
  end
  object colorbox1: TColorBox
    Left = 115
    Top = 21
    Width = 145
    Height = 22
    Selected = clGreen
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 1
    OnChange = colorbox1Change
  end
  object penstylecombo: TComboBox
    Left = 115
    Top = 106
    Width = 145
    Height = 21
    TabOrder = 2
    Text = 'Select Line Style'
    OnSelect = penstylecomboSelect
  end
  object colorbox2: TColorBox
    Left = 115
    Top = 62
    Width = 145
    Height = 22
    Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
    TabOrder = 3
  end
  object SpinEdit1: TSpinEdit
    Left = 113
    Top = 150
    Width = 45
    Height = 22
    MaxValue = 10
    MinValue = 1
    TabOrder = 4
    Value = 1
    OnChange = SpinEdit1Change
  end
  object Edit1: TEdit
    Left = 16
    Top = 195
    Width = 244
    Height = 21
    Hint = 'Click to change font'
    TabOrder = 5
    Text = 'Double-Click to Change Font'
    OnClick = Edit1Click
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Left = 216
    Top = 224
  end
end
