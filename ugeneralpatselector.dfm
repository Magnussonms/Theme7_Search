inherited fgeneralpatselector: Tfgeneralpatselector
  Caption = 'Pattern Type Selection'
  ClientHeight = 343
  ClientWidth = 384
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  ExplicitWidth = 390
  ExplicitHeight = 371
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bevel1: TBevel
    Left = 199
    Top = 16
    Width = 169
    Height = 273
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ExplicitLeft = 199
    ExplicitTop = 16
    ExplicitWidth = 169
    ExplicitHeight = 273
  end
  object Bevel2: TBevel [1]
    Left = 16
    Top = 16
    Width = 169
    Height = 273
    Shape = bsFrame
  end
  inherited OKBtn: TButton
    Left = 214
    Top = 310
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    OnClick = OKBtnClick
    ExplicitLeft = 214
    ExplicitTop = 310
  end
  inherited CancelBtn: TButton
    Left = 294
    Top = 310
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ExplicitLeft = 294
    ExplicitTop = 310
  end
  object Fast: TCheckBox
    Left = 24
    Top = 24
    Width = 97
    Height = 17
    Caption = 'Fast'
    TabOrder = 2
    OnClick = FastClick
  end
  object Burst: TCheckBox
    Left = 24
    Top = 61
    Width = 97
    Height = 17
    Caption = 'Burst'
    TabOrder = 3
    OnClick = BurstClick
  end
  object Cyclical: TCheckBox
    Left = 24
    Top = 112
    Width = 97
    Height = 17
    Caption = 'Cyclical'
    TabOrder = 4
    Visible = False
    OnClick = CyclicalClick
  end
  object NonCyclical: TCheckBox
    Left = 208
    Top = 112
    Width = 97
    Height = 17
    Caption = 'Non-Cyclical'
    TabOrder = 5
    Visible = False
    OnClick = NonCyclicalClick
  end
  object Packet: TCheckBox
    Left = 24
    Top = 202
    Width = 97
    Height = 17
    Caption = 'Packet'
    TabOrder = 6
    OnClick = PacketClick
  end
  object Block: TCheckBox
    Left = 24
    Top = 134
    Width = 68
    Height = 17
    Caption = 'Block'
    TabOrder = 7
    OnClick = BlockClick
  end
  object HasBursts: TCheckBox
    Left = 24
    Top = 88
    Width = 137
    Height = 17
    Caption = 'Burst Components'
    TabOrder = 8
    OnClick = HasBurstsClick
  end
  object Free: TCheckBox
    Left = 208
    Top = 24
    Width = 97
    Height = 17
    Caption = 'Not Fast'
    TabOrder = 9
    OnClick = FreeClick
  end
  object NotBurst: TCheckBox
    Left = 208
    Top = 61
    Width = 97
    Height = 17
    Caption = 'Not a Burst'
    TabOrder = 10
    OnClick = NotBurstClick
  end
  object HasNoBursts: TCheckBox
    Left = 208
    Top = 88
    Width = 137
    Height = 17
    Caption = 'No Burst Components'
    TabOrder = 11
    OnClick = HasNoBurstsClick
  end
  object NotPacket: TCheckBox
    Left = 208
    Top = 202
    Width = 97
    Height = 17
    Caption = 'Not a Packet'
    TabOrder = 12
    OnClick = NotPacketClick
  end
  object NotBlock: TCheckBox
    Left = 208
    Top = 134
    Width = 97
    Height = 17
    Caption = 'Not a Block'
    TabOrder = 13
    OnClick = NotBlockClick
  end
  object HasLoops: TCheckBox
    Left = 24
    Top = 160
    Width = 97
    Height = 18
    Caption = 'Has Loop(s)'
    TabOrder = 14
    OnClick = HasLoopsClick
  end
  object HasNoLoops: TCheckBox
    Left = 208
    Top = 160
    Width = 97
    Height = 18
    Caption = 'Has No Loop'
    TabOrder = 15
    OnClick = HasNoLoopsClick
  end
  object GhostCycle: TCheckBox
    Left = 88
    Top = 112
    Width = 97
    Height = 17
    Caption = 'Ghost Cycle'
    TabOrder = 16
    Visible = False
    OnClick = GhostCycleClick
  end
  object NotGhostCycle: TCheckBox
    Left = 270
    Top = 112
    Width = 115
    Height = 17
    Caption = 'Not a Ghost Cycle'
    TabOrder = 17
    Visible = False
    OnClick = NotGhostCycleClick
  end
  object PosAssociate: TCheckBox
    Left = 24
    Top = 229
    Width = 137
    Height = 16
    Caption = 'Has Positive Associate(s)'
    TabOrder = 18
  end
  object notposassoicate: TCheckBox
    Left = 208
    Top = 229
    Width = 144
    Height = 16
    Caption = 'Has No Positive Associate'
    TabOrder = 19
  end
  object Negassociate: TCheckBox
    Left = 24
    Top = 256
    Width = 145
    Height = 16
    Caption = 'Has Negative Associate(s)'
    TabOrder = 20
  end
  object notnegassociate: TCheckBox
    Left = 208
    Top = 256
    Width = 152
    Height = 16
    Caption = 'Has No Negative Associate'
    TabOrder = 21
  end
end
