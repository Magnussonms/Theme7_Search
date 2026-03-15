unit ueventintervalselection;

interface

uses
  utypes, types, Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, FireDAC.Comp.Client, Data.DB;

type
  Tfeventintervalselection = class(TForm)
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    btOK: TBitBtn;
    BitBtn2: TBitBtn;
    RG: TRadioGroup;
    Edit1: TEdit;
    Label1: TLabel;
    procedure btOKClick(Sender: TObject);
    procedure ComboBox2Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
//    function PatternCountsBySampleAndIntervalSeries( id1, id2 : integer ): boolean;
    procedure ComboBoxEventHandler(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
  public

  end;

//function SelectByDoubleSeries( i1, i2 : integer; intdser : Tdyndouble_Series; option : byte ) : boolean ;

var
  feventintervalselection: Tfeventintervalselection;

  etname1, etname2 : string;

tx : text;

implementation
uses uio24, umhstools, urawdata, uobspertools, ubpfunctions, utruth, uvariables, udiotool, upatout, idglobal, udatamodule,
uintervals, udyncounters, udyntools, umhs, math, uintervalcharting, udaddmhs, usertools, udynsertools,
ushowprogress, udoubleseries, udistandtest, {ubintest2011,} ufsetscope, udynlists, uproject, upattools, uselbuftools;

{$R *.dfm}

var dAB    :  tdoublempp;
    dslist : tdyndouble_series_list;
    inout : integer;


procedure Tfeventintervalselection.FormCreate(Sender: TObject);
begin
 edit1.text := floattostr( 0.01 );
end;

procedure Tfeventintervalselection.FormShow(Sender: TObject);
begin

 btOK.Enabled := false;

 finalize( dAB );

 combobox1.Items.Assign( eventtypelist );
 combobox2.Items.Assign( eventtypelist );

 if fsetscope.scopegr.itemindex > 0 then
 begin
  if not UpProjectCommonEventTypes then exit;
  combobox1.Items.Assign( ETsFoundInAllFiles );
  combobox2.Items.Assign( ETsFoundInAllFiles );
 end;

 combobox1.Text := 'Select Start Event-Type';
 combobox2.Text := 'Select Stop  Event-Type';

end;

procedure Tfeventintervalselection.ComboBoxEventHandler(Sender: TObject);
begin
  btOK.Enabled := ( combobox1.ItemIndex > -1 ) and ( combobox2.ItemIndex > -1 );
end;

(*
function SelectByDoubleSeries( i1, i2 : integer; intdser : Tdyndouble_Series; option : byte ) : boolean ;
var  i, j, k, id1, id2, tot: integer;
dser    : Tdyndouble_Series;
counts : tintegerdynarray;
begin
result := false;
try
   for i := i1 to i2 do
     if IsSelected( i ) then
     begin

        if not DoubleSeries2Dyn( i, dser ) then exit;

        if option {radiogroup1.ItemIndex} = 0 then
        begin
          if not CountAintervalsInBintervals( dser, intdser, true, counts, tot ) then break ;
          if tot = 0 then unselect( i );
        end;

        if option {radiogroup1.ItemIndex} = 1 then
        begin
          if not CountAintervalsInBintervals( dser, intdser, true, counts, tot ) then break ;
          if tot < nofnode( i ) then unselect( i );
        end;

     end;
except
 exit
end;
result := true;;
end;
*)

procedure Tfeventintervalselection.ComboBox2Change(Sender: TObject);
begin
  btOK.Enabled := ( combobox1.ItemIndex > -1 ) and ( combobox2.ItemIndex > -1 );
end;

function CheckEventTypeWindowsLocal( table : TDataSet; filterstr : string; intervals : tdyndouble_series; test : boolean; maxp : extended ): boolean;
var id, nofnode, firstpatid, ninside, noutside, nalsopartlyinside, tinside, toutside, tim, nq, indur, outdur, totoverlap, adur : integer;
acounts, bcounts : tintegerdynarray;
begin
result := false;
try

 with table do  //mhstable {or mhsrandomtable}
  if not isempty then
  begin

    filtered := false;
    filter   := filterstr;
    filtered := true;

    tinside    := double_series_intervalsum( intervals );
    toutside   := fgetobstime - tinside;

    first;
    firstpatid := fieldbyname('id').asinteger;

    while not eof do
    begin
      if fieldbyname('selected').asboolean then
      begin

         id      := fieldbyname('id').asinteger;
         nofnode := fieldbyname('n').asinteger;

         if nofnode <> length( dslist[ id - firstpatid, 0 ] ) then
         begin
           exit;
         end;

         if not GetIntervalSeriesOverlapsize( dslist[ id - firstpatid ], intervals, acounts, bcounts, totoverlap ) then exit;

         if not test then
         case inout of

           0 : if totoverlap <= 0 then
               begin
                edit;
                fieldbyname('selected').asboolean := false;
               end;

           1 : if totoverlap > 0 then
               begin
                edit;
                fieldbyname('selected').asboolean := false;
               end;

         end;

         if test then
         begin

           adur := double_series_intervalsum( dslist[ id - firstpatid ] );

           if inout = 0 then
           begin
             nq  := totoverlap;
             tim := tinside
           end
           else
           begin
             nq := 0;
             tim := 0;
           end;

           if inout = 1 then
           begin
             nq  := adur - totoverlap;
             tim := fgetobstime - tinside
           end;

           if inout <= 1 then
            if GeneralTestESBPCSDaniel( adur, nq,  tim / fGetObsTime ) > maxp then
            begin
              edit;
              fieldbyname('selected').asboolean := false;
            end;

           if inout = 2 then
           begin
              if GeneralTestESBPCSDaniel( adur, totoverlap,  tinside / fGetObsTime ) <= maxp then
              begin
                edit;
                fieldbyname('selected').asboolean := false;
              end;

              if fieldbyname('selected').asboolean then
                if GeneralTestESBPCSDaniel( adur, adur-totoverlap,  ( fGetObsTime - tinside ) / fGetObsTime ) <= maxp then
                begin
                  edit;
                  fieldbyname('selected').asboolean := false;
                end;

           end;

        end;
      end;
      next; // next mhs(random)table
     end;
end;

except
 exit
end;
result := true;
end;

function GetRawSeriesOf( dname, etname : string; var ser : tintegerdynarray ): boolean;
var i, j :integer;
begin
result := false;
try

 finalize( ser );

 with dm.rawdatatable do
 begin
   filtered := false;
   filter   := 'dataname = ' + quotedstr( dname ) + ' and ' + 'eventtype = ' + quotedstr( ' ' + etname );
   filtered := true;

  while not eof do
  begin

    if not addint( ser, fieldbyname('time').asinteger ) then exit;

   next;
  end;

  filtered := false;

 end;

except
 exit
end;
result := true;
end;

function EventIntervalsSelection( table : TFDTable; scope : integer; test : boolean; maxp : extended; isRandom: boolean): boolean;
var i, j, firstpatid, id, nofnode, noutside, ninside, kinds, loops, start : integer;  tinside, toutside : integer;
a : Tdyndouble_Series; dname : string; sub : string; ser1, ser2 : tintegerdynarray; intervals : Tdyndouble_series;
begin
result := false;
try
 try

 if not dm.basetable.active then exit;
 if not table.active then exit;

 fshowprogress.show;

 with dm.basetable do
 begin
   if scope > 0 then first;
   while not eof do
   begin

      dname := dm.basetable.fieldbyname('dataname').asstring;
      sub := 'dataname = ' + quotedstr( dname );

      with fshowprogress do
      begin
       label1.caption := dname;
       progressbar2.max := recordcount;
       progressbar2.position := 0;
       progressbar2.show;

       label1.show;
       label2.hide;
       label3.hide;
      end;

      kinds := 0;
      loops := 0;
      start := 0;
      if isRandom then
      with table do
      begin
        last;
        kinds := fieldbyname('kind').asinteger;
        loops := fieldbyname('loop').asinteger;
        start := 1;
      end;

      fshowprogress.progressbar1.min := 0;
      fshowprogress.progressbar1.max := kinds * loops;
      if start =  1 then
      with fshowprogress.label2 do
      begin
       caption := 'analyzing random data results';
       show;
      end;
      application.processmessages;

      for i := start to kinds do
       for j := start to loops do
       begin

          if start = 1 then
           fshowprogress.progressbar1.position := i * j;
          application.processmessages;

          sub := 'dataname = ' + quotedstr( dname );

          if start = 1 then
          begin
           sub := sub + ' and kind = ' + quotedstr( inttostr( i ) );
           sub := sub + ' and loop = ' + quotedstr( inttostr( j ) );
          end;

          if not GetRawSeriesOf( dname, etname1, ser1 ) then exit;
          if not GetRawSeriesOf( dname, etname2, ser2 ) then exit;

          if not GetTableInterSeriesDurations( ser1, ser2, intervals ) then exit;

          if start = 0 then
            if not UpTableDoubleSeriesList( dm.doubleseriestable,       sub, dslist ) then exit;
          if start = 1 then
            if not UpTableDoubleSeriesList( dm.randomdoubleseriestable, sub, dslist ) then exit;

          if not CheckEventTypeWindowsLocal( TDataSet(table), sub, intervals, test, maxp ) then exit;

        end;
      if scope = 0 then
      begin
        result := true;
        exit;
      end;
    fshowprogress.progressbar2.position := recno;
    application.processmessages;
    next;
   end;
 end;
 if table.state in [ dsedit ] then
 begin
  table.post;
  table.edit;
 end;
finally
  table.filtered := false;
  fshowprogress.hide;
end;
except
 exit;
end;
result := true;
end;


procedure Tfeventintervalselection.btOKClick(Sender: TObject);
var xintdser : Tdyndouble_Series;
begin
try
 screen.cursor := crhourglass;

 inout := rg.itemindex;

 etname1 := combobox1.text;
 etname2 := combobox2.text;

{ if not GetInterSeriesDurationSeries( bp[ combobox1.ItemIndex+1 ]^.b_ser,
                                      bp[ combobox2.ItemIndex+1 ]^.b_ser, xintdser ) then exit; }

 if not EventIntervalsSelection( dm.mhstable, fsetscope.ScopeGr.ItemIndex,
                                 true, strtofloat( edit1.Text ), false ) then exit;

 if not dm.mhsrandomtable.IsEmpty then
   if not EventIntervalsSelection( dm.mhsrandomtable, fsetscope.ScopeGr.ItemIndex,
                                   true, strtofloat( edit1.Text ), true ) then exit;

finally
  screen.cursor := crdefault;
end;

end;

function CreateIntervalOccurrenceTable( datnam : string; id1, id2 : integer; split : integer; fileprefix : string ) : boolean;
var dAB : tdoublempp; i, j, t1, t2 : integer;  list, list2, patdurlist : Tstringlist;
   a, b, L : tintegerdynarray;
  id, xn, xlength, xlevel, n_inside, i_inside, n_outside, i_outside, beforeafter : integer;
  patstr : string;
begin
result := false;

if not assigned( vmhs )   then exit;
if not PatternsFound then exit;

List := tstringlist.create;
list.add('Dataname' + tab + 'SampleName' + tab + 'IntervalNumber' + tab + 'Patternid' + tab + 'Length' + tab + 'Level' +
tab + 'N' + tab + 'N_insample' + tab + 'n_ininterval' + tab + 'patternstring' );

with vmhs do
begin
 if SerId2DynIntarr( bp[ id1 {combobox1.ItemIndex +1} ]^.b_ser, a ) then
 if SerId2DynIntarr( bp[ id2 {combobox2.ItemIndex +1} ]^.b_ser, b ) then
 if not GetABDurIntervals( A, B, L, dAB ) then exit
 else
 begin
  for i := nprim+1 to nnodes do
  if IsSelected( i ) then
  begin
    //Get Noccs for this pattern per sample and ET-interval:
    for j := 1 to nofnode( i ) do
    begin
       //write to stringlist:
       {
       list.add( datnam + tab +
       inttostr( id ) + tab +
       inttostr( xn ) + tab +
       inttostr( xlength ) + tab +
       inttostr( xlevel ) + tab +
       inttostr( n_inside ) + tab +
       inttostr( n_outside ) + tab +
       inttostr( i_inside ) + tab +
       inttostr( i_outside ) + tab +
       inttostr( beforeafter ));
       }

    end;

   end;
  end;

  list.SaveToFile( fileprefix + '_' + datnam + '.txt' );
  freeandnil( list );

 end;

result := true;
end;
(*
function Tfeventintervalselection.PatternCountsBySampleAndIntervalSeries( id1, id2 : integer ): boolean;
var counts : tintegerdynarray; i, j, k, sampleno, ninsample, totoccs : integer;  dname, patstring : string;
doubleser, IntervalSer : Tdyndouble_Series; xx : tintegerdynarray;
begin
result := false;
try

dname := currentdataname;

optextwrite( tx, changefileext( 'PatCounts_' + dname , '.txt' ) );

Writeln( tx, 'Dataname' + tab + 'SampleName' + tab + 'SampleNumber' + tab + 'Id' +
tab + 'IntervalNumber' + tab + 'Length' + tab + 'Level' +
tab + 'N' + tab + 'N_insample' + tab + 'n_InInterval' {+ tab + 'patternstring'} );

for k := 1 to GetNPeriods do
begin

// Get the intervals to be considered for the counts:
 if not GetSampleInterSeriesDurationSeries( bp[ id1 ]^.b_ser, bp[ id2 ]^.b_ser, k, IntervalSer ) then exit;

 for i := 1 to nnodes do
  if IsSelected( i ) then
  begin

   //progressbar1.position := round( ((( i-nprim ) / (nnodes-nprim)) * 100 ) );

   if SampleDoubleSeries2Dyn( i, k, doubleser  ) then
    if CountAintervalsInBintervals( doubleser, IntervalSer, true, counts, totoccs ) then
    if totoccs > 0 then
     for j := 0 to high( counts ) do
      if min( IntervalSer[ 0, j ], IntervalSer[ 1, j ] ) > -1 then
      if counts[ j ] > 0 then
      begin
       //write to record to file:
       sampleno  := inpernum( max( IntervalSer[ 0, j ], IntervalSer[ 1, j ] ) );

       if sampleno <> k then
        showmessage('Sampleno error');

       if not SetSampleSubSetOfSer( k, doubleser[ 0 ], xx ) then exit;
       ninsample := length( xx );

       if not ninsample = NpointsInInterval( bp[ i ]^.b_ser, getPeriodStartOrEnd( sampleno, 1 ), getPeriodStartOrEnd( sampleno, 2 ))
        then showmessage('Ninsample error');
       
       patelestring( true, i, false, false, patstring );

       writeln( tx, Dname + tab + periodlabels[ sampleno-1 ] + tab + inttostr( sampleno ) + tab  + inttostr( i ) + tab + inttostr( j+1 ) + tab +
        inttostr( lengthofnode( i )) + tab + inttostr( levelofnode( i )) + tab +
        inttostr( nofnode(i)) + tab + inttostr( ninsample ) + tab + inttostr( counts[ j ] ) {+ tab + patstring });
        
      end;
  end;
end;

closefile( tx );

except
 exit
end;

showmessage('Table written to:  ' + getcurrentdir + '/' + changefileext( 'PatCounts_' + dname , '.txt' ));
result := true;
end;
*)

end.
