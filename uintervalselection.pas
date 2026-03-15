unit uintervalselection;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, utypes;

type

{txrec = record
  id, xn, xlength, xlevel, n_inside, i_inside, n_outside, i_outside, beforeafter : integer;
  patstr : string;
end; }

//txarr = array of txrec;

  Tfintervalselection = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
 //   function  CreateIntervalOccurrenceTable( datnam : string; id1, id2 : integer; split : integer ) : boolean;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fintervalselection: Tfintervalselection;

implementation
uses umpmtfunctions, ubpfunctions, utruth, uvariables, uintervals, db, udatamodule,
upattools, upatout, idglobal, dialogs, udaddmhs, usertools, umathlog,
   math;

{$R *.dfm}



end.
