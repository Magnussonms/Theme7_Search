unit uThScreen;

interface

uses Types;

const
    MMPERINCH     = 25.4;
    SIDEMARG      =  2;    {Margin between beginning/end of drawing and edge of
                            box/window of TreeInstWin and InstWin, in mm}
    Nr_of_Views   =  5;
    Nr_of_Windows =  5;

type
    WinStat = Record
           Location   : TPoint;
           Size       : TPoint;
           Visible    : Boolean;
           P_Size     : TPoint; {P stands for percent}
           P_Location : TPoint;

    end;


    ThScreen = Class(TObject)
    protected
             Active_View : Integer;
             ViewToWin : Array[1..Nr_of_Views, 1..Nr_of_Windows] of WinStat;
             Border : Integer;
             ScreenSize : TPoint;
             Procedure  ReCalc;
    public
         Constructor Create(Size_inn : TPoint; View_inn: Integer);
         Destructor  Destroy;  override;
         Procedure   SetScreenSize(Size_inn : TPoint);
         Procedure   SetView(ViewNR_inn : integer);

         Function    RetScreenSize : TPoint;
         Function    RetView : Integer;
         Function    RetLoc(Win_inn : Integer): TPoint;
         Function    RetSize(Win_inn: Integer): TPoint;
         Function    RetVisibility(Win_inn: Integer) : Boolean;
    end;



implementation

Constructor ThScreen.Create(Size_inn : TPoint;View_inn : Integer);
begin
   ScreenSize  := Size_inn;
   Active_View := View_inn;

   {View 1 }
   ViewToWin[1,1].P_Location.x  := 2;
   ViewToWin[1,1].P_Location.y  := 2;
   ViewToWin[1,1].P_Size.x      := 24;
   ViewToWin[1,1].P_Size.y      := 47;
   ViewToWin[1,1].Visible       := TRUE;

   ViewToWin[1,1].P_Location.x  := 28;
   ViewToWin[1,1].P_Location.y  := 2;
   ViewToWin[1,1].P_Size.x      := 70;
   ViewToWin[1,1].P_Size.y      := 47;
   ViewToWin[1,1].Visible       := TRUE;

   ViewToWin[1,1].P_Location.x  := 2;
   ViewToWin[1,1].P_Location.y  := 50;
   ViewToWin[1,1].P_Size.x      := 20;
   ViewToWin[1,1].P_Size.y      := 47;
   ViewToWin[1,1].Visible       := TRUE;    

end;

Destructor ThScreen.Destroy;
begin
   inherited;
end;



Procedure ThScreen.ReCalc;
{Post : The Array ViewToWin contains correct values for the current screen size}
Begin
end;



Procedure   ThScreen.SetScreenSize(Size_inn : TPoint);
begin
     ScreenSize := Size_inn;
     ReCalc;
end;

Procedure   ThScreen.SetView(ViewNR_inn : integer);
begin
   Active_View :=  ViewNR_inn;
end;

Function    ThScreen.RetView : Integer;
begin
     RetView := Active_View;
end;



Function    ThScreen.RetScreenSize : TPoint;
begin
     RetScreenSize := ScreenSize;
end;

Function    ThScreen.RetLoc(Win_inn : Integer): TPoint;
begin
     RetLoc :=  ViewToWin[Active_View,Win_inn].Location;
end;

Function    ThScreen.RetSize(Win_inn: Integer): TPoint;
begin
     RetSize :=  ViewToWin[Active_View,Win_inn].Size;

end;

Function    ThScreen.RetVisibility(Win_inn: Integer) : Boolean;
begin
     RetVisibility :=   ViewToWin[Active_View,Win_inn].Visible;
end;


end.
 