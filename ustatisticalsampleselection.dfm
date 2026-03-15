object fstatisticalsamapleselection: Tfstatisticalsamapleselection
  Left = 0
  Top = 0
  Caption = 'Statistical Sample Selection'
  ClientHeight = 143
  ClientWidth = 477
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 116
    Width = 95
    Height = 13
    Caption = 'Significance Level ='
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 20
    Width = 465
    Height = 69
    Caption = 
      'Selects Patterns that are Significantly More Frequent in this Ra' +
      'nge of Samples'
    TabOrder = 0
    object Label3: TLabel
      Left = 43
      Top = 36
      Width = 10
      Height = 13
      Caption = 'to'
    end
    object Edit1: TEdit
      Left = 16
      Top = 33
      Width = 25
      Height = 21
      TabOrder = 0
    end
    object Edit4: TEdit
      Left = 56
      Top = 33
      Width = 31
      Height = 21
      TabOrder = 1
    end
  end
  object BitBtn1: TBitBtn
    Left = 264
    Top = 111
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 352
    Top = 111
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 2
  end
  object Edit2: TEdit
    Left = 117
    Top = 113
    Width = 65
    Height = 21
    TabOrder = 3
  end
end
