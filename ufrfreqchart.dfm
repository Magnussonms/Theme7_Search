object frfreqchart: Tfrfreqchart
  Left = 0
  Top = 0
  Width = 481
  Height = 342
  Color = clWhite
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  OnResize = FrameResize
  object DBChart1: TDBChart
    Left = 22
    Top = 33
    Width = 204
    Height = 152
    BackWall.Brush.Style = bsClear
    Title.Text.Strings = (
      'TDBChart')
    OnClickSeries = DBChart1ClickSeries
    Legend.Title.Visible = False
    Legend.Visible = False
    View3D = False
    Color = clWhite
    TabOrder = 0
    ColorPaletteIndex = 0
    object Series1: TBarSeries
      HoverElement = []
      Marks.Shadow.Color = 8553090
      Marks.Visible = False
      Title = 'Blabla'
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
    object Series2: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      DataSources = (
        'Series1')
      object TeeFunction1: TAverageTeeFunction
      end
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
      DataSources = (
        'Series1')
      object TeeFunction2: TMedianTeeFunction
      end
    end
    object Series4: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      DataSources = (
        'Series1')
      object TeeFunction3: TModeTeeFunction
      end
    end
    object Series5: TLineSeries
      HoverElement = [heCurrent]
      SeriesColor = clBlue
      Brush.BackColor = clDefault
      Pointer.Brush.Gradient.EndColor = clBlue
      Pointer.Gradient.EndColor = clBlue
      Pointer.HorizSize = 1
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.VertSize = 3
      Pointer.Visible = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series6: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.Brush.Gradient.EndColor = clGray
      Pointer.Gradient.EndColor = clGray
      Pointer.HorizSize = 2
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 309
    Width = 481
    Height = 33
    Align = alBottom
    ParentBackground = False
    TabOrder = 1
    object CheckBox2: TCheckBox
      Left = 307
      Top = 8
      Width = 174
      Height = 17
      Caption = 'Show Event-Type Names'
      Checked = True
      State = cbChecked
      TabOrder = 0
      OnClick = CheckBox2Click
    end
    object checkaverage: TCheckBox
      Left = 22
      Top = 9
      Width = 75
      Height = 17
      Caption = 'Average'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = FrameResize
    end
    object checkmedian: TCheckBox
      Left = 112
      Top = 9
      Width = 65
      Height = 17
      Caption = 'Median'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = FrameResize
    end
    object checkmode: TCheckBox
      Left = 194
      Top = 8
      Width = 63
      Height = 17
      Caption = 'Mode'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = FrameResize
    end
  end
  object ListBox1: TListBox
    Left = 360
    Top = 0
    Width = 121
    Height = 309
    Align = alRight
    ItemHeight = 30
    TabOrder = 2
  end
end
