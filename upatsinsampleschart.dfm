object fpatsinsampleschart: Tfpatsinsampleschart
  Left = 0
  Top = 0
  Width = 451
  Height = 391
  TabOrder = 0
  TabStop = True
  Visible = False
  OnResize = FrameResize
  object SplitterLeft: TSplitter
    Left = 121
    Top = 0
    Width = 9
    Height = 360
    Color = clBtnFace
    ParentColor = False
    Visible = False
  end
  object SplitterRight: TSplitter
    Left = 322
    Top = 0
    Width = 8
    Height = 360
    Align = alRight
    Color = clBtnFace
    ParentColor = False
    Visible = False
  end
  object ListBoxLeft: TListBox
    Left = 0
    Top = 0
    Width = 121
    Height = 360
    Align = alLeft
    ItemHeight = 13
    TabOrder = 0
    Visible = False
  end
  object ListBoxRight: TListBox
    Left = 330
    Top = 0
    Width = 121
    Height = 360
    Align = alRight
    ItemHeight = 13
    TabOrder = 1
    Visible = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 360
    Width = 451
    Height = 31
    Align = alBottom
    TabOrder = 2
    object SpeedButton1: TSpeedButton
      Left = 16
      Top = 5
      Width = 41
      Height = 22
      Hint = 'Show Positive Associate List'
      Caption = '+'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      OnClick = SpeedButton1Click
    end
    object SpeedButton3: TSpeedButton
      Left = 152
      Top = 5
      Width = 25
      Height = 22
      Caption = '?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = SpeedButton3Click
    end
    object SpeedButton4: TSpeedButton
      Left = 192
      Top = 5
      Width = 47
      Height = 22
      Caption = 'H_Grid'
      OnClick = SpeedButton4Click
    end
    object SpeedButton5: TSpeedButton
      Left = 240
      Top = 5
      Width = 41
      Height = 22
      Caption = 'V_Grid'
      OnClick = SpeedButton5Click
    end
    object SpeedButton6: TSpeedButton
      Left = 368
      Top = 5
      Width = 23
      Height = 22
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA05027954B25
        944A24944A24944A24944A24944A24944A24944A24944A24944A24944A24944A
        24964C25A15127FF00FFAB4E21FEF4E9FEF0E0FEECD7FEE8CFFEE4C7FEE1C1FE
        DEBBFEDDB8FEDDB8FEDDB8FEDDB8FEDDB8FEDDB8914923FF00FFAB4E21FEF8F2
        4571FA4571FA4571FAFEE9D2A23F08A23F08A23F08FEDDB8059ACD059ACD059A
        CDFEDDB88F4823FF00FFAB4E21FEFCF94571FA4571FA4571FAFEEEDCA23F08A2
        3F08A23F08FEE0BE059ACD059ACD059ACDFEDDB88F4823FF00FFAB4E21FEFEFE
        4571FA4571FA4571FAFEF3E7A23F08A23F08A23F08FEE3C6059ACD059ACD059A
        CDFEDDB88F4823FF00FFAB4E21FEFEFEFEFEFEFEFDFCFEFBF7FEF7F0FEF4E8FE
        F0E1FEECD7FEE8D0FEE4C8FEE1C0FEDEBBFEDDB88F4823FF00FFAB4E21FEFEFE
        CC9A99CC9A99CC9A99FEFCF9E27E03E27E03E27E03FEEDDA029A03029A03029A
        03FEDFBD8F4823FF00FFAB4E21FEFEFECC9A99CC9A99CC9A99FEFEFEE27E03E2
        7E03E27E03FEF2E5029A03029A03029A03FEE2C48F4823FF00FFAB4E21FEFEFE
        CC9A99CC9A99CC9A99FEFEFEE27E03E27E03E27E03FEF7EE029A03029A03029A
        03FEE7CD8E4722FF00FFAB4E21E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4
        E4E4E4E4E4E4E4E4E4E2E1E4E0DCE4DED6E4DACF944D29FF00FFAE5C27AE6122
        AD5F20AD5F20AD5F20AD5F20AD5F20AD5F20AD5F21AF6225AE6122AF6225AC60
        24AA61288F4823FF00FFAE5C27EE9733EE9733EE9733EE9733EE9733EE9733EE
        9733EE9733EE9733EE9733EE9733EE9733EE9733B95D19FF00FFFF00FFCB731A
        CC731ACC731ACC731ACC731ACC731ACC731ACC741ACD751BCC7318CD751BCA72
        1AC8721EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      OnClick = SpeedButton6Click
    end
  end
  object Chart1: TChart
    Left = 24
    Top = 72
    Width = 400
    Height = 250
    Legend.Visible = False
    Title.Text.Strings = (
      'TChart')
    View3D = False
    TabOrder = 3
    ColorPaletteIndex = 0
    object Series1: TPointSeries
      HoverElement = [heCurrent]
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
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series3: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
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
    end
    object Series5: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series6: TPointSeries
      HoverElement = [heCurrent]
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series7: TLineSeries
      HoverElement = [heCurrent]
      Marks.Callout.Length = 0
      Brush.BackColor = clDefault
      ClickableLine = False
      Dark3D = False
      Pointer.HorizSize = 2
      Pointer.InflateMargins = True
      Pointer.Pen.Visible = False
      Pointer.Style = psRectangle
      Pointer.VertSize = 6
      Pointer.Visible = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series8: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series9: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.HorizSize = 2
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.VertSize = 2
      Pointer.Visible = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
end
