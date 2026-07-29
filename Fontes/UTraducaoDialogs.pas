//----------------------------------------------------------------------------//
// CONVERSÃO PARA DELPHI 13    Anadilson F. Marx                              //
//----------------------------------------------------------------------------//
unit UTraducaoDialogs;

interface

uses
  Windows, consts, dialogs;

Type

  TTraducao = Class
    private
      class procedure SetResourceString(AOldResourceString: PResStringRec; AValueChanged: PChar);
    public
      class procedure Traduzir(AMsgDlgBtn : TMsgDlgBtn; ACaption: PWideChar); // PAnsiChar
      class procedure ChangeValues; static;
  End;

implementation


class procedure TTraducao.SetResourceString(AOldResourceString: PResStringRec; AValueChanged: PChar);
var
  POldProtect: DWORD;
begin
  //Interceptando as mensagens do windows e alterando o valor das variaveis de ambiente
  VirtualProtect(AOldResourceString, SizeOf(AOldResourceString^), PAGE_EXECUTE_READWRITE, @POldProtect);

  //Setando o Identificador
  AOldResourceString^.Identifier := Integer(AValueChanged);

  //Trduziando
  VirtualProtect(AOldResourceString,SizeOf(AOldResourceString^),POldProtect, @POldProtect);
end;

class procedure TTraducao.Traduzir(AMsgDlgBtn: TMsgDlgBtn; ACaption: PWideChar); // PAnsiChar
begin
  case AMsgDlgBtn of
    mbYes      : SetResourceString(@SMsgDlgYes     , ACaption);
    mbNo       : SetResourceString(@SMsgDlgNo      , ACaption);
    mbOK       : SetResourceString(@SMsgDlgOK      , ACaption);
    mbCancel   : SetResourceString(@SMsgDlgCancel  , ACaption);
    mbAbort    : SetResourceString(@SMsgDlgAbort   , ACaption);
    mbRetry    : SetResourceString(@SMsgDlgRetry   , ACaption);
    mbIgnore   : SetResourceString(@SMsgDlgIgnore  , ACaption);
    mbAll      : SetResourceString(@SMsgDlgAll     , ACaption);
    mbNoToAll  : SetResourceString(@SMsgDlgNoToAll , ACaption);
    mbYesToAll : SetResourceString(@SMsgDlgYesToAll, ACaption);
    mbHelp     : SetResourceString(@SMsgDlgHelp    , ACaption);
  end;
end;

class procedure TTraducao.ChangeValues;
begin
  SetResourceString(@SMsgDlgYes, 'Sim');
  SetResourceString(@SMsgDlgWarning,'Atenção');
  SetResourceString(@SMsgDlgError, 'Erro');
  SetResourceString(@SMsgDlgInformation,'Informação');
  SetResourceString(@SMsgDlgConfirm , 'Confirmação');
  SetResourceString(@SMsgDlgYes , '&Sim');
  SetResourceString(@SMsgDlgNo , '&Não');
  SetResourceString(@SMsgDlgOK , 'OK');
  SetResourceString(@SMsgDlgCancel , 'Cancelar');
  SetResourceString(@SMsgDlgHelp , '&Ajuda');
  SetResourceString(@SMsgDlgHelpHelp , 'Ajuda');
  SetResourceString(@SMsgDlgAbort , '&Abortar');
  SetResourceString(@SMsgDlgRetry , '&Repetir');
  SetResourceString(@SMsgDlgIgnore , '&Ignorar');
  SetResourceString(@SMsgDlgAll , '&Tudo');
  SetResourceString(@SMsgDlgNoToAll , 'N&ao para Tudo');
  SetResourceString(@SMsgDlgYesToAll , 'Sim para &Tudo');
  SetResourceString(@SMsgDlgClose , '&Fechar');
end;

End.


