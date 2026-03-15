object fselecteventtypes: Tfselecteventtypes
  Left = 0
  Top = 0
  Caption = 'Select Event-Types'
  ClientHeight = 179
  ClientWidth = 362
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 13
  object Selectiongroup: TRadioGroup
    Left = 16
    Top = 18
    Width = 122
    Height = 105
    ItemIndex = 1
    Items.Strings = (
      'Select'
      'Unselect')
    TabOrder = 0
    Visible = False
  end
  object Edit1: TEdit
    Left = 173
    Top = 24
    Width = 172
    Height = 21
    TabOrder = 1
  end
  object ComboBox1: TComboBox
    Left = 173
    Top = 64
    Width = 172
    Height = 21
    TabOrder = 2
    Text = 'Select Item'
    OnSelect = ComboBox1Select
  end
  object ComboBox2: TComboBox
    Left = 173
    Top = 96
    Width = 172
    Height = 21
    TabOrder = 3
    Text = 'Select Class'
  end
  object BitBtn1: TBitBtn
    Left = 264
    Top = 144
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 4
    OnClick = BitBtn1Click
  end
end
