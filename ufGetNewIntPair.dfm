inherited fgetnewintpair: Tfgetnewintpair
  Caption = 'Reset Limits'
  ClientWidth = 262
  ExplicitWidth = 268
  ExplicitHeight = 242
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bevel1: TBevel
    Left = 10
    Width = 241
    ExplicitLeft = 10
    ExplicitWidth = 241
  end
  object Label1: TLabel [1]
    Left = 23
    Top = 45
    Width = 49
    Height = 13
    Caption = 'Min Time='
  end
  object Label2: TLabel [2]
    Left = 24
    Top = 101
    Width = 53
    Height = 16
    Caption = 'Max Time='
  end
  inherited OKBtn: TButton
    Left = 70
    ExplicitLeft = 70
  end
  inherited CancelBtn: TButton
    Left = 150
    ExplicitLeft = 150
  end
  object Edit1: TEdit
    Left = 96
    Top = 42
    Width = 105
    Height = 21
    TabOrder = 2
    Text = 'Edit1'
    OnExit = Edit1Exit
  end
  object Edit2: TEdit
    Left = 96
    Top = 98
    Width = 105
    Height = 21
    TabOrder = 3
    Text = 'Edit2'
    OnExit = Edit2Exit
  end
end
