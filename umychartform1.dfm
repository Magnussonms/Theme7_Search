object MyChartForm1: TMyChartForm1
  Left = 245
  Top = 120
  ClientHeight = 347
  ClientWidth = 522
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 209
    Width = 522
    Height = 8
    Cursor = crVSplit
    Align = alTop
    ExplicitWidth = 538
  end
  object DBChart1: TDBChart
    Left = 0
    Top = 0
    Width = 522
    Height = 209
    BackWall.Brush.Style = bsClear
    Title.Text.Strings = (
      'TDBChart')
    Legend.Visible = False
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 0
    ExplicitWidth = 538
    ColorPaletteIndex = 0
    object Series1: TBarSeries
      HoverElement = []
      SeriesColor = clLime
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object DBChart2: TDBChart
    Left = 0
    Top = 217
    Width = 522
    Height = 130
    BackWall.Brush.Style = bsClear
    Title.Text.Strings = (
      'TDBChart')
    Legend.Visible = False
    View3D = False
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    ExplicitWidth = 538
    ExplicitHeight = 160
    ColorPaletteIndex = 0
    object Series2: TBarSeries
      HoverElement = []
      SeriesColor = clBlue
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
end
