object ftuplecombo: Tftuplecombo
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  ClientHeight = 20
  ClientWidth = 316
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnMouseDown = FormMouseDown
  OnMouseMove = FormMouseMove
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton2: TSpeedButton
    Left = 202
    Top = 0
    Width = 23
    Height = 20
    Hint = 'Clear'
    Align = alLeft
    Caption = 'C'
    OnClick = SpeedButton2Click
    ExplicitLeft = 196
    ExplicitHeight = 22
  end
  object SpeedButton3: TSpeedButton
    Left = 0
    Top = 0
    Width = 23
    Height = 20
    Hint = 'Show All'
    Align = alLeft
    Caption = 'A'
    OnClick = SpeedButton3Click
    ExplicitLeft = -1
    ExplicitTop = 1
    ExplicitHeight = 22
  end
  object TupleSelCombo: TComboBox
    Left = 23
    Top = 0
    Width = 179
    Height = 21
    Align = alLeft
    TabOrder = 0
    Text = 'TupleSelCombo'
    OnSelect = TupleSelComboSelect
    ExplicitLeft = 17
  end
  object BitBtn1: TBitBtn
    Left = 250
    Top = 0
    Width = 66
    Height = 20
    Align = alRight
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 1
    ExplicitLeft = 256
    ExplicitHeight = 22
  end
end
