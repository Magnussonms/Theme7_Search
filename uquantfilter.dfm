object fquantfilter: Tfquantfilter
  Left = 329
  Top = 151
  BorderStyle = bsToolWindow
  Caption = 'Pattern Selection by Quantitative Properties'
  ClientHeight = 351
  ClientWidth = 323
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 14
    Top = 41
    Width = 12
    Height = 16
    Hint = 'Number of Occurrences'
    Caption = 'N'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 14
    Top = 82
    Width = 47
    Height = 16
    Hint = 'Number of Event Types in Pattern'
    Caption = 'Length'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 14
    Top = 122
    Width = 39
    Height = 16
    Hint = 'Depth/Height of Pattern Tree'
    Caption = 'Level'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 14
    Top = 162
    Width = 60
    Height = 16
    Caption = 'N Actors'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 14
    Top = 202
    Width = 117
    Height = 16
    Caption = 'N Actor Switches'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 159
    Top = 10
    Width = 61
    Height = 16
    Hint = 'Number of Occurrences'
    Caption = 'Minimum'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 239
    Top = 10
    Width = 65
    Height = 16
    Hint = 'Number of Occurrences'
    Caption = 'Maximum'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label8: TLabel
    Left = 14
    Top = 242
    Width = 98
    Height = 16
    Caption = 'N Alternatives'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object MaskEdit1: TMaskEdit
    Left = 160
    Top = 40
    Width = 64
    Height = 21
    TabOrder = 0
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
  object MaskEdit2: TMaskEdit
    Left = 159
    Top = 80
    Width = 65
    Height = 21
    TabOrder = 1
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
  object MaskEdit3: TMaskEdit
    Left = 159
    Top = 120
    Width = 65
    Height = 21
    TabOrder = 2
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
  object MaskEdit4: TMaskEdit
    Left = 159
    Top = 160
    Width = 65
    Height = 21
    TabOrder = 3
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
  object MaskEdit5: TMaskEdit
    Left = 159
    Top = 200
    Width = 65
    Height = 21
    TabOrder = 4
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
  object MaskEdit9: TMaskEdit
    Left = 239
    Top = 40
    Width = 65
    Height = 21
    TabOrder = 5
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit9Exit
  end
  object MaskEdit10: TMaskEdit
    Left = 239
    Top = 80
    Width = 65
    Height = 21
    TabOrder = 6
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit9Exit
  end
  object MaskEdit11: TMaskEdit
    Left = 239
    Top = 120
    Width = 65
    Height = 21
    TabOrder = 7
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit9Exit
  end
  object MaskEdit12: TMaskEdit
    Left = 239
    Top = 160
    Width = 65
    Height = 21
    TabOrder = 8
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit9Exit
  end
  object MaskEdit13: TMaskEdit
    Left = 239
    Top = 200
    Width = 65
    Height = 21
    TabOrder = 9
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit9Exit
  end
  object Panel1: TPanel
    Left = 0
    Top = 320
    Width = 323
    Height = 31
    Align = alBottom
    TabOrder = 10
    object BitBtn3: TBitBtn
      Left = 96
      Top = 3
      Width = 75
      Height = 25
      Caption = 'Apply'
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BitBtn3Click
    end
    object btclose: TBitBtn
      Left = 210
      Top = 3
      Width = 75
      Height = 25
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object ProgressBar1: TProgressBar
    Left = 14
    Top = 280
    Width = 290
    Height = 17
    TabOrder = 11
  end
  object MaskEdit6: TMaskEdit
    Left = 159
    Top = 241
    Width = 65
    Height = 21
    TabOrder = 12
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
  object MaskEdit7: TMaskEdit
    Left = 239
    Top = 241
    Width = 65
    Height = 21
    TabOrder = 13
    Text = ''
    OnEnter = MaskEdit1Enter
    OnExit = MaskEdit1Exit
  end
end
