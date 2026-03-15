object fselecteventtype: Tfselecteventtype
  Left = 227
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Select Event-Type'
  ClientHeight = 291
  ClientWidth = 386
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object OKBtn: TButton
    Left = 300
    Top = 8
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 300
    Top = 38
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object ListBox1: TListBox
    Left = 0
    Top = 0
    Width = 281
    Height = 291
    Align = alLeft
    ItemHeight = 13
    TabOrder = 2
    ExplicitTop = 8
  end
end
