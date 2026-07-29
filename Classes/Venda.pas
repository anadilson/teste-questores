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

unit Venda;

interface

uses SysUtils, Controls, Contnrs, Classes, Generics.Collections,
  DB, MemDS, DBAccess, Uni;

type
  TVenda = class(TObject)

  private
  { Private declarations }

    //Variáveis privadas.
    FLoaded            : Boolean;
    FId                : Integer;
    FId_cliente        : Integer;
    FId_modelo         : Integer;
    FAno_lancamento    : Smallint;
    FQuantidade_compra : Smallint;
    FData_venda        : TDateTime;

    //Métodos privados "Set".
    procedure setId(AValue : Integer);
    procedure setId_cliente(AValue : Integer);
    procedure setId_modelo(AValue : Integer);
    procedure setAno_lancamento(AValue : Smallint);
    procedure setQuantidade_compra(AValue : Smallint);
    procedure setData_venda(AValue : TDateTime);

    //Métodos privados "Get".
    function getId() : Integer;
    function getId_cliente() : Integer;
    function getId_modelo() : Integer;
    function getAno_lancamento() : Smallint;
    function getQuantidade_compra() : Smallint;
    function getData_venda() : TDateTime;

    //Construtor(es) e destrutor privados.
    constructor create(AFields : TFields); overload;

    //Métodos privados.
    procedure setObject(AFields : TFields); overload;

  public
  { Public declarations }

    //Propertys públicas.
    property isLoaded           : Boolean   read Floaded;
    property id                 : Integer   read getId                 write setId;
    property id_cliente         : Integer   read getId_cliente         write setId_cliente;
    property id_modelo          : Integer   read getId_modelo          write setId_modelo;
    property ano_lancamento     : Smallint  read getAno_lancamento     write setAno_lancamento;
    property quantidade_compra  : Smallint  read getQuantidade_compra  write setQuantidade_compra;
    property data_venda         : TDateTime read getData_venda         write setData_venda;

    //Construtor(es) e destrutor públicos.
    constructor create(); overload;
    constructor create(AId : Integer); overload;
    destructor destroy(); override;

    //Métodos públicos.
    procedure setOBject(AId : TField); overload;
    procedure setOBject(AId : Integer); overload;
    procedure setObjectByCliMod(ACliente, AModelo : Integer); overload;
    procedure setObjectByCliente(ACliente : Integer); overload;
    procedure setObjectByModelo(AModelo : Integer); overload;
    procedure deleteObject;
    procedure recordObject;
    procedure clearOBject();
    procedure copyFromObject(AObject : TVenda);
    class function getConsulta() : String; overload;
    class function getList(AConsulta : String) : TObjectList<TVenda>; overload;
    class function getList() : TObjectList<TVenda>; overload;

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

{ TVenda }

constructor TVenda.create();
begin
  inherited;
  //"Definindo" estado inicial do objeto
  clearObject();
end;

constructor TVenda.create(AFields: TFields);
begin
  //Realizando chamada do construtor "default".
  self.create();

  //"Definindo" estado do objeto.
  setObject(AFields);
end;

constructor TVenda.create(AId : Integer);
begin
  //Realizando chamada do construtor "default".
  Self.create();

  //"Definindo" estado do objeto.
  setOBject(AId);
end;

destructor TVenda.destroy();
  begin
  inherited;
{}
end;

procedure TVenda.setObject(AFields: TFields);
begin
  //"Atribuindo" valores as váriaveis de instância.
  FLoaded := True;
  FId                := AFields.FieldByName('id').AsInteger;
  FId_cliente        := AFields.FieldByName('id_cliente').AsInteger;
  FId_modelo         := AFields.FieldByName('id_modelo').AsInteger;
  FAno_lancamento    := AFields.FieldByName('ano_lancamento').AsInteger;
  FQuantidade_compra := AFields.FieldByName('quantidade_compra').AsInteger;
  FData_venda        := AFields.FieldByName('data_venda').AsDateTime;
