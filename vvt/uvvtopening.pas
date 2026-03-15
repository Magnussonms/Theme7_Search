unit uvvtopening;

interface

uses utypes, Vcl.Grids;

function OpenVVT : boolean;
function VVTvalues2Btree( onlysubsti : boolean ) : boolean;
function VVTmaxitemsperclass : integer;
function VVT2Grid( sg : TStringGrid ) : boolean;


implementation
uses udirectorytools, umictoolsnew, udatamodule, utabletools, uvariables, utreetools,
uvvttools, classes, ustringlist, dialogs, udstring, utabletoolsmixed, uxbintree,
sysutils, ustates, uvvtimportexport, uproject, System.UITypes, uio24;

var //vvtclasses : Tstringlist;

    hassubstitutes : boolean;

function StringCharsInSet( s : string ) : boolean;
var i : integer;
begin
result := false;

  for i := 1 to length( s ) do
    if not CharInSet( s[ i ], [ '0'..'9', 'a'..'z', 'A'..'Z', '_' ] ) then exit;

result := true;
end;

function CheckVvtStringLengths( list : tstringlist ): boolean;
var i :integer; w : string; erritems : tstringlist;
begin
result := false;
try
 try

   erritems := tstringlist.Create;

   for I := 0 to list.Count-1 do
   begin
       w := trimright( vvtfilelist[ i ] );
       if w <> '' then // item
       begin
          if w[ 1 ] = ' ' then
          begin
           if length( w ) - 1 > maxitemlength then
             if erritems.IndexOf( trim( w )) = - 1 then
              erritems.Add( trim( w ) )
          end
          else
          begin // class
           if length( w ) > maxclasslength then
             if erritems.IndexOf( trim( w )) = - 1 then
              erritems.Add( trim( w ) )
          end;
       end;
    end;

    if erritems.Count > 0 then
    begin
      showmessage( inttostr( erritems.Count ) + ' VVT.VVT strings are too long:');
      for I := 0 to erritems.Count-1 do
        begin
          showmessage('Too long: ' +  erritems[ i ] );
        end;

      exit;
    end;

 finally
  freeandnil( erritems );
 end;
except
 exit
end;
result := true;
end;


function CheckVVTstrings( list : tstringlist; var ifc, illleg : integer ): boolean;
var i, j :integer; s, w : string; q : tstringlist;
begin
result := false;
try

 ifc   := 0;
 illleg := 0;

 q        := tstringlist.create;
 //check string lengths


 for I := 0 to list.Count-1 do
 begin
     w := trim( vvtfilelist[ i ] );
     s := lowercase( w );
     if s <> '' then
     begin

        for j := 1 to length( s ) do
        begin

            if ( j = 1 ) and ( not CharInSet( s[ j ], [ 'a'..'z', '_' ] ))
              then inc( ifc ) ;

            if not CharInSet( s[ j ], [ 'a'..'z', '0'..'9', '_' ] ) then
            begin
             inc( illleg );
             if q.IndexOf( w[ j ] ) = -1
              then q.Add( w[ j ] );
             break;
            end;

        end;
     end;
 end;

 if ( ifc > 0 ) or ( illleg > 0 ) then
 begin
   showmessage('VVT.VVT Error. All characters in VVT.VVT must be alphanumerical or "_" and' );
   showmessage('all strings must begin with a letter or underscore.');

   if ( ifc > 0 ) then
    showmessage('Error in VVT :' +  inttostr( ifc )    + ' strings do not begin with a letter or underscore.');

   if ( illleg > 0 ) then
    showmessage('Error in VVT. ' +  inttostr( illleg ) + ' strings include illegal characters:');

   for I := 0 to q.count-1 do
     showmessage('Illegal char: ' + q[ i ] );

   showmessage('Data Entry Failed');

   exit;
 end;

except
 exit
end;
result := true;
end;

