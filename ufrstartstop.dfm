object frstartstop: Tfrstartstop
  Left = 0
  Top = 0
  Width = 223
  Height = 154
  Color = clLime
  ParentBackground = False
  ParentColor = False
  TabOrder = 0
  object DBGrid1: TDBGrid
    Left = 3
    Top = 16
    Width = 320
    Height = 120
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object DataSource1: TDataSource
    Left = 32
    Top = 16
  end
end
