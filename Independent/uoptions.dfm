object fOptions: TfOptions
  Left = 227
  Top = 108
  BorderStyle = bsToolWindow
  Caption = 'Options'
  ClientHeight = 252
  ClientWidth = 303
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 8
    Top = 12
    Width = 286
    Height = 186
    Shape = bsFrame
  end
  object OKBtn: TButton
    Left = 196
    Top = 213
    Width = 75
    Height = 25
    Caption = 'Close'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object AlwaysLoadLastProjectCheck: TCheckBox
    Left = 48
    Top = 40
    Width = 209
    Height = 17
    Caption = 'Automatically Load Last Project'
    TabOrder = 1
  end
  object PlaySplashThemeCheck: TCheckBox
    Left = 48
    Top = 96
    Width = 223
    Height = 17
    Caption = 'Play musical theme when program starts'
    TabOrder = 2
  end
  object Maintainarawdatatablecheck: TCheckBox
    Left = 48
    Top = 152
    Width = 185
    Height = 17
    Caption = 'Maintain a raw data table (rdt.dat)'
    TabOrder = 3
  end
end
