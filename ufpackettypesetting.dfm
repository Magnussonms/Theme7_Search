object fpackettypesetting: Tfpackettypesetting
  Left = 227
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Set Packet Search Parameters'
  ClientHeight = 406
  ClientWidth = 545
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 30
    Top = 305
    Width = 103
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Significance level:'
  end
  object Label2: TLabel
    Left = 30
    Top = 345
    Width = 52
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'MinOccs:'
  end
  object Label3: TLabel
    Left = 295
    Top = 305
    Width = 97
    Height = 16
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'MagnetMaxOccs:'
  end
  object OKBtn: TButton
    Left = 290
    Top = 354
    Width = 93
    Height = 31
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
    OnClick = OKBtnClick
  end
  object CancelBtn: TButton
    Left = 418
    Top = 352
    Width = 93
    Height = 31
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object RadioGroup1: TRadioGroup
    Left = 30
    Top = 30
    Width = 227
    Height = 247
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Packet Base'
    ItemIndex = 1
    Items.Strings = (
      'Event-Types'
      'Patterns'
      'Event-Types and Patterns')
    TabOrder = 2
  end
  object RadioGroup2: TRadioGroup
    Left = 286
    Top = 30
    Width = 227
    Height = 247
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Caption = 'Associate Type'
    ItemIndex = 0
    Items.Strings = (
      'Event-Types'
      'Patterns'
      'Event-Types and Patterns')
    TabOrder = 3
  end
  object Edit1: TEdit
    Left = 158
    Top = 302
    Width = 99
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ReadOnly = True
    TabOrder = 4
    Text = 'Edit1'
  end
  object Edit2: TEdit
    Left = 158
    Top = 345
    Width = 99
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ReadOnly = True
    TabOrder = 5
    Text = 'Edit2'
  end
  object Edit3: TEdit
    Left = 412
    Top = 302
    Width = 51
    Height = 24
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ReadOnly = True
    TabOrder = 6
    Text = 'Edit3'
  end
  object DBEdit1: TDBEdit
    Left = 408
    Top = 280
    Width = 121
    Height = 24
    TabOrder = 7
  end
  object DBEdit2: TDBEdit
    Left = 160
    Top = 280
    Width = 121
    Height = 24
    TabOrder = 8
  end
  object DBEdit3: TDBEdit
    Left = 160
    Top = 376
    Width = 121
    Height = 24
    TabOrder = 9
  end
end
