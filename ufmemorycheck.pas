unit ufmemorycheck;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  Tfmemorycheck = class(TForm)
    ListBox1: TListBox;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmemorycheck: Tfmemorycheck;

implementation
uses umemorychecks;

{$R *.dfm}

procedure Tfmemorycheck.FormShow(Sender: TObject);
begin
 CheckMem2011;
end;

end.
