object frranddistchecks: Tfrranddistchecks
  Left = 0
  Top = 0
  Width = 537
  Height = 398
  Color = 16776176
  ParentColor = False
  TabOrder = 0
  TabStop = True
  Visible = False
  OnResize = FrameResize
  object Panel1: TPanel
    Left = 0
    Top = 357
    Width = 537
    Height = 41
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 524
    ExplicitWidth = 748
    object BitBtn1: TBitBtn
      Left = 136
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Run'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn3: TBitBtn
      Left = 24
      Top = 8
      Width = 75
      Height = 25
      Caption = 'View'
      TabOrder = 1
      OnClick = BitBtn3Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 537
    Height = 41
    Align = alTop
    TabOrder = 1
    object ComboBox1: TComboBox
      Left = 8
      Top = 8
      Width = 177
      Height = 38
      TabOrder = 0
      Text = 'Select Random/Real Options'
      OnChange = BitBtn1Click
      Items.Strings = (
        'no randomization'
        'shuffle points'
        'rotate series')
    end
  end
  object Panel4: TPanel
    Left = 281
    Top = 41
    Width = 256
    Height = 316
    Align = alRight
    Caption = 'Panel4'
    TabOrder = 2
    ExplicitLeft = 492
    ExplicitHeight = 483
    object Chart2: TChart
      Left = 1
      Top = 9
      Width = 254
      Height = 176
      BackWall.Brush.Style = bsClear
      Title.Text.Strings = (
        'MPP INTERVALS BEFORE and AFTER')
      View3D = False
      View3DWalls = False
      Color = clWhite
      TabOrder = 0
      ColorPaletteIndex = 0
      object Series1: TBarSeries
        HoverElement = []
        Marks.Visible = False
        Marks.Callout.Length = 0
        SeriesColor = clGreen
        Title = 'Before'
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Bar'
        YValues.Order = loNone
      end
      object LineSeries1: TBarSeries
        HoverElement = []
        Marks.Visible = False
        Marks.Callout.Length = 8
        Title = 'After'
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Bar'
        YValues.Order = loNone
      end
    end
    object Chart3: TChart
      Left = 2
      Top = 209
      Width = 254
      Height = 176
      BackWall.Brush.Style = bsClear
      Legend.Visible = False
      Title.Text.Strings = (
        'INTERVAL FREQUENCY DIFFERENCES BEFORE and AFTER')
      View3D = False
      View3DWalls = False
      Color = clWhite
      TabOrder = 1
      ColorPaletteIndex = 0
      object BarSeries1: TBarSeries
        HoverElement = []
        Marks.Visible = False
        Marks.Callout.Length = 0
        SeriesColor = clBlue
        Title = 'BeforeMinusAfter'
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Bar'
        YValues.Order = loNone
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 41
    Width = 473
    Height = 316
    Align = alLeft
    Caption = 'Panel3'
    TabOrder = 3
    ExplicitHeight = 483
    object Chart4: TChart
      Left = 1
      Top = 102
      Width = 471
      Height = 213
      BackWall.Brush.Style = bsClear
      Legend.Visible = False
      Title.Text.Strings = (
        'M. P. P.  AFTER')
      View3D = False
      Align = alBottom
      Color = clWhite
      TabOrder = 0
      ExplicitTop = 269
      ColorPaletteIndex = 0
      object Series4: TPointSeries
        HoverElement = [heCurrent]
        ClickableLine = False
        Pointer.HorizSize = 2
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        Pointer.VertSize = 2
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
    object Chart1: TChart
      Left = 1
      Top = 1
      Width = 471
      Height = 200
      BackWall.Brush.Style = bsClear
      Legend.Visible = False
      Title.Text.Strings = (
        'M. P. P.  BEFORE')
      View3D = False
      Align = alTop
      Color = clWhite
      TabOrder = 1
      OnResize = Chart1Resize
      ColorPaletteIndex = 0
      object PointSeries1: TPointSeries
        HoverElement = [heCurrent]
        ClickableLine = False
        Pointer.HorizSize = 2
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        Pointer.VertSize = 2
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
  end
end
