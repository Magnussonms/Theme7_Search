unit uprojecttools;

interface

uses classes;

function DeleteGeneratedData( fname : string ): boolean;

implementation
uses ueventtools, dialogs, controls, udatamodule, sysutils, utypes, uetcounts, urdt, ufiletools;


function DeleteGeneratedData( fname : string ): boolean;
var s, old : string;
begin
result := false;
try

 try
  old := getcurrentdir;

  s := projectpath + SysDirName ;
  if directoryexists( s ) then
  begin

    setcurrentdir( s );

    With dm.mhstable do
    begin
     if not Active then
     begin
      Close;
      Open;
     end;

     if Active then
     begin
      DisableControls;
      try
        Filtered := False;
        Filter := 'dataname = ' + QuotedStr(fname);
        Filtered := True;

        First;
        while not EOF do
          Delete;
      finally
        Filtered := False;
        EnableControls;
      end;
     end;
    end;

    if fileexists( changefileext( fname, '.tts' )) then
     deletefile( changefileext( fname, '.tts' ) );

  end;

 finally
   setcurrentdir( old );
 end;

except
 exit
end;
result := true;
end;


end.
