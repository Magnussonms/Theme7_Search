object fcolorgrid: Tfcolorgrid
  Left = 0
  Top = 0
  Hint = 
    'Click cell to show event-type pair and the number of patterns in' +
    ' which it cooccurs. '#13#10'The color from white (min) to red (max) in' +
    'dicates higher frequency of cooccurrence. '
  Caption = 'Event-Type Cooccurrence In Patterns'
  ClientHeight = 323
  ClientWidth = 614
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  ShowHint = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Chart1: TChart
    Left = 118
    Top = 57
    Width = 279
    Height = 225
    Hint = 'Click Cell To Get Pair Values'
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
    Gradient.Visible = True
    LeftWall.Color = 14745599
    Legend.Font.Name = 'Verdana'
    Legend.Visible = False
    MarginBottom = 0
    MarginLeft = 0
    MarginRight = 0
    MarginTop = 0
    RightWall.Color = 14745599
    SubFoot.Font.Name = 'Verdana'
    SubTitle.Font.Name = 'Verdana'
    Title.Font.Name = 'Verdana'
    Title.Text.Strings = (
      'Cooccurrence in Patterns')
    Title.Visible = False
    OnClickAxis = Chart1ClickAxis
    OnClickSeries = Chart1ClickSeries
    BottomAxis.Axis.Color = 4210752
    BottomAxis.Grid.Color = 11119017
    BottomAxis.LabelsFormat.Font.Name = 'Verdana'
    BottomAxis.TicksInner.Color = 11119017
    BottomAxis.Title.Font.Name = 'Verdana'
    BottomAxis.Visible = False
    DepthAxis.Axis.Color = 4210752
    DepthAxis.Grid.Color = 11119017
    DepthAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthAxis.TicksInner.Color = 11119017
    DepthAxis.Title.Font.Name = 'Verdana'
    DepthTopAxis.Axis.Color = 4210752
    DepthTopAxis.Grid.Color = 11119017
    DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthTopAxis.TicksInner.Color = 11119017
    DepthTopAxis.Title.Font.Name = 'Verdana'
    LeftAxis.Axis.Color = 4210752
    LeftAxis.Grid.Color = 11119017
    LeftAxis.Inverted = True
    LeftAxis.LabelsFormat.Font.Name = 'Verdana'
    LeftAxis.TicksInner.Color = 11119017
    LeftAxis.Title.Font.Name = 'Verdana'
    LeftAxis.Visible = False
    RightAxis.Axis.Color = 4210752
    RightAxis.Grid.Color = 11119017
    RightAxis.LabelsFormat.Font.Name = 'Verdana'
    RightAxis.TicksInner.Color = 11119017
    RightAxis.Title.Font.Name = 'Verdana'
    TopAxis.Axis.Color = 4210752
    TopAxis.Grid.Color = 11119017
    TopAxis.LabelsFormat.Font.Name = 'Verdana'
    TopAxis.TicksInner.Color = 11119017
    TopAxis.Title.Font.Name = 'Verdana'
    View3D = False
    View3DOptions.Zoom = 106
    TabOrder = 0
    PrintMargins = (
      15
      21
      15
      21)
    ColorPaletteIndex = 13
    object Series1: TPointSeries
      HoverElement = []
      Marks.Callout.Length = 0
      StartColor = clRed
      XValues.Name = 'X'
      XValues.Order = loNone
      YValues.Name = 'Y'
      YValues.Order = loNone
      ZValues.Name = 'Z'
      ZValues.Order = loNone
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 614
    Height = 33
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 593
      Top = 8
      Width = 11
      Height = 13
      Caption = '%'
    end
    object Edit3: TEdit
      Left = 487
      Top = 5
      Width = 54
      Height = 21
      Hint = 'Number of Patterns Containing Both Event-Types'
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 0
    end
    object Edit4: TEdit
      Left = 555
      Top = 5
      Width = 34
      Height = 21
      Hint = 'Percentage of Patterns Containing Both Event-Types'
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 1
    end
  end
  object ListBox1: TListBox
    Left = 356
    Top = 72
    Width = 233
    Height = 184
    ItemHeight = 13
    TabOrder = 2
  end
  object Panel2: TPanel
    Left = 0
    Top = 288
    Width = 614
    Height = 35
    Hint = 
      'Click cell to show event-type pair and the number of patterns in' +
      ' which it cooccurs. '#13#10'The color from white (min) to red (max) in' +
      'dicates higher frequency of cooccurrence. '
    Align = alBottom
    TabOrder = 3
    object BitBtn1: TBitBtn
      Left = 38
      Top = 5
      Width = 107
      Height = 25
      Hint = 
        'Show the list of all event-types in the current pattern selectio' +
        'n. '
      Caption = 'Show Event-Types'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 472
      Top = 5
      Width = 75
      Height = 25
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 1
    end
    object BitBtn3: TBitBtn
      Left = 154
      Top = 6
      Width = 111
      Height = 25
      Caption = 'Show Sorted Pairs'
      TabOrder = 2
      OnClick = BitBtn3Click
    end
    object BitBtn4: TBitBtn
      Left = 280
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Show Chart'
      TabOrder = 3
      OnClick = BitBtn4Click
    end
  end
  object ComboBox1: TComboBox
    Left = 8
    Top = 5
    Width = 225
    Height = 21
    Hint = 'Select Event-Type'
    ParentShowHint = False
    ShowHint = True
    Sorted = True
    TabOrder = 4
    TextHint = 'Select Event-Type'
    OnSelect = comboselectionhandler
  end
  object ComboBox2: TComboBox
    Left = 239
    Top = 5
    Width = 226
    Height = 21
    Hint = 'Select Event-Type'
    ParentShowHint = False
    ShowHint = True
    Sorted = True
    TabOrder = 5
    TextHint = 'Select Event-Type'
    OnSelect = comboselectionhandler
  end
  object StringGrid1: TStringGrid
    Left = 16
    Top = 80
    Width = 113
    Height = 120
    ColCount = 4
    FixedCols = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
    TabOrder = 6
    OnSelectCell = StringGrid1SelectCell
    ColWidths = (
      64
      64
      64
      64)
    RowHeights = (
      24
      24
      24
      24
      24)
  end
end
