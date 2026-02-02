unit Service.Api.Pais;

interface

uses
  System.JSON, System.SysUtils, REST.Client, REST.Types, System.NetEncoding, Model.Pais;

type
  TPaisApiService = class
  private
    FRestClient: TRESTClient;
    FRestRequest: TRESTRequest;
    FRestResponse: TRESTResponse;
  public
    constructor Create;
    destructor Destroy; override;
    function ObterDadosPais(ANome: string): TPaisModel;
  end;

implementation

constructor TPaisApiService.Create;
begin
  FRestClient := TRESTClient.Create('https://restcountries.com/v3.1');
  FRestRequest := TRESTRequest.Create(nil);
  FRestResponse := TRESTResponse.Create(nil);

  FRestRequest.Client := FRestClient;
  FRestRequest.Response := FRestResponse;
end;

destructor TPaisApiService.Destroy;
begin
  FRestResponse.Free;
  FRestRequest.Free;
  FRestClient.Free;
  inherited;
end;

function TPaisApiService.ObterDadosPais(ANome: string): TPaisModel;
var
  JsonArray: TJSONArray;
  JsonItem, Currencies, FirstCurrency: TJSONObject;
begin
  try
    {tive de trocar o name por translation, devido ao fato de não estar buscando o nome dos países quando digitado em português}
    FRestRequest.Resource := 'translation/' + TNetEncoding.URL.Encode(ANome);
    FRestRequest.Method := rmGET;
    FRestRequest.Execute;

    if (FRestResponse.StatusCode = 404) then
      raise Exception.Create('País não encontrado. Tente outro nome.');

    if (FRestResponse.StatusCode <> 200) then
      raise Exception.Create('Erro ao conectar com o servidor.');

    JsonArray := TJSONObject.ParseJSONValue(FRestResponse.Content) as TJSONArray;
    JsonItem := JsonArray.Items[0] as TJSONObject;

    Result := TPaisModel.Create;

    Result.NomeOficial := JsonItem.GetValue<TJSONObject>('translations').GetValue<TJSONObject>('por').GetValue<string>('official');
    Result.Capital := JsonItem.GetValue<TJSONArray>('capital').Items[0].Value;
    Result.Regiao := JsonItem.GetValue<string>('region');
    Result.Populacao := JsonItem.GetValue<Int64>('population');


    Currencies := JsonItem.GetValue<TJSONObject>('currencies');
    FirstCurrency := Currencies.Pairs[0].JsonValue as TJSONObject;
    Result.Moeda := FirstCurrency.GetValue<string>('name');
  except
    on E: Exception do
      raise Exception.Create('Falha ao obter dados: ' + E.Message);
  end;
end;

end.
