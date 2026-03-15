unit udinbuf;
// independent

interface

uses utypes, umathlog;

Function InBuf( buf : tpattab; n, val  : integer ) : boolean ;

procedure AddToBuf( var buf : Tpattab; var n : integer; val : integer ) ;

Function IndexBUFp( buf : TIDSarray; n, val  : integer ) : integer ;

Function IndexInBuf( buf : Tpidsarray; n, val  : integer ) : integer ;
Procedure AddInBuf( buf : Tpidsarray; var n : integer; val  : integer );

Function InTermBuf( buf : tptermlist ; n, val  : integer ) : boolean ;
Procedure ToTermBuf( var buf : tptermlist ; var n : integer; val  : integer );
Function IndexTermBuf( buf : tptermlist ; n, val  : integer ) : integer ;

//Function IndexInRawArr( buf : tpRawArr; n, val  : integer ) : integer ;
procedure AddInRawArr( buf : tpRawArr; var n : integer; val : integer ) ;

(*
Type

     TcIntpairArray = class

           constructor create;
           destructor  destroy; override;
           procedure   SetValue( i, j, value : integer );
           Function    GetLastIndex : integer ;
           procedure   Add( j, value : integer ) ;
           procedure   AddPair( v1, v2 : integer ) ;
           Function    IndexInBuf( j, value  : integer ) : integer ;

         private

          buf : ^TintpairArray;
          ind : integer;

       end;

  *)
implementation
uses math;

(*
  constructor TcIntpairArray.Create;
  var i : integer;
  begin
   ind := 0;
   new( buf );
   for i := 1 to maxids do buf[ i ] := nil;
  end;

  destructor TcIntpairArray.destroy;
  var i : integer;
  begin
    for i := 1 to ind do
    if buf[ i ] <> nil then
    begin
     dispose( buf[ i ] );
     buf[ i ] := nil;
    end;
    dispose( buf );
  end;


  procedure TcIntpairArray.Add( j, value : integer ) ;
  begin

   inc( ind );

   if buf[ ind ] = nil then new( buf[ ind ] );

   buf[ ind ]^[ j ] := value;

  end;

  procedure TcIntpairArray.AddPair( v1, v2 : integer ) ;
  begin

    inc( ind );

    if buf[ ind ] = nil then new( buf[ ind ] );

    buf[ ind ]^[ 1 ] := v1;

    buf[ ind ]^[ 2 ] := v2;

  end;

  procedure TcIntpairArray.SetValue( i, j, value : integer );
  begin
   if inrange( i, 1, maxrawpoints ) then
   begin
    if buf[ i ] = nil then new( buf[ i ] );
    buf[ i ]^[ j ] := value;
   end
  end;

  Function TcIntpairArray.IndexInBuf( j, value  : integer ) : integer ;
  var i : integer;
  begin
   IndexInBuf := -1;
   for i := 1 to ind do if buf[ i ]^[ j ] = value then
   begin
     IndexInBuf := i;
     exit;
   end;
  end;


  Function TcIntpairArray.GetLastIndex : integer ;
  begin
    GetLastIndex := ind;
  end;

*){-------------------------}

Function InBuf( buf : tpattab; n, val  : integer ) : boolean ;
var i : integer;
begin
 result := false;
 for i := 1 to n do
 if buf[i] = val then
 begin
   result := true;
   exit;
 end;
end;

procedure AddToBuf( var buf : Tpattab; var n : integer; val : integer ) ;
begin
 inc( n );
 buf[ n ] := val;
end;


Function IndexInBuf( buf : tpidsarray; n, val  : integer ) : integer ;
var i : integer;
begin
 IndexInBuf := 0;
 if n = 0  then exit;
 for i := 1 to n do if buf^[i] = val then begin
                                           IndexInBuf := i;
                                           exit;
                                          end;
end;

procedure AddInBuf( buf : tpidsarray; var n : integer; val : integer ) ;
begin
 inc( n );
 buf^[ n ] := val;
end;

(*
Function IndexInRawArr( buf : tpRawArr; n, val  : integer ) : integer ;
var i : integer;
begin
 IndexInRawArr := -1;
 if n = 0  then exit;
 for i := 1 to n do if buf^[i] = val then begin
                                           IndexInRawArr := i;
                                           exit;
                                          end;
end;
*)

procedure AddInRawArr( buf : tpRawArr; var n : integer; val : integer ) ;
begin
 inc( n );
 buf^[ n ] := val;
end;

Function IndexBufp( buf : Tidsarray;  n, val  : integer ) : integer ;
var i : integer;
begin
 result := 0;
 for i := 1 to n do
 if buf[ i ] = val then
 begin
  result := i;
  exit;
  end;
end;


Procedure ToTermBuf( var buf : tptermlist ; var n : integer; val  : integer );
begin
 inc( n );
 buf^[ n ] := val ;
end;

Function InTermBuf( buf : tptermlist ; n, val  : integer ) : boolean ;
var i : integer;
begin
 InTermBuf := false;
 if n < 1 then exit;
 for i := 1 to n do if buf^[i] = val then begin
                                           InTermBuf := true;
                                           exit;
                                          end;
end;

Function IndexTermBuf( buf : tptermlist ; n, val  : integer ) : integer;
var i : integer;
begin
 IndexTermBuf := 0;
 for i := 1 to n do if buf^[i] = val then begin
                                           IndexTermBuf := i;
                                           exit;
                                          end;
end;


end.
