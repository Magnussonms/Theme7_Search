object Fsetprojectminoccs: TFsetprojectminoccs
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Adapt Minimum Number Of Occurrences'
  ClientHeight = 299
  ClientWidth = 477
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = AdaptionGroupClick
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 263
    Width = 477
    Height = 36
    Align = alBottom
    TabOrder = 0
    object DBEdit13: TDBEdit
      Left = 11
      Top = 7
      Width = 45
      Height = 21
      DataField = 'PercentOfET'
      DataSource = dm.BaseTableSource
      Enabled = False
      TabOrder = 0
      Visible = False
    end
    object BitBtn2: TBitBtn
      Left = 117
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Cancel'
      ModalResult = 11
      TabOrder = 1
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 225
      Top = 5
      Width = 75
      Height = 25
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 2
      OnClick = BitBtn3Click
    end
  end
  object Panel2: TPanel
    Left = 313
    Top = 0
    Width = 164
    Height = 263
    Align = alRight
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 228
      Width = 51
      Height = 13
      Caption = 'Minimum ='
    end
    object WeightGroup: TRadioGroup
      Left = 16
      Top = 8
      Width = 136
      Height = 119
      Caption = 'Weigh By'
      ItemIndex = 0
      Items.Strings = (
        'Duration'
        ' Data Points')
      TabOrder = 0
    end
    object KindGroup: TRadioGroup
      Left = 16
      Top = 140
      Width = 136
      Height = 74
      Caption = 'Set Weighted '
      ItemIndex = 0
      Items.Strings = (
        'Lower Limit'
        'Upper Limit')
      TabOrder = 1
      OnClick = KindGroupClick
    end
    object Edit1: TEdit
      Left = 88
      Top = 225
      Width = 57
      Height = 21
      TabOrder = 2
      OnChange = Edit1Change
    end
  end
  object AdaptionGroup: TRadioGroup
    Left = 11
    Top = 8
    Width = 289
    Height = 123
    Caption = 'Set As'
    Items.Strings = (
      'Weighted By Duration or Number of Data Points'
      'Event-Type Occurrence Mean, Median, or Mode'
      'Percentage of Selected Event-Type Occurrence')
    TabOrder = 2
    OnClick = AdaptionGroupClick
  end
  object Panel3: TPanel
    Left = 11
    Top = 151
    Width = 289
    Height = 41
    TabOrder = 3
    object statcombobox: TComboBox
      Left = 9
      Top = 10
      Width = 127
      Height = 21
      ItemIndex = 0
      TabOrder = 0
      Text = 'Off'
      Items.Strings = (
        'Off'
        'Mean'
        'Median'
        'Mode')
    end
  end
  object Panel4: TPanel
    Left = 11
    Top = 213
    Width = 289
    Height = 44
    TabOrder = 4
    object Label2: TLabel
      Left = 43
      Top = 16
      Width = 11
      Height = 13
      Caption = '%'
    end
    object Edit2: TEdit
      Left = 7
      Top = 13
      Width = 34
      Height = 21
      Alignment = taRightJustify
      TabOrder = 0
    end
    object DBComboBox1: TDBComboBox
      Left = 66
      Top = 12
      Width = 215
      Height = 21
      DataField = 'Pacer'
      DataSource = dm.BaseTableSource
      TabOrder = 1
      OnChange = DBComboBox1Change
      OnClick = DBComboBox1Click
    end
  end
end
