object fcatremovereplace: Tfcatremovereplace
  Left = 281
  Top = 110
  Caption = 'Replace or Remove'
  ClientHeight = 559
  ClientWidth = 349
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 22
    Top = 355
    Width = 57
    Height = 13
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Replace by:'
  end
  object Label2: TLabel
    Left = 21
    Top = 53
    Width = 67
    Height = 13
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Current Value:'
  end
  object Label3: TLabel
    Left = 21
    Top = 16
    Width = 65
    Height = 13
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Current Class:'
  end
  object Label4: TLabel
    Left = 96
    Top = 16
    Width = 32
    Height = 13
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Label4'
  end
  object Edit1: TEdit
    Left = 96
    Top = 49
    Width = 135
    Height = 24
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    TabOrder = 0
    Text = 'Edit1'
  end
  object RadioGroup1: TRadioGroup
    Left = 22
    Top = 133
    Width = 251
    Height = 204
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'For Current Value '
    Items.Strings = (
      'Remove All Events Containing It'
      'Remove It From All Codes'
      'Replace It in All Codes')
    TabOrder = 1
    OnClick = RadioGroup1Click
  end
  object Edit2: TEdit
    Left = 86
    Top = 351
    Width = 145
    Height = 24
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    TabOrder = 2
    Text = 'Edit2'
    OnChange = Edit2Change
  end
  object BitBtn1: TBitBtn
    Left = 48
    Top = 398
    Width = 75
    Height = 25
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 3
  end
  object BitBtn2: TBitBtn
    Left = 136
    Top = 398
    Width = 75
    Height = 25
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 4
  end
  object RestoreCheck: TCheckBox
    Left = 24
    Top = 88
    Width = 97
    Height = 17
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Restore'
    TabOrder = 5
    OnClick = RestoreCheckClick
  end
end
