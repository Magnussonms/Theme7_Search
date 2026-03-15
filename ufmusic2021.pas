unit ufmusic2021;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, types, utypes,

  mmsystem,registry, umy_midi, Vcl.Samples.Spin, Vcl.ComCtrls, VCLTee.Chart,
  VCLTee.Series, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfMusic2021 = class(TForm)
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    Label2: TLabel;
    ComboBox3: TComboBox;
    Label3: TLabel;
    OpenDialog1: TOpenDialog;
    SpinEdit1: TSpinEdit;
    Lduration: TLabel;
    sDuration: TSpinEdit;
    Label1: TLabel;
    ProgressBar1: TProgressBar;
    ComboBox5: TComboBox;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    Button1: TButton;
    Button3: TButton;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure sDurationChange(Sender: TObject);

    function RawData2Musicarr : boolean;

    function Pattern2Musicarr( xid : integer ) : boolean;

    function PlayMusicArr : boolean;

    function PlaySinglePattern( xid : integer  ) : boolean;

  private
    { Private declarations }
  public
   musicarr : tmpp;
   muschart : tchart ;
   stopplay : boolean;
  end;

var
  fMusic2021: TfMusic2021;

implementation
uses umpptools, urawdata, math, ubpfunctions, uvariables, ueventtools,
umpmtfunctions, uobspertools, udynsort, ustringlist;

var setduration, multiplier : integer;

list : Tstringlist;

{$R *.dfm}


{  OpenMidiOut is called once when the form is first created.
  CloseMidiOut is called when the form is destroyed.
  TurnOnMidiNote plays the note.
}

function GetPitch( s: string ) : integer;
var i, j :integer;
begin
result := -1;
try

 String2List( s, ',', list, false );

 result := NoteEvent2pitch( list[ 1 ], list[ 2 ] );

 if not inrange( result, 0, 127 ) then
 begin
   showmessage('RawData2Musicarr not inrange( pitch, 0, 127 )');
   exit;
 end;

except
 exit
end;
end;

function TfMusic2021.Pattern2Musicarr( xid : integer ) : boolean;
var i, j, fmax, fmin, k, iwd  : integer; ids, eventarr : tintegerdynarray; s : string;
begin
result := false;
try

 PatDynTermList( xid, ids );
 PatUpTabs22( xid );

 fmax := -maxint;
 for i := 0 to eventtypelist.Count-1 do
  with bp[ i+1 ]^ do
  begin
   if n > fmax then
     fmax := n;
  end;

 with bp[ xid ]^ do
 begin

    setlength( musicarr, n * len, 4 );

    // initialize = 0:
    for I := 0 to High( musicarr ) do
      for j := 0 to High( musicarr[ i ] ) do
        musicarr[ i, j ] := 0;
    //

    // Current pattern data to music arr x
    k := 0;
    for i := 1 to n do
     for j := 1 to len do
     begin

      musicarr[ k, 0 ] := patabstab[ (( i-1 ) * len ) + j ];

      if not notemusic  then
          musicarr[ k, 1 ] := round( ( bp[ ids[ j-1 ]]^.n / fmax ) * 180 )
         else
         begin
          //iwd := ids[ j-1 ];
          //if inrange( iwd, 1, nprim )  then
           musicarr[ k, 1 ] := GetPitch( eventtypelist[ ids[ j-1 ] - 1 ] )
         end;

      musicarr[ k, 3 ] := j; //j;

      EventType2DynArr( eventtypelist[ ids[ j-1 ] -1 ], eventarr );

      musicarr[ k, 2 ] := eventarr[ 1 ];

      if musicarr[ k, 2 ] = 1
        then musicarr[ k, 2 ] := 1
        else musicarr[ k, 2 ] := 14;

      inc( k );

     end;
 end;

except
 exit
end;
result := true;
end;


function TfMusic2021.PlaySinglePattern( xid : integer ) : boolean;
var i, j, fmax, fmin, k  : integer; ids, eventarr : tintegerdynarray;
begin
result := false;
try

 if Pattern2Musicarr( xid )
  then playmusicarr;

except
 exit
end;
result := true;
end;



