unit udintout;
// independent

interface

uses ComCtrls, utypes, StdCtrls, udstring;

type

TcPatSelOut = class

   constructor create;
   destructor  destroy; override;

   Procedure PatNewOut( id : integer; expand : boolean; var strout : string );
   Procedure Memo1PatOut( id : longint; expand : boolean; var re : trichedit; ci, primnum : boolean);
   Procedure Memo1PatOutNew05( id : longint; expand, ci : boolean; var re : trichedit );

  private

   xbuf : string; 

end;

var vPatselout : TcpatSelOut;

var strline : string;

implementation
uses upatfunctions, urawdata, ubpfunctions, upatout, SysUtils, uddura, utemplateprobabilities, math;

constructor TcpatSelOut.create;
begin
 xbuf := '';
end;

destructor  TcpatSelOut.destroy;
begin
  inherited destroy;

  xbuf := '';
end;

Procedure TcpatSelOut.PatNewOut( id : integer; expand : boolean; var strout : string );
begin
{showmessage( 'PatNewOut');}

 {if pw = nil then begin
  showmessage( 'PatNewout: pw = nil' + int2str( id ) );
  exit;
 end;}

 PatUpTabs22( id );
 {PatIdent( id, i );}

 PatEleString( expand, id, false, false, xbuf );

end;

function Id2PatString( id : integer; expand, ci, primnum : boolean ): string;
var i, j :integer; s : string;
begin
result := '';
try

  if ispattern( id )
   then PatEleString( expand, id, ci, primnum, s )
   else s := eventtypelist[id-1 ];

  result := s;
except
 exit
end;

end;



Procedure TcpatSelOut.Memo1PatOut( id : longint; expand : boolean; var re : trichedit; ci, primnum : boolean );
const linelen = 255;
var s, wpos, wneg : string; inclusion, pointsinpat, percentpointsinpat : integer;
begin
re.lines.clear;
percentpointsinpat := 0;
//vtsp.PatUpTabs( id );
if id > nprim then
begin
  wpos := '';
  if nposassoc( id ) > 0 then
   wpos := '    +As=' + inttostr( nposassoc( id ));

  wneg := '';
  if nnegassoc( id ) > 0 then
   wneg := '    -As=' + inttostr( nnegassoc( id ));
end;

  inclusion          := PatPercentInclusion( id );

  pointsinpat        := nofnode( id ) * lengthofnode( id );

 // percentpointsinpat := round( ( pointsinpat / (mp[ nprim+1 ] - 1 ) * 100. ));

  if ispattern( id )
   then PatEleString( expand, id, ci, primnum, s )
   else s := eventtypelist[id-1 ];

  re.Lines.Add( s );

  re.lines.add('');
  if ispattern( id ) then
  begin
    s := 'ID=' + inttostr( id )
                + '    N= ' + inttostr(nofnode(id)) + '    Length= ' + inttostr( LengthOfNode( id ))
                + '    Duration = ' +  inttostr( PatDuration( id )) + '    %Duration= ' + inttostr( patpercentduration(id))
                {+ '    Log10( P(1))= ' + floattostrf( Log10( Newpoftemplate( id )), ffFixed, 7, 2 )
                + '    Log10( P(N))= ' + floattostrf( log10( pofq( id )), ffFixed, 7, 2)}
                + '    PointInclusion= ' + inttostr( inclusion ) + '%'
                + '    PointsinPat= ' + inttostr( pointsinpat )
                + '    PercentinPat= ' + inttostr( percentpointsinpat ) + '%';

  end
  else
  begin
   s :=  'ID=' + inttostr( id )
                + '    N= ' + inttostr(nofnode(id))
  end;

  if ispacket( id ) then
     s := s + wpos + wneg;

  re.lines.add( s );

  re.show;
end;

Procedure TcpatSelOut.Memo1PatOutNew05( id : longint; expand, ci : boolean; var re : trichedit );
const linelen = 255;
var s : string; v : string[linelen];
begin
re.lines.clear;
//vtsp.PatUpTabs( id );

  PatEleString( expand, id, ci, false, s );
  while length(s) > 0 do
  begin
   v := 'N=' + inttostr( nofnode( id )) + '  L=' + inttostr( LengthOfNode( id )) + ' %Dur='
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



initialization
 vpatselout := tcpatselout.create;
finalization
 vpatselout.free;
end.
