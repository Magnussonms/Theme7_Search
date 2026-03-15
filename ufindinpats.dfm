object ffindinpats: Tffindinpats
  Left = 0
  Top = 0
  Caption = 'Find Matching Patterns'
  ClientHeight = 160
  ClientWidth = 514
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Edit1: TEdit
    Left = 57
    Top = 10
    Width = 399
    Height = 21
    Hint = 
      'Enter one or more strings separated by spaces. Strings can be ad' +
      'ded (and possibly edited) from the event-type and item lists. De' +
      'pending on the choice of OR or AND patterns  in the current patt' +
      'ern selection including one or all of the speciaifed strings wil' +
      'l be searched for, forward or backward by clicking the arrows bu' +
      'ttons.'
    TabOrder = 0
    TextHint = 'Add String'
  end
  object BitBtn1: TBitBtn
    Left = 16
    Top = 8
    Width = 35
    Height = 25
    Hint = 'Search'
    Enabled = False
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333333FF3333333333333003333333333333F77F33333333333009033
      333333333F7737F333333333009990333333333F773337FFFFFF330099999000
      00003F773333377777770099999999999990773FF33333FFFFF7330099999000
      000033773FF33777777733330099903333333333773FF7F33333333333009033
      33333333337737F3333333333333003333333333333377333333333333333333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333333333333}
    NumGlyphs = 2
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 462
    Top = 8
    Width = 36
    Height = 25
    Hint = 'Search'
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333FF3333333333333003333
      3333333333773FF3333333333309003333333333337F773FF333333333099900
      33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
      99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
      33333333337F3F77333333333309003333333333337F77333333333333003333
      3333333333773333333333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333333333333}
    NumGlyphs = 2
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = BitBtn2Click
  end
  object Eventtypecombo: TComboBox
    Left = 16
    Top = 48
    Width = 330
    Height = 21
    Hint = 'Select Event-Type'
    TabOrder = 3
    TextHint = 'Select Event-Type'
    OnSelect = EventtypecomboSelect
    Items.Strings = (
      'asdfadsf'
      'fasdfadfadfasd'
      'sdfgsfg'
      'vbncncn'
      'yuirtyjrj')
  end
  object ItemsCombo: TComboBox
    Left = 352
    Top = 48
    Width = 104
    Height = 21
    Hint = 'Select VVT Item'
    TabOrder = 4
    TextHint = 'Select Item'
    OnSelect = ItemsComboSelect
    Items.Strings = (
      'dfdsa'
      'gghjgh'
      'cvbcbb')
  end
  object BitBtn3: TBitBtn
    Left = 423
    Top = 123
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 5
  end
  object OrAndGroup: TRadioGroup
    Left = 16
    Top = 83
    Width = 65
    Height = 65
    ItemIndex = 0
    Items.Strings = (
      'OR'
      'AND')
    TabOrder = 6
  end
end
