unit ufrsql;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, TdbDataSet, Grids, DBGrids;

type
  Tfrsql = class(TFrame)
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    procedure DBGrid1TitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.dfm}

procedure Tfrsql.DBGrid1TitleClick(Column: TColumn);
var str : string;
begin
//x := column.ID;
str := column.FieldName;
{with tdbquery1 do
begin
  sql.Clear;
  sql.add( 'select * from base order by ' + str + ';');
 // sql.add( 'select sum(' + str + ') as sumvar from base;');
  prepare;
  open;
end;}
end;

end.
