unit urawdata;

interface

uses classes, types, utypes;


function GetNprim : longint;

Function IDlabel( id : longint ) : string;

var

   HeadingLines  : Tstringlist;
   nHeadinglines : integer;

   EventTypeList : Tstringlist;
   Eventtypelistlist, ProjectETlistlist : Tlistlist;
   Nprim         : integer;

   Nnodes        : integer;

//   xTimes        : Tintegerdynarray;
//   MP            : tintegerdynarray;//TpMP;

   nseries       : integer;

   //XtimesPers: Tsmallintdynarray;

// IdlistTsp : TIdsArray;

   PeriodeTab      : TperiTab ;
   N_Periodes      : longint ;
   periodlabels    : Tstringlist;

   Selvarlist    : TstringList;  // list of selected vvt variables (class) names

   primserlength, LastPrimSer : integer;

implementation
uses sysutils, math;

function GetNprim : longint;
begin
 result := nprim;
end;

Function IDlabel( id : longint ) : string;
begin
result := '';

 if inrange( id, 1, nprim )
  then result := EventTypeList[ id-1 ];

 if inrange( id, nprim, nnodes )
  then result := inttostr( id );

end;

initialization

  HeadingLines  := Tstringlist.create;
   EventTypeList := Tstringlist.create;
  periodlabels  := tstringlist.create;
  Selvarlist    := Tstringlist.create;

//  finalize( mp );

finalization
try

 freeandnil( HeadingLines );
 freeandnil( EventTypeList );
 freeandnil( periodlabels );
 freeandnil( Selvarlist );

 //finalize( mp );

except
 exit
end;

// finalize( xtimes );

end.
