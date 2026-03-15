object fstaticdialog: Tfstaticdialog
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Select and Show for this Focal-Node'
  ClientHeight = 455
  ClientWidth = 298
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
  object Panel1: TPanel
    Left = 0
    Top = 412
    Width = 298
    Height = 43
    Align = alBottom
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 105
      Top = 9
      Width = 75
      Height = 25
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 0
    end
  end
  object Findandshowmenulistbox: TListBox
    Left = 0
    Top = 0
    Width = 298
    Height = 412
    Hint = 'Click to Select'
    Align = alClient
    BorderStyle = bsNone
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ItemHeight = 24
    Items.Strings = (
      'This Pattern Only'
      'Patterns Containing this Focal-Node'
      'Patterns were this Focal-Node is a Marker'
      '-----------------------------------------------------'
      'Patterns where this Focal-Node is Predicted'
      'Patterns where Focal-Node is a Predictor'
      'Nodes that Predict this Focal-Node'
      'Nodes Predicted By this Focal-Node'
      '-'
      'Patterns where Focal-Node is Retro-dicted'
      'Patterns where Focal-Node is a Retro-dictor'
      'Nodes that Retro-dict Focal-Node'
      'Nodes Retro-dicted by Focal-Node'
      '------------------------------------------------------'
      'Set Node Color'
      'Set Node Connection Lines Color'
      'Increase Node Connection Lines Width')
    TabOrder = 1
    OnClick = FindandshowmenulistboxClick
  end
end
