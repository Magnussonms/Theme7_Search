object fdiastringselection: Tfdiastringselection
  Left = 227
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Select Event-Type'
  ClientHeight = 635
  ClientWidth = 510
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object ListBox1: TListBox
    Left = 0
    Top = 0
    Width = 510
    Height = 593
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alClient
    TabOrder = 0
    OnClick = ListBox1Click
    OnDblClick = ListBox1DblClick
    ExplicitHeight = 585
  end
  object Panel1: TPanel
    Left = 0
    Top = 593
    Width = 510
    Height = 42
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alBottom
    TabOrder = 1
    object OKBtn: TButton
      Left = 281
      Top = 9
      Width = 75
      Height = 25
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 0
    end
    object Button1: TButton
      Left = 400
      Top = 9
      Width = 75
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
