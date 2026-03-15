object frtdbrdt: Tfrtdbrdt
  Left = 0
  Top = 0
  Width = 391
  Height = 211
  TabOrder = 0
  Visible = False
  OnResize = FrameResize
  object DBGrid1: TDBGrid
    Left = 24
    Top = 24
    Width = 320
    Height = 120
    DataSource = DataSource1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 186
    Width = 391
    Height = 25
    DataSource = DataSource1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alBottom
    Kind = dbnHorizontal
    TabOrder = 1
  end
  object DataSource1: TDataSource
    Left = 120
    Top = 72
  end
end
