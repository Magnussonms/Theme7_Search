unit ufrnetwork;

interface

uses 
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  vcltee.TeEngine, vcltee.Series, vcltee.TeeProcs, vcltee.Chart, vcltee.DbChart,
  Grids, StdCtrls, Buttons,
  ExtCtrls, utypes, ufrsg_saveas, Spin, types, udynlists, ComCtrls;

type
  Tfrnetwork = class(TFrame)
    ChartBook1: TPageControl;
    TabSheet1: TTabSheet;
    chartx1: TChart;
    BarSeries1: TBarSeries;
    TabSheet2: TTabSheet;
    Chartx2: TChart;
    BarSeries2: TBarSeries;
    NetworkPageControl: TPageControl;
    NetworkTabConnectionsByLevel: TTabSheet;
    NetworkTabConnectionsPerEventType: TTabSheet;
    advSGsaveas1: TStringGrid;
    advSGsaveas2: TStringGrid;
    Panel2: TPanel;
    Label1: TLabel;
    SpinEdit1: TSpinEdit;
    Label2: TLabel;
    Label4: TLabel;
    Edit4: TEdit;
    Label5: TLabel;
    Edit5: TEdit;
    connectionsEdit: TEdit;
//    procedure SpeedButton1Click(Sender: TObject);

    function UpChart1( ): boolean;
    function UpChart2( ): boolean;

