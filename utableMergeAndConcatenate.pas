unit utableMergeAndConcatenate;

interface

uses Classes, DB, TdbDataSet, utypes, types, variants, idglobal, sysutils,
     FireDAC.Comp.Client;

function MergeByCaseName2Txt( A, B : ttdbtable; outfile : string ): boolean;

function MergeByCaseName2Dat( A, B : ttdbtable; c : ttdbtable; tabnam, prename : string ): boolean; overload;
// Overload supporting FireDAC tables directly
function MergeByCaseName2Dat( A, B : TFDTable; c : TFDTable; tabnam, prename : string ): boolean; overload;

implementation
uses udstring, dialogs;

function MergeByCaseName2Txt( A, B : ttdbtable; outfile : string ): boolean;
var i, j :integer; list {, q} : tstringlist;  s : string;
begin
result := false;
try
 try

   if ( not A.active ) or ( not B.active ) then exit;

   if A.RecordCount <> B.RecordCount then exit;

   if a.IsEmpty then exit;

   list := tstringlist.Create;
  // q    := tstringlist.Create;

  // add field names at top of list
   s := a.Fields[0].fieldname ;  //Assumed case name
   with a do
    for i := 1 to FieldCount - 1 do
       if ( fields[ i ].DataType = ftinteger ) or ( fields[ i ].DataType = ftfloat ) or ( fields[ i ].DataType = ftbyte )then
        s := s + tab + fields[ i ].fieldname ;

   with b do
    for i := 1 to FieldCount - 1 do
       if ( fields[ i ].DataType = ftinteger ) or ( fields[ i ].DataType = ftfloat ) or ( fields[ i ].DataType = ftbyte )then
        s := s + tab + fields[ i ].fieldname ;

   list.Add( s );

   A.First;
   B.First;
   while not A.eof do
   begin

     s := '';
     s := a.Fields[ 0 ].asstring;

     with a do
      for i := 1 to fieldcount-1 do
       with fields[ i ] do
       if ( DataType = ftinteger ) or ( DataType = ftfloat ) or ( DataType = ftbyte )then
        if value = null
         then s := s + tab
         else
         begin
          if datatype = ftfloat   then s := s + tab + floattostr( asfloat );
          if datatype = ftinteger then s := s + tab + inttostr(   asinteger );
          if datatype = ftbyte    then s := s + tab + inttostr(   asinteger );
         end;

     with b do
      for i := 1 to fieldcount-1 do
       with fields[ i ] do
       if ( DataType = ftinteger ) or ( DataType = ftfloat ) or ( DataType = ftbyte )then
        if value = null
         then s := s + tab
         else
         begin
          if datatype = ftfloat   then s := s + tab + floattostr( asfloat );
          if datatype = ftinteger then s := s + tab + inttostr(   asinteger );
          if datatype = ftbyte    then s := s + tab + inttostr(   asinteger );
         end;

    list.Add( s );

    a.next;
    b.next;
   end;

   list.SaveToFile( outfile );

finally
  freeandnil( list );
end;

except
 exit
end;
result := true;
end;

function MergeByCaseName2Dat( A, B : ttdbtable; c : ttdbtable; tabnam, prename : string ): boolean;
var i, j, iz :integer;
begin
result := false;
try

   if ( not A.active ) or ( not B.active ) then exit;

   if A.RecordCount <> B.RecordCount then exit;

   if a.IsEmpty then exit;

   a.DisableControls;
   b.DisableControls;

   with c do
   begin

     close;

     databasename := a.DatabaseName;
     tablename    := tabnam;

     if exists then deletetable;

     disablecontrols;

     fielddefs.clear;

     with fielddefs do
      if prename <> '' then
       add('setname', ftstring, maxprojectnamelength, true );

     with fielddefs do
       for I := 0 to a.fieldcount-1 do
        add( a.Fielddefs[ i ].Name, a.Fielddefs[ i ].DataType, a.Fielddefs[ i ].size, false );


     with fielddefs do
       for I := 1 to b.fieldcount-1 do
        add( b.Fielddefs[ i ].Name, b.Fielddefs[ i ].DataType, b.Fielddefs[ i ].size, false );

     createtable;
     open;

     a.First;
     b.First;
     while not a.eof do
     begin

      append;

      iz := 0;
      if prename <> '' then
      begin
       fieldbyname('setname').AsString := prename;
       iz := 1;
      end;

      for i := 0 to a.FieldCount - 1 do
        fields[ iz + i ].value := a.fields[ i ].Value;

      for i := 1 to b.FieldCount - 1 do
        fields[ a.FieldCount + iz - 1 + i ].value := b.fields[ i ].Value;

      a.next;
      b.Next;
     end;

     a.EnableControls;
     b.EnableControls;
     if state in [ dsedit, dsinsert ] then
     begin
       post;
       edit;
     end;
     close;
     open;
    end;

except
 exit
end;
result := true;
end;

// FireDAC-compatible overload using TFDTable
function MergeByCaseName2Dat( A, B : TFDTable; c : TFDTable; tabnam, prename : string ): boolean;
var i, iz : integer;
begin
  Result := False;
  try
    if (not A.Active) or (not B.Active) then Exit;
    if A.RecordCount <> B.RecordCount then Exit;
    if A.IsEmpty then Exit;

    A.DisableControls;
    B.DisableControls;

    with c do
    begin
      Close;
      // Reuse A's connection for the destination table
      Connection := A.Connection;
      TableName  := tabnam;

      // Drop if exists using the shared connection
      if (Connection <> nil) then
        Connection.ExecSQL('DROP TABLE IF EXISTS ' + TableName);

      DisableControls;

      FieldDefs.Clear;
      if prename <> '' then
        FieldDefs.Add('setname', ftString, maxprojectnamelength, True);

      // Copy all fields from A
      for i := 0 to A.FieldDefs.Count - 1 do
        FieldDefs.Add(A.FieldDefs[i].Name, A.FieldDefs[i].DataType, A.FieldDefs[i].Size, False);

      // Copy fields from B, skipping the first (assumed case name)
      for i := 1 to B.FieldDefs.Count - 1 do
        FieldDefs.Add(B.FieldDefs[i].Name, B.FieldDefs[i].DataType, B.FieldDefs[i].Size, False);

      CreateTable;
      Open;

      A.First;
      B.First;
      while not A.Eof do
      begin
        Append;

        iz := 0;
        if prename <> '' then
        begin
          FieldByName('setname').AsString := prename;
          iz := 1;
        end;

        // Write A's row values
        for i := 0 to A.FieldCount - 1 do
          Fields[iz + i].Value := A.Fields[i].Value;

        // Write B's row values, skipping the first field
        for i := 1 to B.FieldCount - 1 do
          Fields[A.FieldCount + iz - 1 + i].Value := B.Fields[i].Value;

        A.Next;
        B.Next;
      end;

      A.EnableControls;
      B.EnableControls;
      if State in [dsEdit, dsInsert] then
      begin
        Post;
        Edit;
      end;
      Close;
      Open;
    end;

  except
    Exit;
  end;
  Result := True;
end;


end.
