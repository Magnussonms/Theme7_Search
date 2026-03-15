object fselecttabletypes: Tfselecttabletypes
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Generate Tables'
  ClientHeight = 450
  ClientWidth = 346
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object btOk: TButton
    Left = 162
    Top = 406
    Width = 75
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 0
    OnClick = btOkClick
  end
  object Button2: TButton
    Left = 250
    Top = 406
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 24
    Top = 174
    Width = 301
    Height = 106
    Caption = 'Select A and B  Event-Types'
    TabOrder = 2
    object Label1: TLabel
      Left = 12
      Top = 32
      Width = 69
      Height = 13
      Caption = ' Event-Type A'
    end
    object Label2: TLabel
      Left = 16
      Top = 67
      Width = 65
      Height = 13
      Caption = 'Event-Type B'
    end
    object ComboA: TComboBox
      Left = 145
      Top = 32
      Width = 145
      Height = 21
      TabOrder = 0
      Text = 'Select Event-Type'
      OnSelect = ComboASelect
    end
    object ComboB: TComboBox
      Left = 145
      Top = 64
      Width = 145
      Height = 21
      TabOrder = 1
      Text = 'Select Event-Type'
      OnSelect = ComboBSelect
    end
  end
  object CheckSingleFilePerTableType: TCheckBox
    Left = 24
    Top = 366
    Width = 145
    Height = 17
    Caption = 'Single file per table type'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 3
    OnClick = CheckSingleFilePerTableTypeClick
  end
  object GroupBox2: TGroupBox
    Left = 24
    Top = 16
    Width = 301
    Height = 41
    TabOrder = 4
    object CheckBox1: TCheckBox
      Left = 16
      Top = 11
      Width = 97
      Height = 17
      Caption = 'Event-Types'
      TabOrder = 0
    end
    object CheckBox2: TCheckBox
      Left = 168
      Top = 11
      Width = 68
      Height = 17
      Caption = 'Patterns'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = CheckBox2Click
    end
  end
  object GroupBox3: TGroupBox
    Left = 24
    Top = 63
    Width = 301
    Height = 105
    Caption = 'Table Types'
    TabOrder = 5
    object CheckWritePatternTable: TCheckBox
      Left = 16
      Top = 32
      Width = 113
      Height = 17
      Caption = 'Structural aspects'
      TabOrder = 0
      OnClick = CheckWritePatternTableClick
    end
    object CheckPatternDurationTables: TCheckBox
      Left = 168
      Top = 32
      Width = 97
      Height = 17
      Caption = 'Pattern Duration '
      TabOrder = 1
      OnClick = CheckPatternDurationTablesClick
    end
    object checkterminalstrings: TCheckBox
      Left = 16
      Top = 64
      Width = 99
      Height = 17
      Caption = 'Terminal Strings'
      TabOrder = 2
      OnClick = checkterminalstringsClick
    end
    object checkintervalselection: TCheckBox
      Left = 168
      Top = 64
      Width = 97
      Height = 17
      Caption = 'Interval Counts'
      TabOrder = 3
      OnClick = checkintervalselectionClick
    end
  end
  object GroupBox4: TGroupBox
    Left = 24
    Top = 295
    Width = 301
    Height = 55
    Caption = 'Optional Splitter Event'
    TabOrder = 6
    object Label3: TLabel
      Left = 10
      Top = 24
      Width = 128
      Height = 13
      Caption = 'Split Event-Type (optional)'
    end
    object ComboBox3: TComboBox
      Left = 145
      Top = 22
      Width = 145
      Height = 21
      TabOrder = 0
      Text = 'Select Event-Type'
    end
  end
end
