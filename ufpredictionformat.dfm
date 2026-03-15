object fpredictionformat: Tfpredictionformat
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Set Preditction Tree Formats'
  ClientHeight = 205
  ClientWidth = 702
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label10: TLabel
    Left = 13
    Top = 42
    Width = 43
    Height = 13
    Caption = 'Predictor'
  end
  object Label11: TLabel
    Left = 13
    Top = 75
    Width = 32
    Height = 13
    Caption = 'Target'
  end
  object Label1: TLabel
    Left = 13
    Top = 108
    Width = 58
    Height = 13
    Caption = 'Retro-dictor'
  end
  object btOk: TBitBtn
    Left = 583
    Top = 161
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 0
    OnClick = btOkClick
  end
  object GroupBox1: TGroupBox
    Left = 80
    Top = 16
    Width = 160
    Height = 121
    Caption = 'Line Color'
    TabOrder = 1
    object colorbox1: TColorBox
      Left = 6
      Top = 23
      Width = 145
      Height = 22
      Selected = clAqua
      Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
      TabOrder = 0
      OnChange = colorbox1Change
    end
    object ColorBox2: TColorBox
      Left = 6
      Top = 56
      Width = 145
      Height = 22
      Selected = clRed
      Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbPrettyNames]
      TabOrder = 1
      OnChange = ColorBox2Change
    end
    object ColorBox3: TColorBox
      Left = 6
      Top = 89
      Width = 145
      Height = 22
      Selected = clBlue
      TabOrder = 2
      OnChange = ColorBox3Change
    end
  end
  object GroupBox2: TGroupBox
    Left = 246
    Top = 16
    Width = 75
    Height = 121
    Caption = 'Line Width'
    TabOrder = 2
    object SpinEdit1: TSpinEdit
      Left = 17
      Top = 23
      Width = 41
      Height = 22
      MaxValue = 10
      MinValue = 1
      TabOrder = 0
      Value = 1
    end
    object SpinEdit2: TSpinEdit
      Left = 17
      Top = 56
      Width = 41
      Height = 22
      MaxValue = 10
      MinValue = 1
      TabOrder = 1
      Value = 1
    end
    object SpinEdit3: TSpinEdit
      Left = 16
      Top = 89
      Width = 41
      Height = 22
      MaxValue = 10
      MinValue = 1
      TabOrder = 2
      Value = 1
    end
  end
  object GroupBox3: TGroupBox
    Left = 327
    Top = 16
    Width = 120
    Height = 121
    Caption = 'Line Style'
    TabOrder = 3
    object ComboBox1: TComboBox
      Left = 8
      Top = 23
      Width = 104
      Height = 21
      TabOrder = 0
    end
    object ComboBox2: TComboBox
      Left = 8
      Top = 56
      Width = 104
      Height = 21
      TabOrder = 1
    end
    object ComboBox3: TComboBox
      Left = 8
      Top = 89
      Width = 104
      Height = 21
      TabOrder = 2
    end
  end
  object GroupBox4: TGroupBox
    Left = 453
    Top = 16
    Width = 202
    Height = 121
    Caption = 'Node Font'
    TabOrder = 4
    object Panel1: TPanel
      Left = 8
      Top = 23
      Width = 186
      Height = 26
      Caption = 'Click to Change Font'
      Color = clAqua
      ParentBackground = False
      TabOrder = 0
      OnClick = Panel1Click
    end
    object Panel2: TPanel
      Left = 8
      Top = 55
      Width = 186
      Height = 26
      Caption = 'Click to Change Font'
      Color = clRed
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      OnClick = Panel2Click
    end
    object Panel3: TPanel
      Left = 8
      Top = 87
      Width = 186
      Height = 26
      Caption = 'Click to Change Font'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
      OnClick = Panel3Click
    end
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
  end
end
