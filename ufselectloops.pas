unit ufselectloops;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls;

type
  Tfselectloops = class(TForm)
    OKBtn: TButton;
    GroupBox1: TGroupBox;
    ListBox1: TListBox;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);

  private
    { Private declarations }
  public
    keep : boolean;
  end;

var
  fselectloops: Tfselectloops;

implementation
uses dialogs;

{$R *.dfm}

procedure Tfselectloops.BitBtn1Click(Sender: TObject);
begin
listbox1.Items.SaveToFile( 'LoopEventTypes._t_' );
showmessage('List saved to file: ' + 'LoopEventTypes._t_' );
end;

end.
