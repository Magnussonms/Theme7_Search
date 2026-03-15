unit uquantfilter;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, ExtCtrls, Buttons, ComCtrls, TdbDataSet, DB;

const

 maxparams = 6;

type

Tminmaxarr = array[ 1..maxparams, 1..2 ] of integer;

type
  Tfquantfilter = class(TForm)
    MaskEdit1: TMaskEdit;
    MaskEdit2: TMaskEdit;
    MaskEdit3: TMaskEdit;
    MaskEdit4: TMaskEdit;
    MaskEdit5: TMaskEdit;
    MaskEdit9: TMaskEdit;
    MaskEdit10: TMaskEdit;
    MaskEdit11: TMaskEdit;
    MaskEdit12: TMaskEdit;
    MaskEdit13: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel1: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    BitBtn3: TBitBtn;
    btclose: TBitBtn;
    ProgressBar1: TProgressBar;
    Label8: TLabel;
    MaskEdit6: TMaskEdit;
    MaskEdit7: TMaskEdit;

    procedure FormCreate(Sender: TObject);

    procedure MaskEdit1Exit(Sender: TObject);
    procedure MaskEdit9Exit(Sender: TObject);
    procedure MaskEdit1Enter(Sender: TObject);    
    procedure MinMaxFilter2Form;
    procedure Form2MinMaxFilter;
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);

  private
   priormin, priormax : integer;
   priortext  : string;
   badpos : cardinal;
  public

  end;

function UpGetMhsQuantMinMax( dname : string ) : boolean;
function ExecMHSQuantSelection( table : ttdbtable; dname : string ) : boolean; overload;
function ExecMHSQuantSelection( table : TDataSet; dname : string ) : boolean; overload;

function ExecQuantFilter : boolean;
function NoChange : boolean;

var
  fquantfilter: Tfquantfilter;

  vals : array[1..maxparams] of integer;

  minmaxarr, minmaxfilter, minmaxcopy : Tminmaxarr;
  //MinMaxUpdated : boolean;

implementation
uses utuples, udmictoo, utspstats, ubpfunctions, udataiotools, uvariables, urecordcounters,
udaddmhs, idglobal, utypes, udatamodule, umhs, umhstools, uselbuftools,
  upromeminifile, ufsetscope, uforalltsps, urawdata, utruth, math;

{$R *.dfm}

function InitMinMaxArr : boolean;
var i : integer;
begin
result := false;
try
  for i := 1 to maxparams do
  begin
   minmaxarr[ i, 1 ] := 999999;
   minmaxarr[ i, 2 ] := -99999;
  end;
except
 exit
end;
result := true;
end;

function NoChange : boolean;
var i, j : integer;
begin
result := false;
for i := 1 to maxparams do
for j := 1 to 2 do
 if minmaxarr[ i, j ] <> minmaxfilter[ i, j ] then exit;
result := true;
end;

procedure GetPatParam( p : branch );
var dummy : double;
begin
try
if p <> nil then
  with p^ do
  begin
    vals[ 1 ] := n;
    vals[ 2 ] := len;
    vals[ 3 ] := level;
    vals[ 4 ] := nswitches;
    vals[ 5 ] := nactors;
    vals[ 6 ] := tuplelen;
  end;
except
 exit;
end;
end;

procedure Curr2minmax;
var i : integer;
begin
  for i := 1 to maxparams do
  begin
   minmaxarr[ i, 1 ] := min( minmaxarr[ i, 1 ], vals[ i ] );
   minmaxarr[ i, 2 ] := max( minmaxarr[ i, 2 ], vals[ i ] );
  end;
end;



{function Curr2minmax2010 : boolean;
var i : integer;
begin

end; }

procedure Tfquantfilter.MinMaxFilter2Form;
begin

 begin
  maskedit1.text  := inttostr( round( minmaxarr[ 1, 1 ]) );
  maskedit9.text  := inttostr( round( minmaxarr[ 1, 2 ]) );

  maskedit2.text  := inttostr( round( minmaxarr[ 2, 1 ]) );
  maskedit10.text := inttostr( round( minmaxarr[ 2, 2 ]) );

  maskedit3.text  := inttostr( round( minmaxarr[ 3, 1 ]) );
  maskedit11.text := inttostr( round( minmaxarr[ 3, 2 ]) );

  maskedit5.text  := inttostr( round( minmaxarr[ 4, 1 ]) );
  maskedit13.text := inttostr( round( minmaxarr[ 4, 2 ]) );

  maskedit4.text  := inttostr( round( minmaxarr[ 5, 1 ]) );
  maskedit12.text := inttostr( round( minmaxarr[ 5, 2 ]) );

  maskedit6.text  := inttostr( round( minmaxarr[ 6, 1 ]) );
  maskedit7.text  := inttostr( round( minmaxarr[ 6, 2 ]) );

 end;
