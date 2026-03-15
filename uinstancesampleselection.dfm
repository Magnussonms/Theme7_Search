object finstancesampleselection: Tfinstancesampleselection
  Left = 0
  Top = 0
  Caption = 'Select Occurrences by Sample'
  ClientHeight = 122
  ClientWidth = 622
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 17
    Top = 5
    Width = 152
    Height = 13
    Caption = 'Example: 11-29 77 80-85 90-94'
  end
  object Edit1: TEdit
    Left = 16
    Top = 30
    Width = 441
    Height = 25
    TabOrder = 0
  end
  object btok: TBitBtn
    Left = 291
    Top = 80
    Width = 75
    Height = 25
    Hint = 'Select Only the Corresponding Instances'
    Caption = 'Ok'
    ModalResult = 1
    TabOrder = 1
    OnClick = btokClick
  end
  object BitBtn1: TBitBtn
    Left = 382
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
  end
  object RadioGroup1: TRadioGroup
    Left = 497
    Top = 11
    Width = 105
    Height = 94
    ItemIndex = 0
    Items.Strings = (
      'Keep'
      'Drop')
    TabOrder = 3
  end
end
