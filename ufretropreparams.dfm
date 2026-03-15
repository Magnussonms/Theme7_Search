object fretropreparams: Tfretropreparams
  Left = 227
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Retro- or Prediction'
  ClientHeight = 234
  ClientWidth = 221
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 139
    Width = 68
    Height = 13
    Caption = '% Minimum = '
  end
  object OKBtn: TButton
    Left = 117
    Top = 187
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 36
    Top = 187
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object rg: TRadioGroup
    Left = 16
    Top = 13
    Width = 185
    Height = 105
    ItemIndex = 0
    Items.Strings = (
      'Prediction'
      'Retro-diction')
    TabOrder = 2
  end
  object SpinEdit1: TSpinEdit
    Left = 94
    Top = 136
    Width = 49
    Height = 22
    MaxValue = 100
    MinValue = 0
    TabOrder = 3
    Value = 80
  end
end