//    procedure ShowSG( sg : TStringGrid );
    procedure ShowChart( chart : tchart );
    function  MakeConnectionMatrix( minlevel, maxlevel : integer ) : boolean;
    procedure FindLinks( kk : integer );
    procedure GetListOfLeaves;
    procedure FrameResize(Sender: TObject);
    procedure HideAllHere;
    function  AllHidden : boolean;
    procedure ShowResult;

    procedure SpeedButton5Click(Sender: TObject);

    procedure LinkingTravers( p : branch );

    function Run: boolean;
    procedure ChartBook1Change(Sender: TObject);
    procedure NetworkPageControlChange(Sender: TObject);
    procedure NetworkTabConnectionsByLevelBeforeShowPage(Sender: TObject);
    procedure NetworkTabConnectionsByLevelAfterShowPage(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
    procedure advsgsaveas1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

  private
     nx : integer;
    hilevel : integer;
    procedure EnsureGrids;
  public
    totx : integer;
    workarr, leaveswork : array[0..5000] of integer;
    leaves : Tintegerdynarray;
    nleaves : integer;
    ivisible : byte;
    networkkk : integer;
    maximumlevel : integer;
  end;

function MakeSG1( maxlev : integer; sg : TStringGrid ): boolean;
function MakeSG2( maxlev : integer; sg : TStringGrid; var totlinks : integer ): boolean;

var
    mat : array of array of shortint;

implementation
uses urawdata, umhstools, ubpfunctions, uvarioustools, utruth, uvariables,
idglobal, udinbuf, ustringgrid,udstring;

var

    list : tpattab;
    nn : integer;
    totlx : integer;

var A : tptermlist;

{$R *.dfm}

procedure Tfrnetwork.FrameResize(Sender: TObject);
begin
EnsureGrids;
NetworkPageControl.align := alclient;
chartbook1.Align      := alclient;

//panel1.Visible := not (dbchart1.Visible or dbchart2.Visible );

{
with mainform do
begin
  btcopy.Enabled := false;
  copy1.Enabled  := false;
  sbsave.Enabled := false;
  save1.Enabled  := false;
end;
}

end;

procedure Tfrnetwork.EnsureGrids;
begin
  if Assigned(advSGsaveas1) then
  begin
    advSGsaveas1.OnMouseDown := advsgsaveas1MouseDown;
  end;
end;

{if dbchart1.Visible or dbchart2.Visible then
with mainform do
begin
 btcopy.Enabled := true;
 copy1.Enabled  := true;
end;

if frsg_saveas1.Visible or frsg_saveas2.Visible then
with mainform do
begin
 sbsave.Enabled := true;
 save1.Enabled  := true;
end;

end; }

procedure Tfrnetwork.GetListOfLeaves;
var i, j : integer;
begin
nleaves := 0;
//with vtsp do
for i := 1 to nprim do
 for j := 1 to nprim do
  if ( mat[i-1,j-1] > 0 ) then
  begin
   if not AddIntIfnew( leaves, i  ) then exit;
   if not AddIntIfnew( leaves, j  ) then exit;
  end;
  nleaves := length( leaves );
end;

procedure Tfrnetwork.LinkingTravers( p : branch );
var z, w : integer;
begin
 if p <> nil then with p^ do
 begin

  LinkingTravers( left );

     if ( id > nprim ) and ( level <= maximumlevel ) then
     begin

       PatTermlist( id, A, nx );

       for z := 1 to nx do
       begin
        for w := z+1 to nx do
         if ( A[z] <= nprim ) and ( A[w] <= nprim ) and ( A[z] <> A[w] ) then
         begin
           if ( mat[ A[z]-1, A[w]-1 ] = 0 ) or ( level < mat[ A[z]-1, A[w]-1 ] ) then
           begin
            mat[ A[z]-1, A[w]-1 ]:= level;
            inc( workarr[ level ] );
            if level > hilevel then hilevel := level;
            inc( networkkk );
            inc( totx );

            if not inlist( leaves, A[z] ) then
            begin
             AddInt( leaves, A[z]  ) ;
             inc( leaveswork[ level ] );
            end;

            if not inlist( leaves, A[w] ) then
            begin
              AddInt( leaves, A[w] ) ;
              inc( leaveswork[ level ] );
            end;
           end;
          end;
        end;

     end;

   LinkingTravers( right );

 end;
end;

procedure Tfrnetwork.NetworkPageControlChange(Sender: TObject);
var i : integer;
begin
try
  screen.cursor := crhourglass;

  EnsureGrids;

  if assigned( mat ) then
  with NetworkPageControl do
  begin

    if not MakeSG2( spinedit1.Value, advSGsaveas2, totlx ) then exit;
    connectionsEdit.Text := inttostr( totlx );

    if ActivePageIndex = 0 then
    begin
      if not MakeSG1( spinedit1.Value, advSGsaveas1 ) then exit;

      if not AdvAdjustSingleColWidth( advSGsaveas1, 30, 8, 0 ) then exit;
      if not AdvAdjustSingleColWidth( advSGsaveas1, 30, 8, 1 ) then exit;

      if not AdvAdjustColWidths( advSGsaveas1, 2, 10, 16 ) then exit;
    //  if not AdvAdjustColWidths( advSGsaveas1, 2, 10, 16 ) then exit;
    end;

    if ActivePageIndex = 1 then
    begin
  //    if not MakeSG2( spinedit1.Value, advSGsaveas2, totlx ) then exit;

      if not AdvAdjustColWidths( advSGsaveas2, 0, 30, 16 ) then exit;
      if not AdvAdjustColWidths( advSGsaveas2, 4, 10, 16 ) then exit;
    end;
  end;
finally
  screen.cursor := crdefault;
end;
end;

procedure Tfrnetwork.NetworkTabConnectionsByLevelAfterShowPage(Sender: TObject);
begin
//advsgsaveas1.show;
end;

procedure Tfrnetwork.NetworkTabConnectionsByLevelBeforeShowPage(Sender: TObject);
begin
//advsgsaveas1.Hide;
end;

function Tfrnetwork.MakeConnectionMatrix( minlevel, maxlevel : integer ) : boolean;
var i, j, h, k, q, nx, lev, kk, last : integer;
begin
result := false;
try
  totx := 0;
  networkkk := 0;

  nleaves := 0;
  fillchar( leaves, sizeof( leaves ), 0 );
  fillchar( workarr, sizeof( workarr ), 0 );
  hilevel := -1;
  fillchar( leaveswork, sizeof( leaveswork ), 0 );

  finalize( mat );
  setlength( mat, Nprim, Nprim );
  for i := 0 to high( mat ) do
   for j := 0 to high( mat ) do mat[i,j] := 0;

  last := 0;
  kk := 0;
  maximumlevel := maxlevel;
  GetSelectedPats;

  for k := nprim+1 to nnodes do
     if IsSelected( k ) then
      if bp[k]^.level <= maxlevel then
       LinkingTravers( bp[ k ] );

  nleaves := length( leaves );
  edit4.Text := inttostr( nleaves );
  edit5.Text := inttostr( round( ( nleaves / Nprim ) * 100 ) );

except
 exit
end;
result := true;
end;

procedure Tfrnetwork.ChartBook1Change(Sender: TObject);
begin
with chartbook1 do
begin

  if ActivePageIndex = 0 then
   begin
     if not UpChart1 then Exit;
   end;

  if ActivePageIndex = 1 then
   begin
     if not UpChart2 then Exit;
   end;

end;
end;

procedure Tfrnetwork.FindLinks( kk : integer );
var j, ix : integer;
begin
  ix := kk;
  while ix < nn do
  begin
    inc( ix );
    for j := 1 to nprim do
        if ( InBuf( list, nn, j ) = false ) and ( mat[ list[ ix ]-1, j-1 ] > 0 ) then
        begin
         inc( nn );
         list[ nn ] := j;
        end;
  end;
end;

procedure Tfrnetwork.HideAllHere;
begin
 NetworkPageControl.Hide;
 chartbook1.Hide;
end;


procedure Tfrnetwork.advsgsaveas1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var s : string;
begin
  s := inttostr( TStringGrid(Sender).Col );
  showmessage( s );
end;

function  Tfrnetwork.AllHidden : boolean;
begin

result := not ( NetworkPageControl.visible or
                chartbook1.Visible );

end;

function MakeSG1( maxlev : integer; sg : TStringGrid  ): boolean;
var i, j :integer;
begin
result := false;
try

if nprim > 0 then
with sg do
begin

 ClearStringGrid2012(sg);

 colwidths[0] := 128;
 rowheights[0] := 20;
 rowcount := nprim+1;
 colcount := nprim+2;
 fixedcols := 2;

 ClearStringGrid2012( sg );

 {for i := 0 to nprim do
  for j := 0 to nprim do cells[ j, i ] := '';}

 cells[ 0, 0 ] := 'ID';
 cells[ 1, 0 ] := 'Event Type';
 for i := 1 to nprim do
 begin
  cells[ 0, i ] := inttostr(i);
  cells[ 1, i ] := eventtypelist[i-1];
 end;

 for i := 1 to nprim do
  for j := 1 to nprim do
   begin
    cells[ j+1, 0 ] := 'e' + inttostr(j);
    if ( mat[ i-1, j-1 ] > 0 ) and (mat[ i-1, j-1 ] <= maxlev )
     then Cells[ j+1, i ] := inttostr( mat[ i-1, j-1 ] );
   end;

end;

except
 exit
end;
result := true;
end;

function MakeSG2( maxlev : integer; sg : TStringGrid; var totlinks : integer ): boolean;
var i, j, k, maxcols  :integer;
begin
result := false;
try

 totlinks := 0;
 with sg  do
 begin

  ClearStringGrid2012(sg);

  rowcount := nprim+1;
  colcount := 200;
  maxcols  := -1;
  fixedcols := 4;
  fixedrows := 1;

  for i := 0 to nprim do
   for j := 0 to colcount-1 do cells[ j, i ] := '';

  cells[ 0, 0 ] := 'ID';
  cells[ 1, 0 ] := 'Event Type';
  cells[ 2, 0 ] := 'Freq';
  cells[ 3, 0 ] := 'Nlinked';

  for i := 1 to nprim do
  begin
   cells[ 0, i ] := inttostr( i );
   cells[ 1, i ] := eventtypelist[ i-1 ];
   cells[ 2, i ] := inttostr( nofnode( i  ));
   fillchar( list, sizeof(list), 0 );
   nn := 1;
   list[ 1 ] := i;
   for j := 1 to nprim do
   if (not InBuf( list, nn, j )) then
   begin
     if ( mat[ i-1, j-1 ] > 0 ) then
     begin
       inc( nn );
       if nn > maxcols then maxcols := nn;
       list[ nn ] := j;
       inc( totlinks );
     end;
     //FindLinks( nn-1 );
     cells[ 3, i ] := inttostr( nn-1 );
     for k := 2 to nn do
     begin
      cells[ k+2, i ] := inttostr( list[ k ] );
     end;
    end;
   end;
   colcount := maxcols+3;
  //edit2.Text := inttostr( totlinks );

 end;

except
 exit
end;
result := true;
end;

function Tfrnetwork.UpChart1( ): boolean;
var i, j :integer;
begin
result := false;
try

  with chartx1 do
  begin

    series[0].Clear;
    for i := 1 to hilevel do
     if ( workarr[i] > 0 ) and ( totx > 0 ) then
     series[0].AddXY( i, (workarr[i] / totx) * 100, '', clteecolor );

    update;
  end;

except
 exit
end;
result := true;
end;

function Tfrnetwork.UpChart2( ): boolean;
var i, j :integer;
begin
result := false;
try

  with chartx2 do
  begin
    series[0].Clear;
    for i := 1 to hilevel do
     if leaveswork[i] > 0 then
     series[0].AddXY( i, (leaveswork[i] /nleaves) * 100, '', clteecolor );

    update;
  end;

except
 exit
end;
result := true;
end;

function Tfrnetwork.Run: boolean;
var i: integer;
begin
result := false;
try

MakeConnectionMatrix( 1, spinedit1.value );

ivisible := ivisible mod 4;
if not ( ivisible in [0..3] ) then exit;

case ivisible of
  0 :  begin
         //if not MakeSG1( spinedit1.Value, advSGsaveas1 ) then exit;
         //ShowSG;
       end;
  1 :  begin
         //if not MakeSG2( spinedit1.Value, advSGsaveas2, totlx ) then exit;
         //edit2.Text := inttostr( totlx );
         //ShowSG;
       end;
  2 :  begin
         if not UpChart1 then Exit;
         //showchart( dbchart1 );
         chartbook1.ActivePageIndex := 0;
       end;
  3 :  begin
         if not UpChart2 then Exit;
         //showchart( dbchart2 );
         chartbook1.ActivePageIndex := 1;
       end;
end;

//finalize( mat );

except
 exit
end;
result := true;
end;

procedure Tfrnetwork.ShowChart( chart : tchart );
begin
NetworkPageControl.hide;
 with chart do
 begin
  if not visible then
  begin
   hideallhere;
   show;
  end;
 end;
 frameresize(self);
end;


procedure Tfrnetwork.ShowResult;
begin
ivisible := ( ivisible mod 4 );
 if ivisible in [0..3] then
 begin
  case ivisible of
   // 0 : ShowSG( advsgsaveas1 );
   // 1 : ShowSG( advsgsaveas2 );
    2 : Showchart( chartx1 );
    3 : Showchart( chartx2 );
   end;
  end;
end;


procedure Tfrnetwork.SpeedButton5Click(Sender: TObject);
begin
inc( ivisible );
ShowResult;
end;

procedure Tfrnetwork.SpinEdit1Change(Sender: TObject);
begin
if nprim > 0 then
 if spinedit1.Text <> '' then
  if AllStringCharsInSet( spinedit1.Text, '0123456789' ) then
  begin

    if strtoint( spinedit1.Text ) > getmaxselectionlevel then
      spinedit1.Text := inttostr( getmaxselectionlevel );

    run;
    NetworkPageControlChange( self );
    NetworkPageControl.show;
  end;
end;

initialization

 new(A);
 finalize( mat );

finalization

 Dispose(A);
 A := nil;

end.
