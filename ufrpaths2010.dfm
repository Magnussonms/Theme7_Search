object frpaths2010: Tfrpaths2010
  Left = 0
  Top = 0
  Width = 670
  Height = 323
  Color = clWindow
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  Visible = False
  OnResize = FrameResize
  object Panel1: TPanel
    Left = 0
    Top = 282
    Width = 670
    Height = 41
    Align = alBottom
    TabOrder = 0
    object Pathlen: TLabel
      Left = 554
      Top = 12
      Width = 36
      Height = 13
      Caption = 'Pathlen'
    end
    object CheckBox1: TCheckBox
      Left = 136
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Path Labels'
      Checked = True
      State = cbChecked
      TabOrder = 0
      OnClick = CheckBox1Click
    end
    object CheckBox2: TCheckBox
      Left = 16
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Grid Labels'
      TabOrder = 1
      OnClick = CheckBox2Click
    end
    object CheckBox4: TCheckBox
      Left = 248
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Start Points'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = CheckBox4Click
    end
    object CheckBox6: TCheckBox
      Left = 354
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Stop Points'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = CheckBox6Click
    end
  end
  object chart1: TChart
    Left = 0
    Top = 0
    Width = 670
    Height = 282
    Legend.Visible = False
    Title.Text.Strings = (
      '')
    BottomAxis.Labels = False
    BottomAxis.LabelsFormat.Visible = False
    LeftAxis.ExactDateTime = False
    LeftAxis.Labels = False
    LeftAxis.LabelsFormat.Visible = False
    View3D = False
    View3DWalls = False
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    ColorPaletteIndex = 13
    object Series1: TPointSeries
      HoverElement = [heCurrent]
      Marks.BackColor = clYellow
      Marks.Color = clYellow
      ClickableLine = False
      Pointer.Brush.Color = clYellow
      Pointer.HorizSize = 3
      Pointer.InflateMargins = True
      Pointer.Style = psCircle
      Pointer.VertSize = 3
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series2: TPointSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 8
      ClickableLine = False
      Pointer.HorizSize = 8
      Pointer.InflateMargins = True
      Pointer.Style = psCircle
      Pointer.VertSize = 8
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series3: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series4: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.HorizSize = 8
      Pointer.InflateMargins = True
      Pointer.Style = psTriangle
      Pointer.VertSize = 8
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series5: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.HorizSize = 8
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.VertSize = 8
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series6: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.HorizSize = 8
      Pointer.InflateMargins = True
      Pointer.Style = psTriangle
      Pointer.VertSize = 8
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
end
