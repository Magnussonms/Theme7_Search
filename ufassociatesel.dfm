object fassociatesel: Tfassociatesel
  Left = 0
  Top = 0
  Caption = 'Select By Associates'
  ClientHeight = 264
  ClientWidth = 727
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object ListBox1: TListBox
    Left = 0
    Top = 41
    Width = 241
    Height = 223
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alLeft
    ItemHeight = 17
    Sorted = True
    TabOrder = 0
    OnClick = ListBox1Click
    ExplicitTop = 0
    ExplicitHeight = 264
  end
  object ListBox2: TListBox
    Left = 241
    Top = 41
    Width = 240
    Height = 223
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alLeft
    ItemHeight = 17
    Sorted = True
    TabOrder = 1
    OnClick = ListBox1Click
    ExplicitLeft = 233
    ExplicitTop = 0
    ExplicitHeight = 264
  end
  object ListBox3: TListBox
    Left = 481
    Top = 41
    Width = 246
    Height = 223
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alClient
    ItemHeight = 17
    Sorted = True
    TabOrder = 2
    OnClick = ListBox1Click
    ExplicitLeft = 249
    ExplicitTop = 0
    ExplicitWidth = 240
    ExplicitHeight = 264
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 727
    Height = 41
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 65
      Top = 12
      Width = 82
      Height = 17
      Caption = 'Positive Only '
    end
    object Label2: TLabel
      Left = 282
      Top = 12
      Width = 85
      Height = 17
      Caption = 'Negative Only'
    end
    object Label3: TLabel
      Left = 500
      Top = 12
      Width = 130
      Height = 17
      Caption = 'Positive and Negative'
    end
  end
end
