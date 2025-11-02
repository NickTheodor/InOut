program InOut;

uses
  Forms,
  InOutView in 'InOutView.pas' {Form1},
  unitModbus in 'unitModbus.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
