unit mynavigator;
interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, DBCtrls;
type
  TMyDBNavigator = class(TDBNavigator)
  public
    procedure SetEnabled(ButtonIndex : TNavigateBtn; Value : Boolean);
  end;
procedure Register;
implementation
procedure TMyDBNavigator.SetEnabled(ButtonIndex : TNavigateBtn; Value :
Boolean);
begin
  Buttons[ButtonIndex].Enabled := Value;

  Buttons[ButtonIndex].visible := value;

end;
procedure Register;
begin
  RegisterComponents('Standard', [TMyDBNavigator]);
end;
end.

