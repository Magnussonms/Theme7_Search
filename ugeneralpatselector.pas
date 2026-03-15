unit ugeneralpatselector;

interface

uses utypes, types, Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, OKCANCL1, ustructuralfiltertools, FireDAC.Comp.Client;

type

  Tfgeneralpatselector = class(TOKBottomDlg)
    Fast: TCheckBox;
    Burst: TCheckBox;
    Cyclical: TCheckBox;
    NonCyclical: TCheckBox;
    Packet: TCheckBox;
    Block: TCheckBox;
    HasBursts: TCheckBox;
    Bevel2: TBevel;
    Free: TCheckBox;
    NotBurst: TCheckBox;
    HasNoBursts: TCheckBox;
    NotPacket: TCheckBox;
    NotBlock: TCheckBox;
    HasLoops: TCheckBox;
    HasNoLoops: TCheckBox;
    GhostCycle: TCheckBox;
    NotGhostCycle: TCheckBox;
    PosAssociate: TCheckBox;
    notposassoicate: TCheckBox;
    Negassociate: TCheckBox;
    notnegassociate: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure HasNoLoopsClick(Sender: TObject);
    procedure NotBlockClick(Sender: TObject);
    procedure NotGhostCycleClick(Sender: TObject);
    procedure GhostCycleClick(Sender: TObject);
    procedure HasLoopsClick(Sender: TObject);
    procedure BlockClick(Sender: TObject);
    procedure NotPacketClick(Sender: TObject);
    procedure PacketClick(Sender: TObject);
    procedure NonCyclicalClick(Sender: TObject);
    procedure CyclicalClick(Sender: TObject);
    procedure HasNoBurstsClick(Sender: TObject);
    procedure HasBurstsClick(Sender: TObject);
    procedure NotBurstClick(Sender: TObject);
    procedure BurstClick(Sender: TObject);
    procedure FreeClick(Sender: TObject);
    procedure FastClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure OKBtnClick(Sender: TObject);
    procedure HelpBtnClick(Sender: TObject);
    procedure UnCheckAll;
    procedure ChecksToArray( var w : tboolfilter );
    procedure ArrayToChecks( w : tboolfilter );
    function  ExecStructuralSelection( table : TFDTable ): boolean;
   private
    { Private declarations }
   public
      allfiles : boolean;
  end;

var

  fgeneralpatselector: Tfgeneralpatselector;

implementation
uses main, udataiotools, ufrnewmultiruns, uselbuftools,
uvariables, uforalltsps, udatamodule, umhstools;

{$R *.dfm}

procedure Tfgeneralpatselector.HelpBtnClick(Sender: TObject);
begin
  Application.HelpContext(HelpContext);
end;

function Tfgeneralpatselector.ExecStructuralSelection( table : TFDTable ): boolean;
var datnam : string;  k : integer;
begin
result := false;
try

  ChecksToArray( checkfilter );

  datnam := dm.basetable.fieldbyname('dataname').asstring;
  if datnam = '' then exit;

 // if not BoolFilter( dm.mhstable, k, func: somefunction ): boolean;

  if allfiles then
  begin
   if not MHSExecuteBoolFilter( table, '' ) then exit;
  end
  else if not MHSexecuteBoolFilter( table, dm.GetCurrentDataName ) then exit;

except
  exit
end;
result := true;
end;


procedure Tfgeneralpatselector.OKBtnClick(Sender: TObject);
begin
inherited;
try

   screen.Cursor := crhourglass;

  if not ExecStructuralSelection( dm.MHStable ) then exit;

  if not dm.MHSRandomTable.IsEmpty then
      if not ExecStructuralSelection( dm.MHSRandomTable ) then exit;

finally
  application.ProcessMessages;
  screen.Cursor := crdefault;
end;

end;

procedure Tfgeneralpatselector.ChecksToArray( var w : tboolfilter );
begin
  w[ 0, ifreefast ]       := free.checked;
  w[ 0, iburst ]          := burst.checked;
  w[ 0, icyclical ]       := cyclical.checked;
  w[ 0, ipacket ]         := packet.checked;
  w[ 0, iblock ]          := block.checked;
  w[ 0, iburstcomp ]      := hasbursts.checked;
  w[ 0, ihasloop ]        := hasloops.checked;
  w[ 0, iGhost ]          := ghostcycle.checked;
  w[ 0, iisposassociate ] := PosAssociate.checked;
  w[ 0, iisnegassociate ] := Negassociate.checked;

  w[ 1, ifreefast ]       := fast.checked;
  w[ 1, iburst ]          := notburst.checked;
  w[ 1, icyclical ]       := noncyclical.checked;
  w[ 1, ipacket ]         := notpacket.checked;
  w[ 1, iblock ]          := notblock.checked;
  w[ 1, iburstcomp ]      := hasnobursts.checked;
  w[ 1, ihasloop ]        := hasnoloops.checked;
  w[ 1, ighost ]          := notghostcycle.checked;
  w[ 1, iisposassociate ] := notposassoicate.checked;
  w[ 1, iisnegassociate ] := notnegassociate.checked;
