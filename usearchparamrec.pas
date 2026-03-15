unit usearchparamrec;

interface

uses Classes;

procedure BaseSearchParam2Larr;
procedure LarrSearchParam2Base;

type

TSearchParamRec = record

  rdataname         : string;
     rminimumab        : integer;
     rminSamples       : integer;
     rsignlevel        : real;
     rFastSlowLimit    : integer;
     rmaxniveau        : integer;
     rLumpfactor       : real;
     rDensEstimType    : integer;
 //    rDropEnds         : boolean;
     rfarr             : integer;
     rnfarr            : integer;
     rExclRedETs       : char;
     rExclFreqET       : real;
     rprotermsonly     : boolean;
     rupdateproterms   : boolean;
     rsimfilter        : integer;
     rstatminoccs      : integer;
//     rmaxpatterns      : integer;

end;

var

 xsearchrec : TSearchParamRec;

 SearchParamLarr :  array of TSearchParamRec;

implementation
uses udatamodule, DB, SysUtils;

procedure BaseSearchParam2Larr;
var i, nn : integer;
var saveplace : tbookmark;
begin

 with dm.BaseTable do
 begin
  if not active then exit;
  try

    saveplace := getbookmark;
    disablecontrols;

    if recordcount < 1 then exit;

    nn := recordcount;

   xsearchrec := Default(TSearchParamRec);

    finalize( SearchParamLarr );

    setlength( SearchParamLarr, nn );

    first;
    i := -1;
    while not eof do
    begin
      with xsearchrec do
      begin
       rdataname         := fieldbyname('DATANAME').asstring;
       rminimumab        := fieldbyname('minoccs').asinteger;
       rminsamples       := fieldbyname('minsamples').asinteger;
       rsignlevel := fieldbyname('signlevel').asfloat;
       rFastSlowLimit    := fieldbyname('FastFreeLi').asinteger;
       rmaxniveau        := fieldbyname('MaxLevels').asinteger;
       rLumpfactor       := fieldbyname('Lumpfactor').asfloat;
       rDensEstimType    := fieldbyname('PBestimate').asinteger;
    //   rDropEnds         := fieldbyname('dropends').AsBoolean;
       rfarr             := round( fieldbyname('farr').asfloat );
       rprotermsonly     := false;
       rExclFreqET       := fieldbyname('ExclFreqET').asfloat;
       rupdateproterms   := false;
       rsimfilter        := fieldbyname('simfilter').asinteger;
       rstatminoccs      := fieldbyname('statminoccs').AsInteger;
      // if list.IndexOf( 'MaxPatterns' ) > -1 then rmaxpatterns := fieldbyname('MaxPatterns').asinteger;
      end;
      inc( i );
      SearchParamLarr[ i ] := xsearchrec ;
      next;
    end;
   finally
   enablecontrols;
   gotobookmark( saveplace );
  end;
 end;
end;

procedure LarrSearchParam2Base;
var i, ix : integer;  dname : string;
begin
for i := 0 to high( SearchParamLarr ) do
with SearchParamLarr[ i ] do
begin
   ix := i;

   dname := trim( rdataname );
  with dm.basetable do
  if active then
   if Locate( 'DATANAME', dname, [loCaseInsensitive]) then
    begin

     edit;
     fieldbyname('minoccs').asinteger    := rminimumab;
     fieldbyname('signlevel').asfloat    := rsignlevel;
     fieldbyname('MaxLevels').asinteger  := rmaxniveau;
     fieldbyname('Lumpfactor').asfloat   := rLumpfactor;
     fieldbyname('PBestimate').asinteger := rDensEstimType;
     fieldbyname('FastFreeLi').asinteger := rFastSlowLimit;
 //    fieldbyname('DropENDs').asboolean := rDropENDs;

     fieldbyname('farr').asfloat         := rfarr ;

     fieldbyname('ExclFreqET').asfloat  := rExclFreqET;

     fieldbyname('simfilter').asinteger  := rsimfilter;

     fieldbyname('statminoccs').AsInteger := rstatminoccs;

     post;

    end;
   end;
end;

end.
