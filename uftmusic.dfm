object fTmusic: TfTmusic
  Left = 0
  Top = 0
  Caption = 'fTmusic'
  ClientHeight = 285
  ClientWidth = 504
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 225
    Top = 0
    Height = 244
    ExplicitLeft = 240
    ExplicitTop = 32
    ExplicitHeight = 100
  end
  object Panel1: TPanel
    Left = 0
    Top = 244
    Width = 504
    Height = 41
    Align = alBottom
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 247
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 335
      Top = 8
      Width = 75
      Height = 25
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 1
    end
    object BitBtn3: TBitBtn
      Left = 40
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Save As..'
      TabOrder = 2
      OnClick = BitBtn3Click
    end
  end
  object ListBox1: TListBox
    Left = 228
    Top = 0
    Width = 276
    Height = 244
    Align = alClient
    ItemHeight = 13
    TabOrder = 1
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 225
    Height = 244
    Align = alLeft
    Caption = 'Panel2'
    TabOrder = 2
    object RadioGroup1: TRadioGroup
      Left = 9
      Top = 13
      Width = 206
      Height = 105
      Caption = 'Behavior Data'
      ItemIndex = 0
      Items.Strings = (
        'Event-Types Olny'
        'Patterns Only')
      TabOrder = 0
    end
    object RadioGroup2: TRadioGroup
      Left = 12
      Top = 124
      Width = 203
      Height = 105
      Caption = 'T-Music Data'
      ItemIndex = 0
      Items.Strings = (
        'Csound Equal temperament (pch)'
        'Csound Herz'
        'Program Max format - SEQ object')
      TabOrder = 1
    end
  end
  object SaveDialog1: TSaveDialog
    Options = [ofHideReadOnly, ofNoDereferenceLinks, ofEnableSizing]
    Left = 248
    Top = 152
  end
end
