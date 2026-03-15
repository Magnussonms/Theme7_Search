object fsetseldefaults: Tfsetseldefaults
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Set Pattern Selection Defaults'
  ClientHeight = 183
  ClientWidth = 209
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object btOK: TBitBtn
    Left = 120
    Top = 146
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 0
    OnClick = btOKClick
  end
  object BitBtn2: TBitBtn
    Left = 10
    Top = 146
    Width = 75
    Height = 25
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 10
    Top = 10
    Width = 185
    Height = 81
    Caption = 'Select patterns that are'
    TabOrder = 2
    object CheckListBox1: TCheckListBox
      Left = 3
      Top = 32
      Width = 179
      Height = 41
      ItemHeight = 13
      Items.Strings = (
        'Independent'
        'Not Burried')
      TabOrder = 0
    end
  end
  object BitBtn3: TBitBtn
    Left = 8
    Top = 104
    Width = 187
    Height = 25
    Caption = 'Set To Original Values'
    TabOrder = 3
    OnClick = FormCreate
  end
end
