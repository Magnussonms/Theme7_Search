object frcounttables: Tfrcounttables
  Left = 0
  Top = 0
  Width = 522
  Height = 237
  Color = clBtnFace
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  Visible = False
  OnResize = FrameResize
  object PageControl1: TPageControl
    Left = 6
    Top = 24
    Width = 513
    Height = 193
    ActivePage = TabSheet2
    MultiLine = True
    TabOrder = 0
    TabPosition = tpRight
    object TabSheet1: TTabSheet
      Caption = 'Raw Data'
      object PageControl2: TPageControl
        Left = 0
        Top = 0
        Width = 437
        Height = 185
        ActivePage = TabSheet3
        Align = alClient
        TabOrder = 0
        TabPosition = tpBottom
        OnChange = PageControl2Change
        object TabSheet3: TTabSheet
          Caption = 'Event-Types'
          object DBGrid1: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
        object TabSheet4: TTabSheet
          Caption = 'Items in Diff ETs'
          ImageIndex = 1
          object DBGrid2: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            DataSource = dm.itemrawdifftablesource
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
        object TabSheet5: TTabSheet
          Caption = 'Items in ET Occcs'
          ImageIndex = 2
          object DBGrid3: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            DataSource = dm.itemrawoccstablesource
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Patterns'
      ImageIndex = 1
      object PageControl3: TPageControl
        Left = 0
        Top = 0
        Width = 437
        Height = 185
        ActivePage = TabSheet9
        Align = alClient
        TabOrder = 0
        TabPosition = tpBottom
        OnChange = PageControl3Change
        object TabSheet6: TTabSheet
          Caption = 'ETs in Diff Patterns'
          object DBGrid4: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
        object TabSheet7: TTabSheet
          Caption = 'ETs in Pattern Occs'
          ImageIndex = 1
          object DBGrid5: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
        object TabSheet8: TTabSheet
          Caption = 'Items in Diff Patterns'
          ImageIndex = 2
          object DBGrid6: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
        object TabSheet9: TTabSheet
          Caption = 'Items in Pattern Occs'
          ImageIndex = 3
          object DBGrid7: TDBGrid
            Left = 0
            Top = 0
            Width = 429
            Height = 142
            Align = alClient
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -21
            TitleFont.Name = 'Segoe UI'
            TitleFont.Style = []
          end
        end
      end
    end
  end
end
