unit UPrincipal;     // ..\Fontes;..\Dados;..\;..\Classes;..\;..\Fontes..\Dados;     // Usa  Firebird-2.5.1.26351_1_Win32.exe

interface

uses
  Cliente, Modelo, Venda, // Classes

  DateUtils, ShellApi, ComObj, Variants, ComCtrls, Menus,
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, jpeg, IniFiles, StdCtrls, Mask, Grids, DBGrids,
  ImgList, System.ImageList, Vcl.Imaging.pngimage;

type
  TFPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastros1: TMenuItem;
    Cliente1: TMenuItem;
    GerarScripts1: TMenuItem;
    Panel1: TPanel;
    Image1: TImage;
    Sair1: TMenuItem;
    Modelo1: TMenuItem;
    Vendas1: TMenuItem;
    ExcluiNoSorteados1: TMenuItem;
    Produtos1: TMenuItem;
    procedure Sair1Click(Sender: TObject);
    procedure Cliente1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure Vendas1Click(Sender: TObject);
    procedure Modelo1Click(Sender: TObject);
    procedure GerarScripts1Click(Sender: TObject);
    procedure ExcluiNoSorteados1Click(Sender: TObject);
    procedure Produtos1Click(Sender: TObject);
  private
    { Private declarations }
    tipo_registro : String;

    id_prod    : Integer;
    desc_prod  : String;
    regra_prod : Integer;

    Cliente : TCliente;
    Modelo  : TModelo;
    Venda   : TVenda;

    procedure GravaRegistros;
    procedure GravarProduto;
  public
    { Public declarations }
  end;

var
  FPrincipal: TFPrincipal;

implementation

uses UDM,
  FireDAC.Stan.Option,
  FireDAC.Stan.Intf, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

{$R *.DFM}

procedure TFPrincipal.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = 13) then
  begin
    SelectNext(ActiveControl,True,True);
    Key := 0;
  end;
end;

procedure TFPrincipal.Sair1Click(Sender: TObject);
begin
  Close;
end;

procedure TFPrincipal.GerarScripts1Click(Sender: TObject);
var
  qry : TFDQuery;
  path : String;
begin
  if MessageDlg('Deseja gerar os scripts?' + #13 + #13 +
                'Serão gerados na pasta do executável.',mtConfirmation, [mbYes,mbNo], 0) = mrNo then
    Exit;

  path := ExtractFilePath(Application.ExeName);

  qry := TFDQuery.Create(nil);

  try
    qry.Connection := DM.FDCon;

    // Sorteados
    // 15 primeiro por ordem de venda
    // Somente clientes com cpf iniado por zero
    // Somente carros de lançamento 2021
    // Cliente não pode ter comprado 2 carros do modelo Marea está desclassificado
    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('SELECT V.*, C.NOME, C.CLIENTE_CPF, M.DESCRICAO');
    qry.SQL.Add('FROM VENDA V');
    qry.SQL.Add('INNER JOIN CLIENTE C ON(C.ID=V.ID_CLIENTE)');
    qry.SQL.Add('INNER JOIN MODELO M ON(M.ID=V.ID_MODELO)');
    qry.SQL.Add('WHERE (1=1)');
    qry.SQL.Add('AND SUBSTRING(C.CLIENTE_CPF FROM 1 FOR 1) = ''0''');
    qry.SQL.Add('AND V.ANO_LANCAMENTO = 2021');
    //qry.SQL.Add('AND V.QUANTIDADE_COMPRA = 1');  // Dois ou dois ou mais? Somente 1?
    qry.SQL.Add('AND V.QUANTIDADE_COMPRA <> 2');
    qry.SQL.Add('AND UPPER(M.DESCRICAO) = ''MAREA''');
    qry.SQL.Add('ORDER BY V.DATA_VENDA');
    qry.SQL.Add('ROWS 15');
    qry.Open;

    qry.SQL.SaveToFile(path + 'CLIENTES_SORTEADOS.SQL');

    // Quantidade venda Marea
    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('SELECT SUM(V.QUANTIDADE_COMPRA)TOTAL_VENDA_MAREA');
    qry.SQL.Add('FROM VENDA V');
    qry.SQL.Add('INNER JOIN MODELO M ON(M.ID=V.ID_MODELO)');
    qry.SQL.Add('WHERE (1=1)');
    qry.SQL.Add('AND UPPER(M.DESCRICAO) = ''MAREA''');
    qry.Open;

    qry.SQL.SaveToFile(path + 'QUANTIDADE_VENDA_MAREA.SQL');

    // Quantidade venda Uno por Cliente
    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('SELECT SUM(V.QUANTIDADE_COMPRA)TOTAL_VENDA_MAREA');
    qry.SQL.Add('FROM VENDA V');
    qry.SQL.Add('INNER JOIN MODELO M ON(M.ID=V.ID_MODELO)');
    qry.SQL.Add('WHERE (1=1)');
    qry.SQL.Add('AND UPPER(M.DESCRICAO) = ''UNO''');
    qry.SQL.Add('GROUP BY ID_CLIENTE');
    qry.Open;

    qry.SQL.SaveToFile(path + 'QUANTIDADE_VENDA_UNO_POR_CLIENTE.SQL');

    // Quantidade clientes Não efetuaram compra
    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('SELECT COUNT(C.ID)QUANTIDADE');
    qry.SQL.Add('FROM CLIENTE C');
    qry.SQL.Add('WHERE NOT EXISTS(');
    qry.SQL.Add('  SELECT 1');
    qry.SQL.Add('  FROM VENDA V');
    qry.SQL.Add(')');
    qry.Open;

    qry.SQL.SaveToFile(path + 'QUANTIDADE_CLIENTES_NAO_COMPRARAM.SQL');
    //

    MessageDlg('Geração concluída com sucesso!', mtInformation, [mbOk], 0);

  finally
    FreeAndNil(qry);
  end;

