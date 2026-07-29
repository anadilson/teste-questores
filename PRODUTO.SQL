  private
    { Private declarations }

    id_prod    : Integer;
    desc_prod  : String;
    regra_prod : Integer;

    procedure GravarProduto;
  public
    { Public declarations }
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