end;

procedure TVenda.setObject(AId : TField);
begin
  //"Definindo" estado inicial do objeto
  clearObject();

  //"Atribuindo" valores as váriaveis de instância.
  FId := AId.AsInteger;
end;

procedure TVenda.setObject(AId : Integer);
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from VENDA');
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

procedure TVenda.setObjectByCliente(ACliente: Integer);
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from VENDA');
    qry.SQL.Add('where id_cliente=:id_cliente');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id_cliente').AsInteger := ACliente;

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
      FId_cliente := ACliente;
  finally;

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TVenda.setObjectByCliMod(ACliente, AModelo: Integer);
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from VENDA');
    qry.SQL.Add('where id_cliente=:id_cliente and id_modelo=:id_modelo');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id_cliente').AsInteger := ACliente;
    qry.ParamByName('id_modelo').AsInteger  := AModelo;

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
      FId_cliente := ACliente;
      FId_modelo  := AModelo;

  finally;

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TVenda.setObjectByModelo(AModelo: Integer);
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from VENDA');
    qry.SQL.Add('where id_modelo=:id_modelo');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id_modelo').AsInteger := AModelo;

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
      FId_modelo := AModelo;
  finally;

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TVenda.deleteObject;
begin
  try

    //Criando instância dos objetos.
    qry := TFDQuery.Create(nil);

    //"Definindo" objetos.
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('delete from VENDA');
    qry.SQL.Add('where id=:id');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id').AsInteger   := FId;

    try
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possivel "excluir" a classe venda');
    end;

    //"Limpando" objeto(s).
    clearOBject();

  finally

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TVenda.recordObject;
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
      qry.SQL.Add('SELECT NEXT VALUE FOR GEN_VENDA_ID FROM RDB$DATABASE');
      qry.Open();

      FId := qry.Fields[0].AsInteger;
      //end;

      //"Abrindo" consulta.
      qry.Close;
      qry.SQL.Clear;
      {
      qry.SQL.Add(' update or insert into VENDA');
      qry.SQL.Add('(id,');
      qry.SQL.Add(' id_cliente,');
      qry.SQL.Add(' id_modelo,');
      qry.SQL.Add(' ano_lancamento,');
      qry.SQL.Add(' quantidade_compra,');
      qry.SQL.Add(' data_venda)');
      qry.SQL.Add('values');
      qry.SQL.Add('(:id,');
      qry.SQL.Add(' :id_cliente,');
      qry.SQL.Add(' :id_modelo,');
      qry.SQL.Add(' :ano_lancamento,');
      qry.SQL.Add(' :quantidade_compra,');
      qry.SQL.Add(' :data_venda)');
      qry.SQL.Add('matching');
      qry.SQL.Add('(id ) ');
      qry.SQL.Add('returning');
      qry.SQL.Add(  'id');
      }
      qry.SQL.Add(' insert into VENDA');
      qry.SQL.Add('(id,');
      qry.SQL.Add(' id_cliente,');
      qry.SQL.Add(' id_modelo,');
      qry.SQL.Add(' ano_lancamento,');
      qry.SQL.Add(' quantidade_compra,');
      qry.SQL.Add(' data_venda)');
      qry.SQL.Add('values');
      qry.SQL.Add('(:id,');
      qry.SQL.Add(' :id_cliente,');
      qry.SQL.Add(' :id_modelo,');
      qry.SQL.Add(' :ano_lancamento,');
      qry.SQL.Add(' :quantidade_compra,');
      qry.SQL.Add(' :data_venda)');

    end else
    begin
      //"Abrindo" consulta.
      qry.Close;
      qry.SQL.Clear;

      qry.SQL.Add('update VENDA set');
      qry.SQL.Add(' insert into VENDA');
      qry.SQL.Add(' id_cliente=::id_cliente,');
      qry.SQL.Add(' id_modelo=:id_modelo,');
      qry.SQL.Add(' ano_lancamento=:ano_lancamento,');
      qry.SQL.Add(' quantidade_compra=:quantidade_compra,');
      qry.SQL.Add(' data_venda=:data_venda');

      qry.SQL.Add('where id=:id');

    end;

    //"Definindo" parâmetro(s) da consulta.
    qry.ParamByName('id').AsInteger                 := FId;
    qry.ParamByName('id_cliente').AsInteger         := FId_cliente;
    qry.ParamByName('id_modelo').AsInteger          := FId_modelo;
    qry.ParamByName('ano_lancamento').AsSmallint    := FAno_lancamento;
    qry.ParamByName('quantidade_compra').AsSmallint := FQuantidade_compra;
    qry.ParamByName('data_venda').AsDateTime        := FData_venda;

    try
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possivel "persistir" a classe venda');
    end;

    FId := qry.ParamByName('id').AsInteger                ;

  finally

    //Destruindo instancia dos objetos.
    FreeAndNil(qry);

  end;
