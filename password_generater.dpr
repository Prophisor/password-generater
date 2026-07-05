program password_generater;

uses
  Vcl.Forms,
  Unit1 in 'Unit1.pas' {GeneratePassword};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TGeneratePassword, GeneratePassword);
  Application.Run;
end.
