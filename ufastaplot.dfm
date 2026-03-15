object ffastaplot: Tffastaplot
  Left = 201
  Top = 206
  Caption = 'ffastaplot'
  ClientHeight = 462
  ClientWidth = 862
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  WindowState = wsMaximized
  OnShow = BitBtn1Click
  TextHeight = 13
  object Chart1: TChart
    Left = 0
    Top = 33
    Width = 862
    Height = 429
    BackWall.Brush.Style = bsClear
    BottomWall.Color = clBlue
    LeftWall.Color = clWhite
    Legend.Visible = False
    MarginBottom = 1
    MarginLeft = 0
    MarginRight = 1
    MarginTop = 1
    Title.Brush.Style = bsClear
    Title.Text.Strings = (
      'TChart')
    Title.Visible = False
    BottomAxis.ExactDateTime = False
    BottomAxis.Grid.Visible = False
    LeftAxis.ExactDateTime = False
    LeftAxis.Grid.Visible = False
    LeftAxis.Increment = 1000.000000000000000000
    LeftAxis.Inverted = True
    LeftAxis.StartPosition = 1.000000000000000000
    View3D = False
    View3DWalls = False
    Align = alClient
    BevelOuter = bvNone
    Color = clSilver
    TabOrder = 0
    ColorPaletteIndex = 0
    object Series1: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.Brush.Color = clBlack
      Pointer.HorizSize = 3
      Pointer.InflateMargins = True
      Pointer.Pen.Style = psDashDotDot
      Pointer.Pen.Visible = False
      Pointer.Style = psRectangle
      Pointer.VertSize = 3
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object BitBtn1: TBitBtn
    Left = 0
    Top = 8
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    TabOrder = 1
    Visible = False
    OnClick = BitBtn1Click
  end
  object RichEdit1: TRichEdit
    Left = 0
    Top = 0
    Width = 862
    Height = 33
    Align = alTop
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Lines.Strings = (
      'RichEdit1')
    ParentFont = False
    TabOrder = 2
  end
end
