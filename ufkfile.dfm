object fkfile: Tfkfile
  Left = 0
  Top = 0
  Caption = 'T-Background Selection'
  ClientHeight = 295
  ClientWidth = 534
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
    Left = 343
    Top = 112
    Width = 168
    Height = 25
    Caption = 'Eventtype duration series'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 343
    Top = 184
    Width = 168
    Height = 25
    Caption = 'T-Background States'
    TabOrder = 1
    OnClick = BitBtn2Click
  end
  object ComboBox1: TComboBox
    Left = 344
    Top = 64
    Width = 145
    Height = 21
    TabOrder = 2
    Text = 'Select b-e State'
  end
  object MyDBNavigator1: TMyDBNavigator
    Left = 48
    Top = 136
    Width = 240
    Height = 25
    DataSource = DM.kdatasource
    TabOrder = 3
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 0
    Width = 121
    Height = 295
    Align = alLeft
    DataSource = DM.kdatasource
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
end
