object findepsasexons: Tfindepsasexons
  Left = 0
  Top = 0
  Caption = 'findepsasexons'
  ClientHeight = 393
  ClientWidth = 574
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 13
  object Chart1: TChart
    Left = 88
    Top = 88
    Width = 400
    Height = 250
    Legend.Visible = False
    Title.Text.Strings = (
      'TChart')
    View3D = False
    Color = clWhite
    TabOrder = 0
    ColorPaletteIndex = 0
    object Series1: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
end
