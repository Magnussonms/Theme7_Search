object feventintervalselection: Tfeventintervalselection
  Left = 0
  Top = 0
  Caption = 'Event Interval Selection'
  ClientHeight = 303
  ClientWidth = 356
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 207
    Top = 234
    Width = 64
    Height = 13
    Caption = 'Maximum p ='
  end
  object ComboBox1: TComboBox
    Left = 24
    Top = 21
    Width = 321
    Height = 21
    TabOrder = 0
    Text = 'Select'
    OnChange = ComboBoxEventHandler
  end
  object ComboBox2: TComboBox
    Left = 24
    Top = 69
    Width = 321
    Height = 21
    TabOrder = 1
    Text = 'Select'
    OnChange = ComboBoxEventHandler
  end
  object btOK: TBitBtn
    Left = 144
    Top = 272
    Width = 75
    Height = 25
    Enabled = False
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 2
    OnClick = btOKClick
  end
  object BitBtn2: TBitBtn
    Left = 272
    Top = 271
    Width = 75
    Height = 25
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 3
  end
  object RG: TRadioGroup
    Left = 24
    Top = 112
    Width = 321
    Height = 97
    Hint = 'Occurrences sometimes inside or sometimes outside'
    Caption = 'Select Patterns Significantly '
    ItemIndex = 0
    Items.Strings = (
      'Overlapping These Intervals'
      'Non-Overlapping These Intervals'
      'Neither Case Is Significant')
    TabOrder = 4
  end
  object Edit1: TEdit
    Left = 274
    Top = 231
    Width = 73
    Height = 21
    TabOrder = 5
    Text = 'Edit1'
  end
end
