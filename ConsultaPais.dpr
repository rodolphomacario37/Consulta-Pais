program ConsultaPais;

uses
  Vcl.Forms,
  Consulta in 'View\Consulta.pas' {Form1},
  Model.Pais in 'Model.Pais.pas',
  Service.Api.Pais in 'Service\Service.Api.Pais.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
