object ThemeChartOptions: TThemeChartOptions
  Left = 0
  Top = 0
  Width = 587
  Height = 45
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Padding.Top = 3
  ParentBackground = False
  ParentColor = False
  ParentFont = False
  TabOrder = 0
  object lblSize: TLabel
    Left = 121
    Top = 13
    Width = 34
    Height = 26
    Caption = '&Size'
    FocusControl = trckbrSize
    GlowSize = 5
  end
  object lblLabelSize: TLabel
    Left = 260
    Top = 13
    Width = 72
    Height = 26
    Caption = '&Labels size'
    FocusControl = trckbrLabelSize
    GlowSize = 5
  end
  object splDivider: TSplitter
    Left = 0
    Top = 3
    Width = 587
    Height = 3
    Cursor = crVSplit
    Align = alTop
    Beveled = True
  end
  object chkbxLegend: TCheckBox
    Left = 9
    Top = 14
    Width = 79
    Height = 17
    Caption = 'Lege&nd'
    TabOrder = 0
    OnClick = chkbxLegendClick
  end
  object trckbrSize: TTrackBar
    Left = 150
    Top = 12
    Width = 70
    Height = 22
    Min = 1
    Position = 1
    ShowSelRange = False
    TabOrder = 1
    TickStyle = tsNone
    OnChange = trckbrSizeChange
  end
  object trckbrLabelSize: TTrackBar
    Left = 338
    Top = 12
    Width = 70
    Height = 22
    Max = 20
    Min = 5
    Position = 5
    TabOrder = 2
    TickStyle = tsNone
    OnChange = trckbrLabelSizeChange
  end
end
