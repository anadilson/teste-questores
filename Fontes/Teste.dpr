program Teste;

uses
  MidasLib,  // MidasLib aquí
  //Vcl.Consts,
  UTraducaoDialogs in 'UTraducaoDialogs.pas',
  Forms,
  Dialogs,
  Windows,
  UDM in 'UDM.pas' {DM: TDataModule},
  UPrincipal in 'UPrincipal.pas' {FPrincipal};
  //UCliente in 'UCliente.pas' {FCliente};

{$R *.RES}

begin
  Application.Initialize;

  TTraducao.ChangeValues;

  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFPrincipal, FPrincipal);
  Application.CreateForm(TDM, DM);
  Application.Run;
end.
