unit ucountnew;

interface

uses utypes, Classes, math;

procedure LinkAnalysis;
procedure LinkCount( var xave, xmedian, xmode : double );
procedure FreqDist;

var

 iList : array of double;
 FreqDistArr : array of double;

implementation
uses udataiotools, uvariables, upromeminifile, uproject, db, udatamodule,
dialogs, ubpfunctions, urawdata, SysUtils, umhs, udaddmhs;

procedure LinkCount( var xave, xmedian, xmode : double );
var i, k1, k2 : integer;
begin
//if assigned( vtsp ) then
//with vtsp do
//begin

 if nnodes <= nprim then exit;

 setlength( iList, nprim );

 showmessage( inttostr( length(ilist)) + '  ' + inttostr( high(ilist) ));
 for i := 0 to nprim-1 do ilist[i] := 0;

 for i := nprim+1 to nnodes do
 begin
  k1 := bp[i].left^.ID-1;
  k2 := bp[i].right^.ID-1;

  if k1 < nprim then ilist[ k1 ] := ilist[ k1 ] +1;
  if k2 < nprim then ilist[ k2 ] := ilist[ k2 ] +1;
 end;

 xave := mean( ilist );
// xmedian := median( ilist );  // Berlin
// xmode := mode( ilist );

{ showmessage( 'ave=' + floattostr( xave ) );
 showmessage( 'median=' + floattostr( xmedian ) );
 showmessage( 'mode=' + floattostr( xmode ) ); }

 FreqDist;

 xave := mean( freqdistarr );
// xmedian := median( freqdistarr );
// xmode := mode( freqdistarr );

 {showmessage( 'ave=' + floattostr( xave ) );
 showmessage( 'median=' + floattostr( xmedian ) );
 showmessage( 'mode=' + floattostr( xmode ) ); }

//end;
end;

procedure FreqDist;
var i, nmax : integer;
begin
  nmax := -1;
  if length( ilist ) > 0 then
  begin
   for i := 0 to high( ilist ) do
    if round( ilist[i] ) > nmax then nmax := round( ilist[i] );

    setlength( FreqDistArr, nmax+1 );
    for i := 0 to high( freqdistarr ) do freqdistarr[i] := 0;

    for i := 0 to high( ilist ) do
     freqdistarr[ round( ilist[i] ) ] := freqdistarr[ round( ilist[i] ) ] +1;

   showmessage( inttostr( nmax ) + '  ' + inttostr( high( freqdistarr )));

  end; 
end;


procedure LinkAnalysis;
var i : integer; xave, xmedian, xmode : double ;
namelist : Tstringlist;
begin
namelist := Tstringlist.create;

 if assigned( vmhs ) then freeandnil( vmhs );

 vmhs := tmhs.create;
 readpatterns := true;
 //InRawAndPatternDat( dm.basetable.fieldbyname('DATANAME').AsString );

 with vmhs do
 for i := 0 to nprim-1 do
 begin
  namelist.add( inttostr(i+1) + '  ' + eventtypelist[i] );
 end;

 LinkCount(  xave, xmedian, xmode  );

 with dm.WorkTable do
 begin
  close;
//  if fileexists('work.net') then deletefile( 'work.net');
  Connection := dm.FDConnection1;
  tablename    := 'LinkCounts';
  with fielddefs do
  begin
    clear;
    add( 'nodeid', ftinteger, 0, true );
    add( 'N_links', ftinteger, 0, true );
    add('labels', ftstring, 20, true );
  end;
  createtable;
  open;

  for i := 0 to high(ilist) do
  begin
   append;
   fieldbyname('nodeid').asinteger := round( i+1 );
   fieldbyname('N_links').AsInteger := round( ilist[i] );
   fieldbyname('labels').AsString  := namelist[i];
  end;
 end;

//--------------------------

 with dm.LinkFreqDist do
 begin
  close;
//  if fileexists('work.net') then deletefile( 'work.net');
  Connection := dm.FDConnection1;
  tablename    := 'LinkFreqDist';
  with fielddefs do
  begin
    clear;
    add( 'Nlinks', ftinteger, 0, true );
    add( 'NofNlinks', ftinteger, 0, true );
  end;
  createtable;
  open;

  showmessage( inttostr( high(freqdistarr) ));
  for i := 0 to high(freqdistarr) do
  begin
   append;
   fieldbyname('Nlinks').asinteger := round( i );
   fieldbyname('NofNlinks').AsInteger := round( freqdistarr[i] );
   post;
  end;
 end;

 namelist.Free

end;


end.
