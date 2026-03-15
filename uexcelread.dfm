object fexcelread: Tfexcelread
  Left = 311
  Top = 144
  Caption = 'Read Excel File'
  ClientHeight = 243
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 4
    Top = 8
    Width = 42
    Height = 13
    Caption = 'Filename'
  end
  object edFilename: TEdit
    Left = 52
    Top = 4
    Width = 301
    Height = 21
    TabOrder = 0
  end
  object Button3: TButton
    Left = 356
    Top = 4
    Width = 23
    Height = 21
    Caption = '...'
    TabOrder = 1
    OnClick = Button3Click
  end
  object btnClose: TButton
    Left = 304
    Top = 212
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 2
    OnClick = btnCloseClick
  end
  object Read: TButton
    Left = 304
    Top = 36
    Width = 75
    Height = 25
    Caption = 'Read'
    TabOrder = 3
    OnClick = ReadClick
  end
  object listBox: TListBox
    Left = 4
    Top = 36
    Width = 293
    Height = 185
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    ItemHeight = 15
    ParentFont = False
    TabOrder = 4
  end
  object ProgressBar: TProgressBar
    Left = 4
    Top = 224
    Width = 293
    Height = 13
    TabOrder = 5
  end
  object dlgOpen: TOpenDialog
    Filter = 'Excel files (*.xls)|*.xls|All files (*.*)|*.*'
    Left = 308
    Top = 68
  end
end
