object frcomplexity: Tfrcomplexity
  Left = 0
  Top = 0
  Width = 259
  Height = 236
  Color = clFuchsia
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  OnResize = FrameResize
  object DBChart1: TDBChart
    Left = 24
    Top = 3
    Width = 217
    Height = 214
    Title.Text.Strings = (
      'TDBChart')
    LeftAxis.Inverted = True
    Legend.Visible = False
    View3D = False
    Color = clWhite
    TabOrder = 0
    ColorPaletteIndex = 13
    object Series1: TPointSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 8
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
end
