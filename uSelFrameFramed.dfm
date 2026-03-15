inherited fselframeframed: Tfselframeframed
  Caption = 'T-Frames and T-Framed'
  ClientHeight = 247
  ClientWidth = 316
  OnShow = FormShow
  ExplicitWidth = 322
  ExplicitHeight = 275
  PixelsPerInch = 96
  TextHeight = 13
  inherited OKBtn: TButton
    Left = 128
    Top = 204
    OnClick = OKBtnClick
    ExplicitLeft = 128
    ExplicitTop = 204
  end
  inherited CancelBtn: TButton
    Left = 209
    Top = 204
    ExplicitLeft = 209
    ExplicitTop = 204
  end
  object RadioGroup1: TRadioGroup
    Left = 16
    Top = 14
    Width = 129
    Height = 143
    ItemIndex = 0
    Items.Strings = (
      'T-Frame'
      'Not T-Frame'
      'Either')
    TabOrder = 2
  end
  object RadioGroup2: TRadioGroup
    Left = 168
    Top = 14
    Width = 129
    Height = 143
    ItemIndex = 1
    Items.Strings = (
      'T-Framed'
      'Not T-Framed'
      'Either')
    TabOrder = 3
  end
  object one2onecheck: TCheckBox
    Left = 16
    Top = 184
    Width = 97
    Height = 17
    Caption = 'One-To-One'
    Checked = True
    State = cbChecked
    TabOrder = 4
  end
end
