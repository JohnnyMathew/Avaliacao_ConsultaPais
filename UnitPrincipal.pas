unit UnitPrincipal;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  System.Net.URLClient,
  System.Net.HttpClient,
  System.Net.HttpClientComponent,
  System.JSON;

type
  TfrmPrincipal = class(TForm)
    lblPais: TLabel;
    edtPais: TEdit;
    btnConsultar: TButton;
    lblOficial: TLabel;
    lblCapital: TLabel;
    lblRegiao: TLabel;
    lblPopulacao: TLabel;
    lblMoeda: TLabel;
    edtOficial: TEdit;
    edtCapital: TEdit;
    edtRegiao: TEdit;
    edtPopulacao: TEdit;
    edtMoeda: TEdit;
    NetHTTPClient1: TNetHTTPClient;
    procedure btnConsultarClick(Sender: TObject);
  private
  public
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.dfm}

procedure TfrmPrincipal.btnConsultarClick(Sender: TObject);
var
  URL: string;
  Response: string;
  JSONValue: TJSONValue;
  JSONArray: TJSONArray;
  JSONObject: TJSONObject;
  CurrencyObj: TJSONObject;
  CurrencyName: string;
begin
  if Trim(edtPais.Text) = '' then
  begin
    ShowMessage('Digite o nome de um país.');
    edtPais.SetFocus;
    Exit;
  end;

  URL := 'https://restcountries.com/v3.1/name/' + edtPais.Text;

  try
    Response := NetHTTPClient1.Get(URL).ContentAsString(TEncoding.UTF8);

    JSONValue := TJSONObject.ParseJSONValue(Response);
    try
      if not (JSONValue is TJSONArray) then
        raise Exception.Create('País não encontrado ou resposta inválida da API.');

      JSONArray := JSONValue as TJSONArray;

      if JSONArray.Count = 0 then
        raise Exception.Create('País não encontrado.');

      JSONObject := JSONArray.Items[0] as TJSONObject;

      edtOficial.Text :=
        JSONObject.GetValue('name')
                  .GetValue<string>('official');

      edtCapital.Text :=
        (JSONObject.GetValue('capital') as TJSONArray).Items[0].Value;

      edtRegiao.Text :=
        JSONObject.GetValue<string>('region');

      edtPopulacao.Text :=
        JSONObject.GetValue<Int64>('population').ToString;

      CurrencyObj := JSONObject.GetValue('currencies') as TJSONObject;
      CurrencyName :=
        CurrencyObj.Pairs[0].JsonValue.GetValue<string>('name');

      edtMoeda.Text := CurrencyName;

    finally
      JSONValue.Free;
    end;

  except
    on E: ENetHTTPClientException do
      ShowMessage('Erro ao acessar a API.');
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

end.
