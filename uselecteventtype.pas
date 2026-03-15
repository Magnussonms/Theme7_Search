unit uselecteventtype;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  Tfselecteventtype = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    ListBox1: TListBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fselecteventtype: Tfselecteventtype;

implementation

{$R *.dfm}

end.
