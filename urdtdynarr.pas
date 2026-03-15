unit urdtdynarr;

interface
uses
  Classes,
  Dialogs, StdCtrls, Buttons, SysUtils,

  utypes, usortprocs;

const incre = 1000;  

type

//Tsort = TrdtRec;


Tdynrdt = class
  
    constructor create;
    destructor destroy; override;
    function DelimFile2DynArr( filename : string; delim : char; headings : boolean ) : boolean;
    procedure Dynarr2list( list : Tstrings );
 //   function DynArr2Tsp( dname : string ) : boolean;

    private

      wlist, xlist  : Tstringlist;
      arec : Trdtrec;

    public

      DynArr, RDTdynarr : Teventdynarr;
     { Public declarations }

end;

var
  fdynsort: Tdynrdt;

implementation
uses ustringlist, udynsort;

constructor Tdynrdt.create;
begin

 xlist := Tstringlist.create;
 setlength( dynarr, incre );

end;

destructor Tdynrdt.destroy;
begin
 freeandnil( xlist );
end;

procedure Tdynrdt.Dynarr2list( list : Tstrings );
var i : integer;
begin
list.clear;
for i := 0 to high( dynarr ) do
 with dynarr[i] do list.add( dataname + ' ' + inttostr( tim ) + ' ' + event );
end;

function Tdynrdt.DelimFile2DynArr( filename : string; delim : char; headings : boolean ) : boolean;
var i, j, start : integer; s : string;
begin

result := false;

wlist := Tstringlist.create;

if not fileexists( filename ) then exit;

wlist.LoadFromFile( filename );

if not headings then start := 0 else start := 1;

setlength( dynarr, high( dynarr ) + incre );

i := -1;
for j := start to Wlist.count-1 do
if trim( Wlist[ j ] ) <> '' then
begin

    s := Wlist[j];
  //  ExtractTokensS( s, delim, '"', true, xlist);
    string2list( s, delim, xlist, false ); // Berlin

    with arec do
    begin
    
      dataname := lowercase( xlist[0] );
      Tim      := strtoint(  xlist[1] );
      Event    := lowercase( xlist[2] );

      if trim(event) = ':' then event := '  :';
      if trim(event) = '&' then event := '&';
      if ( trim(event) <> '&' ) and (trim(event) <> ':') then event := ' ' + trim(event);

     end;

      inc( i );

      dynarr[ i ] := arec;

      if i = high( dynarr ) then setlength( dynarr, high( dynarr ) + incre );

  end;

  setlength( dynarr, i+1 );
  SortEventdynarr( dynarr, SortDname_T_Event );

end;


end.
