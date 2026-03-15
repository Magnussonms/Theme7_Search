object frsql: Tfrsql
  Left = 0
  Top = 0
  Width = 374
  Height = 219
  TabOrder = 0
  TabStop = True
  object DBGrid1: TDBGrid
    Left = 24
    Top = 64
    Width = 320
    Height = 120
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnTitleClick = DBGrid1TitleClick
  end
  object DataSource1: TDataSource
    Left = 16
    Top = 16
  end
end