end;

procedure Tfquantfilter.Form2MinMaxFilter;
begin
// begin
  minmaxfilter[ 1, 1 ] := strtoint( maskedit1.text );
  minmaxfilter[ 1, 2 ] := strtoint( maskedit9.text );

  minmaxfilter[ 2, 1 ] := strtoint( maskedit2.text );
  minmaxfilter[ 2, 2 ] := strtoint( maskedit10.text );

  minmaxfilter[ 3, 1 ] := strtoint( maskedit3.text );
  minmaxfilter[ 3, 2 ] := strtoint( maskedit11.text );

  minmaxfilter[ 4, 1 ] := strtoint( maskedit5.text );
  minmaxfilter[ 4, 2 ] := strtoint( maskedit13.text );

  minmaxfilter[ 5, 1 ] := strtoint( maskedit4.text );
  minmaxfilter[ 5, 2 ] := strtoint( maskedit12.text );

  minmaxfilter[ 6, 1 ] := strtoint( maskedit6.text );
  minmaxfilter[ 6, 2 ] := strtoint( maskedit7.text );
 //end;
end;

function UpdateMinMax : boolean;
var i  : integer; xmin, xmax: integer;
saveplace : tbookmark;
begin
result := false;
try

  InitMinMaxArr;

xmin := maxint;
xmax := - maxint;
for I := nprim+1 to nnodes do
begin

  if tupleslist[ i, 0 ] < xmin then
   xmin := tupleslist[ i, 0 ];

  if tupleslist[ i, 0 ] > xmax then
   xmax := tupleslist[ i, 0 ];
end;

  if nnodes > nprim then
  for i := nprim+1 to nnodes do
  if IsSelected(i) then
  begin
   GetPatParam( bp[ i ] );
   Curr2minmax;
  end;

except
 exit;
end;
result := true;
end;

function UpGetMhsQuantMinMax( dname : string ) : boolean;
var i :integer;
begin
result := false;
try

  if not InitMinMaxArr then exit;

  with dm.MHStable do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
         filtered := false;
         filter := 'dataname =' + quotedstr( dname );
         filtered := true;
        end;

        first;

        while not eof do
        begin


          if fieldbyname('selected').asboolean then
          begin

            edit;

            vals[ 1 ] := fieldbyname('n').asinteger;
            vals[ 2 ] := fieldbyname('length').asinteger;
            vals[ 3 ] := fieldbyname('level').asinteger;
            vals[ 4 ] := fieldbyname('nswitches').asinteger;
            vals[ 5 ] := fieldbyname('nactors').asinteger;

            for i := 1 to maxparams do
            begin
             minmaxarr[ i, 1 ] := min( minmaxarr[ i, 1 ], vals[ i ] );
             minmaxarr[ i, 2 ] := max( minmaxarr[ i, 2 ], vals[ i ] );
            end;

          end;

           next;

        end;

     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function ExecMHSQuantSelection( table : ttdbtable; dname : string ) : boolean;
var j, k : integer;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        if dname <> '' then
        begin
         filtered := false;
         filter   := 'dataname =' + quotedstr( dname ) {+ ' AND ' +  'selected = ' + quotedstr( 'true' ) };
         filtered := true;
        end;

        first;

        while not eof do
        begin

           if fieldbyname('selected').asboolean then
           begin

              edit;

              vals[ 1 ] := fieldbyname('n').asinteger;
              vals[ 2 ] := fieldbyname('length').asinteger;
              vals[ 3 ] := fieldbyname('level').asinteger;
              vals[ 4 ] := fieldbyname('nswitches').asinteger;
              vals[ 5 ] := fieldbyname('nactors').asinteger;
         //     vals[ 6 ] := fieldbyname('naltern').asinteger;

              k := 0;
              for j := 1 to maxparams do
              begin
               inc ( k );
               if not inrange( vals[ k ], minmaxfilter[ k, 1 ], minmaxfilter[ k, 2 ] )then
               begin
                edit;
                fieldbyname('selected').asboolean := false;
               end;
              end;

           end;

         next;
        end;

     finally
       if filtered then filtered := false;
       if state in [ dsedit] then post;
       edit;
       enablecontrols;
     end;

  end;

except
 exit
end;
result := true;
end;

