unit ustates;
// independent

interface

uses Classes;

type

Tonlist = array[0..100] of string;

procedure EventsToAdd( inputevent : string; var BeginEvent, EndEvent : string );

function ItemInStateList( List : Tstrings; var item : string ) : boolean;

function ClassIdOfStateItem( clist : tstrings; var stateitem : string ) : integer;

var

  statelist : Tstringlist;

  Onlist : Tonlist;

implementation
uses uxbintree, uvariables, SysUtils ,IdGlobal, udstring, ustringlist, dialogs,Controls;

var list : tstringlist;

function ItemInStateList( List : Tstrings; var item : string  ) : boolean;
var i : integer;
begin
result := false;
with list do
if count > 0 then
 for i := 0 to count-1 do
  if statelist.IndexOf( list[i] ) <> -1 then
  begin
    item := list[i];
    result := true;
    exit
  end;
end;

function ClassIdOfStateItem( clist : tstrings; var stateitem : string ) : integer;
var icol, irowdummy, indx : integer; item : string;
begin
result := -1;

if ItemInStateList( cList, item ) then
begin

 if  not vbinVVT.GetIndexes( B_treeroot, item, icol, irowdummy, indx ) then
 begin
   if MessageDlg('Error in data: Value ' + item + ' not found in category table.  Stop now?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then exit;
  end
  else result := icol;

 end;
end;

procedure EventsToAdd( inputevent : string; var BeginEvent, EndEvent : string );
var xclassid : integer; stateelement : string;
begin

 BeginEvent := '';
 EndEvent   := '';

 string2list( inputevent, ',', list, false );

 xClassId := ClassIdOfStateItem( list, stateelement );
 if xclassid <> -1 then
 begin
   //is of type=state
   if onlist[xclassid] <> '' then  // the class is ongoing
   begin
    EndEvent := 'e,' + onlist[ xclassid ];
   end;
   onlist[ xclassid ] := inputevent;
   BeginEvent         := 'b,' + inputevent  //a state begins
 end
 else BeginEvent := inputevent; // is of type=event

end;   

initialization

 list := Tstringlist.Create;

 statelist := Tstringlist.Create;

finalization


  freeandnil( statelist );

  freeandnil( list );

end.
 