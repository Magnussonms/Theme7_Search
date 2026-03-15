unit umystatsandstrings;

interface

uses types, utypes;

function addbackslashs( const DirName : String ) : string;

function JustExtensionS(const Name : ShortString) : ShortString;

function JustNameS(const PathName : string) : string;

function JustFilenameS(const PathName : string) : string;

function IsStrNumeric(const S, Numbers : string) : Boolean;

FUNCTION MedianInteger (x: Tintegerdynarray):  INTEGER;

implementation

function CharExists( s : string; w : char ) : boolean;
var
  i: Integer;
begin
result := false;
  for i := 1 to High( s ) do
    if w = s[ i ] then
    begin
     result := true;
     break
    end;

end;

function IsStrNumeric(const S, Numbers : string) : Boolean;
  {-Returns true if all characters in string are in numeric set}
var
  i : Cardinal;
begin
  Result := false;
  if (length(S) > 0) then begin
    for i := 1 to Length(S) do
      if not CharExists(Numbers, S[i]) then
        Exit;
    Result := true;
  end;
end;



function HasExtensionS(const Name : String; var DotPos : Cardinal) : Boolean;
  {-Determine if a pathname contains an extension and, if so, return the
    position of the dot in front of the extension.}
var
  I : Cardinal;
begin
  DotPos := 0;
  for I := Length(Name) downto 1 do
    if (Name[I] = '.') and (DotPos = 0) then
      DotPos := I;
  Result := (DotPos > 0)
    and (Pos('\', Copy(Name, Succ(DotPos), 1000)) = 0);
   // and not CharExistsS(Copy(Name, Succ(DotPos), StMaxFileLen), '\');
end;

function JustFilenameS(const PathName : string) : string;
  {-Return just the filename and extension of a pathname.}
var
  I : Longint;
begin
  Result := '';
  if PathName = '' then
    Exit;
  I := Succ(Length(PathName));
  repeat
    Dec(I);
  until (I = 0) or (PathName[I] in DosDelimSet);                         {!!.01}
  Result := Copy(PathName, Succ(I), StMaxFileLen);
end;

function JustNameS(const PathName : string) : string;
  {-Return just the filename (no extension, path, or drive) of a pathname.}
var
  DotPos : Cardinal;
begin
  Result := JustFileNameS(PathName);
  if HasExtensionS(Result, DotPos) then
    Result := Copy(Result, 1, DotPos-1);
end;

function JustExtensionS(const Name : ShortString) : ShortString;
  {-Return just the extension of a pathname.}
var
  DotPos : Cardinal;
begin
  if HasExtensionS(Name, DotPos) then
    Result := Copy(Name, Succ(DotPos), StMaxFileLen)
  else
    Result := '';
end;

function AddBackSlashS(const DirName : String) : String;
  {-Add a default backslash to a directory name}
begin
  Result := DirName;
  if (Length(Result) = 0) then
    Exit;
  if ((Length(Result) = 2) and (Result[2] = ':')) or
     ((Length(Result) > 2) and (Result[Length(Result)] <> '\')) then
    Result := Result + '\';
end;


FUNCTION MedianInteger (x: Tintegerdynarray):  INTEGER;
    VAR
      i        :  INTEGER;
      j        :  INTEGER;
      Middle   :  INTEGER;
      Temporary:  INTEGER;
  BEGIN
    {Use truncated selection sort to find median}

    Middle := (High(x)+1) DIV 2;

    FOR i := 0 TO Middle DO
    BEGIN
      FOR j := 1 TO High(x)-i DO
      BEGIN
        IF   x[j] > x[j-1]
        THEN BEGIN
          Temporary := x[j];
          x[j] := x[j-1];
          x[j-1] := Temporary
        END
      END

    END;

    IF   Odd(High(x))
    THEN BEGIN
      {When High(x) is Odd, there are an even number of elements in array.
       Define median as average of two middle values.}
       RESULT := (x[middle] + x[middle-1]) DIV 2
    END
    ELSE BEGIN
       {When High(x) is Even, there are an odd number of elements in array.
       Median is the middle value.}
       RESULT := x[middle]
    END
  END {MedianInteger};


end.
