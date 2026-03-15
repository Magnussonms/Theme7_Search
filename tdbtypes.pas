unit TdbTypes;

interface

uses
  Data.DB,
  TdbDataSet;

type
  TTdbtableFormat = TdbDataSet.TTdbtableFormat;
  TTdbTable = TdbDataSet.TTdbTable;

const
  tffTDB = TdbDataSet.TTdbtableFormat.tffTDB;
  tffDBase = TdbDataSet.TTdbtableFormat.tffDBase;
  tffSDF = TdbDataSet.TTdbtableFormat.tffSDF;
  dtString = TFieldType.ftString;
  dtInteger = TFieldType.ftInteger;
  dtFloat = TFieldType.ftFloat;
  dtBoolean = TFieldType.ftBoolean;

implementation

end.
