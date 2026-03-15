object fshowprogress: Tfshowprogress
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = '  '
  ClientHeight = 139
  ClientWidth = 471
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 60
    Height = 13
    Caption = 'Data Name: '
  end
  object Label2: TLabel
    Left = 8
    Top = 27
    Width = 31
    Height = 13
    Caption = 'Label2'
  end
  object Label3: TLabel
    Left = 8
    Top = 82
    Width = 53
    Height = 13
    Caption = 'LabelProg1'
  end
  object Label4: TLabel
    Left = 8
    Top = 114
    Width = 53
    Height = 13
    Caption = 'LabelProg2'
  end
  object Label5: TLabel
    Left = 8
    Top = 48
    Width = 28
    Height = 13
    Caption = 'label5'
    Visible = False
  end
  object ProgressBar1: TProgressBar
    Left = 88
    Top = 78
    Width = 369
    Height = 17
    Position = 10
    TabOrder = 0
  end
  object ProgressBar2: TProgressBar
    Left = 88
    Top = 114
    Width = 369
    Height = 17
    TabOrder = 1
  end
end
