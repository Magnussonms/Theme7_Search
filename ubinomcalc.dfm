object fbinomcalc: Tfbinomcalc
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Binomial Calculator'
  ClientHeight = 288
  ClientWidth = 531
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 401
    Top = 40
    Width = 23
    Height = 22
    Caption = 'OK'
    OnClick = CalcEventHandler
  end
  object Panel1: TPanel
    Left = 109
    Top = 17
    Width = 276
    Height = 57
    TabOrder = 0
    object Label1: TLabel
      Left = 36
      Top = 5
      Width = 25
      Height = 13
      Caption = 'Trials'
    end
    object Label2: TLabel
      Left = 139
      Top = 5
      Width = 6
      Height = 13
      Caption = 'x'
    end
    object Label3: TLabel
      Left = 226
      Top = 5
      Width = 6
      Height = 13
      Caption = 'p'
    end
    object Edit1: TEdit
      Left = 17
      Top = 24
      Width = 65
      Height = 21
      TabOrder = 0
      Text = '1000'
      OnChange = Edit1Change
    end
    object Edit2: TEdit
      Left = 108
      Top = 24
      Width = 65
      Height = 21
      TabOrder = 1
      Text = '500'
      OnChange = Edit1Change
    end
    object Edit3: TEdit
      Left = 200
      Top = 24
      Width = 65
      Height = 21
      TabOrder = 2
      Text = '0,5'
      OnChange = Edit1Change
    end
  end
  object Panel3: TPanel
    Left = 25
    Top = 91
    Width = 216
    Height = 189
    TabOrder = 1
    object Label8: TLabel
      Left = 16
      Top = 55
      Width = 28
      Height = 13
      Caption = 'Binom'
    end
    object Label9: TLabel
      Left = 16
      Top = 87
      Width = 36
      Height = 13
      Caption = 'Poisson'
    end
    object Label10: TLabel
      Left = 16
      Top = 127
      Width = 25
      Height = 13
      Caption = 'Norm'
    end
    object Label11: TLabel
      Left = 100
      Top = 16
      Width = 54
      Height = 13
      Caption = 'P( X >= x )'
    end
    object Label12: TLabel
      Left = 16
      Top = 163
      Width = 37
      Height = 13
      Caption = 'General'
    end
    object Edit7: TEdit
      Left = 64
      Top = 47
      Width = 121
      Height = 21
      TabOrder = 0
    end
    object Edit8: TEdit
      Left = 64
      Top = 87
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object Edit9: TEdit
      Left = 64
      Top = 127
      Width = 121
      Height = 21
      TabOrder = 2
    end
    object Edit10: TEdit
      Left = 64
      Top = 160
      Width = 121
      Height = 21
      TabOrder = 3
      Text = 'Edit10'
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 216
      Height = 189
      TabOrder = 4
      object Label4: TLabel
        Left = 16
        Top = 55
        Width = 28
        Height = 13
        Caption = 'Binom'
      end
      object Label5: TLabel
        Left = 16
        Top = 87
        Width = 36
        Height = 13
        Caption = 'Poisson'
      end
      object Label6: TLabel
        Left = 16
        Top = 127
        Width = 25
        Height = 13
        Caption = 'Norm'
      end
      object Label7: TLabel
        Left = 100
        Top = 16
        Width = 54
        Height = 13
        Caption = 'P( X >= x )'
      end
      object Label13: TLabel
        Left = 16
        Top = 163
        Width = 37
        Height = 13
        Caption = 'General'
      end
      object Edit4: TEdit
        Left = 64
        Top = 47
        Width = 121
        Height = 21
        TabOrder = 0
      end
      object Edit5: TEdit
        Left = 64
        Top = 87
        Width = 121
        Height = 21
        TabOrder = 1
      end
      object Edit6: TEdit
        Left = 64
        Top = 127
        Width = 121
        Height = 21
        TabOrder = 2
      end
      object Edit11: TEdit
        Left = 64
        Top = 160
        Width = 121
        Height = 21
        TabOrder = 3
        Text = 'Edit10'
      end
    end
  end
  object GroupBox1: TGroupBox
    Left = 264
    Top = 80
    Width = 249
    Height = 200
    Caption = 'EBSPCS'
    TabOrder = 2
    object Label17: TLabel
      Left = 116
      Top = 32
      Width = 54
      Height = 13
      Caption = 'P( X >= x )'
    end
    object Label14: TLabel
      Left = 24
      Top = 63
      Width = 28
      Height = 13
      Caption = 'Binom'
    end
    object Label15: TLabel
      Left = 24
      Top = 95
      Width = 36
      Height = 13
      Caption = 'Poisson'
    end
    object Label16: TLabel
      Left = 24
      Top = 135
      Width = 25
      Height = 13
      Caption = 'Norm'
    end
    object Label18: TLabel
      Left = 24
      Top = 171
      Width = 37
      Height = 13
      Caption = 'General'
    end
    object Edit12: TEdit
      Left = 72
      Top = 55
      Width = 121
      Height = 21
      TabOrder = 0
    end
    object Edit13: TEdit
      Left = 72
      Top = 95
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object Edit14: TEdit
      Left = 72
      Top = 135
      Width = 121
      Height = 21
      TabOrder = 2
    end
    object Edit15: TEdit
      Left = 72
      Top = 168
      Width = 121
      Height = 21
      TabOrder = 3
      Text = 'Edit10'
    end
  end
end
