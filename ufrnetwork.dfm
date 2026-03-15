object frnetwork: Tfrnetwork
  Left = 0
  Top = 0
  Width = 822
  Height = 290
  TabOrder = 0
  OnResize = FrameResize
  object ChartBook1: TPageControl
    Left = 17
    Top = 37
    Width = 320
    Height = 210
    ActivePage = TabSheet1
    TabOrder = 0
    OnChange = ChartBook1Change
    object TabSheet1: TTabSheet
      Caption = 'Connections Per Level'
      object chartx1: TChart
        Left = 0
        Top = 0
        Width = 312
        Height = 184
        Legend.Visible = False
        Title.Text.Strings = (
          'Connections Per Level')
        BottomAxis.Title.Caption = 'Level'
        LeftAxis.Title.Caption = 'Percent Connections Added'
        View3D = False
        Align = alClient
        BevelOuter = bvNone
        Color = clWhite
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object BarSeries1: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Terminals Per Level'
      ImageIndex = 1
      object Chartx2: TChart
        Left = 0
        Top = 0
        Width = 312
        Height = 184
        Legend.Visible = False
        Title.Text.Strings = (
          'Terminal Event-Types Per Level')
        BottomAxis.Title.Caption = 'Level'
        LeftAxis.Title.Caption = 'Percent Terminal Event-Types Added'
        View3D = False
        Align = alClient
        BevelOuter = bvNone
        Color = clWhite
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object BarSeries2: TBarSeries
          Marks.OnTop = True
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
    end
  end
  object NetworkPageControl: TPageControl
    Left = 343
    Top = 36
    Width = 346
    Height = 209
    ActivePage = NetworkTabConnectionsByLevel
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clFuchsia
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    TabPosition = tpBottom
    OnChange = NetworkPageControlChange
    object NetworkTabConnectionsByLevel: TTabSheet
      Caption = 'Connections By Level'
      object advSGsaveas1: TStringGrid
        Left = 0
        Top = 0
        Width = 814
        Height = 217
        Align = alClient
        ColCount = 5
        RowCount = 10
        TabOrder = 0
      end
    end
    object NetworkTabConnectionsPerEventType: TTabSheet
      Caption = 'Connections Per Event-Type'
      object advSGsaveas2: TStringGrid
        Left = 0
        Top = 0
        Width = 814
        Height = 217
        Align = alClient
        ColCount = 5
        RowCount = 10
        TabOrder = 0
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 822
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 35
      Top = 12
      Width = 68
      Height = 15
      Caption = 'Up To Level='
    end
    object Label2: TLabel
      Left = 264
      Top = 13
      Width = 75
      Height = 15
      Caption = 'Connections='
    end
    object Label4: TLabel
      Left = 424
      Top = 13
      Width = 58
      Height = 15
      Caption = 'Terminals='
    end
    object Label5: TLabel
      Left = 569
      Top = 14
      Width = 84
      Height = 15
      Caption = '% Event-Types='
    end
    object SpinEdit1: TSpinEdit
      Left = 104
      Top = 9
      Width = 66
      Height = 22
      Hint = 'Select Pattern Max Level'
      MaxValue = 0
      MinValue = 1
      TabOrder = 0
      Value = 1
      OnChange = SpinEdit1Change
    end
    object Edit4: TEdit
      Left = 481
      Top = 10
      Width = 66
      Height = 21
      Hint = 'Number of Event-Types in Patterns'
      ReadOnly = True
      TabOrder = 1
      Text = 'Edit4'
    end
    object Edit5: TEdit
      Left = 655
      Top = 10
      Width = 66
      Height = 21
      Hint = 'Percent of All Event-Types Occurring in Patterns'
      ReadOnly = True
      TabOrder = 2
      Text = ' '
    end
    object connectionsEdit: TEdit
      Left = 337
      Top = 10
      Width = 66
      Height = 21
      Hint = 'Total Number of Connections'
      ReadOnly = True
      TabOrder = 3
      Text = 'connectionsEdit'
    end
  end
end
