object fpq: Tfpq
  Left = 72
  Top = 85
  ClientHeight = 438
  ClientWidth = 714
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 13
  object DBChart1: TDBChart
    Left = 0
    Top = 0
    Width = 714
    Height = 201
    BackWall.Brush.Style = bsClear
    Title.Font.Height = -16
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Frequency Distribution of Pattern Probablities')
    BottomAxis.Title.Caption = 'Probability as Orders of Negative Magnitude'
    LeftAxis.Title.Caption = 'N patterns'
    View3D = False
    View3DWalls = False
    Align = alTop
    Color = clWhite
    TabOrder = 0
    ExplicitWidth = 720
    ColorPaletteIndex = 0
    object Series1: TPointSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 8
      Title = 'PQa'
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series2: TPointSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 8
      Title = 'PQc'
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object DBChart2: TDBChart
    Left = 0
    Top = 201
    Width = 714
    Height = 237
    BackWall.Brush.Style = bsClear
    Title.Font.Height = -16
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Pattern Probability vs. Level')
    BottomAxis.Title.Caption = 'Pattern Length'
    LeftAxis.Title.Caption = 'Probability as Orders of Negative Magnitude'
    View3D = False
    Align = alClient
    Color = clWhite
    TabOrder = 1
    ExplicitWidth = 720
    ExplicitHeight = 250
    ColorPaletteIndex = 0
    object Series3: TPointSeries
      HoverElement = [heCurrent]
      Title = 'PQa'
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psStar
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series4: TPointSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 8
      Title = 'PQc'
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psCross
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series5: TPointSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 8
      Title = 'abs( PQa - PQc )'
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