function TfMusic2021.RawData2Musicarr : boolean;
var i, j, k, fmin, fmax, tmin, tmax : integer; totcount : integer; s : string;
eventarr : tintegerdynarray; pitch : byte;
begin
result := false;
try

  totcount := 0;
  fmin := maxint;
  fmax := -maxint;
  for i := 0 to eventtypelist.Count-1 do
  with bp[ i+1 ]^ do
  begin
   inc( totcount, n );
   if n > fmax then
     fmax := n;
  end;

  tmin := getPeriodStart(1);
  tmax := getPeriodEnd(1);

  setlength( musicarr, totcount, 4 );

  k := 0;

  for i := 0 to eventtypelist.Count-1 do
  with bp[ i+1 ]^ do
  begin

      EventType2DynArr( eventtypelist[ i ], eventarr );

      if not notemusic then
          pitch:= round( ( n / fmax ) * 180 )
        else
         pitch := GetPitch( eventtypelist[ i ] );

      for j := 1 to n do
      begin

        musicarr[ k, 0 ] := sert( b_ser, j );
        musicarr[ k, 1 ] := pitch;
        musicarr[ k, 2 ] := eventarr[ 1 ];

        musicarr[ k, 3 ] := id;

        inc( k );

      end;

  end;

 // if not Sortmppbycol( x, 0 ) then exit;

  if not Sortmpp( musicarr, false ) then exit;

  {for I := 0 to High( musicarr ) do
      musicarr[ i, 0 ] := musicarr[ i, 0 ] - tmin; }

//  tduration := tmax - tmin;

  for I := 0 to High( musicarr ) do
     if musicarr[ i, 2 ] = 1
      then musicarr[ i, 2 ] := 1
      else musicarr[ i, 2 ] := 14;

except
  exit
end;
result := true;
end;

function TfMusic2021.PlayMusicArr : boolean;
var i, dt : integer; tduration, lastpos : double;
// ( time, freq, instrument )
begin
result := false;
try

 with muschart do
 begin
   addseries( Tlineseries );
   addseries( Tpointseries );
 end;

  with muschart.BottomAxis do
  begin

   Minimum := -maxint;
   Maximum := maxint;

   Minimum := getPeriodStart(1);
   Maximum := getPeriodEnd(1);

   tduration := Maximum - Minimum;

  end;

  multiplier := round( setduration / tduration );

  lastpos := 0;

  stopplay := false;

  for I := 0 to High( musicarr ) do
  if not stopplay then
  begin

     with muschart do
     begin

      //  ProgressBar1.position := round( ( musicarr[ i, 0 ] / bottomaxis.Maximum ) * 100 );

        with series[ seriescount-1 ] do
          begin

             clear;

             addxy( musicarr[ i, 0 ], musicarr[ i, 3 ], '', clred );

            application.ProcessMessages;

          end;

          with series[ seriescount-2 ] do
          begin

             clear;
             pen.Width := 2;
             addxy( musicarr[ i, 0 ], leftAxis.Maximum, '', clblue );
             addxy( musicarr[ i, 0 ], leftAxis.Minimum, '', clblue );

             application.ProcessMessages;

          end;

      end;

       TurnOnMidiNote( {60} musicarr[ i, 1 ], //C in octave 4
                     {14} {instrument} musicarr[ i, 2 ], //tubular bells instrument
                     127, //full volume
                     0, //channel 0
                     63 //middle panning - centered
                     );

       //wait x time
       if i < high( musicarr )
        then dt := musicarr[ i+1, 0 ] - musicarr[ i, 0 ]
        else dt := 100;

       // dt := dt div 1000;

       sleep( round( dt * multiplier ) );
       //turn off note:
       TurnOffSingleMidiNote( {60} musicarr[ i, 1 ], //note to turn off
                              0 //channel 0
                              );

       application.ProcessMessages;
    end;

 with muschart do
 begin
   series[ seriescount-1 ].Free;
   series[ seriescount-1 ].Free;
 end;

except
  exit;
end;
result := true;
end;

procedure TfMusic2021.Button1Click(Sender: TObject);
var i, j, t, tmin, tmax, tlast, dt, fmin, fmax, freq, instrument : integer; s : string;
stlist, etlist : tstringlist; countarr : tintegerdynarray; x : tmpp; xchart : tchart;
begin
TurnOnMidiNote( 60, //C in octave 4
                     14, //tubular bells instrument
                     127, //full volume
                     0, //channel 0
                     63 //middle panning - centered
                     );
     //wait 1 second
     sleep(1000);
     //turn off note
     TurnOffSingleMidiNote( 60, //note to turn off
                            0 //channel 0
                            );

TurnOnMidiNote( 90, //C in octave 4
                     9, //tubular bells instrument
                     127, //full volume
                     0, //channel 0
                     63 //middle panning - centered
                     );
     //wait 1 second
     sleep(1000);
     //turn off note
     TurnOffSingleMidiNote( 60, //note to turn off
                            0 //channel 0
                            );


