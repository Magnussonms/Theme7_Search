unit utablegeneration;

interface

function GenerateTables : boolean;

implementation
uses urawdata, utruth, dialogs, sysutils, udiotool, udynlists, utypes, controls, forms, ushowprogress, ufselecttabletypes,
uintervalselection, udatamodule, ufsetscope, DB, ubpfunctions, udynpattools,
upattools, udataiotools, uvariables, udirectorytools;

function GenerateTables : boolean;
var funcs : Tfilefunctionarray; f1, f2, f3, f4 : boolean; olddir, s : string;
begin
result := false;

try

   olddir := getcurrentdir;
   if not setgentablesdir then exit;

   currentdataname := dm.BaseTable.FieldByName('dataname').AsString;

   finalize( funcs );
   f1 := false;
   f2 := false;
   f3 := false;
   f4 := false;
   with fselecttabletypes do
   begin

     f1 := false;
     f2 := false;
     f3 := false;
     f4 := false;

     if CheckWritePatternTable.checked then
//     if CountSelectedIDs( nprim+1, nnodes ) > 0 then
     begin
      if not addfilefunction( funcs, PatParamToStringList ) then exit;
      if singlefile then f1 := true;
     end;

     if CheckPatternDurationTables.Checked then
     begin
      if not addfilefunction( funcs, PatDurs2File ) then exit;
      if singlefile then f2 := true;
     end;

     if checkterminalstrings.Checked then
//     if CountSelectedIDs( nprim+1, nnodes ) > 0 then
     begin
      if not addfilefunction( funcs, PatStrings2file ) then exit;
      if singlefile then f3 := true;
     end;

     if checkintervalselection.Checked then
     begin
      if not addfilefunction( funcs, CreateIntervalOccurrenceTable ) then exit;
      if singlefile then f4 := true;
     end;

   end;

   if singlefile then
   begin
     if f1 then optextwrite( txparam,  'Param_'  + projectname + '.txt');
     if f2 then optextwrite( txpatdur, 'patdur_' + projectname + '.txt' );
     if f3 then optextwrite( txpatstr, 'patstr_' + projectname + '.txt' );
     if f4 then optextwrite( txintsel, 'intsel_' + projectname + '.txt' );
   end;

//   if not GenPatternTables( scopeindex, funcs ) then exit;

   showmessage('Files written to ' + projectpath + ':' );

   if singlefile then
   begin
     s := '';
     if f1 then s := 'Param_'  + projectname + '.txt, ' ;
     if f2 then s := s + 'patdur_' + projectname + '.txt, ' ;
     if f3 then s := s + 'patstr_' + projectname + '.txt, ';
     if f4 then s := s + 'intsel_' + projectname + '.txt';
     if s <> '' then
     begin
      showmessage( s );
     end;
   end;

finally

   if singlefile then
   begin
     if f1 then closefile( txparam );
     if f2 then closefile( txpatdur );
     if f3 then closefile( txpatstr );
     if f4 then closefile( txintsel );
   end;

   fselecttabletypes.hide;
   fshowprogress.hide;
   screen.cursor := crdefault;
   setcurrentdir( olddir )

end;
result := true;
end;

end.
