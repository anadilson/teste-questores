//----------------------------------------------------------------------------//
//Desenvolvedor : Anadilson Ferreira Marx                                     //
//----------------------------------------------------------------------------//
//Datas                                                                       //
//Inicio           : 28/07/2026                                               //
//Termino          :                                                          //
//Liberação testes :                                                          //
//----------------------------------------------------------------------------//
//P.S :                                                                       //
//----------------------------------------------------------------------------//

unit Cliente;

interface

uses SysUtils, Controls, Contnrs, Classes, Generics.Collections,
  DB, MemDS, DBAccess, Uni;

type
  TCliente = class(TObject)

  private
  { Private declarations }

    //Variáveis privadas.
    FLoaded      : Boolean;
    FId          : Integer;
    FNome        : String[50];
    FCliente_cpf : String[11];

    //Métodos privados "Set".
    procedure setId(AValue : Integer);
    procedure setNome(AValue : String);
    procedure setCliente_cpf(AValue : String);

    //Métodos privados "Get".
    function getId() : Integer;
    function getNome() : String;
    function getCliente_cpf() : String;

    //Construtor(es) e destrutor privados.
    constructor create(AFields : TFields); overload;

    //Métodos privados.
    procedure setObject(AFields : TFields); overload;

  public
  { Public declarations }

    //Propertys públicas.
    property isLoaded     : Boolean   read Floaded;
    property id           : Integer   read getId           write setId;
    property nome         : String    read getNome         write setNome;
    property cliente_cpf  : String    read getCliente_cpf  write setCliente_cpf;

    //Construtor(es) e destrutor públicos.
    constructor create(); overload;
    constructor create(AId : Integer); overload;
    destructor destroy(); override;

    //Métodos públicos.
    procedure setOBject(AId : TField); overload;
    procedure setOBject(AId : Integer); overload;
    procedure deleteObject;
    procedure recordObject;
    procedure clearOBject();
    procedure copyFromObject(AObject : TCliente);
    class function getConsulta() : String; overload;
    class function getList(AConsulta : String) : TObjectList<TCliente>; overload;
    class function getList() : TObjectList<TCliente>; overload;

  protected
  { Protected declarations }

end;

implementation

uses UDM,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

var
  qry : TFDQuery;

{ TCliente }

constructor TCliente.create();
begin
  inherited;
  //"Definindo" estado inicial do objeto
  clearObject();
end;

constructor TCliente.create(AFields: TFields);
begin
  //Realizando chamada do construtor "default".
  self.create();

  //"Definindo" estado do objeto.
  setObject(AFields);
end;

constructor TCliente.create(AId : Integer);
begin
  //Realizando chamada do construtor "default".
  Self.create();

  //"Definindo" estado do objeto.
  setOBject(AId);
end;

destructor TCliente.destroy();
  begin
  inherited;
{}
end;

procedure TCliente.setObject(AFields: TFields);
begin
  //"Atribuindo" valores as váriaveis de instância.
  FLoaded      := True;
  FId          := AFields.FieldByName('id').AsInteger;
  FNome        := AFields.FieldByName('nome').AsString;
  FCliente_cpf := AFields.FieldByName('cliente_cpf').AsString;
end;

procedure TCliente.setObject(AId : TField);
begin
  //"Definindo" estado inicial do objeto
  clearObject();

  //"Atribuindo" valores as váriaveis de instância.
  FId := AId.AsInteger;
end;

