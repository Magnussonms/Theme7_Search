object fplayparam: Tfplayparam
  Left = 0
  Top = 0
  Caption = 'Play Parameters'
  ClientHeight = 275
  ClientWidth = 546
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 234
    Width = 546
    Height = 41
    Align = alBottom
    TabOrder = 0
    ExplicitLeft = 216
    ExplicitTop = 248
    ExplicitWidth = 185
    object ProgressBar1: TProgressBar
      Left = 16
      Top = 8
      Width = 150
      Height = 17
      TabOrder = 0
    end
    object btPlay: TButton
      Left = 280
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Play'
      TabOrder = 1
    end
  end
end
