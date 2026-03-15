unit ufpatstofile;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  Tfpatstofile = class(TForm)
    Memo1: TMemo;
    Function Patstofile( filnam : string ) : boolean;    
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fpatstofile: Tfpatstofile;

implementation
uses urawdata, ubpfunctions, utruth, uvariables, uddura, upatout, idglobal;

{$R *.dfm}



(*
Procedure TcpatSelOut.Memo1PatOutNew05( id : longint; expand, ci : boolean; var re : trichedit );
const linelen = 255;
var s : string; v : string[linelen];
begin
re.lines.clear;
//vtsp.PatUpTabs( id );


  while length(s) > 0 do
  begin
   v := 'N=' + inttostr( vtsp.nofnode( id )) + '  L=' + inttostr( vtsp.LengthOfNode( id )) + ' %Dur='
                         + inttostr( patpercentduration(id)) + ': '
                         + s;
   re.lines.add( v );
   delete( s, 1, linelen );
  end;

  {re.lines.add('');
  re.lines.add( 'N=' + inttostr( vtsp.NofNode( id ))    +
                '    Len=' + inttostr( vtsp.LengthOfNode( id ))
                + '    Dur=' +  inttostr( PatDuration( id )) + '    %Dur=' + inttostr( patpercentduration(id)));}

// end;
re.show;
end;
*)

Function Pattostring( id : integer; var s : string ) : boolean;
var i, j : integer;
begin
 result := false;
// if not assigned( vtsp ) then exit;
// with vtsp do
 with bp[id]^ do
 begin

   if id <= nprim then exit;

   PatEleString( true, id, false, false, s );

   s := s + tab;

   s := s + inttostr( id );
   s := s + ' ' + inttostr( n );
   s := s + ' ' + inttostr( len );
   s := s + ' ' + inttostr( level );
   s := s + ' ' + inttostr( PatDuration( id ));
   s := s + ' ' + inttostr( patpercentduration(id));

   PatUptabs22( id );

   for i := 0 to n-1 do
     for j := 1 to len do
     begin
       s := s + ' ' + inttostr( PatAbsTab^[ ( i * len ) + j ] );
     end;

 end;
 result :=  true;
end;

Function Tfpatstofile.Patstofile( filnam : string ) : boolean;
var id : integer; s : string;
begin
 result := false;
 memo1.clear;
// if not assigned( vtsp ) then exit;
with {vtsp,} memo1 do
 begin
  if nprim >= nnodes then exit;
  lines.Add( 'Format (Spearators: one TAB after terminals then space); terminal_string TAB id n length levels duration %duration');
  for id := nprim+1 to nnodes do
  begin
   s := '';
   if IsSelected(id) then
    if Pattostring( id, s  ) then
    begin
     lines.add( s );
    end
    else showmessage( 'Pattostring failed');
  end;

  lines.SaveToFile( filnam );

 end;

  result := true;
end;

end.
