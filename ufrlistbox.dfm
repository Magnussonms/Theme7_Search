object frlistbox: Tfrlistbox
  Left = 0
  Top = 0
  Width = 362
  Height = 311
  TabOrder = 0
  OnResize = FrameResize
  object DBGrid1: TDBGrid
    Left = 16
    Top = 56
    Width = 209
    Height = 169
    DataSource = dm.WorkSource
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
end