function VVTfile2vvtdir( filnam : string ): boolean;
var i, xifc, xilleg :integer;
begin
result := false;
try

 vvtfilelist.LoadFromFile( filnam );

 if vvtfilelist.Count < 1 then
 begin
    showmessage( 'Error: File ' + filnam + ' is empty');
    exit;
 end;

 if not CheckVvtStringLengths( vvtfilelist ) then exit;

 if not CheckVVTstrings( vvtfilelist, xifc, xilleg )then exit;

 if not InVarvaldir('vvt.vvt') then exit;


  (*
   //count the classes:
    ic := 0;
    for I := 0 to vvtfilelist.Count-1 do
    begin
        s := lowercase( trimright( vvtfilelist[ i ] ) );
        if s <> '' then
           if s[ 1 ] <> ' ' then inc( ic );
    end;

    setlength( varvaldir, ic );
    for I := 0 to High( varvaldir) do
      varvaldir[ i ] := tstringlist.Create;

    // from file to xvvt
    vvtclassnames.Clear;
    vvtitemslist.Clear;
    for I := 0 to vvtfilelist.Count-1 do
    begin
        s := lowercase( trimright( vvtfilelist[ i ] ) );
        if s <> '' then
           if s[ 1 ] <> ' '
            then vvtclassnames.add( s )
            else
            begin
             varvaldir[ vvtclassnames.Count-1 ].Add( trim( s ));
             vvtitemslist.Add( trim( s ));
            end;
    end;

 *)
 LowercaseList( vvtclassnames );
 LowercaseList( vvtitemslist );

 notemusic := vvtclassnames.indexof( 'notes' )> -1;

 tdatatype := '';
 if vvtclassnames.count > 0 then
  tdatatype := vvtclassnames[0];

 //check syntax:

 for I := 0 to vvtclassnames.count-1 do
   if not StringCharsInSet( vvtclassnames[ i ] ) then
   begin
    showmessage('Fatal Error: VVT classnames are not all alphanumberic: ' + vvtclassnames[ i ]);
    exit;
   end;

 for I := 0 to vvtitemslist.count-1 do
   if not StringCharsInSet( vvtitemslist[ i ] ) then
   begin
    showmessage('Fatal Error: VVT items are not all alphanumberic. Here first illegal= ' + vvtitemslist[ i ]);
    exit;
   end;

 for I := 0 to vvtclassnames.count-1 do
   if not CharInSet( vvtclassnames[ i ][1], ['a'..'z', '_' ] ) then
   begin
    showmessage('Fatal Error: VVT classnames must begin with a letter or underscore. Here first illegal= ' + vvtclassnames[ i ]);
    exit;
   end;

 for I := 0 to vvtitemslist.count-1 do
   if not CharInSet( vvtitemslist[ i ][1], ['a'..'z', '_' ] ) then
   begin
    showmessage('Fatal Error: VVT items must begin with a letter. Here first illegal= ' + vvtitemslist[ i ]);
    exit;
   end;

except
 exit
end;
result := true;
end;

function VVTmaxitemsperclass : integer;
var i :integer;
begin
result := -1;
try

 for I := 0 to high( varvaldir ) do
     if varvaldir[ i ].Count > result
      then result := varvaldir[ i ].Count;

except
 exit
end;
end;


function VVT2Grid( sg : TStringGrid ) : boolean;
var i, j : integer;
begin
result := false;
try

with sg do
begin

 colcount := vvtclassnames.Count;
 rowcount := VVTmaxitemsperclass+1;

 for I := 0 to high( varvaldir ) do
   cells[ i, 0 ] := vvtclassnames[ i ];

 for I := 0 to high( varvaldir ) do
     for j := 0 to varvaldir[ i ].Count-1 do
          cells[ i, j+1 ] := varvaldir[ i ][ j ];

 // Color data (vvt.vvf) requires TMS grids; skipped when using TStringGrid.

end;

except
 exit
end;
result := true;
end;

function OpenVVT : boolean;
var olddir : string;
begin
result := false;
try
 try

   olddir := getcurrentdir;

   if not SetProjectDir then exit;

   if not VVTfile2vvtdir( 'vvt.vvt'  ) then exit;

   if not VVTvalues2Btree( false ) then exit;

 finally
   setcurrentdir( olddir );
 end;
except
  exit
end;
result :=  true;
end;

function VVTvalues2Btree( onlysubsti : boolean ) : boolean;
var i, j : longint; p : treepointer;
begin
result := false;
try

   if assigned( B_treeroot ) then
    if not checktree( B_treeroot )
     then exit
     else if not deletetree( B_treeroot )
      then exit;

  hassubstitutes := false;

  statelist.Clear;

  if assigned( vbinvvt )    then freeandnil( vbinvvt );
  vBinVVT := Tbintree.create;

  p := nil;
  vbinvvt.nodecount := 0;
  for i := 0 to vvtclassnames.count-1 do
   for j := 0 to varvaldir[ i ].Count - 1 do
     vbinvvt.DoubleEntryAddIfNew( B_treeroot, varvaldir[ i ][j], '', p, i, j, vvtitemslist.indexof( varvaldir[ i ][j] ) );

except
  exit;
end;
result := true;
end;

function VVTquickCheck: boolean;
var i, j :integer; w : string;
begin
result := false;
try
try

     with vvtfilelist do
      for i := 0 to count-1 do
      begin
       w := vvtfilelist[ i ] ;
       if w <> '' then w := trim( w );
       if w <> '' then
       begin

         for j := 1 to length( w ) do
          if not CharInSet( w[ j ], ['a'..'z', 'A'..'Z', '0'..'9', '_' ] ) then
          begin
            showmessage('Error in vvt.vvt: All characters in the category file vvt.vvt must be alphanumerical or an underscore');
            exit;
          end;

         if not CharInSet( w[ 1 ], [ 'a'..'z', 'A'..'Z' ] ) then
         begin
           showmessage( 'Error in vvt.vvt code:  ' + w + '  All class and item names in vvt.vvt must begin with a letter');
           exit;
         end;

       end;
      end;

except
 exit
end;
finally
end;
result := true;
end;


initialization

 vvtfilelist := Tstringlist.Create;

finalization

 freeandnil(  vvtfilelist );
end.
