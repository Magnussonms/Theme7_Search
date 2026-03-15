unit umemorychecks;

interface

// see http://delphi.about.com/cs/adptips2001/a/bltip0101_2.htm

uses windows;

procedure QuickCheckMem2011;

procedure CheckMem2011;

var Status : TMemoryStatus;

implementation
uses dialogs, sysutils, ufmemorycheck;

procedure CheckMem2011;
begin
  Status.dwLength := sizeof( TMemoryStatus );

  GlobalMemoryStatus( Status );

  fmemorycheck.listbox1.Clear;

  with status, fmemorycheck.listbox1.items do
  begin

    Add( 'Total memory used in percentage =' + inttostr( dwMemoryLoad ));
    Add( 'Total physical memory (K)       =' + inttostr( dwTotalPhys div 1000 ));
    Add( 'Physical memory left (K)        =' + inttostr( dwAvailPhys div 1000 ));
    Add( 'Total page file (K)             =' + inttostr( dwTotalPageFile div 1000 ));
    Add( 'Page file left  (K)             =' + inttostr( dwAvailPageFile div 1000 ));
    Add( 'Total virtual memory (K)        =' + inttostr( dwTotalVirtual  div 1000 ));
    Add( 'Virtual memory left (K)         =' + inttostr( dwAvailVirtual  div 1000 ));

  end;

 // ShowMessage( Format('Virtual: %d',[ Status.dwTotalVirtual ] ));
end;

procedure QuickCheckMem2011;
begin
  Status.dwLength := sizeof( TMemoryStatus );

  GlobalMemoryStatus( Status );

  {fmemorycheck.listbox1.Clear;

  with status, fmemorycheck.listbox1.items do
  begin

    Add( 'Total memory used in percentage =' + inttostr( dwMemoryLoad ));
    Add( 'Total physical memory (K)       =' + inttostr( dwTotalPhys div 1000 ));
    Add( 'Physical memory left (K)        =' + inttostr( dwAvailPhys div 1000 ));
    Add( 'Total page file (K)             =' + inttostr( dwTotalPageFile div 1000 ));
    Add( 'Page file left  (K)             =' + inttostr( dwAvailPageFile div 1000 ));
    Add( 'Total virtual memory (K)        =' + inttostr( dwTotalVirtual  div 1000 ));
    Add( 'Virtual memory left (K)         =' + inttostr( dwAvailVirtual  div 1000 ));

  end;}

  ShowMessage( Format('Percent Total Mem Used: %d', [ Status.dwMemoryLoad ] ));
  ShowMessage( Format('Virtual memory left (k): %d',[ Status.dwAvailVirtual ] ));
end;

end.
