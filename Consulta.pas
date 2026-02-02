unit Consulta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Model.Pais,
  Service.Api.Pais;

type
  TForm1 = class(TForm)
    lblDigitePais: TLabel;
    edtNomePais: TEdit;
    btnConsultar: TButton;
    edtNomeOficial: TEdit;
    edtCapital: TEdit;
    edtRegiao: TEdit;
    edtPopulacao: TEdit;
    edtNomeMoeda: TEdit;
    procedure btnConsultarClick(Sender: TObject);
  private
    procedure LimparCampos;
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnConsultarClick(Sender: TObject);
var
  ApiService: TPaisApiService;
  Pais: TPaisModel;
begin
  if Trim(edtNomePais.Text) = '' then
  begin
    ShowMessage('Por favor, informe o nome de um país.');
    edtNomePais.SetFocus;
    Exit;
  end;

  LimparCampos;

  ApiService := TPaisApiService.Create;
  try
    try
      Pais := ApiService.ObterDadosPais(edtNomePais.Text);

      try
        edtNomeOficial.Text := Pais.NomeOficial;
        edtCapital.Text      := Pais.Capital;
        edtRegiao.Text       := Pais.Regiao;

        edtPopulacao.Text    := FormatFloat('#,##0', Pais.Populacao);

        edtNomeMoeda.Text    := Pais.Moeda;
      finally
        Pais.Free;
      end;

    except
      on E: Exception do
       ShowMessage(E.Message);
    end;
  finally
    ApiService.Free;
  end;
end;

procedure TForm1.LimparCampos;
begin
  edtNomeOficial.Clear;
  edtCapital.Clear;
  edtRegiao.Clear;
  edtPopulacao.Clear;
  edtNomeMoeda.Clear;
end;

end.