end;

procedure TFPrincipal.Vendas1Click(Sender: TObject);
var
  qryCli, qryMod : TFDQuery;
  i : Integer;
  ok : Boolean;
begin
  // Inserir uma venda para os 5 novos clientes inseridos (cada um com um modelo diferente)
  ok := False;

  qryCli := TFDQuery.Create(nil);
  qryMod := TFDQuery.Create(nil);

  try
    qryCli.Connection := DM.FDCon;
    qryMod.Connection := DM.FDCon;

    qryMod.Close;
    qryMod.SQL.Clear;
    qryMod.SQL.Add('SELECT * FROM MODELO ORDER BY ID ROWS 5');
    qryMod.Open;

    qryCli.Close;
    qryCli.SQL.Clear;
    qryCli.SQL.Add('SELECT * FROM CLIENTE ORDER BY ID ROWS 5');
    qryCli.Open;

    while not qryCli.Eof do
    begin
      // Venda por cliente
      Venda.setObjectByCliente(qryCli.FieldByName('id').AsInteger);

      // Não possui venda para o cliente
      if not Venda.isLoaded then
      begin
        // Venda por modelo
        Venda.setObjectByModelo(qryMod.FieldByName('id').AsInteger);

        // possui venda para o modelo
        if Venda.isLoaded then
        begin
          qryMod.Next;
          Continue;
        end;

        // Não possui venda para o cliente / modelo
        Venda.setObjectByCliMod(qryCli.FieldByName('id').AsInteger, qryMod.FieldByName('id').AsInteger);

        if not Venda.isLoaded then
        begin
          Venda.id_cliente        := qryCli.FieldByName('id').AsInteger;
          Venda.id_modelo         := qryMod.FieldByName('id').AsInteger;
          Venda.ano_lancamento    := 2021;
          Venda.quantidade_compra := 1;
          Venda.data_venda        := Date;

          try
            DM.FDCon.StartTransaction;
            Venda.recordObject;
            DM.FDCon.Commit;

            ok := True;
          except
            on E: Exception do
            begin
              DM.FDCon.Rollback;
              MessageDlg('Erro !' + #13 + e.Message, mtError, [mbOk], 0);
              MessageDlg('Não foi possível gravar o registro na tabela de venda!',mtInformation,[mbOk],0);
              ok := False;
              Break;
            end;
          end;
        end;
      end;

      qryCli.Next;
    end;

    if ok then
      MessageDlg('Inseridas vendas para clientes conforme modelos existentes!', mtInformation, [mbOk] ,0);
  finally
    FreeAndNil(qryCli);
    FreeAndNil(qryMod);
  end;
end;

procedure TFPrincipal.FormShow(Sender: TObject);
begin
  FPrincipal.WindowState := TWindowState.wsMaximized;

  // Classes
  if (Cliente = nil) then
    Cliente := TCliente.Create();

  if (Modelo = nil) then
    Modelo := TModelo.Create();

  if (Venda = nil) then
    Venda := TVenda.Create();
end;

procedure TFPrincipal.ExcluiNoSorteados1Click(Sender: TObject);
var
  qry : TFDQuery;
  ok : Boolean;
begin
  if MessageDlg('Deseja excluir os não sorteados?',mtConfirmation, [mbYes,mbNo], 0) = mrNo then
    Exit;

  qry := TFDQuery.Create(nil);

  try
    qry.Connection := DM.FDCon;

    // NÃO SORTEADOS PARA EXCLUIR
    qry.SQL.Add('SELECT D.*');
    qry.SQL.Add('FROM VENDA D');
    qry.SQL.Add('WHERE D.ID <> (');
    qry.SQL.Add(' SELECT V.ID');
    qry.SQL.Add(' FROM VENDA V');
    qry.SQL.Add(' INNER JOIN CLIENTE C ON(C.ID=V.ID_CLIENTE)');
    qry.SQL.Add(' INNER JOIN MODELO M ON(M.ID=V.ID_MODELO)');
    qry.SQL.Add(' WHERE (1=1)');
    qry.SQL.Add(' AND SUBSTRING(C.CLIENTE_CPF FROM 1 FOR 1) = ''0''');
    qry.SQL.Add(' AND V.ANO_LANCAMENTO = 2021');
    //qry.SQL.Add(' AND V.QUANTIDADE_COMPRA = 1');  // Dois ou dois ou mais? Somente 1?
    qry.SQL.Add(' AND V.QUANTIDADE_COMPRA <> 2');
    qry.SQL.Add(' AND UPPER(M.DESCRICAO) = ''MAREA''');
    qry.SQL.Add(' ORDER BY V.DATA_VENDA');
    qry.SQL.Add(' )');
    qry.Open;

    while not qry.Eof do
    begin
      Venda.setOBject(qry.FieldByName('id').AsInteger);

      if Venda.isLoaded then
      begin
        try
          DM.FDCon.StartTransaction;
          Venda.deleteObject;
          DM.FDCon.Commit;

          ok := True;
        except
          on E: Exception do
          begin
            DM.FDCon.Rollback;
            MessageDlg('Erro !' + #13 + e.Message, mtError, [mbOk], 0);
            MessageDlg('Não foi possível deletar o registro: ' + IntToStr(Venda.id) + '  na tabela de venda!',mtInformation,[mbOk],0);
            ok := False;
            Break;
          end;
        end;
      end;

      qry.Next;
    end;

    if ok then
      MessageDlg('Registros excluídos com sucesso!', mtInformation, [mbOk] ,0);

  finally
    FreeAndNil(qry);
  end;
end;

procedure TFPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if MessageDlg('Deseja Realmente Sair ? ',mtConfirmation,[mbYes, mbNo],0) = mrYes then
    Action := CaFree
  else
    Abort;

  FreeAndNil(Cliente);
  FreeAndNil(Modelo);
  FreeAndNil(Venda);

  Action := CaFree;
  FPrincipal := nil;
end;

procedure TFPrincipal.GravaRegistros;
var
  i : Integer;
  ok : Boolean;
begin
  ok := False;

  if tipo_registro = 'C' then
  begin
    // Inserir 5 novos registros de cliente
    for I := 1 to 5 do
    begin
      Cliente.setOBject(i);

      if not Cliente.isLoaded then
      begin
        Cliente.nome        := 'Cliente Teste - ' + FormatFloat('00',i);
        Cliente.cliente_cpf := IntToStr(i-1) + '0000000000';

        try
          DM.FDCon.StartTransaction;
          Cliente.recordObject;
          DM.FDCon.Commit;

          ok := True;
        except
          on E: Exception do
          begin
            DM.FDCon.Rollback;
            MessageDlg('Erro !' + #13 + e.Message, mtError, [mbOk], 0);
            MessageDlg('Não foi possível gravar o registro na tabela de cliente!',mtInformation,[mbOk],0);
            ok := False;
            Break;
          end;
        end;
      end;
    end;

    if ok then
      MessageDlg('5 novos clientes gravados com sucesso!', mtInformation, [mbOk] ,0);
  end else if tipo_registro = 'M' then
  begin
    // Inserir 5 novos registros de modelo
    for I := 1 to 5 do
    begin
      Modelo.setOBject(I);

      if not Modelo.isLoaded then
      begin
        case i of
          1 : Modelo.descricao := 'Marea';
          2 : Modelo.descricao := 'Uno';
          3 : Modelo.descricao := 'Palio';
          4 : Modelo.descricao := 'Argo';
          5 : Modelo.descricao := 'Strada';
        end;

        try
          DM.FDCon.StartTransaction;
          Modelo.recordObject;
          DM.FDCon.Commit;

          ok := True;
        except
          on E: Exception do
          begin
            DM.FDCon.Rollback;
            MessageDlg('Erro !' + #13 + e.Message, mtError, [mbOk], 0);
            MessageDlg('Não foi possível gravar o registro na tabela de modelo!',mtInformation,[mbOk],0);
            ok := False;
            Break;
          end;
        end;
      end;
    end;

    if ok then
      MessageDlg('5 novos modelos gravados com sucesso!', mtInformation, [mbOk] ,0);
  end;
end;

procedure TFPrincipal.GravarProduto;
var
  qry, qryTmp : TFDQuery;
begin
  // Questão - 4
  qry    := TFDQuery.Create(nil);
  qryTmp := TFDQuery.Create(nil);

  try
    qry.Connection    := DM.FDCon;
    qryTmp.Connection := DM.FDCon;

    qryTmp.Close;
    qryTmp.SQL.Clear;
    qryTmp.SQL.Add('SELECT id FROM produtoregra where id=:id');
    qryTmp.ParamByName('id').AsInteger := regra_prod;
    qryTmp.Open;

    qry.Close;
    qry.SQL.Clear;
    qry.SQL.Add('INSERT INTO produto (id, descricao, id_produtoregra)');
    qry.SQL.Add('VALUES (:id, :descricao, :id_produtoregra)');
    qry.ParamByName('id').AsInteger           := id_prod;
    qry.ParamByName('descricao').AsString     := desc_prod;

    if not qryTmp.IsEmpty then
    begin
      qry.ParamByName('id_produtoregra').AsInteger := regra_prod;
    end else
    begin
      qry.ParamByName('id_produtoregra').Clear;   // FK
    end;

    try
      DM.FDCon.StartTransaction;
      qry.ExecSQL;
      DM.FDCon.Commit;

      MessageDlg('Registro:: ' + IntToStr(id_prod) + ' - ' + desc_prod + ' gravado na tabela produto!', mtInformation,[mbOk], 0);
    except
      on E: Exception do
      begin
        DM.FDCon.Rollback;
        MessageDlg('Erro !' + #13 + e.Message, mtError, [mbOk], 0);
        MessageDlg('Não foi possível gravar o registro: ' + IntToStr(id_prod) + ' - ' + desc_prod + ' na tabela produto!',mtInformation,[mbOk],0);
      end;
    end;
  finally
    FreeAndNil(qry);
    FreeAndNil(qryTmp);
  end;
end;

procedure TFPrincipal.Modelo1Click(Sender: TObject);
begin
  { // Não é necessário ter o visual de cada cadastro
  if not Assigned(FModelo) then
    FModelo := TFModelo.Create(Self);

  FModelo.ShowModal;
  }

  // Funcionalidade para gravar 5 novos clientes
  tipo_registro := 'M';

  GravaRegistros;
end;

procedure TFPrincipal.Produtos1Click(Sender: TObject);
var
  lista : TStringList;
  i : Integer;
  s : String;
begin
  // Inserir 10 produtos no banco
  lista := TStringList.Create;

  // ID, DESCRIÇÃO, PRODUTOREGRA
  try
    for i := 1 to 10 do
    begin
      s := IntToStr(i) + ';' + 'PRODUTO-' + FormatFloat('00',i) + ';' + IntToStr(i);
      lista.Add(s);
    end;

    for i := 0 to 10-1 do
    begin
      s := lista[i];

      id_prod := StrToIntDef(Copy(s, Pos(';',s)-Length(s), Pos(';',s)-1), 0);
      Delete(s,1,Pos(';',s));

      desc_prod := Copy(s, Pos(';',s)-Length(s), Pos(';',s)-1);
      Delete(s,1,Pos(';',s));

      regra_prod := StrToIntDef(Copy(s, Pos(';',s)-Length(s), Length(s)), 0);
      Delete(s,1,Pos(';',s));

      GravarProduto;
    end;
  finally
    FreeAndNil(lista);
  end;
end;

procedure TFPrincipal.Cliente1Click(Sender: TObject);
begin
  { // Não é necessário ter o visual de cada cadastro
  if not Assigned(FCliente) then
    FCliente := TFCliente.Create(Self);

  FCliente.ShowModal;
  }

  // Funcionalidade para gravar 5 novos clientes
  tipo_registro := 'C';

  GravaRegistros;
end;

procedure TFPrincipal.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    Key := #0;
end;

end.

