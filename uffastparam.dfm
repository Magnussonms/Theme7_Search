object ffastaparam: Tffastaparam
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Fasta Transformation Parameters'
  ClientHeight = 174
  ClientWidth = 242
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
  object Label1: TLabel
    Left = 16
    Top = 32
    Width = 64
    Height = 13
    Caption = 'Start Position'
  end
  object Label2: TLabel
    Left = 16
    Top = 80
    Width = 62
    Height = 13
    Caption = 'Stop Position'
  end
  object Edit1: TEdit
    Left = 88
    Top = 29
    Width = 121
    Height = 21
    TabOrder = 0
    Text = '1'
  end
  object Edit2: TEdit
    Left = 88
    Top = 77
    Width = 121
    Height = 21
    TabOrder = 1
    Text = '9999999999'
  end
  object Button1: TButton
    Left = 16
    Top = 136
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 134
    Top = 136
    Width = 75
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 3
    OnClick = Button2Click
  end
end
