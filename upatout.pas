unit upatout;
// independent

interface

uses utypes;

PROCEDURE PatEleString( expand : boolean; nodeid : longint; CI, addnum  : boolean; var xbuf : string );

function fPatEleString( expand : boolean; nodeid : longint; CI, addnum  : boolean ) : string;

Function PatEleStringFunc( expand : boolean; nodeid : longint; CI, addnum : boolean ) : string;

implementation
uses dialogs, urawdata, ubpfunctions, uvariables, SysUtils;

PROCEDURE PatEleString( expand : boolean; nodeid : longint; CI, addnum : boolean; var xbuf : string );
var termno : integer;
PROCEDURE PatGetString( expand : boolean; Root : branch; CI : boolean);
begin
if root = nil then exit ;

WITH Root^ do
begin

 if left <> nil then
   if ( left^.indep and (not expand) and (left^.id > nprim ) )
    then xbuf := xbuf + '('  + inttostr( left^.id ) +  ' '
    else
    begin
     xbuf := xbuf + '(' ;
     PatGetString( expand, left, CI );
    end;

 if id <= nprim then
 begin
  inc( termno );
  if addnum
   then xbuf :=  xbuf + ' ' + inttostr( termno ) + ' ' + EventTypeList[ id-1 ] + ' '
   else xbuf :=  xbuf + ' ' + EventTypeList[ id-1 ] + ' ';
 end;

 if right <> nil then
   if ( right^.indep and (not expand) and (right^.id > nprim ) )
   then xbuf := xbuf  + ' ' + inttostr( right^.id ) + ')'
   else
   begin
    if CI then xbuf := xbuf + ' [' + inttostr( bd1 ) + ',' + inttostr(bd2) + '] ';
    PatGetString( expand, right, CI );
    xbuf := xbuf + ')';
  end;
 end;
end;
begin

 termno := 0;
 xbuf := '';
 PatGetString( expand, bp[ nodeid ], CI );

end;

Function PatEleStringFunc( expand : boolean; nodeid : longint; CI, addnum : boolean ) : string;
var termno : integer;
PROCEDURE PatGetString( expand : boolean; Root : branch; CI : boolean);
begin
if root = nil then exit ;

WITH Root^ do
begin

 if id <= nprim then
 begin
  inc( termno );
  if addnum
   then result :=  result + ' ' + inttostr( termno ) + ' ' + EventTypeList[ id-1 ] + ' '
   else result :=  result + ' ' + EventTypeList[ id-1 ] + ' ';
 end;

 if left <> nil then
   if ( left^.indep and (not expand) and (left^.id > nprim ) )
    then result := result + '('  + inttostr( left^.id ) +  ' '
    else
    begin
     result := result + '(' ;
     PatGetString( expand, left, CI );
    end;

 if right <> nil then
   if ( right^.indep and (not expand) and (right^.id > nprim ) )
   then result := result  + ' ' + inttostr( right^.id ) + ')'
   else
   begin
    if CI then result := result + ' [' + inttostr( bd1 ) + ',' + inttostr(bd2) + '] ';
    PatGetString( expand, right, CI );
    result := result + ')';
  end;
 end;
end;
begin

 termno := 0;
 result := '';
 PatGetString( expand, bp[ nodeid ], CI );

end;

function fPatEleString( expand : boolean; nodeid : longint; CI, addnum  : boolean ) : string;
var termno : integer; xbuf : string;
PROCEDURE PatGetString( expand : boolean; Root : branch; CI : boolean);
begin
if root = nil then exit ;

WITH Root^ do
begin

 if id <= nprim then
 begin
  inc( termno );

  if id-1 < 0 then
  begin
   showmessage('id-1 < 0');
  end;

  if addnum
   then xbuf :=  xbuf + ' ' + inttostr( termno ) + ' ' + EventTypeList[ id-1 ] + ' '
   else xbuf :=  xbuf + ' ' + EventTypeList[ id-1 ] + ' ';
 end;

 if left <> nil then
   if ( left^.indep and (not expand) and (left^.id > nprim ) )
    then xbuf := xbuf + '('  + inttostr( left^.id ) +  ' '
    else
    begin
     xbuf := xbuf + '(' ;
     PatGetString( expand, left, CI );
    end;

 if right <> nil then
   if ( right^.indep and (not expand) and (right^.id > nprim ) )
   then xbuf := xbuf  + ' ' + inttostr( right^.id ) + ')'
   else
   begin
    if CI then xbuf := xbuf + ' [' + inttostr( bd1 ) + ',' + inttostr(bd2) + '] ';
    PatGetString( expand, right, CI );
    xbuf := xbuf + ')';
  end;
 end;
end;
begin

 termno := 0;
 PatGetString( expand, bp[ nodeid ], CI );

 result := xbuf;

end;


end.
