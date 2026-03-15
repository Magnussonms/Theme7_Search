unit ufassociatestests;

interface

uses
    Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,
  Menus, Grids, BaseGrid, AdvGrid,
  Vcl.DBGrids, ExtCtrls, vcltee.TeeProcs, vcltee.TeEngine, vcltee.Chart, StdCtrls,
  vcltee.Series, types,
  ufrexongraph, AdvObj, AdvUtil;

type
  Tfassociatestests = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Open1: TMenuItem;
    ests1: TMenuItem;
    SearchAssociates: TMenuItem;
    DBAdvGrid1: TDBGrid;
    Button1: TButton;
    trials1: TMenuItem;
    Chart1: TChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TPointSeries;
    procedure Open1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SearchAssociatesClick(Sender: TObject);
    //function FindAllPackets( searchparam : Tintegerdynarray ) : integer;
    procedure trials1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

//    function FindAllPackets( searchparam : Tintegerdynarray ) : integer;
//    function FindPacketsInAllTsps( i1, i2, j1, j2 : integer ) : boolean;


var
  fassociatestests: Tfassociatestests;

implementation
uses umystatsandstrings,
utruth, urawdata, ufpackettypesetting, udatamodule, utypes, udirectorytools, udataiotools, udaddmhs,
uvariables, ufsetscope, uvvtopening, umhs, uobspertools, usertools, udyncounters, ufiletools, usearchparameters,
  uintervals, math, udyntools, udynsertools, ubpfunctions, uio24, uselbuftools,
  ucharttools, upacketfunctions, upacket2010;

{$R *.dfm}


procedure Tfassociatestests.FormShow(Sender: TObject);
begin
 //projectpath := 'C:\Documents and Settings\Magn�s\My Documents\Theme2009beta\ChildrenT6';
 //setcurrentdir( projectpath );
 //currentdataname :=  'children1';
(*

   chart1.Align := alclient;

   With dm.BaseTable do
   begin
    close;
    databasename := projectpath;
    tablename    := 'base';
    open
   end;

   OpenVVT;
   readpatterns := true;
   if InRawAndPatternDat( currentdataname )
       then showmessage('Data has been read');
*)
end;

procedure Tfassociatestests.Open1Click(Sender: TObject);
begin
  (*
    with od1 do
     if execute then
     begin

       projectpath := addbackslashs( getcurrentdir );

       if assigned( vmhs ) then freeandnil( vmhs );

       OpenVVT;

       readpatterns := true;
       if not InRawAndPatternDat( filename )
          then showmessage('Error reading data');

       currentdataname := justnames( filename );

     end;
 *)
end;

procedure Tfassociatestests.trials1Click(Sender: TObject);
var i, iw : integer; found : boolean;  etser, etcountarr, dserlencounts, assoccountarr : tintegerdynarray; p : extended;
begin
randomize;
found := false;
  currsearchparam[ ipacketsigncrit ] := 0.05;
// associatesigncrit := dm.BaseTable.FieldByName('packetdetection').AsFloat;
  currsearchparam[ ipacketminoccs ]  := 2;
  currsearchparam[ ipacketbasemaxoccs ] := packetbasemaxoccurrences;

with chart1 do
begin
  leftaxis.Automatic := false;
  leftaxis.Minimum   := 0;
  leftaxis.Maximum   := 10;
  leftaxis.visible := false;

  bottomaxis.Automatic := false;
  bottomaxis.Minimum   := 0;
  bottomaxis.Maximum   := 13000;
end;

finalize( assoccountarr );
finalize( dserlencounts );
finalize( etcountarr );
p := 999;
iw := 0;
while not found do
begin

  // set the data:

  //SetDoubleSeries1( Q );

  if not CreateDoubleRandomSeries( basedoubleser, random(15) +2, fgetobstime  ) then exit;

  if not IncIntegerDynList( dserlencounts, length( basedoubleser[0] ), 1 ) then exit ;

  //SetSeries( etser );
  if not NewCreateRandomSeries( etser, random(length( basedoubleser )*8) + 2, fgetobstime ) then exit;
  if not IncIntegerDynList( etcountarr, length( etser ), 1 ) then exit ;

  //end setting the data

  if not PosNegAssociateTest( 0, etser, p ) then exit;

  if p < currsearchparam[ ipacketsigncrit ] then
  begin

   with chart1 do
   for i  := 0 to seriescount-1 do
   begin
    series[i].Clear;
   end;

  // if not DoubleSeries2SegmentChart( chart1, 2, packetser, 3 ) then exit;

  // if not DoubleSeries2SegmentChart( chart1, 0, Q, 4 ) then exit;

   if not Series2Chart( chart1, 1, etser, 5, 0 ) then exit;

   if not IncIntegerDynList( assoccountarr, length( basedoubleser[0] ), 1 ) then exit ;

   showmessage('p=' + floattostr( p ));

   inc( iw );
   if iw > 1000 then
    found := true;
  end;

end;
end;

procedure Tfassociatestests.SearchAssociatesClick(Sender: TObject);
begin

  currsearchparam[ ipacketsigncrit ] := 0.005;
// associatesigncrit := dm.BaseTable.FieldByName('packetdetection').AsFloat;
  currsearchparam[ ipacketminoccs ]  := 2;
  currsearchparam[ ipacketbasemaxoccs ] := packetbasemaxoccurrences;

  fpackettypesetting.ShowModal;
  if fpackettypesetting.ModalResult <> mrok then
  begin
   freeandnil( fpackettypesetting );
   showmessage('Error setting packet search parameters');
   exit;
  end;

//  if not SetFieldValueInTable( dm.basetable, 'packetdetection', packetsigncrit ) then exit; //??

try

//   fsetscope := tfsetscope.create(self);
   fsetscope.ShowModal;

   screen.cursor := crhourglass;

  { if not SearchForAssociatesAndPackets then
     showmessage('Failed'); }

 finally

   screen.cursor := crdefault;
//   freeandnil( fsetscope );

 end;
end;

end.
