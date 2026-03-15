object fmemory: Tfmemory
  Left = 328
  Top = 22
  BorderStyle = bsToolWindow
  Caption = 'fmemory'
  ClientHeight = 611
  ClientWidth = 380
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 48
    Top = 48
    Width = 77
    Height = 13
    Caption = 'TotalAddrSpace'
  end
  object Label3: TLabel
    Left = 48
    Top = 89
    Width = 86
    Height = 13
    Caption = 'TotalUncommitted'
  end
  object Label4: TLabel
    Left = 48
    Top = 131
    Width = 73
    Height = 13
    Caption = 'TotalCommitted'
  end
  object Label6: TLabel
    Left = 48
    Top = 214
    Width = 46
    Height = 13
    Caption = 'FreeSmall'
  end
  object Label7: TLabel
    Left = 48
    Top = 256
    Width = 36
    Height = 13
    Caption = 'FreeBig'
  end
  object Label8: TLabel
    Left = 48
    Top = 426
    Width = 37
    Height = 13
    Caption = 'Unused'
  end
  object Label9: TLabel
    Left = 48
    Top = 468
    Width = 47
    Height = 13
    Caption = 'Overhead'
  end
  object Label10: TLabel
    Left = 48
    Top = 510
    Width = 73
    Height = 13
    Caption = 'HeapErrorCode'
  end
  object Label11: TLabel
    Left = 48
    Top = 314
    Width = 44
    Height = 13
    Caption = 'Freesmall'
  end
  object Label12: TLabel
    Left = 48
    Top = 348
    Width = 35
    Height = 13
    Caption = 'Freebig'
  end
  object GroupBox1: TGroupBox
    Left = 48
    Top = 172
    Width = 185
    Height = 105
    Caption = 'Principal'
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 28
      Width = 68
      Height = 13
      Caption = 'TotalAllocated'
    end
    object Label5: TLabel
      Left = 8
      Top = 68
      Width = 45
      Height = 13
      Caption = 'TotalFree'
    end
    object Edit4: TEdit
      Left = 96
      Top = 20
      Width = 81
      Height = 21
      TabOrder = 0
    end
    object Edit5: TEdit
      Left = 96
      Top = 60
      Width = 81
      Height = 21
      TabOrder = 1
    end
  end
  object Edit1: TEdit
    Left = 144
    Top = 48
    Width = 121
    Height = 21
    TabOrder = 1
  end
  object Edit2: TEdit
    Left = 144
    Top = 88
    Width = 121
    Height = 21
    TabOrder = 2
  end
  object Edit3: TEdit
    Left = 144
    Top = 128
    Width = 121
    Height = 21
    TabOrder = 3
  end
  object Edit8: TEdit
    Left = 144
    Top = 420
    Width = 121
    Height = 21
    TabOrder = 4
  end
  object Edit9: TEdit
    Left = 144
    Top = 465
    Width = 121
    Height = 21
    TabOrder = 5
  end
  object Edit10: TEdit
    Left = 144
    Top = 505
    Width = 121
    Height = 21
    TabOrder = 6
  end
  object Edit6: TEdit
    Left = 144
    Top = 308
    Width = 121
    Height = 21
    TabOrder = 7
  end
  object Edit7: TEdit
    Left = 144
    Top = 345
    Width = 121
    Height = 21
    TabOrder = 8
  end
  object BitBtn1: TBitBtn
    Left = 248
    Top = 552
    Width = 75
    Height = 25
    DoubleBuffered = True
    Kind = bkOK
    ParentDoubleBuffered = False
    TabOrder = 9
  end
end
