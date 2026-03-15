unit udfsort;

interface

uses

{$IFDEF LINUX}

 Qforms,  QStdCtrls, QControls, QComCtrls, QExtCtrls, QButtons,

{$ENDIF}

{$IFDEF MSWINDOWS}

 windows, Classes, Graphics, Forms,  Controls,  Buttons,
 StdCtrls, ExtCtrls, dialogs,

{$ENDIF}

 udstring, ComCtrls, ufsorttools,types;

type

  TFsortintbuf = class(TForm)
    OKBtn: TBitBtn;
    CancelBtn: TBitBtn;
    SortAspects: TRadioGroup;
    Label1: TLabel;
    Edit1: TEdit;
    constructor create;
    destructor destroy;
    procedure OKBtnClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);

    procedure SortAspectsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);

//13.11.01    procedure Sort;
  private
    { Private declarations }
  //  choice : integer;
  public

  end;

var
  Fsortintbuf: TFsortintbuf;

implementation
uses utruth, uselbuftools, umpmtfunctions, uvariables, udynlists, urawdata,
sysutils, utypes, math, uddura, utemplateprobabilities;

{$R *.dfm}

constructor TFsortintbuf.create;
begin
 inherited create( self );
end;

destructor TFsortintbuf.destroy;
begin
 inherited destroy;
end;


(*
procedure TFsortintbuf.Sort;
begin
with sortaspects do
begin

 if itemindex = 0 then choice := cN;
 if itemindex = 1 then choice := cLen;
 if itemindex = 2 then choice := cLevel;
 if itemindex = 3 then choice := cActors;
 if itemindex = 4 then choice := cInteractiveness;
 if itemindex = 5 then choice := cStartTime;
 if itemindex = 6 then choice := cTotDur;
 if itemindex = 7 then choice := cMeanp;
 if itemindex = 8 then choice := cMedianp;
 if itemindex = 9 then choice := cMaxp;


 vIdSelection.SortIntBuf( choice );
end;
end;
*)

procedure TFsortintbuf.OKBtnClick(Sender: TObject);
begin
 sorter2010( sortaspects.itemindex );
end;

procedure TFsortintbuf.SortAspectsClick(Sender: TObject);
begin
 sortindex := sortaspects.itemindex;
end;

procedure TFsortintbuf.FormActivate(Sender: TObject);
begin
// with vIdSelection do edit1.text := int2str( length( dynintbuf ) );
end;

procedure TFsortintbuf.FormCreate(Sender: TObject);
begin
 sortindex := sortaspects.itemindex;
end;

procedure TFsortintbuf.FormShow(Sender: TObject);
begin
 edit1.Text := inttostr( CountSelectedIDs( nprim+1, nnodes ) );
end;

end.


