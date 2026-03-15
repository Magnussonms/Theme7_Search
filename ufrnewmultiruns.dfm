object frnewmultiruns: Tfrnewmultiruns
  Left = 0
  Top = 0
  Width = 664
  Height = 252
  Color = clWindow
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  Visible = False
  OnResize = FrameResize
  object ChartBook1: TPageControl
    Left = 3
    Top = 3
    Width = 622
    Height = 193
    ActivePage = TabSheet1
    HotTrack = True
    TabOrder = 0
    OnResize = ChartBook1Resize
    object TabSheet1: TTabSheet
      Caption = 'Real vs Random Counts'
      object Chart1: TChart
        Left = 16
        Top = -4
        Width = 481
        Height = 168
        BackWall.Brush.Style = bsClear
        Title.Text.Strings = (
          'TChart')
        DepthAxis.Automatic = False
        DepthAxis.AutomaticMaximum = False
        DepthAxis.AutomaticMinimum = False
        DepthAxis.Maximum = 1.400000000000001000
        DepthAxis.Minimum = 0.400000000000000400
        DepthTopAxis.Automatic = False
        DepthTopAxis.AutomaticMaximum = False
        DepthTopAxis.AutomaticMinimum = False
        DepthTopAxis.Maximum = 1.400000000000001000
        DepthTopAxis.Minimum = 0.400000000000000400
        RightAxis.Automatic = False
        RightAxis.AutomaticMaximum = False
        RightAxis.AutomaticMinimum = False
        View3D = False
        BevelOuter = bvNone
        Color = clWhite
        TabOrder = 0
        OnDblClick = DBChart2DblClick
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series5: TBarSeries
          Marks.Visible = False
          Marks.Callout.Length = 0
          Marks.OnTop = True
          SeriesColor = clGreen
          Title = 'Real'
          Shadow.Color = 8487297
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series6: TBarSeries
          Marks.Visible = False
          Marks.Callout.Length = 8
          Marks.OnTop = True
          SeriesColor = clBlue
          Title = 'Shuffling'
          Shadow.Color = 8684676
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series7: TBarSeries
          Marks.Visible = False
          Marks.Callout.Length = 8
          Marks.OnTop = True
          SeriesColor = clRed
          Title = 'Rotation'
          Shadow.Color = 8618883
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series3: TLineSeries
          SeriesColor = clBlue
          Title = 'Shuffling + std'
          Brush.BackColor = clDefault
          LinePen.Width = 3
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series9: TLineSeries
          SeriesColor = clRed
          Title = 'Rotation + Std'
          Brush.BackColor = clDefault
          LinePen.Width = 3
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Deviations from Random'
      ImageIndex = 1
      object Chart2: TChart
        Left = 144
        Top = 22
        Width = 281
        Height = 137
        BackWall.Brush.Style = bsClear
        Title.Text.Strings = (
          'TChart')
        View3D = False
        View3DWalls = False
        Color = clWhite
        TabOrder = 0
        OnDblClick = DBChart2DblClick
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series2: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          SeriesColor = clBlue
          Title = 'Suffling'
          Shadow.Color = 8487297
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series4: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          SeriesColor = clRed
          Title = 'Rotation'
          Shadow.Color = 8553090
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Probability of Deviation'
      ImageIndex = 2
      TabVisible = False
      object Chart3: TChart
        Left = 48
        Top = 30
        Width = 281
        Height = 113
        BackWall.Brush.Style = bsClear
        Title.Text.Strings = (
          'TChart')
        View3D = False
        View3DWalls = False
        Color = clWhite
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series1: TBarSeries
          Marks.OnTop = True
          SeriesColor = clBlue
          Title = 'Shuffling'
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series8: TBarSeries
          Marks.OnTop = True
          SeriesColor = clRed
          Title = 'Rotation'
          Shadow.Color = 8487297
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Relative Frequencies'
      ImageIndex = 3
      object Chart4: TChart
        Left = 113
        Top = 3
        Width = 369
        Height = 161
        BackWall.Brush.Style = bsClear
        Title.Text.Strings = (
          'Random Data Count as % of Real Count ')
        LeftAxis.Automatic = False
        LeftAxis.AutomaticMinimum = False
        LeftAxis.ExactDateTime = False
        LeftAxis.Title.Caption = '(Random Mean / Real ) * 100'
        View3D = False
        View3DWalls = False
        Color = clWhite
        TabOrder = 0
        OnDblClick = DBChart2DblClick
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object BarSeries1: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          SeriesColor = clBlue
          Title = 'Shuffling %'
          Emboss.Color = 8816262
          Shadow.Color = 8882055
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object BarSeries2: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          SeriesColor = clRed
          Title = 'Rotation %'
          Emboss.Color = 8947848
          Shadow.Color = 8947848
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
    end
    object EventTypes: TTabSheet
      Caption = 'EventTypes'
      ImageIndex = 4
      object DBChart1: TDBChart
        Left = 3
        Top = 3
        Width = 289
        Height = 164
        BackWall.Brush.Gradient.Direction = gdBottomTop
        BackWall.Brush.Gradient.EndColor = clWhite
        BackWall.Brush.Gradient.StartColor = 15395562
        BackWall.Brush.Gradient.Visible = True
        BackWall.Transparent = False
        Foot.Font.Name = 'Verdana'
        Gradient.Direction = gdBottomTop
        Gradient.EndColor = clWhite
        Gradient.MidColor = 15395562
        Gradient.StartColor = 15395562
        LeftWall.Color = clLightyellow
        RightWall.Color = clLightyellow
        SubFoot.Font.Name = 'Verdana'
        SubTitle.Font.Name = 'Verdana'
        Title.Font.Name = 'Verdana'
        Title.Text.Strings = (
          'Random vs Real for EventTypes')
        OnClickSeries = DBChart1ClickSeries
        BottomAxis.Automatic = False
        BottomAxis.AutomaticMinimum = False
        BottomAxis.Axis.Color = 4210752
        BottomAxis.ExactDateTime = False
        BottomAxis.Grid.Color = clDarkgray
        BottomAxis.Increment = 1.000000000000000000
        BottomAxis.Minimum = 1.000000000000000000
        BottomAxis.MinimumOffset = 1
        BottomAxis.TicksInner.Color = clDarkgray
        BottomAxis.Title.Caption = 'ID of EventType'
        BottomAxis.Title.Font.Name = 'Verdana'
        DepthAxis.Axis.Color = 4210752
        DepthAxis.Grid.Color = clDarkgray
        DepthAxis.TicksInner.Color = clDarkgray
        DepthAxis.Title.Font.Name = 'Verdana'
        DepthTopAxis.Axis.Color = 4210752
        DepthTopAxis.Grid.Color = clDarkgray
        DepthTopAxis.TicksInner.Color = clDarkgray
        DepthTopAxis.Title.Font.Name = 'Verdana'
        LeftAxis.Axis.Color = 4210752
        LeftAxis.Grid.Color = clDarkgray
        LeftAxis.MinimumRound = True
        LeftAxis.TicksInner.Color = clDarkgray
        LeftAxis.Title.Caption = 'N CIs with EventType as Left or Right'
        LeftAxis.Title.Font.Name = 'Verdana'
        Legend.Font.Name = 'Verdana'
        RightAxis.Axis.Color = 4210752
        RightAxis.Grid.Color = clDarkgray
        RightAxis.TicksInner.Color = clDarkgray
        RightAxis.Title.Font.Name = 'Verdana'
        Shadow.Visible = False
        TopAxis.Axis.Color = 4210752
        TopAxis.Grid.Color = clDarkgray
        TopAxis.TicksInner.Color = clDarkgray
        TopAxis.Title.Font.Name = 'Verdana'
        View3D = False
        View3DWalls = False
        Color = clWhite
        TabOrder = 0
        OnDblClick = DBChart2DblClick
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series13: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          SeriesColor = clGreen
          Title = 'Real'
          BarWidthPercent = 10
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series14: TLineSeries
          Marks.Callout.Length = 20
          SeriesColor = clBlue
          Title = 'Suffle Mean'
          Brush.BackColor = clDefault
          Pointer.Brush.Gradient.EndColor = clBlue
          Pointer.Gradient.EndColor = clBlue
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series15: TLineSeries
          Marks.Callout.Length = 20
          SeriesColor = clRed
          Title = 'Rotation Mean'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object ListBox1: TListBox
        Left = 372
        Top = 0
        Width = 242
        Height = 167
        Align = alRight
        ItemHeight = 13
        TabOrder = 1
      end
    end
    object TabSheet5: TTabSheet
      Caption = 'ET Relative'
      ImageIndex = 5
      OnShow = TabSheet5Show
      object ListBox2: TListBox
        Left = 372
        Top = 0
        Width = 242
        Height = 167
        Align = alRight
        ItemHeight = 13
        TabOrder = 0
      end
      object DBChart2: TDBChart
        Left = 42
        Top = 0
        Width = 289
        Height = 164
        BackWall.Brush.Gradient.Direction = gdBottomTop
        BackWall.Brush.Gradient.EndColor = clWhite
        BackWall.Brush.Gradient.StartColor = 15395562
        BackWall.Brush.Gradient.Visible = True
        BackWall.Transparent = False
        Foot.Font.Name = 'Verdana'
        Gradient.Direction = gdBottomTop
        Gradient.EndColor = clWhite
        Gradient.MidColor = 15395562
        Gradient.StartColor = 15395562
        LeftWall.Color = clLightyellow
        RightWall.Color = clLightyellow
        SubFoot.Font.Name = 'Verdana'
        SubTitle.Font.Name = 'Verdana'
        Title.Font.Name = 'Verdana'
        Title.Text.Strings = (
          'N CIs with EventType as Left or Right Divided By N( EventType ) ')
        OnClickSeries = DBChart2ClickSeries
        BottomAxis.Automatic = False
        BottomAxis.AutomaticMinimum = False
        BottomAxis.Axis.Color = 4210752
        BottomAxis.ExactDateTime = False
        BottomAxis.Grid.Color = clDarkgray
        BottomAxis.Increment = 1.000000000000000000
        BottomAxis.MinimumOffset = 1
        BottomAxis.TicksInner.Color = clDarkgray
        BottomAxis.Title.Caption = 'ID of EventType '
        BottomAxis.Title.Font.Name = 'Verdana'
        DepthAxis.Axis.Color = 4210752
        DepthAxis.Grid.Color = clDarkgray
        DepthAxis.TicksInner.Color = clDarkgray
        DepthAxis.Title.Font.Name = 'Verdana'
        DepthTopAxis.Axis.Color = 4210752
        DepthTopAxis.Grid.Color = clDarkgray
        DepthTopAxis.TicksInner.Color = clDarkgray
        DepthTopAxis.Title.Font.Name = 'Verdana'
        LeftAxis.Automatic = False
        LeftAxis.AutomaticMinimum = False
        LeftAxis.Axis.Color = 4210752
        LeftAxis.Grid.Color = clDarkgray
        LeftAxis.TicksInner.Color = clDarkgray
        LeftAxis.Title.Caption = 'N CIs with ID as Left or Right Divided By N( ID )'
        LeftAxis.Title.Font.Name = 'Verdana'
        Legend.Font.Name = 'Verdana'
        Legend.Visible = False
        RightAxis.Axis.Color = 4210752
        RightAxis.Grid.Color = clDarkgray
        RightAxis.TicksInner.Color = clDarkgray
        RightAxis.Title.Font.Name = 'Verdana'
        Shadow.Color = clWhite
        Shadow.Visible = False
        TopAxis.Axis.Color = 4210752
        TopAxis.Grid.Color = clDarkgray
        TopAxis.TicksInner.Color = clDarkgray
        TopAxis.Title.Font.Name = 'Verdana'
        View3D = False
        View3DWalls = False
        Color = clWhite
        TabOrder = 1
        OnDblClick = DBChart2DblClick
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object BarSeries3: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          SeriesColor = clGreen
          Title = 'Real'
          BarWidthPercent = 10
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 211
    Width = 664
    Height = 41
    Align = alBottom
    TabOrder = 1
    OnClick = Panel1Click
    object btLengths: TBitBtn
      Left = 49
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Lengths'
      TabOrder = 0
      OnClick = btLengthsClick
    end
    object btLevels: TBitBtn
      Left = 145
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Levels'
      TabOrder = 1
      OnClick = btLevelsClick
    end
    object btOccurrence: TBitBtn
      Left = 241
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Occurrence'
      TabOrder = 2
      OnClick = btOccurrenceClick
    end
    object ShufflingCheck: TCheckBox
      Left = 473
      Top = 12
      Width = 65
      Height = 17
      Caption = 'Shuffling'
      TabOrder = 3
      Visible = False
    end
    object RotationCheck: TCheckBox
      Left = 544
      Top = 12
      Width = 89
      Height = 17
      Caption = 'RotationCheck'
      TabOrder = 4
      Visible = False
    end
    object btMarks: TBitBtn
      Left = 352
      Top = 8
      Width = 75
      Height = 25
      Hint = 'Show/Hide Bar Values '
      Caption = 'Marks'
      TabOrder = 5
      OnClick = btMarksClick
    end
  end
end