function ExecMHSQuantSelection( table : TDataSet; dname : string ) : boolean;
var j, k : integer;
begin
result := false;
try
  if table = nil then exit;
  with table do
  begin
    if not active then exit;
    try
      disablecontrols;
      if dname <> '' then
      begin
      filtered := false;
      filter   := 'dataname =' + quotedstr( dname );
      filtered := true;
      end;

      first;
      while not eof do
      begin
        if fieldbyname('selected').asboolean then
        begin
          edit;
          vals[ 1 ] := fieldbyname('n').asinteger;
          vals[ 2 ] := fieldbyname('length').asinteger;
          vals[ 3 ] := fieldbyname('level').asinteger;
          vals[ 4 ] := fieldbyname('nswitches').asinteger;
          vals[ 5 ] := fieldbyname('nactors').asinteger;

          k := 0;
          for j := 1 to maxparams do
          begin
          inc ( k );
          if not inrange( vals[ k ], minmaxfilter[ k, 1 ], minmaxfilter[ k, 2 ] )then
          begin
           edit;
           fieldbyname('selected').asboolean := false;
          end;
          end;
        end;
        next;
      end;
    finally
     if filtered then filtered := false;
     if state in [ dsedit] then post;
     edit;
     enablecontrols;
    end;
  end;
except
 exit
end;
result := true;
end;

{
function UpQuantMHSminmax : boolean;
var i  : integer;
saveplace : tbookmark;
begin
result := false;
try

  InitMinMaxArr;

  if nnodes > nprim then
  for i := nprim+1 to nnodes do
  if IsSelected(i) then
  begin
   GetPatParam( bp[i] );
   Curr2minmax;
  end;

except
 exit;
end;
result := true;
end;
}

procedure Tfquantfilter.FormCreate(Sender: TObject);
begin
 priormin := -9999999;
 priormax := 999999;
 priortext := '';

 UpActorsAndSwitches;
 UpdateMinMax;

end;

procedure Tfquantfilter.MaskEdit1Enter(Sender: TObject);
begin
 priortext  := Tmaskedit(sender).Text;
//  showmessage('Berlin 10.1 modification');
 if IsPosInteger( Tmaskedit(sender).text ) then
 begin
  priormin := strtoint( Tmaskedit(sender).Text );
  priormax := strtoint( Tmaskedit(sender).Text );  
 end;
end;

procedure Tfquantfilter.MaskEdit1Exit(Sender: TObject);
begin
if not IsPosInteger(Tmaskedit(sender).Text ) then
  Tmaskedit(sender).Text := priortext;

//  showmessage('Berlin 10.1 modification');

if Tmaskedit(sender).Text <> '' then  
if strtoint( Tmaskedit(sender).Text ) < priormin then
begin
   Tmaskedit(sender).Text := priortext;
   showmessage('Sub-setting: The new value must be higher.');
 end
end;

procedure Tfquantfilter.MaskEdit9Exit(Sender: TObject);
begin
if not IsPosInteger(Tmaskedit(sender).Text ) then
  Tmaskedit(sender).Text := priortext;

//    showmessage('Berlin 10.1 modification');

if Tmaskedit(sender).Text <> '' then
if strtoint( Tmaskedit(sender).Text ) > priormax then
begin
   Tmaskedit(sender).Text := priortext;
   showmessage('Sub-setting: The new value must be lower.');
 end

end;


procedure Tfquantfilter.FormShow(Sender: TObject);
var s : string;
begin
// UpdateMinMax;

 s := currentdataname;

 if fsetscope.ScopeGr.ItemIndex = 1 then s := '';

 if not UpGetMhsQuantMinMax( s ) then exit;

 MinMaxFilter2Form;
end;


function ExecQuantFilter : boolean;
var i, j : integer; sel: boolean;
begin
result := false;
try

   sel := false;
   if nnodes > nprim then
   for i := nprim+1 to nnodes do
   if IsSelected( i ) then
   begin
     GetPatParam( bp[ i ] ); // param values of pattern stored in vals[ ]
     for j := 1 to maxparams do
      if not inrange( vals[ j ], minmaxfilter[ j, 1 ], minmaxfilter[ j, 2 ] )then
      begin
       unselect(i);
       sel := true;
      end;
   end;

   if sel then
    with dm.basetable do
     if not updatemhsselection( dm.mhstable, fieldbyname('dataname').asstring, true ) then exit;

except
 exit
end;
result := true;
end;


procedure Tfquantfilter.BitBtn3Click(Sender: TObject);
begin
try

 Form2minmaxfilter;

 btclose.Enabled := false;


finally
 btclose.enabled := true;
end;
end;

end.
