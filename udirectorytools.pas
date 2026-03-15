unit udirectorytools;

interface

function CreateAllSubDirectories: boolean;

function SetProjectDir: boolean;

function SetSysDir: boolean;

function SetGenTablesDir: boolean;

implementation
uses
utypes, sysutils, dialogs, udatamodule, umystatsandstrings;

function CreateAllSubDirectories: boolean;
begin
result := false;
try

  if not DirectoryExists( projectpath ) then exit;

  setcurrentdir( projectpath );

  if not DirectoryExists( Sysdirname )
   then createdir( Sysdirname );

  {setcurrentdir( projectpath );

  if not DirectoryExists( TableDirName )
   then createdir( TableDirName );

  setcurrentdir( projectpath ); }

except
 exit
end;
result := true;
end;

function SetSysDir: boolean;
var s : string;
begin
result := false;
if projectpath = '' then exit;

try

  s := addbackslashs( projectpath ) + Sysdirname;
  if not directoryexists( s )
   then createdir( s );

  setcurrentdir( s );

except
 exit
end;
result := true;
end;

function SetGenTablesDir: boolean;
begin
result := false;
try

  if not directoryexists( addbackslashs( projectpath ) + SysDirName )
   then createdir( addbackslashs( projectpath ) + SysDirName );

  setcurrentdir( addbackslashs( projectpath ) + 'sysgtables' );

except
 exit
end;
result := true;
end;

function SetProjectDir: boolean;
begin
result := false;
try

  setcurrentdir( addbackslashs( projectpath ) );

except
 exit
end;
result := true;
end;

end.
