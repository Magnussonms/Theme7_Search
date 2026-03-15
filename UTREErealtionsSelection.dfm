object ftreerelationsselection: Tftreerelationsselection
  Left = 0
  Top = 0
  Caption = 'Tree Relation Selection'
  ClientHeight = 164
  ClientWidth = 361
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object BitBtn1: TBitBtn
    Left = 242
    Top = 119
    Width = 75
    Height = 25
    DoubleBuffered = True
    Kind = bkOK
    ParentDoubleBuffered = False
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object RadioGroup1: TRadioGroup
    Left = 24
    Top = 18
    Width = 142
    Height = 81
    Margins.Left = 2
    Margins.Top = 2
    Margins.Right = 2
    Margins.Bottom = 2
    Caption = 'RadioGroup1'
    TabOrder = 1
  end
end
