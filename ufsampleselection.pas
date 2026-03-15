unit ufsampleselection;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls,
  utypes;

type

  Tfsampleselection = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    Label3: TLabel;
    Edit3: TEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Label5: TLabel;
    Edit4: TEdit;
    procedure OKBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public

  end;

//Function FilterBySample : boolean;

var
  fsampleselection: Tfsampleselection;

  arr, not_arr, all_arr : Tdynintpair;

implementation
uses umhstools, udatamodule, urawdata, ubpfunctions, umpmtfunctions, uobspertools, utruth, uvariables,
uforalltsps, ufsetscope, udstring, math;

{$R *.dfm}

Function IsInArr( x : integer; xarr : T2Dintegerdynarr ) : boolean;
var i : integer;
begin
 result := true;
 for i := 0 to high( xarr ) do
 begin
  if ( x >= xarr[ i, 1 ] ) and (  x <= xarr[ i, 2 ] ) then exit;
 end;
 result := false;
end;

Function FilterBySample : boolean;
var id, i, j, k : integer; qq : boolean;
begin
result := false;
try

 for id := nprim+1 to nnodes do
 if IsSelected( id ) then
 with bp[ id ]^ do
 begin

   //-------------------------------------------------------------------------
   qq := false;
   if assigned( arr ) then
   begin

      for i := 0 to high( arr ) do // must be found in at least one of these periods
      begin
        if not qq then
        for j := 1 to n do
        if inrange( inpernum( sert( b_ser, j )), arr[ i, 0 ], arr[ i, 1 ] ) then
        begin
          qq := true;
          break;
        end;
      end;

      if not qq then // found in none of these periods
       unselect( id );
   end;

   //-------------------------------------------------------------------------
   qq := false;
   if assigned( not_arr ) then // must not be found in a single one of these periods
   for i := 0 to high( not_arr ) do
    if isselected( id ) then
     for j := 1 to n do
      if inrange( inpernum( sert( b_ser, j )), not_arr[ i, 0 ], not_arr[ i, 1 ] ) then
      begin
        unselect( id );
        break;
      end;

   //-------------------------------------------------------------------------
   if assigned( all_arr ) then // must be found in each and every one of these periods
   begin
    for i := 0 to high( all_arr ) do
    if isselected( id ) then
    begin

       for k := all_arr[ i, 0 ] to all_arr[ i, 1 ] do
         if isselected( id ) then
         begin

            qq := false;
            for j := 1 to n do
            if ( inpernum( sert( b_ser, j )) =  k ) then
            begin
              qq := true;
              break;
            end;

            if not qq then unselect( id );

         end;

     end;
   end;
 end;

 if not updatemhsselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring, true ) then exit;
except
 exit;
end;
result := true;
end;



procedure Tfsampleselection.OKBtnClick(Sender: TObject);
begin

 GetAllPairs( edit1.text, arr );

 GetAllPairs( edit2.text, not_arr );

 GetAllPairs( edit4.text, all_arr );

try
 screen.cursor := crhourglass;
 fsetscope.ShowModal;
 screen.cursor := crhourglass;
 if fsetscope.ModalResult = mrok then
 begin

   case fsetscope.ScopeGr.itemindex of
     0 : if not FilterBySample then exit;
     1 : if not ForAllBaseBool( FilterBySample, 2, true, 1 ) then exit;
   end;

 end;   
 finally
  screen.cursor := crdefault;
 end;

end;

procedure Tfsampleselection.FormShow(Sender: TObject);
begin
 edit3.Text := inttostr( GetNPeriods );
end;

{
Function FilterPatBySample( id : integer ) : integer;
var i, j, k : integer; ok : boolean;
begin
result := 0;
try

 ok := false;
 if id > nprim then
 with bp[ id ]^ do
 begin

   if assigned( arr ) then
   begin

      for i := 0 to high( arr ) do // in some
      begin
       for j := 1 to n do
        if ( inpernum( sert( b_ser, j )) >=  arr[ i, 0 ] ) and
           ( inpernum( sert( b_ser, j )) <=  arr[ i, 1 ] ) then
           begin
            ok := true;
            break;
           end;
           if ok then break;
      end;

      if not ok then
      begin
       unselect( id );
       exit;
      end;

   end;

   if assigned( not_arr ) then // in none
   for i := 0 to high( not_arr ) do
   for j := 1 to n do
    if ( inpernum( sert( b_ser, j )) >=  not_arr[ i, 0 ] ) and
       ( inpernum( sert( b_ser, j )) <=  not_arr[ i, 1 ] ) then
       begin
        unselect( id );
        break;
       end;

   if assigned( all_arr ) then // in all
   begin
    for i := 0 to high( all_arr ) do
     for k := all_arr[ i, 0 ] to all_arr[ i, 1 ] do
     begin
      ok := false;
      for j := 1 to n do
       if ( inpernum( sert( b_ser, j )) =  k ) then
       begin
         ok := true;
         break;
       end;

      if not ok then
      begin
       unselect( id );
       exit;
      end;
     end;
   end;
 end;
except
 exit;
end;
result := 0;
end;
}

end.
