inherited fgettimewindow: Tfgettimewindow
  Caption = 'Interval Series'
  ClientHeight = 440
  ClientWidth = 327
  OnCreate = FormCreate
  OnShow = FormShow
  ExplicitWidth = 345
  ExplicitHeight = 487
  TextHeight = 20
  inherited Bevel1: TBevel
    Top = 3
    Width = 313
    Height = 9
    Visible = False
    ExplicitTop = 3
    ExplicitWidth = 313
    ExplicitHeight = 9
  end
  object Label4: TLabel [1]
    Left = 157
    Top = 363
    Width = 90
    Height = 20
    Caption = 'Max p value='
  end
  inherited OKBtn: TButton
    Left = 148
    Top = 399
    OnClick = OKBtnClick
    ExplicitLeft = 148
    ExplicitTop = 399
  end
  inherited CancelBtn: TButton
    Left = 246
    Top = 399
    ExplicitLeft = 246
    ExplicitTop = 399
  end
  object Selectionbox: TRadioGroup
    Left = 8
    Top = 18
    Width = 313
    Height = 183
    Caption = 'Window Specification Type '
    ItemIndex = 0
    Items.Strings = (
      'Absolute Time Window'
      'As Percent of Duration Window'
      'Before Selected Event-Type'#39's First Occurrence'
      'After   Selected Event-Type'#39's First Occurrence')
    TabOrder = 2
    OnClick = SelectionboxClick
  end
  object Valuetypebox: TGroupBox
    Left = 12
    Top = 221
    Width = 313
    Height = 66
    Caption = 'Window '
    TabOrder = 3
    object Label1: TLabel
      Left = 11
      Top = 28
      Width = 34
      Height = 20
      Caption = 'From'
    end
    object Label2: TLabel
      Left = 174
      Top = 27
      Width = 16
      Height = 20
      Caption = 'To'
    end
    object Edit1: TEdit
      Left = 41
      Top = 23
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = Edit1Change
    end
    object Edit2: TEdit
      Left = 190
      Top = 22
      Width = 89
      Height = 21
      TabOrder = 1
      OnChange = Edit1Change
    end
  end
  object Edit3: TEdit
    Left = 224
    Top = 359
    Width = 97
    Height = 21
    TabOrder = 4
  end
  object eventcombo: TComboBox
    Left = 8
    Top = 307
    Width = 313
    Height = 21
    TabOrder = 5
    OnChange = eventcomboChange
  end
  object CheckBox1: TCheckBox
    Left = 8
    Top = 361
    Width = 105
    Height = 17
    Caption = 'Test Significance'
    Checked = True
    State = cbChecked
    TabOrder = 6
  end
end
