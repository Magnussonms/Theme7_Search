object frsetsearchparam: Tfrsetsearchparam
  Left = 0
  Top = 0
  Width = 777
  Height = 683
  TabOrder = 0
  object SearchPanel2: TPanel
    Left = 390
    Top = 0
    Width = 384
    Height = 683
    Align = alLeft
    BevelKind = bkTile
    BevelOuter = bvSpace
    BevelWidth = 2
    BorderWidth = 2
    BorderStyle = bsSingle
    Color = clWindow
    ParentBackground = False
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 560
      Width = 4
      Height = 20
    end
    object Label11: TLabel
      Left = 134
      Top = 447
      Width = 98
      Height = 20
      Caption = 'Associate Type'
      Visible = False
    end
    object PacketGroupBox: TGroupBox
      Left = 4
      Top = 4
      Width = 368
      Height = 157
      Align = alTop
      Caption = 'T-Packet Detection'
      TabOrder = 0
      object Label8: TLabel
        Left = 12
        Top = 28
        Width = 112
        Height = 20
        Caption = 'Packet Base Type'
      end
      object Label9: TLabel
        Left = 12
        Top = 123
        Width = 144
        Height = 20
        Caption = 'Maximum Occurrence'
      end
      object Label10: TLabel
        Left = 13
        Top = 91
        Width = 141
        Height = 20
        Caption = 'Minimum Occurrence'
      end
      object Label13: TLabel
        Left = 11
        Top = 60
        Width = 164
        Height = 20
        Caption = 'Packet Significance Level'
      end
      object DBEdit16: TDBEdit
        Left = 265
        Top = 56
        Width = 81
        Height = 21
        Hint = 'T-Packet (associates) significance level'
        DataField = 'packetsigncrit'
        DataSource = dm.BaseTableSource
        TabOrder = 0
        OnChange = DBEdit16Change
      end
      object DBEdit14: TDBEdit
        Left = 265
        Top = 88
        Width = 81
        Height = 21
        DataField = 'packetminoccs'
        DataSource = dm.BaseTableSource
        TabOrder = 2
      end
      object PacketBaseTypeCombo: TComboBox
        Left = 183
        Top = 25
        Width = 163
        Height = 28
        ItemIndex = 3
        TabOrder = 1
        Text = 'Off'
        Items.Strings = (
          'Event-Types'
          'T-Patterns'
          'Event-Types and T-Patterns'
          'Off')
      end
    end
    object SpeedCheck: TCheckBox
      Left = 4
      Top = 600
      Width = 368
      Height = 30
      Align = alBottom
      Caption = 'Increased speed and memory use'
      Checked = True
      State = cbChecked
      TabOrder = 1
      Visible = False
      OnClick = SpeedCheckClick
    end
    object GroupBox1: TGroupBox
      Left = 4
      Top = 161
      Width = 368
      Height = 104
      Align = alTop
      Caption = 'Random Simulation '
      TabOrder = 2
      object Label12: TLabel
        Left = 12
        Top = 33
        Width = 166
        Height = 20
        Caption = 'Types of Randomizations'
      end
      object Label6: TLabel
        Left = 12
        Top = 63
        Width = 168
        Height = 20
        Caption = 'Number Of Runs Per Type'
      end
      object randomtypecombo: TComboBox
        Left = 186
        Top = 30
        Width = 160
        Height = 28
        ItemIndex = 0
        TabOrder = 0
        Text = 'Off'
        OnChange = randomtypecomboChange
        OnClick = randomtypecomboClick
        Items.Strings = (
          'Off'
          'Shuffling'
          'Rotation'
          'Shuffling and Rotation'
          'Position Shuffle')
      end
      object DBEdit11: TDBEdit
        Left = 265
        Top = 60
        Width = 81
        Height = 21
        Hint = 'Repetitions for each random type'
        DataField = 'RandomRuns'
        DataSource = dm.BaseTableSource
        TabOrder = 1
      end
    end
    object Panel1: TPanel
      Left = 4
      Top = 630
      Width = 368
      Height = 41
      Align = alBottom
      TabOrder = 3
      object sbStartSearch: TSpeedButton
        Left = 195
        Top = 6
        Width = 80
        Height = 25
        Hint = 'Start Search'
        Caption = 'Start'
        Enabled = False
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333333333333333EEEEEEEEEEEEEEE333FFFFFFFFFFFFF3E00000000000
          00E337777777777777F3E0F77777777770E337F33333333337F3E0F333333333
          70E337F3333F333337F3E0F33303333370E337F3337FF33337F3E0F333003333
          70E337F33377FF3337F3E0F33300033370E337F333777FF337F3E0F333000033
          70E337F33377773337F3E0F33300033370E337F33377733337F3E0F333003333
          70E337F33377333337F3E0F33303333370E337F33373333337F3E0F333333333
          70E337F33333333337F3E0FFFFFFFFFFF0E337FFFFFFFFFFF7F3E00000000000
          00E33777777777777733EEEEEEEEEEEEEEE33333333333333333}
        NumGlyphs = 2
        OnClick = sbStartSearchClick
      end
      object sbPause: TBitBtn
        Left = 16
        Top = 8
        Width = 65
        Height = 25
        Hint = 'Pause Search'
        Caption = 'Pause'
        Enabled = False
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333333333333333EEEEEEEEEEEEEEE333FFFFFFFFFFFFF3E00000000000
          00E337777777777777F3E0F77777777770E337F33333333337F3E0F333333333
          70E337F33333333337F3E0F33333333370E337F333FF3FF337F3E0F330030033
          70E337F3377F77F337F3E0F33003003370E337F3377F77F337F3E0F330030033
          70E337F3377F77F337F3E0F33003003370E337F3377F77F337F3E0F330030033
          70E337F33773773337F3E0F33333333370E337F33333333337F3E0F333333333
          70E337F33333333337F3E0FFFFFFFFFFF0E337FFFFFFFFFFF7F3E00000000000
          00E33777777777777733EEEEEEEEEEEEEEE33333333333333333}
        NumGlyphs = 2
        TabOrder = 0
        OnClick = sbPauseClick
      end
      object sbStop: TBitBtn
        Left = 89
        Top = 8
        Width = 56
        Height = 25
        Hint = 'Stop Search'
        Caption = 'Stop'
        Enabled = False
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333333333333333EEEEEEEEEEEEEEE333FFFFFFFFFFFFF3E00000000000
          00E337777777777777F3E0F77777777770E337F33333333337F3E0F333333333
          70E337F33333333337F3E0F33333333370E337F333FFFFF337F3E0F330000033
          70E337F3377777F337F3E0F33000003370E337F3377777F337F3E0F330000033
          70E337F3377777F337F3E0F33000003370E337F3377777F337F3E0F330000033
          70E337F33777773337F3E0F33333333370E337F33333333337F3E0F333333333
          70E337F33333333337F3E0FFFFFFFFFFF0E337FFFFFFFFFFF7F3E00000000000
          00E33777777777777733EEEEEEEEEEEEEEE33333333333333333}
        NumGlyphs = 2
        TabOrder = 1
        OnClick = sbStopClick
      end
    end
    object AssociateTypeCombo: TComboBox
      Left = 172
      Top = 438
      Width = 53
      Height = 28
      TabOrder = 4
      Visible = False
    end
    object DataSelectionGroup: TRadioGroup
      Left = 4
      Top = 313
      Width = 368
      Height = 119
      Hint = 'Select Files To Process'
      Align = alTop
      Caption = 'Files to Analyse'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Current Data Set'
        'From Current Data Set'
        'All Data Sets'
        'Multisample')
      ParentFont = False
      TabOrder = 5
    end
    object Panel2: TPanel
      Left = 4
      Top = 265
      Width = 368
      Height = 48
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 6
      object btSetForallFiles: TBitBtn
        Left = 1
        Top = 11
        Width = 64
        Height = 25
        Caption = 'Set for All'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = btSetForallFilesClick
      end
      object sbAdaptMinNum: TBitBtn
        Left = 244
        Top = 11
        Width = 80
        Height = 25
        Hint = 'Set Minimum Occurrence for Files According to Data Size'
        Caption = 'Adapt to Data'
        TabOrder = 1
        OnClick = sbAdaptMinNumClick
      end
      object btsavetofile: TBitBtn
        Left = 75
        Top = 11
        Width = 79
        Height = 25
        Hint = 'Save Currently Shown Parameters to a File'
        Caption = 'Save to File..'
        TabOrder = 2
        OnClick = btsavetofileClick
      end
      object btloadparamsfromfile: TBitBtn
        Left = 154
        Top = 11
        Width = 80
        Height = 25
        Hint = 'Set the Paramerters from a File.. '
        Caption = 'Set from File..'
        TabOrder = 3
        OnClick = btloadparamsfromfileClick
      end
    end
    object ProcessingGroup: TRadioGroup
      Left = 4
      Top = 432
      Width = 368
      Height = 72
      Align = alTop
      ItemIndex = 1
      Items.Strings = (
        'Parallel processing'
        'Non-parallel processing')
      TabOrder = 7
    end
    object btParallelstart: TButton
      Left = 80
      Top = 510
      Width = 75
      Height = 25
      Caption = 'Parallel'
      Enabled = False
      TabOrder = 8
      OnClick = btParallelstartClick
    end
    object btnorm: TButton
      Left = 184
      Top = 516
      Width = 75
      Height = 25
      Caption = 'btnorm'
      Enabled = False
      TabOrder = 9
      OnClick = btnormClick
    end
  end
  object SearchPanel1: TPanel
    Left = 0
    Top = 0
    Width = 390
    Height = 683
    Align = alLeft
    BevelKind = bkTile
    BevelWidth = 2
    BorderWidth = 2
    BorderStyle = bsSingle
    Color = clWindow
    ParentBackground = False
    TabOrder = 1
    object GroupBox3: TGroupBox
      Left = 4
      Top = 340
      Width = 374
      Height = 141
      Align = alTop
      TabOrder = 0
      object MaxSearchLevelsCheck: TCheckBox
        Left = 17
        Top = 16
        Width = 213
        Height = 17
        Caption = 'Max Search Levels'
        TabOrder = 0
      end
      object DBEdit3: TDBEdit
        Left = 261
        Top = 12
        Width = 79
        Height = 21
        Hint = '> 0'
        DataField = 'Maxlevels'
        DataSource = dm.BaseTableSource
        TabOrder = 1
        OnChange = DBEdit3Change
      end
      object DBEdit7: TDBEdit
        Left = 261
        Top = 39
        Width = 79
        Height = 21
        Hint = 'default is 90'
        DataField = 'FARR'
        DataSource = dm.BaseTableSource
        TabOrder = 2
      end
      object DBEdit4: TDBEdit
        Left = 261
        Top = 67
        Width = 79
        Height = 21
        Hint = 'Typically >0.8 and <= 1.0'
        DataField = 'LumpFactor'
        DataSource = dm.BaseTableSource
        TabOrder = 3
        OnChange = DBEdit4Change
      end
      object FARRcheck: TCheckBox
        Left = 17
        Top = 43
        Width = 121
        Height = 17
        Caption = 'FARR'
        Enabled = False
        TabOrder = 4
      end
      object LumpingFactorCheck: TCheckBox
        Left = 17
        Top = 71
        Width = 126
        Height = 17
        Caption = 'Lumping Factor'
        TabOrder = 5
      end
      object ch_hasburstcomponent: TCheckBox
        Left = 17
        Top = 105
        Width = 238
        Height = 17
        Caption = 'Left or Right Has Burst (levels > 1)'
        TabOrder = 6
        OnClick = ch_hasburstcomponentClick
      end
      object e_hasburstcomponent: TDBEdit
        Left = 261
        Top = 98
        Width = 79
        Height = 21
        Hint = '> 0'
        TabStop = False
        DataField = 'HasBurstComponent'
        DataSource = dm.BaseTableSource
        TabOrder = 7
        OnChange = DBEdit3Change
      end
    end
    object GroupBox2: TGroupBox
      Left = 4
      Top = 265
      Width = 374
      Height = 75
      Align = alTop
      TabOrder = 1
      object Label7: TLabel
        Left = 72
        Top = 42
        Width = 149
        Height = 20
        Caption = 'Burst Min. Occurrences'
      end
      object BurstDetectionCheck: TCheckBox
        Left = 17
        Top = 15
        Width = 213
        Height = 17
        Caption = 'Burst Detection     Sign. Level     '
        TabOrder = 0
        OnClick = BurstDetectionCheckClick
      end
      object e_burstsignlevel: TDBEdit
        Left = 261
        Top = 11
        Width = 79
        Height = 21
        Hint = 'T-Burst significance level'
        DataField = 'BurstDetection'
        DataSource = dm.BaseTableSource
        TabOrder = 1
        OnChange = e_burstsignlevelChange
      end
      object e_burstminoccs: TDBEdit
        Left = 261
        Top = 38
        Width = 79
        Height = 21
        Hint = 'T-Burst significance level'
        DataField = 'BurstMinOccs'
        DataSource = dm.BaseTableSource
        TabOrder = 2
        OnChange = e_burstsignlevelChange
      end
    end
    object GroupBox4: TGroupBox
      Left = 4
      Top = 4
      Width = 374
      Height = 261
      Align = alTop
      Caption = 'Critical Interval'
      TabOrder = 2
      object Label5: TLabel
        Left = 17
        Top = 28
        Width = 134
        Height = 20
        Caption = 'Critical Interval Type'
      end
      object Label3: TLabel
        Left = 17
        Top = 59
        Width = 137
        Height = 20
        Caption = 'Base-Line Prob. Type'
      end
      object Label4: TLabel
        Left = 17
        Top = 129
        Width = 118
        Height = 20
        Caption = 'Significance Level'
      end
      object Label2: TLabel
        Left = 17
        Top = 161
        Width = 141
        Height = 20
        Caption = 'Minimum Occurrence'
      end
      object Label14: TLabel
        Left = 17
        Top = 95
        Width = 123
        Height = 20
        Caption = 'Univariate Patterns'
      end
      object CritIntTypeCombo: TComboBox
        Left = 185
        Top = 25
        Width = 155
        Height = 28
        TabOrder = 0
        Text = 'Free Sign'
        OnChange = CritIntTypeComboChange
        Items.Strings = (
          'Free Min p'
          'Free Max Occs'
          'Fast Sign'
          'Fast Occs'
          'Off')
      end
      object BaseLineProbcombo: TComboBox
        Left = 184
        Top = 56
        Width = 156
        Height = 28
        ItemIndex = 3
        TabOrder = 1
        Text = 'NX / T'
        Items.Strings = (
          '-'
          '1'
          '2'
          'NX / T')
      end
      object DBEdit2: TDBEdit
        Left = 261
        Top = 131
        Width = 79
        Height = 21
        Hint = 'Usually < 0.05 and typically near 0.005'
        DataField = 'SignLevel'
        DataSource = dm.BaseTableSource
        TabOrder = 2
      end
      object DBEdit1: TDBEdit
        Left = 261
        Top = 158
        Width = 79
        Height = 21
        Hint = '> 1'
        DataField = 'MinOccs'
        DataSource = dm.BaseTableSource
        TabOrder = 3
      end
      object MinDistanceCheck: TCheckBox
        Left = 17
        Top = 194
        Width = 118
        Height = 17
        Hint = 'Shorter distances from A to B will be ignored'
        Caption = 'Minimum d1 '
        TabOrder = 4
      end
      object DBEdit9: TDBEdit
        Left = 261
        Top = 190
        Width = 79
        Height = 21
        Hint = 'Minimum distance A to B; min( d1 )'
        DataField = 'MinDistance'
        DataSource = dm.BaseTableSource
        TabOrder = 5
        OnChange = DBEdit9Change
      end
      object e_maximumd1: TDBEdit
        Left = 261
        Top = 217
        Width = 79
        Height = 21
        DataField = 'MaxDistance'
        DataSource = dm.BaseTableSource
        TabOrder = 6
        OnChange = e_maximumd1Change
      end
      object MaxDistanceCheck: TCheckBox
        Left = 17
        Top = 226
        Width = 118
        Height = 17
        Hint = 'Longer distances from A to B will be ignored'
        Caption = 'Maximum d1'
        TabOrder = 7
        OnClick = MaxDistanceCheckClick
      end
      object e_univariate: TDBEdit
        Left = 168
        Top = 88
        Width = 36
        Height = 21
        Hint = '> 0'
        DataField = 'Univariate'
        DataSource = dm.BaseTableSource
        TabOrder = 8
        Visible = False
        OnChange = DBEdit3Change
      end
      object univariatecombo: TComboBox
        Left = 261
        Top = 88
        Width = 79
        Height = 28
        TabOrder = 9
        OnChange = univariatecomboChange
        Items.Strings = (
          'Include'
          'Only'
          'Exclude')
      end
    end
    object GroupBox5: TGroupBox
      Left = 4
      Top = 481
      Width = 374
      Height = 95
      Align = alTop
      TabOrder = 3
      object Percentkeptlabel: TLabel
        Left = 17
        Top = 72
        Width = 174
        Height = 20
        Caption = 'Top Percent Kept Per Level'
      end
      object ch_MinimumSamples: TCheckBox
        Left = 17
        Top = 14
        Width = 171
        Height = 17
        Hint = 'For multi-sample files only'
        Caption = 'Minimum % Of Samples'
        TabOrder = 0
      end
      object e_minsamples: TDBEdit
        Left = 261
        Top = 10
        Width = 79
        Height = 21
        Hint = 
          'For multi-sample files only, minimum % of samples (periods) cont' +
          'aining pattern'
        DataField = 'MinSamples'
        DataSource = dm.BaseTableSource
        TabOrder = 1
        OnChange = e_minsamplesChange
      end
      object DBEdit10: TDBEdit
        Left = 261
        Top = 37
        Width = 79
        Height = 21
        Hint = 'Number of std above mean'
        DataField = 'ExclFreqET'
        DataSource = dm.BaseTableSource
        TabOrder = 2
        OnChange = DBEdit10Change
      end
      object ExcludeFreqETs: TCheckBox
        Left = 17
        Top = 41
        Width = 171
        Height = 17
        Caption = 'Exclude Frequent E-T'#39's'
        TabOrder = 3
      end
      object DBEdit5: TDBEdit
        Left = 261
        Top = 64
        Width = 79
        Height = 21
        Hint = 
          'Percent Most Singnificant Nodes Continued Per Level (top 1-100%)' +
          '; Default = 100'
        DataField = 'source'
        DataSource = dm.BaseTableSource
        TabOrder = 4
        OnExit = DBEdit5Exit
      end
    end
  end
  object odparam: TOpenDialog
    DefaultExt = #39'.prm'#39
    Filter = 'Theme Search Param File|*.prm'
    Left = 112
    Top = 600
  end
  object SDparams: TSaveDialog
    DefaultExt = #39'.prm'#39
    Filter = 'Theme Search Param File|*.prm'
    Left = 176
    Top = 600
  end
end
