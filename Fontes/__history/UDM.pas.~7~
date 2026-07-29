unit UDM;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls, Forms, Dialogs,
  DB, FMTBcd, DBClient, IniFiles, Provider, FireDAC.Phys.IB, FireDAC.Phys.FB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Phys.FBDef, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.UI, FireDAC.Phys.IBBase, FireDAC.Comp.DataSet,
  FireDAC.DBX.Migrate;

type
  TDM = class(TDataModule)
    FDCon: TFDConnection;
    QryAll: TFDQuery;
    QryPesquisa: TFDQuery;
    DtsPesquisa: TDataSource;
    DspPesquisa: TDataSetProvider;
    CdsPesquisa: TClientDataSet;
    FDTrans: TFDTransaction;
    FDPhysFBDriverLink: TFDPhysFBDriverLink;
    FDGUIxWaitCursor: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

uses UPrincipal;

{$R *.DFM}

procedure TDM.DataModuleCreate(Sender: TObject);
var
  l_Str, l_Path : String;

begin
  l_Path := ExtractFilePath(Application.ExeName);

  //VERIFICAR VERSÃO: Criado na Versão (2.5.1)
  //SELECT rdb$get_context('SYSTEM', 'ENGINE_VERSION') FROM rdb$database;

  // Banco de dados FireBird com FireDAC
  FDCon.Connected := False;
  FDCon.Params.Clear;
  FDCon.DriverName := 'FB';

  FDCon.Params.Add('BlobSize=-1');
  FDCon.Params.Add('CommitRetain=False');
  FDCon.Params.Add('Database=' + l_Path + 'DADOS\TESTE.FDB');
  FDCon.Params.Add('Port=3025');  // Padrão é 3050
  FDCon.Params.Add('DriverName=Firebird');
  FDCon.Params.Add('SQLDialect=3');
  FDCon.Params.Add('Firebird TransIsolation=ReadCommited');
  FDCon.Params.Add('User_Name=SYSDBA');
  FDCon.Params.Add('Password=masterkey');
  FDCon.Params.Add('WaitOnLocks=True');
  FDCon.Params.Add('Rolename=Rolename');

  FDPhysFBDriverLink.VendorLib := l_Path + 'fbclient.dll';

  try
    FDCon.Open;

  except
    on E: EDatabaseError do
    begin
      if FDCon <> nil then
        if FDCon.Connected then
          FDCon.Close;

      l_Str := UpperCase(E.Message);

      MessageDlg('Falha ao conectar no banco de dados!' + #13 + l_Str, mtError, [mbOk], 0);

      Application.Terminate;
      exit;
    end;
  end;

end;

end.
