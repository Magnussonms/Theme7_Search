object frgridbook: Tfrgridbook
  Left = 0
  Top = 0
  Width = 449
  Height = 289
  Align = alClient
  Color = clBtnFace
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  OnResize = FrameResize
  object RichEdit1: TRichEdit
    Left = 0
    Top = 0
    Width = 449
    Height = 81
    Align = alTop
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    Lines.Strings = (
      'RichEdit1')
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 0
  end
  object PageControl: TPageControl
    Left = 0
    Top = 87
    Width = 448
    Height = 193
    ActivePage = TabSheet5
    PopupMenu = PopupMenu1
    TabOrder = 1
    TabPosition = tpBottom
    object TabSheet1: TTabSheet
      Caption = 'Critical Interval Parameters'
      PopupMenu = PopupMenu1
      object adv1: TStringGrid
        Left = 0
        Top = 0
        Width = 440
        Height = 150
        Align = alClient
        ColCount = 100
        FixedColor = clBtnFace
        RowCount = 100
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        TabOrder = 0
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Times'
      ImageIndex = 1
      object adv2: TStringGrid
        Left = 0
        Top = 0
        Width = 440
        Height = 150
        Align = alClient
        FixedColor = clBtnFace
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        TabOrder = 0
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Intervals'
      ImageIndex = 2
      PopupMenu = PopupMenu1
      object adv3: TStringGrid
        Left = 0
        Top = 0
        Width = 440
        Height = 150
        Align = alClient
        FixedColor = clBtnFace
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        TabOrder = 0
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Interval Statistics'
      ImageIndex = 3
      object adv4: TStringGrid
        Left = 0
        Top = 0
        Width = 440
        Height = 150
        Align = alClient
        FixedColor = clBtnFace
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        TabOrder = 0
      end
    end
    object TabSheet5: TTabSheet
      Caption = 'TabSheet5'
      ImageIndex = 4
      PopupMenu = PopupMenu1
      OnShow = TabSheet5Show
      object DBChart1: TDBChart
        Left = 0
        Top = 0
        Width = 440
        Height = 150
        View3D = False
        View3DWalls = False
        Align = alClient
        Color = clWhite
        TabOrder = 0
        ColorPaletteIndex = 13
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
      end
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 328
    Top = 120
    object CopyToClipboard1: TMenuItem
      Caption = 'Copy To Clipboard'
      Visible = False
      OnClick = CopyToClipboard1Click
    end
    object SaveToFile1: TMenuItem
      Caption = 'Save To File'
      OnClick = SaveToFile1Click
    end
  end
end
