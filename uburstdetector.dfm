object fburstdetector: Tfburstdetector
  Left = 3
  Top = 155
  Caption = 'fburstdetector'
  ClientHeight = 732
  ClientWidth = 1272
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  TextHeight = 13
  object PaintBox1: TPaintBox
    Left = 0
    Top = 0
    Width = 1272
    Height = 137
    Align = alTop
  end
  object Label2: TLabel
    Left = 9
    Top = 200
    Width = 64
    Height = 13
    Caption = 'Max p value='
  end
  object Label3: TLabel
    Left = 592
    Top = 152
    Width = 82
    Height = 13
    Caption = 'Intra-burst mean='
  end
  object Label4: TLabel
    Left = 592
    Top = 200
    Width = 79
    Height = 13
    Caption = 'Extra burst mean'
  end
  object Label5: TLabel
    Left = 592
    Top = 240
    Width = 25
    Height = 13
    Caption = 'Ratio'
  end
  object TLabel
    Left = 600
    Top = 288
    Width = 3
    Height = 13
  end
  object Label6: TLabel
    Left = 592
    Top = 288
    Width = 74
    Height = 13
    Caption = 'minburstlength='
  end
  object Label7: TLabel
    Left = 592
    Top = 328
    Width = 76
    Height = 13
    Caption = 'aveburstlength='
  end
  object Label1: TLabel
    Left = 9
    Top = 247
    Width = 65
    Height = 13
    Caption = 'ID with burst='
  end
  object BitBtn1: TBitBtn
    Left = 24
    Top = 152
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object Edit1: TEdit
    Left = 81
    Top = 247
    Width = 121
    Height = 21
    TabOrder = 1
    Text = 'Edit1'
  end
  object Edit3: TEdit
    Left = 81
    Top = 200
    Width = 121
    Height = 21
    TabOrder = 2
    Text = '0,05'
  end
  object Edit4: TEdit
    Left = 680
    Top = 152
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'Edit4'
  end
  object Edit5: TEdit
    Left = 680
    Top = 200
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'Edit5'
  end
  object Edit6: TEdit
    Left = 680
    Top = 240
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'Edit6'
  end
  object Edit7: TEdit
    Left = 680
    Top = 288
    Width = 121
    Height = 21
    TabOrder = 6
    Text = 'Edit7'
  end
  object Edit8: TEdit
    Left = 680
    Top = 328
    Width = 121
    Height = 21
    TabOrder = 7
    Text = 'Edit8'
  end
  object ListBox1: TListBox
    Left = 944
    Top = 137
    Width = 328
    Height = 259
    Align = alRight
    ItemHeight = 13
    TabOrder = 8
  end
  object Chart1: TChart
    Left = 0
    Top = 579
    Width = 1272
    Height = 153
    BackWall.Brush.Style = bsClear
    Legend.Visible = False
    Title.Text.Strings = (
      'TChart')
    View3D = False
    Align = alBottom
    Color = clWhite
    TabOrder = 9
    ExplicitTop = 583
    ColorPaletteIndex = 0
    object Series1: TBarSeries
      HoverElement = []
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object Chart2: TChart
    Left = 0
    Top = 396
    Width = 1272
    Height = 183
    BackWall.Brush.Style = bsClear
    Legend.Visible = False
    Title.Text.Strings = (
      'TChart')
    View3D = False
    Align = alBottom
    Color = clWhite
    TabOrder = 10
    ExplicitTop = 400
    ColorPaletteIndex = 0
    object Series2: TBarSeries
      HoverElement = []
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
end