//============================================

stlist := tstringlist.create;

with opendialog1 do
begin
  filename := '*.vvt';
  if execute then
  begin
    stlist.LoadFromFile( filename );
    chdir( extractfilepath( filename ));
  end;
end;

for I := 0 to stlist.count-1 do
 begin

     if stlist[ i ][ 1 ] <> ' ' then
      combobox2.Items.Add( stlist[ i ] )
      else combobox3.Items.Add( stlist[ i ] );

   end;

 // data file ==========================

with opendialog1 do
begin
  filename := '*.txt';
  if execute then
  begin
    stlist.LoadFromFile( filename );
    chdir( extractfilepath( filename ));
  end;
end;

tmin := maxint;
tmax := -maxint;
tlast := maxint;

fmin := maxint;
fmax := -maxint;

etlist := tstringlist.Create;

for I := 0 to stlist.count-1 do
 begin
   if ( stlist[ i ] <> '' ) then
   begin

     s := copy( stlist[ i ], 1, pos( #9, stlist[ i ] )-1);

     if ( lowercase( s ) <> 'time' ) and ( s <> ':' ) then
     begin

       t := strtoint( copy( stlist[ i ], 1, pos( #9, stlist[ i ] )-1));

       if t < tmin then
       tmin := t;

       if t > tmax then
        tmax := t;

       s := trimleft( copy( stlist[ i ], pos( #9, stlist[ i ] ) + 1, 999));

       j := etlist.indexof( s );

       if j = -1 then
       begin
         etlist.add( s );
         j := etlist.Count-1;
       end;

       if j > high( countarr ) then
         setlength( countarr, j+1 );
       inc( countarr[ j ]);
    end;
   end;
 end;

 for I := 0 to High( countarr ) do
  begin
    if countarr[ i ] < fmin then
     fmin := countarr[ i ];

    if countarr[ i ] > fmax then
     fmax := countarr[ i ];
  end;


tlast := 0;
//scrollbar1.Max := tmax - tmin;

setlength( x, stlist.count+1, 4 );

 for I := 0 to stlist.count-1 do
 begin
   if ( stlist[ i ] <> '' ) then
   begin

     s := copy( stlist[ i ], 1, pos( #9, stlist[ i ] )-1);

     if ( lowercase( s ) <> 'time' ) and ( s <> ':' ) then
     begin

       t := strtoint( copy( stlist[ i ], 1, pos( #9, stlist[ i ] )-1)) - tmin;

       dt := t - tlast;

       tlast := t;

     //  scrollbar1.Position := t;

       s := trimleft( copy( stlist[ i ], pos( #9, stlist[ i ] ) + 1, 999));

       j := etlist.indexof( s );

//       freq := countarr[ j ] * 4;

       freq := Round(( countarr[j] / fmax ) * 180);

       if s[1] = 'x' then
        instrument := 14 //tubular bells instrument
        else instrument := 1;

       x[ i, 0 ] := dt * spinedit1.Value;
       x[ i, 1 ] := freq;
       x[ i, 2 ] := instrument;

     (*  TurnOnMidiNote( {60}freq, //C in octave 4
                     {14} instrument, //tubular bells instrument
                     127, //full volume
                     0, //channel 0
                     63 //middle panning - centered
                     );
       //wait 1 second
       sleep(dt * spinedit1.Value);
       //turn off note
       TurnOffSingleMidiNote( {60} freq, //note to turn off
                              0 //channel 0
                              );
     *)

    end;
   end;
 end;

 PlayMusicArr;

end;

procedure TfMusic2021.Button2Click(Sender: TObject);
begin
  if not PlaySinglePattern( currentid ) then
   showmessage('PlaySinglePattern( currentid ) failed' );
end;

procedure TfMusic2021.Button3Click(Sender: TObject);
var x : tmpp;
begin
if RawData2Musicarr then
    playmusicarr;
end;

procedure TfMusic2021.FormCreate(Sender: TObject);
begin
 // OpenMidiOut( self );
 muschart := tchart.Create(self);

 setduration := sduration.Value * 1000;
end;

procedure TfMusic2021.FormDestroy(Sender: TObject);
begin
//CloseMidiOut
end;

procedure TfMusic2021.sDurationChange(Sender: TObject);
begin
setduration := sduration.Value * 1000;
end;

initialization

 list := tstringlist.Create;

end.
