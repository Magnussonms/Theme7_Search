object fAdaptVVTandDataFiles: TfAdaptVVTandDataFiles
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Remove DataName Column and Rename Files'
  ClientHeight = 111
  ClientWidth = 271
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 16
    Width = 3
    Height = 13
  end
  object BitBtn1: TBitBtn
    Left = 8
    Top = 16
    Width = 185
    Height = 25
    Caption = 'Select Raw Data Files (.txt)'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 16
    Top = 66
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 1
  end
  object ODtext: TOpenTextFileDialog
    Filter = 'Theme Raw Data Files|*.txt'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 216
    Top = 26
  end
end
