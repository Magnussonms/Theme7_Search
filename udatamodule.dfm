object dm: Tdm
  Height = 842
  Width = 1097
  OnCreate = DataModuleCreate
  object ParamEstTable: TFDTable
    Connection = FDConnection1
    TableName = 'paramesttable'
    Left = 32
    Top = 202
  end
  object ParamEstSource: TDataSource
    Left = 137
    Top = 346
  end
  object ExportTable1: TFDTable
    Connection = FDConnection1
    TableName = 'exporttable1'
    Left = 464
    Top = 330
  end
  object worktable: TFDTable
    Connection = FDConnection1
    TableName = 'charttable'
    Left = 344
    Top = 248
  end
  object WorkSource: TDataSource
    DataSet = worktable
    Left = 432
    Top = 248
  end
  object LinkFreqDistSource: TDataSource
    Left = 600
    Top = 8
  end
  object ETvisitsDataSource: TDataSource
    DataSet = ETvisitsTable
    Left = 600
    Top = 176
  end
  object VVTwork: TFDTable
    Connection = FDConnection1
    TableName = 'vvtwork'
    Left = 144
    Top = 67
  end
  object IndepVarsTable: TFDTable
    Connection = FDConnection1
    TableName = 'indepvarstable'
    Left = 48
    Top = 492
  end
  object LinkFreqDist: TFDTable
    Connection = FDConnection1
    TableName = 'LinkFreqDist'
    Left = 512
    Top = 8
  end
  object IndepVarsSource: TDataSource
    DataSet = IndepVarsTable
    Left = 207
    Top = 492
  end
  object VideoSourceTable: TFDTable
    Connection = FDConnection1
    TableName = 'videosourcetable'
    Left = 320
    Top = 160
  end
  object sourcetable: TFDTable
    Connection = FDConnection1
    TableName = 'sourcetable'
    Left = 400
    Top = 160
  end
  object rdtworktable: TFDTable
    Connection = FDConnection1
    TableName = 'rdtworktable'
    Left = 208
    Top = 136
  end
  object MHStable: TFDTable
    Connection = FDConnection1
    TableName = 'MhsTable'
    Left = 280
  end
  object ETvisitsTable: TFDTable
    Connection = FDConnection1
    TableName = 'etvisitstable'
    Left = 512
    Top = 176
  end
  object TempCountTable: TFDTable
    Connection = FDConnection1
    TableName = 'EventTypeFileCountTable'
    Left = 41
    Top = 352
  end
  object ETcountsTable: TFDTable
    IndexFieldNames = 'dataname;id'
    Connection = FDConnection1
    TableName = 'fileetcounts'
    Left = 32
    Top = 416
  end
  object FileETcountsSource: TDataSource
    DataSet = ETcountsTable
    Left = 201
    Top = 416
  end
  object EventTypeTableSource: TDataSource
    DataSet = EventTypeTable
    Left = 161
    Top = 272
  end
  object tsntable: TFDTable
    Connection = FDConnection1
    TableName = 'tsntable'
    Left = 368
    Top = 408
  end
  object TdbTable1: TFDTable
    Connection = FDConnection1
    TableName = 'tdbtable1'
    Left = 736
    Top = 168
  end
  object obspertable: TFDTable
    Connection = FDConnection1
    TableName = 'projectobspertable'
    Left = 592
    Top = 232
  end
  object obspertablesource: TDataSource
    DataSet = obspertable
    Left = 672
    Top = 232
  end
  object Eventtypefilecountsource: TDataSource
    DataSet = TempCountTable
    Left = 246
    Top = 344
  end
  object RawDataSource: TDataSource
    DataSet = RawDataTable
    Left = 120
    Top = 138
  end
  object doubleSeriesSource: TDataSource
    DataSet = DoubleSeriesTable
    Left = 792
    Top = 288
  end
  object DoubleSeriesTable: TFDTable
    Connection = FDConnection1
    TableName = 'doubleseriestable'
    Left = 584
    Top = 288
  end
  object MHSRandomTable: TFDTable
    Connection = FDConnection1
    TableName = 'MhsRandomTable'
    Left = 104
    Top = 492
  end
  object MhsRandomSource: TDataSource
    DataSet = MHSRandomTable
    Left = 208
    Top = 492
  end
  object PacketTable: TFDTable
    Connection = FDConnection1
    TableName = 'PacketTable'
    Left = 48
    Top = 548
  end
  object PacketSource: TDataSource
    DataSet = PacketTable
    Left = 208
    Top = 588
  end
  object Processingtable: TFDTable
    Connection = FDConnection1
    TableName = 'processingtable'
    Left = 448
    Top = 408
  end
  object BaseTable: TFDTable
    BeforeOpen = BaseTableBeforeOpen
    AfterClose = BaseTableAfterClose
    Connection = FDConnection1
    TableName = 'base'
    Left = 32
    Top = 16
  end
  object PathTable: TFDTable
    Connection = FDConnection1
    TableName = 'pathtable'
    Left = 272
    Top = 80
  end
  object PathSource: TDataSource
    DataSet = PathTable
    Left = 328
    Top = 72
  end
  object BaseTableSource: TDataSource
    DataSet = BaseTable
    Left = 96
    Top = 24
  end
  object randomdoubleseriestable: TFDTable
    Connection = FDConnection1
    TableName = 'randomdoubleseriestable'
    Left = 584
    Top = 352
  end
  object randomdoubleseriessource: TDataSource
    DataSet = randomdoubleseriestable
    Left = 696
    Top = 349
  end
  object tzonestable: TFDTable
    Connection = FDConnection1
    TableName = 'tzonestable'
    Left = 360
    Top = 489
  end
  object Tzonesdatasource: TDataSource
    DataSet = tzonestable
    Left = 440
    Top = 489
  end
  object teffectortable: TFDTable
    Connection = FDConnection1
    TableName = 'teffectortable'
    Left = 352
    Top = 556
  end
  object teffectortablesource: TDataSource
    DataSet = teffectortable
    Left = 448
    Top = 572
  end
  object tturningpointtable: TFDTable
    Connection = FDConnection1
    TableName = 'tturningpointtable'
    Left = 352
    Top = 612
  end
  object tturningpointtablesource: TDataSource
    DataSet = tturningpointtable
    Left = 472
    Top = 628
  end
  object itemrawdifftable: TFDTable
    Connection = FDConnection1
    TableName = 'itemrawdifftable'
    Left = 600
    Top = 488
  end
  object itemrawdifftablesource: TDataSource
    DataSet = itemrawdifftable
    Left = 776
    Top = 488
  end
  object itemrawoccstable: TFDTable
    Connection = FDConnection1
    TableName = 'itemrawoccstable'
    Left = 600
    Top = 652
  end
  object itemrawoccstablesource: TDataSource
    DataSet = itemrawoccstable
    Left = 800
    Top = 652
  end
  object ETsInSelectedPatsSource: TDataSource
    DataSet = ETsInSelectedPats
    Left = 480
    Top = 684
  end
  object ETsInSelectedPats: TFDTable
    Connection = FDConnection1
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    TableName = 'ETsInSelectedPats'
    Left = 352
    Top = 676
  end
  object ClassSelectionSource: TDataSource
    DataSet = Classselectiontable
    Left = 438
    Top = 58
  end
  object FDBatchMove1: TFDBatchMove
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 712
    Top = 8
  end
  object idreflectiontable: TFDTable
    Connection = FDConnection1
    TableName = 'idreflectiontable'
    Left = 696
    Top = 312
  end
  object markertable: TFDTable
    Connection = FDConnection1
    TableName = 'markerselectiontable'
    Left = 40
    Top = 492
  end
  object markertablesource: TDataSource
    DataSet = markertable
    Left = 212
    Top = 660
  end
  object RandomRealStatsTable: TFDTable
    Connection = FDConnection1
    TableName = 'RandRealStatsTable'
    Left = 528
    Top = 96
  end
  object EventTypeTable: TFDTable
    Connection = FDConnection1
    TableName = 'EventTypeTable'
    Left = 42
    Top = 272
  end
  object BurstTable: TFDTable
    Connection = FDConnection1
    TableName = 'BurstTable'
    Left = 672
    Top = 96
  end
  object RawSeriesStatsTable: TFDTable
    Connection = FDConnection1
    TableName = 'rawseriesstatstable'
    Left = 872
    Top = 168
  end
  object RawDataTable: TFDTable
    Connection = FDConnection1
    TableName = 'rawdatatable'
    Left = 24
    Top = 138
  end
  object ktable: TFDTable
    Connection = FDConnection1
    TableName = 'ktable'
    Left = 48
    Top = 668
  end
  object kdatasource: TDataSource
    DataSet = ktable
    Left = 128
    Top = 612
  end
  object selectbystates: TFDTable
    Connection = FDConnection1
    TableName = 'selectbystatestable'
    Left = 48
    Top = 604
  end
  object selectbystatesssource: TDataSource
    DataSet = selectbystates
    Left = 124
    Top = 684
  end
  object Attractorstatessource: TDataSource
    DataSet = AttractorstatesTable
    Left = 696
    Top = 408
  end
  object AttractorstatesTable: TFDTable
    Connection = FDConnection1
    TableName = 'AttractorstatesTable'
    Left = 616
    Top = 416
  end
  object TstringTable: TFDTable
    Connection = FDConnection1
    TableName = 'tstringtable'
    Left = 599
    Top = 572
  end
  object tstringtablesource: TDataSource
    DataSet = TstringTable
    Left = 783
    Top = 572
  end
  object Classselectiontable: TFDTable
    AfterOpen = ClassselectiontableAfterOpen
    BeforeClose = ClassselectiontableBeforeClose
    Connection = FDConnection1
    TableName = 'classselectiontable'
    Left = 384
    Top = 8
  end
  object FDConnection1: TFDConnection
    LoginPrompt = False
    Params.DriverID = 'SQLite'
    Params.Database = 'theme7.sqlite'
    Left = 536
    Top = 408
  end
  object FDTable1: TFDTable
    Connection = FDConnection1
    TableName = 'fdtable1'
    Left = 960
    Top = 416
  end
end
