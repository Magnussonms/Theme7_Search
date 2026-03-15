object fEdittextfiles: TfEdittextfiles
  Left = 0
  Top = 0
  Caption = 'Edit Text Files'
  ClientHeight = 345
  ClientWidth = 413
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 17
    Top = 103
    Width = 41
    Height = 13
    Caption = 'Replace '
  end
  object Label2: TLabel
    Left = 210
    Top = 100
    Width = 12
    Height = 13
    Caption = 'by'
  end
  object Label3: TLabel
    Left = 17
    Top = 44
    Width = 219
    Height = 13
    Caption = 'Remove Events (Lines) Containing this String:'
  end
  object Label4: TLabel
    Left = 19
    Top = 150
    Width = 22
    Height = 13
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'OR: '
  end
  object BitBtn1: TBitBtn
    Left = 17
    Top = 14
    Width = 78
    Height = 26
    Caption = 'Select Files'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object Edit1: TEdit
    Left = 67
    Top = 100
    Width = 127
    Height = 21
    TabOrder = 1
    OnChange = Edit1Change
  end
  object Edit2: TEdit
    Left = 234
    Top = 100
    Width = 127
    Height = 21
    TabOrder = 2
  end
  object btok: TBitBtn
    Left = 144
    Top = 308
    Width = 78
    Height = 26
    Enabled = False
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 3
    OnClick = btokClick
  end
  object BitBtn3: TBitBtn
    Left = 251
    Top = 307
    Width = 79
    Height = 27
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 4
  end
  object Edit3: TEdit
    Left = 17
    Top = 62
    Width = 344
    Height = 21
    TabOrder = 5
    OnChange = Edit3Change
  end
  object BitBtn2: TBitBtn
    Left = 67
    Top = 143
    Width = 209
    Height = 20
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Select Replace Lists File'
    TabOrder = 6
    OnClick = BitBtn2Click
  end
  object ListBox1: TListBox
    Left = 322
    Top = 9
    Width = 65
    Height = 31
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    ItemHeight = 13
    TabOrder = 7
  end
  object ListBox2: TListBox
    Left = 291
    Top = 190
    Width = 48
    Height = 59
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    ItemHeight = 13
    TabOrder = 8
  end
  object ListBox3: TListBox
    Left = 338
    Top = 190
    Width = 50
    Height = 59
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    ItemHeight = 13
    TabOrder = 9
  end
  object BitBtn4: TBitBtn
    Left = 19
    Top = 190
    Width = 257
    Height = 20
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Remove Data Name Column'
    TabOrder = 10
    OnClick = BitBtn4Click
  end
  object ProgressBar1: TProgressBar
    Left = 19
    Top = 278
    Width = 327
    Height = 17
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    TabOrder = 11
  end
  object BitBtn5: TBitBtn
    Left = 26
    Top = 237
    Width = 250
    Height = 20
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'Rename Files'
    TabOrder = 12
    OnClick = BitBtn5Click
  end
  object ODdoublelist: TOpenDialog
    DefaultExt = '.txt'
    Left = 368
    Top = 179
  end
end
