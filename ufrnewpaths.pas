unit ufrnewpaths;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  vcltee.TeEngine, vcltee.Series, vcltee.TeeProcs, vcltee.Chart, StdCtrls,
  ufrsg_saveas, Buttons,
  ExtCtrls, Clipbrd;

type
  Tfrnewpaths = class(TFrame)
    Image1: TImage;
    Splitter1: TSplitter;
    Panel1: TPanel;
    SpeedButton1: TSpeedButton;
    sbgridvisits: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Edit1: TEdit;
    frsg_saveas1: Tfrsg_saveas;
    Memo1: TMemo;
    Chart1: TChart;
    Series1: TBarSeries;
    procedure sbgridvisitsClick(Sender: TObject);
    procedure FrameResize(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
//    procedure ImageToclipboard;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses Main, uvisitcounts, ustringgrid;

{$R *.dfm}

procedure Tfrnewpaths.sbgridvisitsClick(Sender: TObject);
begin
 vetvisits.Counts( frsg_saveas1.sgsaveas );
 if not AdvAdjustTableAndColWidth( frsg_saveas1.sgsaveas, 25, clientwidth )
   then showmessage('Error in AdjustTableAndColWidth');

 memo1.Hide;
 image1.Hide;
 speedbutton1.hide;
 frsg_saveas1.Show;
 mainform.sbsave.enabled := true;
end;

{procedure Tfrnewpaths.ImageToclipboard;
begin
  ClipBoard.Clear;
  ClipBoard.Assign( Image1.Picture );
end;}


procedure Tfrnewpaths.FrameResize(Sender: TObject);
begin
showmessage('hallo');
end;

procedure Tfrnewpaths.SpeedButton1Click(Sender: TObject);
begin
 memo1.visible := not memo1.visible;
 frameresize(self);
end;

end.
