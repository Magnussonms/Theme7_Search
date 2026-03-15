object fshowrawdata: Tfshowrawdata
  Left = 0
  Top = 0
  Caption = 'Pattern Occurrences in Raw T-data'
  ClientHeight = 231
  ClientWidth = 750
  Color = clWindow
  Ctl3D = False
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = BitBtn1Click
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 190
    Width = 750
    Height = 41
    Align = alBottom
    Caption = 'Panel1'
    TabOrder = 0
    Visible = False
    ExplicitWidth = 582
    object BitBtn1: TBitBtn
      Left = 392
      Top = 6
      Width = 75
      Height = 25
      Caption = 'BitBtn1'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
  end
  object ListBox1: TListBox
    Left = 264
    Top = 40
    Width = 121
    Height = 97
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 1
  end
end