end;

procedure Tfgeneralpatselector.ArrayToChecks( w : tboolfilter );
begin

 free.checked           := w[ 0, ifreefast ];
 burst.checked          := w[ 0, iburst ];
 cyclical.checked       := w[ 0, icyclical ];
 packet.checked         := w[ 0, ipacket ];
 block.checked          := w[ 0, iblock ];
 hasbursts.checked      := w[ 0, iburstcomp ];
 hasloops.checked       := w[ 0, ihasloop ];
 ghostcycle.checked     := w[ 0, ighost ];
 PosAssociate.checked   := w[ 0, iisposassociate ];
 NegAssociate.checked   := w[ 0, iisnegassociate ];

// -----------------------------------------

 fast.checked            := w[ 1, ifreefast];
 notburst.checked        := w[ 1, iburst ];
 noncyclical.checked     := w[ 1, icyclical ];
 notpacket.checked       := w[ 1, ipacket ];
 notblock.checked        := w[ 1, iblock ];
 hasnobursts.checked     := w[ 1, iburstcomp ];
 hasnoloops.checked      := w[ 1, ihasloop ];
 notghostcycle.checked   := w[ 1, ighost ];
 PosAssociate.checked    := w[ 1, iisposassociate ];
 Negassociate.checked    := w[ 1, iisnegassociate ];
 
end;

procedure Tfgeneralpatselector.UnCheckAll;
begin

  fast.Checked        := false;
  free.Checked        := false;
  burst.Checked       := false;
  block.Checked       := false;
  cyclical.Checked    := false;


  noncyclical.Checked := false;
  packet.Checked      := false;
  hasnobursts.checked  := false;
  hasnoloops.checked   := false
  
end;

procedure Tfgeneralpatselector.FormCreate(Sender: TObject);
begin
  inherited;
  //UnCheckAll;
  initselection;
  ArrayToChecks( checkfilter );
end;

procedure Tfgeneralpatselector.FastClick(Sender: TObject);
begin
  inherited;
  free.checked := false;
end;

procedure Tfgeneralpatselector.FreeClick(Sender: TObject);
begin
  inherited;
  fast.checked := false;
end;

procedure Tfgeneralpatselector.BurstClick(Sender: TObject);
begin
  inherited;
  notburst.checked := false;
end;

procedure Tfgeneralpatselector.NotBurstClick(Sender: TObject);
begin
  inherited;
  burst.checked := false;
end;

procedure Tfgeneralpatselector.HasBurstsClick(Sender: TObject);
begin
  inherited;
  hasnobursts.checked := false;
end;

procedure Tfgeneralpatselector.HasNoBurstsClick(Sender: TObject);
begin
  inherited;
  hasbursts.checked := false;
end;

procedure Tfgeneralpatselector.CyclicalClick(Sender: TObject);
begin
  inherited;
  noncyclical.checked := false;
end;

procedure Tfgeneralpatselector.NonCyclicalClick(Sender: TObject);
begin
  inherited;
  cyclical.checked := false;
end;

procedure Tfgeneralpatselector.PacketClick(Sender: TObject);
begin
  inherited;
  notpacket.checked := false;
end;

procedure Tfgeneralpatselector.NotPacketClick(Sender: TObject);
begin
  inherited;
  packet.checked := false;
end;

procedure Tfgeneralpatselector.BlockClick(Sender: TObject);
begin
  inherited;
  notblock.checked := false;
end;

procedure Tfgeneralpatselector.HasLoopsClick(Sender: TObject);
begin
  inherited;
  hasnoloops.checked := false;
end;

procedure Tfgeneralpatselector.GhostCycleClick(Sender: TObject);
begin
  inherited;
  notghostcycle.checked := false;
end;

procedure Tfgeneralpatselector.NotGhostCycleClick(Sender: TObject);
begin
  inherited;
  ghostcycle.checked := false;
end;

procedure Tfgeneralpatselector.NotBlockClick(Sender: TObject);
begin
  inherited;
  block.checked := false;
end;

procedure Tfgeneralpatselector.HasNoLoopsClick(Sender: TObject);
begin
  inherited;
  hasloops.checked := false;
end;

procedure Tfgeneralpatselector.FormShow(Sender: TObject);
begin
  inherited;
  initselection;
end;

end.

