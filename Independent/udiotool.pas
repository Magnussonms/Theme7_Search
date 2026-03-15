UNIT udiotool;
// independent

Interface
uses

 Dialogs, Controls, SysUtils;

type

Tpfilebufrec = ^filebufrec;
filebufrec = record
  filebuf : array[ 1..8000 ] of char;
end;

//Procedure WildeDelete( const wildcard : string );

Procedure OpTextRead(  var xfile : text; name : string );
function wOpTextRead(  var xfile : text; name : string ) : integer;

Procedure OpTextWrite( var xfile : text; name : string );
function wOpTextWrite( var xfile : text; name : string ) : integer;


Procedure OpTextReadBuf(  var xfile : text; name : string; p : TpFileBufRec );
Procedure OpTextWriteBuf( var xfile : text; name : string; p : TpFileBufRec );

Function IOerror : byte;

IMPLEMENTATION

{Procedure WildeDelete( const wildcard : string );
var SearchRec: TSearchRec;
begin
  if FindFirst( wildcard, faAnyFile, SearchRec ) >= 0
    then if MessageDlgPos( 'Delete ' + SearchRec.Name, mtConfirmation,
           [mbYes, mbNo], 0, 125, 25) = mrYes then deletefile( SearchRec.Name );

  while FindNext(SearchRec) >= 0 do
   if MessageDlgPos( 'Delete ' + SearchRec.Name, mtConfirmation,
           [mbYes, mbNo], 0, 125, 25) = mrYes then deletefile( SearchRec.Name );
end;}

(*
Function FileExists( filnam : string ) : boolean;
var f : file;
begin
{$I-}

Assign( F, filnam );
reset(f);
close(f);

{$I+}
FileExists := (IOresult = 0) and (FilNam <> '' );
end;
*)

Procedure OpTextRead( var xfile : text; name : string );
var code : byte; s : string;
begin
s := getcurrentdir;  //for debugging only
{$I-}
assign( xfile , Name  );
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??');
   halt(0);
{$ENDIF}
   writeln('ERROR opening ' + Name + ' file not existing ??');
end;

reset( xfile ) ;
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??');
   halt(0);
{$ENDIF}
  writeln('ERROR opening ' + Name + ' file not existing ??');
end;

{$I+}
end;

function wOpTextRead( var xfile : text; name : string ) : integer;
var code : byte;
begin

woptextread := 1;

{$I-}
assign( xfile , Name  );
code := IOerror;
if code <> 0 then
begin
   writeln('ERROR opening ',Name,' file not existing ??');
{$IFDEF MSWINDOWS}
   showmessage('file not existing');
{$ENDIF}     
   woptextread := code;
   exit;
end;

reset( xfile ) ;
code := IOerror;
if code <> 0 then begin
   {writeln('ERROR opening ',Name,' file not existing ??');}
   wOptextread := code;
   exit;
end;

{$I+}
end;            


Procedure OpTextWrite( var xfile : text; name : string );
var code : byte;
begin
{$I-}
assign( xfile , Name  );
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??');
   halt;
{$ENDIF}
end;

rewrite( xfile ) ;
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??');
   halt;
{$ENDIF}
end;
{$I+}
end;

function wOpTextWrite( var xfile : text; name : string ) : integer;
var code : byte;
begin

{$I-}
assign( xfile , Name  );
code := IOerror;
if code <> 0 then
begin
   writeln('ERROR opening ',Name,' file not existing ??');
{$IFDEF MSWINDOWS}
   showmessage('File open error');
{$ENDIF}   
   woptextwrite := code;
   exit;
end;

rewrite( xfile ) ;
code := IOerror;
if code <> 0 then begin
   writeln('ERROR opening ',Name,' file not existing ??');
   writeln('file not existing');
   woptextwrite := code;
   exit;
end;

wOptextwrite := code;

{$I+}
end;


Procedure OpTextReadBuf( var xfile : text; name : string; p : Tpfilebufrec );
var code : byte;
begin

{$I-}
assign( xfile , Name  );
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??');
{$ENDIF}   
   writeln('ERROR opening ' + Name + ' file not existing ??');
   halt(0);
end;

settextbuf( xfile, p^.filebuf );

reset( xfile ) ;
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??');
{$ENDIF}
   writeln('ERROR opening ' + Name + ' file not existing ??');
   halt(0);
end;

{$I+}
end;

Procedure OpTextWriteBuf( var xfile : text; name : string; p : Tpfilebufrec );
var code : byte;
begin
{$I-}
assign( xfile , Name  );
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??'); halt;
{$ENDIF}
   writeln('ERROR opening ' + Name + ' file not existing ??'); halt;
end;

settextbuf( xfile, p^.filebuf );

rewrite( xfile ) ;
code := IOerror;
if code <> 0 then
begin
{$IFDEF MSWINDOWS}
   showmessage('ERROR opening ' + Name + ' file not existing ??'); halt;
{$ENDIF}
   writeln('ERROR opening ' + Name + ' file not existing ??'); halt;
end;

{$I+}
end;

function IOError: byte;

var
   Code : byte;
   Msg  : string[40];

begin
   Code := ioresult;
   if Code = 0 then
      begin
         IOError := Code;
         exit;
      end;
   case Code of
      $01: Msg := 'no such filename in directory';
      $02: Msg := 'file not prepared to be read from';
      $03: Msg := 'file not prepared to be written to';
      $04: Msg := 'file not prepared with reset or rewrite';
      $10: Msg := 'illegal numeric format in data';
      $20: Msg := 'illegal operation for a logical device';
      $21: Msg := 'illegal operation in direct mode';
      $22: Msg := 'illegal to assign to standard file';
      $90: Msg := 'unmatched record lengths';
      $91: Msg := 'attempted seek after end of file';
      $99: Msg := 'physical end of file not expected';
      $F0: Msg := 'disk data area full';
      $F1: Msg := 'disk directory full';
      $F2: Msg := 'file exceeds 65535 records';
      $F3: Msg := 'too many files open';
      $FF: Msg := 'filename no longer in directory'
   else    Msg := 'unknown I/O error type'
   end;
{$IFDEF MSWINDOWS}
   showmessage('** I/O error encountered. **');
   showmessage('** error code = ' + inttostr(Code) + ' double2str(decimal, 0, 0 )');
   showmessage('** ' +  Msg);
   showmessage(msg);
{$ENDIF}

{$IFDEF LINUX}
   writeln('** I/O error encountered. **');
   writeln('** error code = ' + inttostr(Code) + ' double2str(decimal, 0, 0 )');
   writeln('** ' +  Msg);
   writeln(msg);
{$ENDIF}   

   IOError := Code                                      {Mod. #1}
end;

end.
