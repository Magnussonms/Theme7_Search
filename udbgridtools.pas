unit udbgridtools;
// independent

interface

uses DBGrids, Classes, dialogs, utypes;

//function GetColumnsStart( grid : TDBGrid; colno : integer  ) : integer;
{function DBGetMaxStringWidth( DBgrid : TDBGrid; icol : integer ) : integer;
function DBAdjustColWidths( DBgrid : TDBGrid; extrawidthprocent, minimumwidth : integer ): boolean ;
function GetTotalColWidths( DBgrid : TDBGrid ): integer;}

//function GetSelectedValues( grid : TDBGrid; varname : string; list : Tstrings  ) : boolean;

implementation
uses math, variants;

//function GetColumnsStart( grid : TDBGrid; colno : integer  ) : integer;

end.
