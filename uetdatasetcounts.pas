unit uetdatasetcounts;

interface
uses grids, dialogs, utypes, Classes, idglobal, types, urowcoltableclass;

Type

Tetdatasetcounts = class

   constructor Create;

   destructor Destroy; override;

   Function ExecuteCount( fx : Tfunconeint ) : boolean;

   Function Table2StringGrid( sg : tstringgrid ) : boolean;

   Function RotateTable : boolean;


 public

end;

function CountET( id : integer ) : integer;
function CountPatOccsPerSample( id : integer ) : integer;
function CountDifPatsPerSample( id : integer ) : integer;

var vrowcoltable : Trowcolclass;

implementation
uses urawdata, uobspertools,  ubpfunctions, utruth, uvariables, uforalltsps, SysUtils, umpmt;

function CountET( id : integer ) : integer;
begin
//if not assigned( vtsp ) then exit;
//with vtsp do
//begin
   if id > nprim then exit;
   if IsSelected( id ) then
   begin
     vrowcoltable.setvalue( tspdatnam, eventtypelist[ id-1 ], nofnode( id ));
   end;
// end;
end;

function CountPatOccsPerSample( id : integer ) : integer;
var i : integer;
begin
// if not assigned( vtsp ) then exit;
// with vtsp do
 if id > nprim then
   if IsSelected( id ) then
    if nodeinperiods( id ) > 0 then
     for i := 1 to getnperiods do
      vrowcoltable.addvalue( tspdatnam, 'Sample' + inttostr( i ), periodelist[i] );
end;

function CountDifPatsPerSample( id : integer ) : integer;
var i : integer;
begin
// if not assigned( vtsp ) then exit;
// with vtsp do
 if id > nprim then
   if IsSelected( id ) then
    if nodeinperiods( id ) > 0 then
     for i := 1 to getnperiods do
      if periodelist[i] > 0 then
      vrowcoltable.addvalue( tspdatnam, 'Sample' + inttostr( i ), 1 );
end;

constructor Tetdatasetcounts.Create;
begin
 inherited create;  
 vrowcoltable := Trowcolclass.Create;
end;

destructor Tetdatasetcounts.Destroy;
begin
 inherited destroy;   
 freeandnil( vrowcoltable );
end;

Function Tetdatasetcounts.ExecuteCount( fx : Tfunconeint ) : boolean;
begin
 result := false;
 if not assigned( vrowcoltable ) then exit;
 try
  ForAllTsps( ForAllSelectedIds, fx, false );
 except
  showmessage('ExecuteCount failed');
  exit;
 end;
 result := true;
end;

Function Tetdatasetcounts.Table2StringGrid( sg : tstringgrid ) : boolean;
begin
 result := false;
 if not assigned( vrowcoltable ) then exit;
 vrowcoltable.Table2StringGrid( sg  )
end;

Function Tetdatasetcounts.RotateTable : boolean;
begin
 result := vrowcoltable.rotatetable;
end;

end.
