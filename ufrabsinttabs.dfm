object frabsinttabs: Tfrabsinttabs
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  Color = clBtnFace
  ParentColor = False
  TabOrder = 0
  TabStop = True
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 443
    Height = 270
    Align = alClient
    Caption = 'GroupBox1'
    TabOrder = 0
    object StringGrid1: TStringGrid
      Left = 2
      Top = 15
      Width = 439
      Height = 253
      Align = alClient
      FixedCols = 2
      TabOrder = 0
      OnDblClick = StringGrid1DblClick
      OnKeyDown = StringGrid1KeyDown
      RowHeights = (
        24
        27
        24
        24
        24)
    end
  end
end
