object frstatechart: Tfrstatechart
  Left = 0
  Top = 0
  Width = 553
  Height = 348
  Color = clWhite
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  OnResize = FrameResize
  object Splitter1: TSplitter
    Left = 370
    Top = 0
    Height = 348
    Align = alRight
    Color = clCream
    ParentColor = False
    ExplicitLeft = 170
    ExplicitTop = -1
    ExplicitHeight = 270
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 370
    Height = 348
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    ExplicitLeft = -2
    object DBGrid1: TDBGrid
      Left = -15
      Top = 75
      Width = 146
      Height = 78
      DataSource = DataSource1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Visible = False
    end
    object Panel3: TPanel
      Left = 0
      Top = 307
      Width = 370
      Height = 41
      Align = alBottom
      TabOrder = 1
      ExplicitWidth = 273
      object BitBtn1: TBitBtn
        Left = 42
        Top = 8
        Width = 63
        Height = 25
        Hint = 'Show Table'
        Caption = 'Table'
        TabOrder = 0
        OnClick = BitBtn1Click
      end
      object CheckBox1: TCheckBox
        Left = 134
        Top = 12
        Width = 121
        Height = 17
        Caption = 'Show State Names'
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = CheckBox1Click
      end
    end
    object durachart: TChart
      Left = 42
      Top = 4
      Width = 116
      Height = 65
      BackWall.Brush.Gradient.Direction = gdBottomTop
      BackWall.Brush.Gradient.EndColor = clWhite
      BackWall.Brush.Gradient.StartColor = 15395562
      BackWall.Brush.Gradient.Visible = True
      BackWall.Transparent = False
      Border.Visible = True
      Foot.Font.Color = clBlue
      Foot.Font.Name = 'Verdana'
      Gradient.Direction = gdBottomTop
      Gradient.EndColor = clWhite
      Gradient.MidColor = 15395562
      Gradient.StartColor = 15395562
      LeftWall.Color = clLightyellow
      Legend.Font.Name = 'Verdana'
      Legend.Shadow.Transparency = 0
      Legend.Visible = False
      RightWall.Color = clLightyellow
      Title.Font.Name = 'Verdana'
      Title.Text.Strings = (
        'TChart')
      BottomAxis.Axis.Color = 4210752
      BottomAxis.Grid.Color = clDarkgray
      BottomAxis.LabelsFormat.Font.Name = 'Verdana'
      BottomAxis.TicksInner.Color = clDarkgray
      BottomAxis.Title.Font.Name = 'Verdana'
      DepthAxis.Axis.Color = 4210752
      DepthAxis.Grid.Color = clDarkgray
      DepthAxis.LabelsFormat.Font.Name = 'Verdana'
      DepthAxis.TicksInner.Color = clDarkgray
      DepthAxis.Title.Font.Name = 'Verdana'
      DepthTopAxis.Axis.Color = 4210752
      DepthTopAxis.Grid.Color = clDarkgray
      DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
      DepthTopAxis.TicksInner.Color = clDarkgray
      DepthTopAxis.Title.Font.Name = 'Verdana'
      LeftAxis.Axis.Color = 4210752
      LeftAxis.Grid.Color = clDarkgray
      LeftAxis.LabelsFormat.Font.Name = 'Verdana'
      LeftAxis.TicksInner.Color = clDarkgray
      LeftAxis.Title.Font.Name = 'Verdana'
      RightAxis.Axis.Color = 4210752
      RightAxis.Grid.Color = clDarkgray
      RightAxis.LabelsFormat.Font.Name = 'Verdana'
      RightAxis.TicksInner.Color = clDarkgray
      RightAxis.Title.Font.Name = 'Verdana'
      Shadow.Color = clWhite
      Shadow.Visible = False
      TopAxis.Axis.Color = 4210752
      TopAxis.Grid.Color = clDarkgray
      TopAxis.LabelsFormat.Font.Name = 'Verdana'
      TopAxis.TicksInner.Color = clDarkgray
      TopAxis.Title.Font.Name = 'Verdana'
      View3D = False
      View3DWalls = False
      BevelOuter = bvNone
      BorderWidth = 1
      Color = clWhite
      TabOrder = 2
      DefaultCanvas = 'TGDIPlusCanvas'
      ColorPaletteIndex = 13
      object Series1: TLineSeries
        Brush.BackColor = clDefault
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
      object Series2: TPointSeries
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
  object Panel2: TPanel
    Left = 373
    Top = 0
    Width = 180
    Height = 348
    Align = alRight
    Caption = 'Panel2'
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object durationmemo: TMemo
      Left = 1
      Top = 1
      Width = 178
      Height = 346
      Align = alRight
      BevelInner = bvNone
      BorderStyle = bsNone
      Lines.Strings = (
        'Memo')
      ScrollBars = ssBoth
      TabOrder = 0
    end
  end
  object DataSource1: TDataSource
    Left = 104
    Top = 160
  end
  object TdbTable1: TFDTable
    Left = 112
    Top = 208
  end
end
