inherited fSelectString: TfSelectString
  Caption = 'Select Independent Variable'
  ClientHeight = 168
  OnShow = FormShow
  ExplicitWidth = 319
  ExplicitHeight = 196
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bevel1: TBevel
    Height = 105
    ExplicitHeight = 105
  end
  inherited OKBtn: TButton
    Left = 70
    Top = 129
    ExplicitLeft = 70
    ExplicitTop = 129
  end
  inherited CancelBtn: TButton
    Left = 150
    Top = 129
    ExplicitLeft = 150
    ExplicitTop = 129
  end
  object ComboBox1: TComboBox
    Left = 32
    Top = 40
    Width = 245
    Height = 21
    TabOrder = 2
    Text = 'Select Variable'
    OnSelect = ComboBox1Select
  end
end
