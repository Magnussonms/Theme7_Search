unit uroot;

Interface

uses utypes, classes;

Type

Troot = Class

   constructor create;
   destructor destroy; override;

  private

  public

end;

implementation
uses uvariables;

Constructor Troot.Create;
begin
  inherited create;
  fasta := false;
  errorcount    := 0;
  qqRESmaxlen    := 0;
  qqHighestLevel := 0;
end;

Destructor Troot.Destroy;
begin
 inherited destroy;
end;
end.
