object fmergebaseandrandreal: Tfmergebaseandrandreal
  Left = 0
  Top = 0
  Caption = 'Generate Random vs. Real Statistics Table'
  ClientHeight = 281
  ClientWidth = 652
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object MergeCheck: TCheckBox
    Left = 10
    Top = 11
    Width = 242
    Height = 22
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Combine with Overview Table Copy'
    TabOrder = 0
    OnClick = MergeCheckClick
  end
  object Panel1: TPanel
    Left = 0
    Top = 236
    Width = 652
    Height = 45
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 358
      Top = 7
      Width = 99
      Height = 33
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object BitBtn2: TBitBtn
      Left = 500
      Top = 7
      Width = 98
      Height = 33
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 1
      OnClick = BitBtn2Click
    end
  end
  object JoinBox: TGroupBox
    Left = 10
    Top = 46
    Width = 631
    Height = 180
    Caption = 'Select Information to Use From Random Run Statistics Table:'
    TabOrder = 2
    object RandTypeGroup: TRadioGroup
      Left = 15
      Top = 30
      Width = 154
      Height = 137
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      Caption = 'Randomization Type'
      ItemIndex = 0
      Items.Strings = (
        'Shuffling'
        'Rotation')
      TabOrder = 0
    end
    object PatternParamGroup: TRadioGroup
      Left = 184
      Top = 30
      Width = 149
      Height = 137
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      Caption = 'Pattern Parameters'
      ItemIndex = 0
      Items.Strings = (
        'Length'
        'Level')
      TabOrder = 1
    end
    object StatisticsTypeGroup: TRadioGroup
      Left = 349
      Top = 30
      Width = 267
      Height = 137
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      Caption = 'Statistics Type'
      ItemIndex = 0
      Items.Strings = (
        'Real minus Random'
        'Real minus Random; Standardized'
        'Random as Percentage of Real')
      TabOrder = 2
    end
  end
end
