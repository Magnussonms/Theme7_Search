object fvvttxttranslate: Tfvvttxttranslate
  Left = 0
  Top = 0
  Caption = 'Edit VVT.VVT'
  ClientHeight = 408
  ClientWidth = 368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 373
    Width = 368
    Height = 35
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 347
    ExplicitWidth = 356
    object btOK: TBitBtn
      Left = 54
      Top = 6
      Width = 75
      Height = 25
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btOKClick
    end
    object btCancel: TBitBtn
      Left = 190
      Top = 6
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object Memo1: TMemo
    Left = 0
    Top = 33
    Width = 368
    Height = 340
    Align = alClient
    ScrollBars = ssBoth
    TabOrder = 1
    ExplicitWidth = 356
    ExplicitHeight = 314
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 368
    Height = 33
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 356
    object btclear: TBitBtn
      Left = 24
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Clear'
      TabOrder = 0
      OnClick = btclearClick
    end
    object btinsertfile: TBitBtn
      Left = 128
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Insert File'
      TabOrder = 1
      OnClick = btinsertfileClick
    end
  end
  object ODdata: TOpenDialog
    Left = 96
    Top = 128
  end
end