end;

procedure TVenda.clearObject;
begin
  //"Limpando" instância(s) do(s) objeto(s).
  FLoaded             := False;
  FId                 := 0;
  FId_cliente         := 0;
  FId_modelo          := 0;
  FAno_lancamento     := 0;
  FQuantidade_compra  := 0;
  FData_venda         := 0;
end;

procedure TVenda.copyFromObject(AObject : TVenda);
begin
  //"Copiando" instância recebida ao objeto.

  FLoaded            := AObject.FLoaded;
  FId                := AObject.FId;
  FId_cliente        := AObject.FId_cliente;
  FId_modelo         := AObject.FId_modelo;
  FAno_lancamento    := AObject.FAno_lancamento;
  FQuantidade_compra := AObject.FQuantidade_compra;
  FData_venda        := AObject.FData_venda;
end;

class function TVenda.getConsulta() : String;
var
  consulta : TStringList;
begin

  //Criando instância dos objetos.
  consulta := TStringList.Create();

  //Montando consulta.
  consulta.Add('select *');
  consulta.Add('from VENDA');

  //Retornando consulta.
  Result := consulta.Text;

  //Destruindo instancia dos objetos.
  FreeAndNil(consulta);
end;

function TVenda.getData_venda: TDateTime;
begin
  Result := FData_venda;
end;

class function TVenda.getList(AConsulta : String) : TObjectList<TVenda>;
var
  qryTmp  : TFDQuery;
  listTmp : TObjectList<TVenda>;
begin
  try

    //Criando instância dos objetos.
    qryTmp  := TFDQuery.Create(nil);
    listTmp := TObjectList<TVenda>.create(True);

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
      listTmp.Add(TVenda.create(qryTmp.Fields));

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

class function TVenda.getList() : TObjectList<TVenda>;
begin
  //Retornando lista.
  Result := getList(getConsulta());
end;

procedure TVenda.setId(AValue : Integer);
begin
  FId := AValue;
end;

procedure TVenda.setId_cliente(AValue : Integer);
begin
  FId_cliente := AValue;
end;

procedure TVenda.setId_modelo(AValue : Integer);
begin
  FId_modelo := AValue;
end;

procedure TVenda.setAno_lancamento(AValue : Smallint);
begin
  FAno_lancamento := AValue;
end;

procedure TVenda.setData_venda(AValue: TDateTime);
begin
  FData_venda := AValue;
end;

procedure TVenda.setQuantidade_compra(AValue : Smallint);
begin
  FQuantidade_compra := AValue;
end;

function TVenda.getId() : Integer;
begin
  Result := FId;
end;

function TVenda.getId_cliente() : Integer;
begin
  Result := FId_cliente;
end;

function TVenda.getId_modelo() : Integer;
begin
  Result := FId_modelo;
end;

function TVenda.getAno_lancamento() : Smallint;
begin
  Result := FAno_lancamento;
end;

function TVenda.getQuantidade_compra() : Smallint;
begin
  Result := FQuantidade_compra;
end;

end.
