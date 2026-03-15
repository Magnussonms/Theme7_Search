object FrPatTables: TFrPatTables
  Left = 0
  Top = 0
  Width = 639
  Height = 703
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  ParentColor = False
  ParentFont = False
  TabOrder = 0
  TabStop = True
  Visible = False
  OnResize = FrameResize
  object Splitter1: TSplitter
    Left = 0
    Top = 265
    Width = 639
    Height = 6
    Cursor = crVSplit
    Align = alTop
    Color = clHotLight
    ParentColor = False
    ExplicitWidth = 493
  end
  object Splitter2: TSplitter
    Left = 0
    Top = 385
    Width = 639
    Height = 6
    Cursor = crVSplit
    Align = alTop
    Color = clHotLight
    ParentColor = False
    ExplicitWidth = 493
  end
  object PatterStringBox: TGroupBox
    Left = 0
    Top = 0
    Width = 639
    Height = 97
    Align = alTop
    Caption = 'Pattern Terminal String'
    TabOrder = 0
    object RichEdit1: TRichEdit
      Left = 2
      Top = 16
      Width = 635
      Height = 79
      Align = alTop
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      Lines.Strings = (
        'RichEdit1')
      ParentFont = False
      PlainText = True
      ReadOnly = True
      ScrollBars = ssBoth
      TabOrder = 0
      Zoom = 100
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 672
    Width = 639
    Height = 31
    Align = alBottom
    TabOrder = 1
    object SpeedButton1: TSpeedButton
      Left = 16
      Top = 5
      Width = 23
      Height = 22
      Hint = 'Show/Hide Critical Interval Parameters'
      Caption = 'C I'
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TSpeedButton
      Left = 48
      Top = 5
      Width = 23
      Height = 22
      Hint = 'Show/Hide Occurrence Times'
      Caption = 'O T'
      OnClick = SpeedButton2Click
    end
    object SpeedButton3: TSpeedButton
      Left = 80
      Top = 5
      Width = 23
      Height = 22
      Hint = 'Show/Hide Internal Intervals'
      Caption = 'I I'
      OnClick = SpeedButton3Click
    end
    object SpeedButton4: TSpeedButton
      Left = 240
      Top = 5
      Width = 23
      Height = 22
      Hint = 'Show/Hide [ , ] In Pattern String'
      Caption = 'SCI'
      OnClick = SpeedButton4Click
    end
    object SpeedButton5: TSpeedButton
      Left = 208
      Top = 5
      Width = 23
      Height = 22
      Hint = 'Terminal Numbering On/Off'
      Caption = '#'
      OnClick = SpeedButton5Click
    end
  end
  inline frabsinttabs2: Tfrabsinttabs
    Left = 0
    Top = 271
    Width = 639
    Height = 114
    Align = alTop
    Color = clBtnFace
    ParentColor = False
    TabOrder = 2
    TabStop = True
    OnResize = frabsinttabs2Resize
    ExplicitTop = 271
    ExplicitWidth = 639
    ExplicitHeight = 114
    inherited GroupBox1: TGroupBox
      Width = 639
      Height = 114
      ExplicitWidth = 639
      ExplicitHeight = 114
      inherited StringGrid1: TStringGrid
        Top = 16
        Width = 635
        Height = 96
        ExplicitTop = 16
        ExplicitWidth = 635
        ExplicitHeight = 96
      end
    end
  end
  inline frabsinttabs1: Tfrabsinttabs
    Left = 0
    Top = 97
    Width = 639
    Height = 168
    Align = alTop
    Color = clBtnFace
    ParentColor = False
    TabOrder = 3
    TabStop = True
    ExplicitTop = 97
    ExplicitWidth = 639
    ExplicitHeight = 168
    inherited GroupBox1: TGroupBox
      Width = 639
      Height = 168
      ExplicitWidth = 639
      ExplicitHeight = 168
      inherited StringGrid1: TStringGrid
        Top = 16
        Width = 635
        Height = 150
        ExplicitTop = 16
        ExplicitWidth = 635
        ExplicitHeight = 150
      end
    end
  end
  inline frabsinttabs3: Tfrabsinttabs
    Left = 0
    Top = 391
    Width = 639
    Height = 113
    Align = alClient
    Color = clBtnFace
    ParentColor = False
    TabOrder = 4
    TabStop = True
    ExplicitTop = 391
    ExplicitWidth = 639
    ExplicitHeight = 113
    inherited GroupBox1: TGroupBox
      Width = 639
      Height = 113
      ExplicitWidth = 639
      ExplicitHeight = 113
      inherited StringGrid1: TStringGrid
        Top = 16
        Width = 635
        Height = 95
        ExplicitTop = 16
        ExplicitWidth = 635
        ExplicitHeight = 95
      end
    end
  end
  inline frabsinttabs4: Tfrabsinttabs
    Left = 0
    Top = 504
    Width = 639
    Height = 168
    Align = alBottom
    Color = clBtnFace
    ParentColor = False
    TabOrder = 5
    TabStop = True
    ExplicitTop = 504
    ExplicitWidth = 639
    ExplicitHeight = 168
    inherited GroupBox1: TGroupBox
      Width = 639
      Height = 168
      ExplicitWidth = 639
      ExplicitHeight = 168
      inherited StringGrid1: TStringGrid
        Top = 16
        Width = 635
        Height = 150
        ExplicitTop = 16
        ExplicitWidth = 635
        ExplicitHeight = 150
      end
    end
  end
end
