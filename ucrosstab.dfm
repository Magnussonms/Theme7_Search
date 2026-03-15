object fcrosstab: Tfcrosstab
  Left = 173
  Top = 100
  Caption = 'fcrosstab'
  ClientHeight = 493
  ClientWidth = 769
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  TextHeight = 13
  object BitBtn1: TBitBtn
    Left = 48
    Top = 24
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object StringGrid1: TStringGrid
    Left = 0
    Top = -130
    Width = 769
    Height = 623
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 49
    ExplicitWidth = 756
    ColWidths = (
      64
      64
      64
      64
      64)
    RowHeights = (
      24
      24
      24
      23
      24)
  end
end
