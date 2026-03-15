object fbintree22: Tfbintree22
  Left = 0
  Top = 0
  Caption = 'fbintree22'
  ClientHeight = 384
  ClientWidth = 512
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
  object ListBox1: TListBox
    Left = 288
    Top = 0
    Width = 224
    Height = 384
    Align = alRight
    ItemHeight = 13
    TabOrder = 0
  end
  object Button1: TButton
    Left = 64
    Top = 88
    Width = 145
    Height = 25
    Caption = 'Build Integer Tree'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 64
    Top = 168
    Width = 145
    Height = 25
    Caption = 'Build Intpair Tree'
    TabOrder = 2
    OnClick = Button2Click
  end
end
