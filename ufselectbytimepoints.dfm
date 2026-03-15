object fselectbytimepoints: Tfselectbytimepoints
  Left = 0
  Top = 0
  Caption = 'Select Before/After Point'
  ClientHeight = 495
  ClientWidth = 368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 232
    Width = 58
    Height = 13
    Caption = 'Split Point ='
  end
  object Label2: TLabel
    Left = 259
    Top = 232
    Width = 11
    Height = 13
    Caption = '%'
  end
  object Eventcombo: TComboBox
    Left = 24
    Top = 192
    Width = 249
    Height = 21
    TabOrder = 0
    Text = 'Select Event -Type'
    OnChange = EventcomboChange
  end
  object BeforeAfterGroup: TRadioGroup
    Left = 24
    Top = 264
    Width = 249
    Height = 169
    ItemIndex = 0
    Items.Strings = (
      'Before Only'
      'After Only'
      'Both Before and After'
      'Ony Before OR Only After')
    TabOrder = 1
  end
  object Panel1: TPanel
    Left = 0
    Top = 461
    Width = 368
    Height = 34
    Align = alBottom
    TabOrder = 2
    ExplicitWidth = 290
    object BitBtn1: TBitBtn
      Left = 24
      Top = 4
      Width = 75
      Height = 25
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 192
      Top = 4
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object GR: TRadioGroup
    Left = 21
    Top = 9
    Width = 252
    Height = 168
    Caption = 'Point Specified As '
    ItemIndex = 0
    Items.Strings = (
      'Event-Type'#39's First Occurrence'
      'Event-Type'#39's Last Occurrence'
      'Percent of Duration'
      'Absolute Time')
    TabOrder = 3
    OnClick = EventcomboChange
  end
  object edit1: TEdit
    Left = 88
    Top = 232
    Width = 161
    Height = 21
    TabOrder = 4
    OnChange = edit1Change
  end
end
