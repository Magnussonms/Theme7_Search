inherited ftturningpoint: Tftturningpoint
  ClientHeight = 157
  ClientWidth = 260
  OnCreate = FormCreate
  ExplicitWidth = 266
  ExplicitHeight = 185
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bevel1: TBevel
    Width = 241
    Height = 89
    ExplicitWidth = 241
    ExplicitHeight = 89
  end
  object Label1: TLabel [1]
    Left = 32
    Top = 16
    Width = 105
    Height = 13
    Caption = 'Set Maximum p value:'
  end
  inherited OKBtn: TButton
    Left = 70
    Top = 117
    ExplicitLeft = 70
    ExplicitTop = 117
  end
  inherited CancelBtn: TButton
    Left = 150
    Top = 117
    ExplicitLeft = 150
    ExplicitTop = 117
  end
  object Edit1: TEdit
    Left = 33
    Top = 40
    Width = 121
    Height = 21
    TabOrder = 2
  end
end
