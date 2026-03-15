object fvvtwarningmessage: Tfvvtwarningmessage
  Left = 0
  Top = 0
  Caption = 'Category File vvt.vvt Not Found'
  ClientHeight = 715
  ClientWidth = 585
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 17
  object Memo1: TMemo
    Left = 0
    Top = 0
    Width = 585
    Height = 715
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    Align = alClient
    Lines.Strings = (
      
        'The project directory should contain a category file with the re' +
        'served name vvt.vvt'
      ''
      'This information is essential information provided by the user'
      'to make the import of raw data possible. See reference manual.'
      ''
      
        'The vvt.vvt is a simple text file where the '#39'.vvt'#39' extension rep' +
        'laces '
      'the .txt extension. Its contents are of the form:'
      ''
      'Classname'
      '  itemname'
      '  itemname'
      ' .'
      ' .'
      'classname'
      '  itemname'
      '  itemname'
      ''
      'Classname'
      '  itemname'
      '  itemname '
      ' .'
      ' .'
      ''
      'A simple example vvt.vvt file:'
      ''
      'actor'
      '  sue'
      '  bill'
      '  jack'
      ''
      
        'b_e   {optional begin vs. end class with the reserved name '#39'b_e'#39 +
        '} '
      ' b'
      ' e'
      ''
      'locomotion'
      '  walk'
      '  run'
      '  crawl'
      ''
      'gesture'
      '  point'
      '  wave'
      ' '
      'headmovements'
      ' shake'
      ' nod'
      ' '
      'direction'
      ' left'
      ' right'
      ''
      ''
      ''
      '-------------------------------------------------------'
      ''
      
        'If problems remain after correcting this please make sure that n' +
        'o'
      
        'other files with names starting with vvt. exist in the project d' +
        'irectory.'
      ''
      
        'If problems with vvt.vvt still remain, it is recommended to star' +
        't a new project'
      ' with in a new project directory containing only a vvt.vvt file.')
    TabOrder = 0
  end
end
