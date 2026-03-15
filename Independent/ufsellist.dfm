object fsellist: Tfsellist
  Left = 0
  Top = 0
  Caption = 'Select Class'
  ClientHeight = 279
  ClientWidth = 235
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ListBox1: TListBox
    Left = 0
    Top = 0
    Width = 235
    Height = 245
    Align = alClient
    ItemHeight = 13
    TabOrder = 0
    ExplicitTop = -1
    ExplicitWidth = 169
    ExplicitHeight = 168
  end
  object Panel1: TPanel
    Left = 0
    Top = 245
    Width = 235
    Height = 34
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 168
    ExplicitWidth = 272
    object Button1: TButton
      Left = 123
      Top = 5
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object Button2: TButton
      Left = 43
      Top = 5
      Width = 75
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
