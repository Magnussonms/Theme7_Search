object fsuggestsigndia: Tfsuggestsigndia
  Left = 227
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Dialog'
  ClientHeight = 263
  ClientWidth = 349
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 8
    Top = 8
    Width = 241
    Height = 249
    Shape = bsFrame
  end
  object Label1: TLabel
    Left = 24
    Top = 32
    Width = 79
    Height = 13
    Caption = 'Number of steps'
  end
  object Label2: TLabel
    Left = 24
    Top = 72
    Width = 49
    Height = 13
    Caption = 'First Level'
  end
  object Label3: TLabel
    Left = 24
    Top = 114
    Width = 48
    Height = 13
    Caption = 'Last Level'
  end
  object Label4: TLabel
    Left = 24
    Top = 176
    Width = 66
    Height = 13
    Caption = 'Random Type'
  end
  object Label5: TLabel
    Left = 24
    Top = 216
    Width = 66
    Height = 13
    Caption = 'Random Runs'
  end
  object OKBtn: TButton
    Left = 265
    Top = 8
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 265
    Top = 38
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object Edit1: TEdit
    Left = 112
    Top = 28
    Width = 121
    Height = 21
    TabOrder = 2
  end
  object Edit2: TEdit
    Left = 112
    Top = 68
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'Edit2'
  end
  object edit3: TEdit
    Left = 112
    Top = 110
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'edit3'
  end
  object Edit4: TEdit
    Left = 112
    Top = 172
    Width = 121
    Height = 21
    TabOrder = 5
    Text = '2'
  end
  object Edit5: TEdit
    Left = 112
    Top = 212
    Width = 121
    Height = 21
    TabOrder = 6
    Text = '10'
  end
end
