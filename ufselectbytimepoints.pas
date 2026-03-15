unit ufselectbytimepoints;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  Tfselectbytimepoints = class(TForm)
    Eventcombo: TComboBox;
    BeforeAfterGroup: TRadioGroup;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GR: TRadioGroup;
    Label1: TLabel;
    Label2: TLabel;
    edit1: TEdit;
    procedure edit1Change(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EventcomboChange(Sender: TObject);
  private
    { Private declarations }
  public
    splitpoint, xt : integer;
  end;

var
  fselectbytimepoints: Tfselectbytimepoints;

implementation
uses umystatsandstrings,  ubpfunctions, udmictoo, umhstools, uobspertools, umpmtfunctions, udexclud, uvarioustools, utruth,
uvariables,  TdbDataSet, DB, udaddmhs, umathlog, urawdata, umhs,
usertools, utypes, ufsetscope, udatamodule, Main, math,
udataiotools;

{$R *.dfm}



procedure Tfselectbytimepoints.EventcomboChange(Sender: TObject);
var procent : integer;
begin

label2.hide;
edit1.Enabled := false;
edit1.ReadOnly := true;

with gr do
case ItemIndex of

 0 : begin
      eventcombo.Enabled := true;
      edit1.ReadOnly := true;
      edit1.Enabled := false;
      if eventcombo.ItemIndex > -1 then
      begin
       edit1.text := inttostr( sert( bp[ eventcombo.ItemIndex+1 ]^.b_ser, 1 ));
       splitpoint := strtoint( edit1.Text );
      end;
     end;

 1 : begin
      eventcombo.Enabled := true;
      edit1.ReadOnly := true;
      edit1.Enabled := false;
      if eventcombo.ItemIndex > -1 then
      begin
        edit1.text := inttostr( sert( bp[ eventcombo.ItemIndex+1 ]^.b_ser, nofnode( eventcombo.ItemIndex+1 ) ));
        splitpoint := strtoint( edit1.Text );
      end;  
     end;

 2 : begin
      eventcombo.Enabled := false;
      edit1.Enabled := true;
      edit1.ReadOnly := false;
      label2.show;
      procent := -1;

      if IsPosInteger( edit1.Text )
       then procent := strtoint( edit1.text );

       if ( edit1.text <> '' ) and (not inrange( procent, 1, 100 )) then
       begin
        showmessage('% Split Point must be an integer between 1 and 100');
        exit;
       end;

       with beforeaftergroup do
       begin
        if itemindex = 0 then xt := getobsstart;
        if itemindex = 1 then xt := getobsend;
       end;

       splitpoint := TimeProcentToAbs( procent );

     end;

 3 : begin
      edit1.clear;
      eventcombo.Enabled := false;
      edit1.Enabled := true;
      edit1.ReadOnly := false;
      splitpoint := -1;
      
      if IsPosInteger( edit1.Text ) then splitpoint := strtoint( edit1.Text );

      if not inrange( splitpoint, getobsstart, getobsend ) then
      begin
        showmessage('Split Point must be an integer between (inclusive)' + inttostr( getobsstart ) + ' and ' + inttostr( getobsend ));
        exit;
      end;
     end;
     
end;

bitbtn1.Enabled := edit1.Text <> '';
end;

procedure Tfselectbytimepoints.FormShow(Sender: TObject);
begin
bitbtn1.Enabled := edit1.Text <> '';
if not assigned( vmhs ) then exit;
 eventcombo.Items.Assign( EventTypeList );
 eventcombo.Text := 'Select Event-Type';

 EventcomboChange(self);
end;

function PatIntervalSelection( c : byte; t1, t2 : integer): boolean;
var i, nn : integer; off : boolean;
begin
result := false;
if not assigned( vmhs ) then exit;

try
 with vmhs do
 begin
  GetSelectedPats;
  nn := nselected;
  for i := nprim+1 to nnodes do
  begin
   off := false;

   if IsSelected( i ) then
   case c of
    0 : if not PatSersOnlyInInterval( i, t1, t2 )
         then off := true;
    1 : if not PatSersNeverInInterval( i, t1, t2 )
         then off := true;
    2 : if not PatSersBothInsideandOutsideInterval( i, t1, t2 )
         then off := true;
    3 : if not ( PatSersOnlyInInterval( i, t1, t2 ) or PatSersNeverInInterval( i, t1, t2 ) )
         then off := true;
   end;

   if off then
   begin
    unselect( i );
    //SetExclude( i, false );
   end;
  end;
 end;

except
 exit
end;

GetSelectedPats;
result := nn > nselected;
end;


procedure Tfselectbytimepoints.BitBtn1Click(Sender: TObject);
var k : byte;  bm : tbookmark;
begin

(*
   bm := nil;

   EventcomboChange(self);

   with beforeaftergroup do
    if ItemIndex < 2
    then k := 0
    else k := itemindex;

  // fsetscope := tfsetscope.create(self);
   fsetscope.ShowModal;

   case fsetscope.ScopeGr.ItemIndex of
    0 : if PatIntervalSelection( k, min( xt, splitpoint ), max( xt, splitpoint) ) then
        begin
         outtsp( currentdataname );
         with dm.basetable do
         begin
          edit;
          fieldbyname('FullSet').asstring := 'N';
         end;
        end;

    1 : begin

         freeandnil( vmhs );
         vmhs := tmhs.create;
         with dm.basetable do
         try
          with vmhs do
          begin
           bm := getbookmark;
           disablecontrols;
           first;
           while not eof do
           begin
             readpatterns := true;
             mainform.getdata( 1, true );
             if PatIntervalSelection( k, min( xt, splitpoint ), max( xt, splitpoint) )then
             begin
              Outtsp( fieldbyname('dataname').AsString );
              fieldbyname('FullSet').asstring := 'N';
             end;
            next;
           end;
          end;
          finally
            if bm <> nil then
             if not isempty then
              gotobookmark( bm );
            enablecontrols;
            mainform.GetData( 255, true );
         end;

        end;
    end;

*)
 // freeandnil( fsetscope );
end;

procedure Tfselectbytimepoints.edit1Change(Sender: TObject);
begin
bitbtn1.Enabled := (edit1.Text <> '') and (IsStrNumeric(edit1.Text , '0123456789' ));
end;

end.

