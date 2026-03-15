object finterrupt: Tfinterrupt
  Left = 0
  Top = 0
  Caption = 'Interrupt Effects'
  ClientHeight = 517
  ClientWidth = 352
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 16
    Top = 157
    Width = 92
    Height = 13
    Caption = 'Select Event-Type:'
  end
  object Label4: TLabel
    Left = 16
    Top = 348
    Width = 115
    Height = 13
    Caption = 'Set maximum p value = '
  end
  object Label1: TLabel
    Left = 17
    Top = 205
    Width = 105
    Height = 13
    Caption = 'Selected time point = '
  end
  object GR: TRadioGroup
    Left = 16
    Top = 17
    Width = 313
    Height = 117
    Caption = 'Time Point Specified As '
    ItemIndex = 0
    Items.Strings = (
      'Event-Type'#39's First Occurrence'
      'As Percent of Duration'
      'Absolute Time')
    TabOrder = 0
    OnClick = GRClick
  end
  object HigherLowerRadioGroup: TRadioGroup
    Left = 16
    Top = 245
    Width = 313
    Height = 81
    Caption = 'Frequency '
    ItemIndex = 0
    Items.Strings = (
      'Increases'
      'Decreases')
    TabOrder = 1
  end
  object Edit3: TEdit
    Left = 133
    Top = 344
    Width = 97
    Height = 21
    TabOrder = 2
  end
  object EventTypeCombo: TComboBox
    Left = 112
    Top = 157
    Width = 217
    Height = 21
    TabOrder = 3
    Text = 'EventTypeCombo'
    OnChange = EventTypeComboChange
  end
  object Panel1: TPanel
    Left = 0
    Top = 476
    Width = 352
    Height = 41
    Align = alBottom
    TabOrder = 4
    object OKBtn: TButton
      Left = 110
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 0
      OnClick = OKBtnClick
    end
    object CancelBtn: TButton
      Left = 206
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object Edit1: TEdit
    Left = 128
    Top = 205
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = Edit1Change
  end
  object RadioGroup1: TRadioGroup
    Left = 15
    Top = 373
    Width = 313
    Height = 81
    Caption = 'Effect Interval'
    ItemIndex = 0
    Items.Strings = (
      'Shortest'
      'Longest')
    TabOrder = 6
  end
end
