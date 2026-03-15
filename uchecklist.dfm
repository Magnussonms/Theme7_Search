object fchecklist: Tfchecklist
  Left = 348
  Top = 129
  Width = 529
  Height = 480
  BorderStyle = bsSizeToolWin
  Caption = 'Event Type Selection'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object CheckListBox1: TCheckListBox
    Left = 0
    Top = 0
    Width = 521
    Height = 405
    OnClickCheck = CheckListBox1ClickCheck
    Align = alClient
    ItemHeight = 13
    Sorted = True
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 405
    Width = 521
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 288
      Top = 8
      Width = 75
      Height = 25
      Caption = 'SAVE'
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 376
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
    object btselall: TBitBtn
      Left = 56
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Select All'
      TabOrder = 2
      OnClick = btselallClick
    end
    object btUnSelAll: TBitBtn
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Unselect all'
      TabOrder = 3
      OnClick = btUnSelAllClick
    end
  end
end
