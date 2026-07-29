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

unit Modelo;

interface

uses SysUtils, Controls, Contnrs, Classes, Generics.Collections,
  DB, MemDS, DBAccess, Uni;

type
  TModelo = class(TObject)

  private
  { Private declarations }

    //Variáveis privadas.
    FLoaded    : Boolean;
    FId        : Integer;
    FDescricao : String[10];

    //Métodos privados "Set".
    procedure setId(AValue : Integer);
    procedure setDescricao(AValue : String);

    //Métodos privados "Get".
    function getId() : Integer;
    function getDescricao() : String;

    //Construtor(es) e destrutor privados.
    constructor create(AFields : TFields); overload;

    //Métodos privados.
    procedure setObject(AFields : TFields); overload;

  public
  { Public declarations }

    //Propertys públicas.
    property isLoaded   : Boolean   read Floaded;
    property id         : Integer   read getId         write setId;
    property descricao  : String    read getDescricao  write setDescricao;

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
    procedure copyFromObject(AObject : TModelo);
    class function getConsulta() : String; overload;
    class function getList(AConsulta : String) : TObjectList<TModelo>; overload;
    class function getList() : TObjectList<TModelo>; overload;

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

{ TModelo }

constructor TModelo.create();
begin
  inherited;
  //"Definindo" estado inicial do objeto
  clearObject();
end;

constructor TModelo.create(AFields: TFields);
begin
  //Realizando chamada do construtor "default".
  self.create();

  //"Definindo" estado do objeto.
  setObject(AFields);
end;

constructor TModelo.create(AId : Integer);
begin
  //Realizando chamada do construtor "default".
  Self.create();

  //"Definindo" estado do objeto.
  setOBject(AId);
end;

destructor TModelo.destroy();
  begin
  inherited;
{}
end;

procedure TModelo.setObject(AFields: TFields);
begin
  //"Atribuindo" valores as váriaveis de instância.
  FLoaded := True;
  FId        := AFields.FieldByName('id').AsInteger;
  FDescricao := AFields.FieldByName('descricao').AsString;
end;

procedure TModelo.setObject(AId : TField);
begin
  //"Definindo" estado inicial do objeto
  clearObject();

  //"Atribuindo" valores as váriaveis de instância.
  FId := AId.AsInteger;
end;

procedure TModelo.setObject(AId : Integer);
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from MODELO');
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

procedure TModelo.deleteObject;
begin
  try

    //Criando instância dos objetos.
    qry := TFDQuery.Create(nil);

    //"Definindo" objetos.
    qry.Connection := DM.FDCon;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('delete from MODELO');
    qry.SQL.Add('where id=:id');

    //"Definindo" parâmetros da consulta.
    qry.ParamByName('id').AsInteger   := FId;

    try
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possivel "excluir" a classe modelo');
    end;

    //"Limpando" objeto(s).
    clearOBject();

  finally

    //"Destruindo" instância(s) do(s) objeto(s).
    FreeAndNil(qry);

  end;
end;

procedure TModelo.recordObject;
begin
  try

    //"Criando" instância(s) do(s) objeto(s).
    qry := TFDQuery.Create(nil);

    //"Definindo" objeto(s).
    qry.Connection := DM.FDCon;

    //"Abrindo" metodo de persistencia.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add('select * from MODELO');
    qry.SQL.Add('where id=:id');

    //"Definindo" parâmetro(s) da(s) consulta(s).
    qry.ParamByName('id').AsInteger := FId;

    qry.Open();

    //Verificando a (Pre)Existencia da classe.
    if qry.IsEmpty then
    begin
      qry.Close;
      qry.SQL.Clear;
      qry.SQL.Add('SELECT NEXT VALUE FOR GEN_MODELO_ID FROM RDB$DATABASE');
      qry.Open();

      FId := qry.Fields[0].AsInteger;
    end;

    //"Abrindo" consulta.
    qry.Close;
    qry.SQL.Clear;

    qry.SQL.Add(' update or insert into MODELO');
    qry.SQL.Add('(id,');
    qry.SQL.Add(' descricao)');
    qry.SQL.Add('values');
    qry.SQL.Add('(:id,');
    qry.SQL.Add(' :descricao)');
    qry.SQL.Add('matching');
    qry.SQL.Add('(id ) ');
    qry.SQL.Add('returning');
    qry.SQL.Add(  'id');

    //"Definindo" parâmetro(s) da consulta.
    qry.ParamByName('id').AsInteger         := FId;
    qry.ParamByName('descricao').AsString   := FDescricao;

    try
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possivel "persistir" a classe modelo');
    end;

    FId := qry.ParamByName('id').AsInteger        ;

  finally

    //Destruindo instancia dos objetos.
    FreeAndNil(qry);

  end;
end;

procedure TModelo.clearObject;
begin
  //"Limpando" instância(s) do(s) objeto(s).
  FLoaded := False;
  FId         := 0;
  FDescricao  := '';
end;

procedure TModelo.copyFromObject(AObject : TModelo);
begin
  //"Copiando" instância recebida ao objeto.

  FLoaded := AObject.FLoaded;  
  FId        := AObject.FId;
  FDescricao := AObject.FDescricao;
end;

class function TModelo.getConsulta() : String;
var
  consulta : TStringList;
begin

  //Criando instância dos objetos.
  consulta := TStringList.Create();

  //Montando consulta.
  consulta.Add('select *');
  consulta.Add('from MODELO');

  //Retornando consulta.
  Result := consulta.Text;

  //Destruindo instancia dos objetos.
  FreeAndNil(consulta);
end;

class function TModelo.getList(AConsulta : String) : TObjectList<TModelo>;
var
  qryTmp  : TFDQuery;
  listTmp : TObjectList<TModelo>;
begin
  try

    //Criando instância dos objetos.
    qryTmp  := TFDQuery.Create(nil);
    listTmp := TObjectList<TModelo>.create(True);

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
      listTmp.Add(TModelo.create(qryTmp.Fields));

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

class function TModelo.getList() : TObjectList<TModelo>;
begin
  //Retornando lista.
  Result := getList(getConsulta());
end;

procedure TModelo.setId(AValue : Integer);
begin
  FId := AValue;
end;

procedure TModelo.setDescricao(AValue : String);
begin
  FDescricao := AValue;
end;

function TModelo.getId() : Integer;
begin
  Result := FId;
end;

function TModelo.getDescricao() : String;
begin
  Result := FDescricao;
end;

end.
