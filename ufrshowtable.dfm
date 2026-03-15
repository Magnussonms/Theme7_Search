object frshowtable: Tfrshowtable
  Left = 0
  Top = 0
  Width = 233
  Height = 164
  TabOrder = 0
  OnResize = FrameResize
  object DBGrid1: TDBGrid
    Left = 21
    Top = 40
    Width = 180
    Height = 89
    DataSource = DM.WorkSource
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
end
