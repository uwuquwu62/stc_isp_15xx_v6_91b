unit MainForm;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, DateUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TMain }

  TMain = class(TForm)
    btnSend: TButton;
    cbOpen: TCheckBox;
    edtCom: TEdit;
    Label1: TLabel;
    procedure btnSendClick(Sender: TObject);
  private

  public

  end;

var
  Main: TMain;

implementation

uses synaser;

{$R *.lfm}

{ TMain }

procedure TMain.btnSendClick(Sender: TObject);
const
  NAME_COM = '\\.\com%s';
var
  ser: TBlockSerial;
  bufOpen: array [0..3] of byte = ($A0, $01, $01, $A2);
  bufClose: array [0..3] of byte = ($A0, $01, $00, $A1);
begin
  ser := TBlockSerial.Create;
  try
    ser.RaiseExcept := True;
    ser.LinuxLock := False;
    try
      ser.Connect(Format(NAME_COM, [edtCom.Text]));
      ser.Config(9600, 8, 'N', 1, false, false);
      if cbOpen.Checked then
        ser.SendBuffer(@bufOpen[0],SizeOf(bufOpen))
      else ser.SendBuffer(@bufClose[0],SizeOf(bufClose));
      ser.CloseSocket;
    except
      ShowMessage('Ошибка подключения к порту');
    end;
  finally
    ser.Destroy;
  end;
end;

end.

