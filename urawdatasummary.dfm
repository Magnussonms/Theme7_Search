object frawdatasummary: Tfrawdatasummary
  Left = 593
  Top = 149
  BorderStyle = bsToolWindow
  Caption = ' Project Summary Statistics'
  ClientHeight = 497
  ClientWidth = 546
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object BitBtn1: TBitBtn
    Left = 389
    Top = 459
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 0
  end
  object EventTypesBox: TGroupBox
    Left = 7
    Top = 155
    Width = 247
    Height = 97
    Caption = 'Event Types '
    Enabled = False
    TabOrder = 1
    object Label5: TLabel
      Left = 10
      Top = 25
      Width = 27
      Height = 13
      Caption = 'Mean'
    end
    object Label6: TLabel
      Left = 141
      Top = 25
      Width = 16
      Height = 13
      Caption = 'Std'
    end
    object Label13: TLabel
      Left = 10
      Top = 65
      Width = 17
      Height = 13
      Caption = 'Min'
    end
    object Label14: TLabel
      Left = 137
      Top = 65
      Width = 20
      Height = 13
      Caption = 'Max'
    end
    object Edit4: TEdit
      Left = 47
      Top = 24
      Width = 72
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Edit5: TEdit
      Left = 164
      Top = 24
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Edit11: TEdit
      Left = 47
      Top = 64
      Width = 72
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object Edit12: TEdit
      Left = 164
      Top = 64
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 3
    end
  end
  object EventsBox: TGroupBox
    Left = 7
    Top = 253
    Width = 247
    Height = 96
    Caption = 'Events'
    Enabled = False
    TabOrder = 2
    object Label2: TLabel
      Left = 10
      Top = 24
      Width = 27
      Height = 13
      Caption = 'Mean'
    end
    object Label7: TLabel
      Left = 141
      Top = 24
      Width = 16
      Height = 13
      Caption = 'Std'
    end
    object Label15: TLabel
      Left = 10
      Top = 65
      Width = 17
      Height = 13
      Caption = 'Min'
    end
    object Label16: TLabel
      Left = 137
      Top = 65
      Width = 20
      Height = 13
      Caption = 'Max'
    end
    object Edit6: TEdit
      Left = 47
      Top = 24
      Width = 72
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Edit7: TEdit
      Left = 169
      Top = 24
      Width = 68
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Edit13: TEdit
      Left = 47
      Top = 64
      Width = 72
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object Edit14: TEdit
      Left = 169
      Top = 64
      Width = 68
      Height = 21
      ReadOnly = True
      TabOrder = 3
    end
  end
  object DurationBox: TGroupBox
    Left = 7
    Top = 351
    Width = 247
    Height = 94
    Caption = 'Duration '
    Enabled = False
    TabOrder = 3
    object Label9: TLabel
      Left = 10
      Top = 24
      Width = 27
      Height = 13
      Caption = 'Mean'
    end
    object Label10: TLabel
      Left = 137
      Top = 24
      Width = 16
      Height = 13
      Caption = 'Std'
    end
    object Label17: TLabel
      Left = 10
      Top = 63
      Width = 17
      Height = 13
      Caption = 'Min'
    end
    object Label18: TLabel
      Left = 137
      Top = 65
      Width = 20
      Height = 13
      Caption = 'Max'
    end
    object Edit9: TEdit
      Left = 52
      Top = 24
      Width = 72
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Edit10: TEdit
      Left = 165
      Top = 24
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Edit15: TEdit
      Left = 52
      Top = 61
      Width = 72
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object Edit16: TEdit
      Left = 165
      Top = 64
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 3
    end
  end
  object TotalsBox: TGroupBox
    Left = 7
    Top = 13
    Width = 247
    Height = 144
    Caption = 'Raw Data Totals '
    Enabled = False
    TabOrder = 4
    object Label3: TLabel
      Left = 15
      Top = 26
      Width = 62
      Height = 13
      Caption = 'Data Names:'
    end
    object Label4: TLabel
      Left = 15
      Top = 56
      Width = 63
      Height = 13
      Caption = 'Event Types:'
    end
    object Label1: TLabel
      Left = 15
      Top = 84
      Width = 36
      Height = 13
      Caption = 'Events:'
    end
    object Label8: TLabel
      Left = 15
      Top = 112
      Width = 43
      Height = 13
      Caption = 'Duration:'
    end
    object Edit1: TEdit
      Left = 103
      Top = 26
      Width = 81
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 103
      Top = 54
      Width = 81
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Edit3: TEdit
      Left = 103
      Top = 81
      Width = 81
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object Edit8: TEdit
      Left = 103
      Top = 110
      Width = 81
      Height = 21
      TabOrder = 3
    end
  end
  object GroupBox1: TGroupBox
    Left = 263
    Top = 201
    Width = 274
    Height = 99
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Pattern Maximum Lengths'
    TabOrder = 5
    Visible = False
    object Label23: TLabel
      Left = 20
      Top = 33
      Width = 30
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Mean:'
    end
    object Label24: TLabel
      Left = 20
      Top = 60
      Width = 20
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Min:'
    end
    object Label25: TLabel
      Left = 163
      Top = 60
      Width = 23
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Max:'
    end
    object Label26: TLabel
      Left = 163
      Top = 32
      Width = 19
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Std:'
    end
    object Edit28: TEdit
      Left = 65
      Top = 30
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 0
    end
    object Edit17: TEdit
      Left = 65
      Top = 58
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 1
    end
    object Edit18: TEdit
      Left = 189
      Top = 58
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 2
    end
    object Edit19: TEdit
      Left = 188
      Top = 29
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 3
    end
  end
  object GroupBox2: TGroupBox
    Left = 263
    Top = 11
    Width = 274
    Height = 100
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Different Patterns'
    TabOrder = 6
    object Label12: TLabel
      Left = 13
      Top = 26
      Width = 27
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Total:'
    end
    object Label19: TLabel
      Left = 13
      Top = 76
      Width = 19
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Std:'
    end
    object Label20: TLabel
      Left = 13
      Top = 51
      Width = 20
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Min:'
    end
    object Label11: TLabel
      Left = 156
      Top = 51
      Width = 23
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Max:'
    end
    object Label21: TLabel
      Left = 150
      Top = 26
      Width = 30
      Height = 13
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Mean:'
    end
    object Edit22: TEdit
      Left = 59
      Top = 23
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 0
    end
    object Edit23: TEdit
      Left = 59
      Top = 73
      Width = 60
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 1
    end
    object Edit24: TEdit
      Left = 59
      Top = 48
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 2
    end
    object Edit25: TEdit
      Left = 183
      Top = 48
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 3
    end
    object Edit26: TEdit
      Left = 184
      Top = 23
      Width = 59
      Height = 21
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      TabOrder = 4
    end
  end
  object GroupBox3: TGroupBox
    Left = 263
    Top = 111
    Width = 274
    Height = 46
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Different Patterns'
    TabOrder = 7
    Visible = False
    object Edit20: TEdit
      Left = 64
      Top = 22
      Width = 73
      Height = 21
      TabOrder = 0
      Text = 'Edit20'
    end
    object Edit21: TEdit
      Left = 152
      Top = 24
      Width = 121
      Height = 21
      TabOrder = 1
      Text = 'Edit21'
    end
  end
  object GroupBox4: TGroupBox
    Left = 263
    Top = 163
    Width = 274
    Height = 33
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Different Interactive Patterns'
    TabOrder = 8
    Visible = False
  end
  object TdbTable1: TFDTable
    Left = 288
    Top = 312
  end
  object DataSource1: TDataSource
    DataSet = TdbTable1
    Left = 280
    Top = 376
  end
end
