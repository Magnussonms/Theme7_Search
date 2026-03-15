unit ucodesnippets;

interface

implementation
(*

function ReadTypedFile( fname: string; var rec : record; var dest :...): boolean;
type
 { rec = record
   dn : string[64];
   no, t1, t2 : integer;
  end; }
  Tf = file of rec;
var i, j : integer; f : tf;
begin
result := false;
try
 try

   assignfile( f, 'dserfile' );
   reset( f );

   for i := 0 to filesize( f )-1 do
   begin

     read( f, rec );

     with rec do
     begin

       dest[ i, 0 ] := rec.dname;
       dest[ i, 1 ] := rec.id;

     end;

   end;


 except
  exit;
 end;
finally
    closefile( f );
end;
result := true;
end;

function WriteTypedFile( fname: string; rec : record; source :... ): boolean;
type
  {Tdsrec = record
   dn : string[64];
   no, t1, t2 : integer;
  end;}
  Tf = file of rec;
var i, j : integer; r : tdsrec; f : tf;
begin
result := false;
try
 try

   assignfile( f, fname );
   rewrite( f );

   for i := 0 to n - 1 do
   begin

     with rec do
       begin
         dn := dname;
         no := i;
         t1 := source[ i ];
         t2 := source[ i ];
       end;

     write( f, r );
   end;

 except
  exit;
 end;

finally
  closefile( f );
end;
result := true;
end;


with penstylecombo.items do
begin
  clear;
  Add( 'Solid' );
  Add( 'Dot'   );
  Add( 'Dash'  );
  Add( 'DashDot');
  Add( 'DashDotDot');
end;
*)

(*

function xxx( ): boolean;
var i, j :integer;
begin
result := false;
try


except
 exit
end;
result := true;
end;

function xxx( ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to high( bp ) do
  if bp[ i ] <> nil then
  with bp[ i ]^ do
  begin

  end;

except
 exit
end;
result := true;
end;

function xxx( ): boolean;
var i, j :integer;
begin
result := false;
try

  for i := 0 to  do
  begin
   for j := 0 to  do
   begin

   end;
  end;

except
 exit
end;
result := true;
end;

function xxx( slavetable : TFDTable; kind : byte; func: somefunction ): boolean;
var dnam : string; q : tbookmark;
begin
result := false;

try

  with table do
  begin

    if (not active) then exit;

    if isempty then
    begin
     result:= true;
     exit;
    end;

    dm.slavetable.MasterSource := datasource;
    dm.slavetable.MasterFields := 'dataname';

    if kind > 0 then
    begin
     q := getbookmark;
    end;

    if kind > 1 then first;

    while not eof do
    begin

       if not func then continue;

       if kind = 0 then break;

      next;
     end;

     if kind > 0 then gotobookmark( q );

     dm.slavetable.MasterSource := nil;

  end;

except
 exit;
end;
result := true;
end;
---------------------------------
try

   with dm.basetable do
   begin
    disablecontrols;
    first;
    while not eof do
    begin

     next;
    end;

  end;

finally
 enablecontrols;
end;

-------------------------
try

 MyClass := TComponent.Create(Self);
 try


 finally
   MyClass.Free;
 end;


except
 exit
end;
-------------------------

function xxx( ): boolean;
begin
result := false;
try


except
 exit
end;
result := true;
end;


function xxx( ): boolean;
var i, j :integer;  bm : tbookmark;
begin
result := false;
try

  with table do
  begin

     if not active then exit;

     try

        disablecontrols;

        filtered := false;
        filter := 'dataname =' + quotedstr( dname );
        filtered := true;

        first;

        while not eof do
        begin



           next;

        end;

     finally
       filtered := false;
       enablecontrols;
     end;
  end;

except
 exit
end;
result := true;
end;

function xxx( ): boolean;
var i, j :integer;
begin
result := false;
try

  with table do
  begin
   first;
   while not eof do
   begin

     for i := 0 to fieldcount-1 do
     begin

     end;

    next;
   end;


except
 exit
end;
result := true;
end;

Procedure Traverse( p : branch );
begin
if p <> nil then
 with p^ do
 begin

 { if (not primitive) and indep then ......
  begin

  end; }

  Traverse( left );
  Traverse( right );

 end;
end;

Procedure LevelTraverse( p : branch );
begin
if p <> nil then
 with p^ do
 begin

  if level = i then
  begin

  end;

  LevelTraverse( left );
  LevelTraverse( right );

 end;
end;

Procedure LevelTraverse( p : branch );
begin
 if p <> nil then
  with p^ do
  begin

   if level = i then
   begin

   end;

   LevelTraverse( left );
   LevelTraverse( right );

  end;
end;

function LevelByLevelTravers( p : branch; f : tfPointer; up : boolean ) : boolean;
var i : integer;
begin
result := false;
try

  if up
  then
    for i := 0 to p^.level do
     f( p )
  else
    for i := p^.level downto 0 do
     f( p );

except
 exit;
end;
end;

procedure
begin
try

   fsetscope.ShowModal;
   if fsetscope.ModalResult = mrcancel then exit;

   feventintervalselection := tfeventintervalselection.create( self );

   feventintervalselection.ShowModal;

   if feventintervalselection.modalresult <> mrok then exit;

   screen.cursor := crhourglass;

   if fsetscope.scopegr.itemindex = 0 then
     begin
      if not CalcStoreBaseStats( 0 ) then exit
     end
     else if not CalcStoreBaseStats( 2 ) then exit;

   if not updateBPselection( dm.mhstable, dm.basetable.fieldbyname( 'dataname').asstring ) then exit;

   Truetab2intbuf( true, nprim+1, nnodes );
   DisOrEnableSpinEdit( true );
   currentonly   := true;
   redrawdiagram := true;;

   if frnewmultiruns1.Visible
      then sbrandnorm.click
      else mainspineditchange(self);

finally
   freeandnil( feventintervalselection );
   screen.cursor := crdefault;
end;
end;


*)

end.