procedure TCliente.setObject(AId : Integer);
begin
  try
    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from CLIENTE');
    qry.SQL.Add('where id=:id');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id').AsInteger   := AId;

    qry.Open();

    //"Verificando" a (Pre)Existencia da classe.
    if qry.IsEmpty then begin

      //"Limpando"  instância(s) do(s) objeto(s).
      clearOBject();


    end else begin

      //"Definindo" estado do objeto.
      setObject(qry.Fields);

    end;

      //"Atribuindo" valore(s) chave a instância
      FId := AId;

  finally;

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TCliente.deleteObject;
begin
  try

    //Criando instância dos objetos.
    qry := TFDQuery.Create(nil);

    //"Definindo" objetos.
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('delete from CLIENTE');
    qry.SQL.Add('where id=:id');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id').AsInteger   := FId;

    try
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possivel "excluir" a classe cliente');
    end;

    //"Limpando" objeto(s).
    clearOBject();

  finally

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TCliente.recordObject;
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" metodo de persistencia.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from VENDA');
    qry.SQL.Add('where id=:id');

    //"Definindo" parâmetro(s) da(s) consulta(s).
    qry.ParamByName('id').AsInteger := FId;

    qry.Open();

    //Verificando a (Pre)Existencia da classe.
    if qry.IsEmpty then
    begin
      qry.Close;
      qry.SQL.Clear;
      qry.SQL.Add('SELECT NEXT VALUE FOR GEN_CLIENTE_ID FROM RDB$DATABASE');
      qry.Open();

      FId := qry.Fields[0].AsInteger;
    end;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add(' update or insert into CLIENTE');
    qry.SQL.Add('(id,');
    qry.SQL.Add(' nome,');
    qry.SQL.Add(' cliente_cpf)');
    qry.SQL.Add('values');
    qry.SQL.Add('(:id,');
    qry.SQL.Add(' :nome,');
    qry.SQL.Add(' :cliente_cpf)');
    qry.SQL.Add('matching');
    qry.SQL.Add('(id ) ');
    qry.SQL.Add('returning');
    qry.SQL.Add(  'id');

    //"Definindo" parâmetro(s) da consulta.
    qry.ParamByName('id').AsInteger           := FId;
    qry.ParamByName('nome').AsString          := FNome;
    qry.ParamByName('cliente_cpf').AsString   := FCliente_cpf;

    try
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possivel "persistir" a classe cliente');
    end;

    FId := qry.ParamByName('id').AsInteger;

  finally

    //Destruindo instancia dos objetos.
    FreeAndNil(qry);

  end;
end;

procedure TCliente.clearObject;
begin
  //"Limpando" instância(s) do(s) objeto(s).
  FLoaded       := False;
  FId           := 0;
  FNome         := '';
  FCliente_cpf  := '';
end;

procedure TCLIente.copyFromObject(AObject : TCLIente);
begin
  //"Copiando" instância recebida ao objeto.
  FLoaded      := AObject.FLoaded;
  FId          := AObject.FId;
  FNome        := AObject.FNome;
  FCliente_cpf := AObject.FCliente_cpf;
end;

class function TCLIente.getConsulta() : String;
var
  consulta : TStringList;
begin

  //Criando instância dos objetos.
  consulta := TStringList.Create();

  //Montando consulta.
  consulta.Add('select *');
  consulta.Add('from CLIENTE');

  //Retornando consulta.
  Result := consulta.Text;

  //Destruindo instancia dos objetos.
  FreeAndNil(consulta);
end;

class function TCliente.getList(AConsulta : String) : TObjectList<TCLIente>;
var
  qryTmp  : TFDQuery;
  listTmp : TObjectList<TCLIente>;
begin
  try

    //Criando instância dos objetos.
    qryTmp  := TFDQuery.Create(nil);
    listTmp := TObjectList<TCliente>.create(True);

    //Definindo instancia objetos.
    qryTmp.Connection := DM.FDCon;

    //Fechando consulta.
    qryTmp.Close();

    //Limpando consulta.
    qryTmp.SQL.Clear();

    //Adicionando consulta.
    qryTmp.SQL.Add(AConsulta);

    //Abrindo consulta.
    qryTmp.Open();

    //Iterando Consulta.
    while not qryTmp.Eof do begin

      //Criando instância do objeto e adionando o mesmo a lista.
      listTmp.Add(TCLIente.create(qryTmp.Fields));

      //Obtendo proximo registro.
      qryTmp.Next();

    end;//Fim do While

    //Retornando lista preenchida.
    Result := listTmp;

  finally

    //Destruindo instância dos objetos.
    FreeAndNil(qryTmp);

  end;
end;

class function TCliente.getList() : TObjectList<TCLIente>;
begin
  //Retornando lista.
  Result := getList(getConsulta());
end;

procedure TCliente.setId(AValue : Integer);
begin
  FId := AValue;
end;

procedure TCliente.setNome(AValue : String);
begin
  FNome := AValue;
end;

procedure TCliente.setCliente_cpf(AValue : String);
begin
  FCliente_cpf := AValue;
end;

function TCliente.getId() : Integer;
begin
  Result := FId;
end;

function TCliente.getNome() : String;
begin
  Result := FNome;
end;

function TCliente.getCliente_cpf() : String;
begin
  Result := FCliente_cpf;
end;

end.
