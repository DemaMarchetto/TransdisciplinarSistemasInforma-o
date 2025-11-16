program ProjetoFDOracle;

uses
  Vcl.Forms,
  MainForm in 'MainForm.pas' {FormMain},
  LoginForm in 'LoginForm.pas' {FormLogin},
  UserForm in 'UserForm.pas' {FormUser},
  PermissaoForm in 'PermissaoForm.pas' {FormPermissao},
  AccessLogForm in 'AccessLogForm.pas' {FormAccessLog},
  DataModule in 'DataModule.pas' {dm};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tdm, dm);
  Application.CreateForm(TFormLogin, FormLogin);
  Application.CreateForm(TFormMain, FormMain);
  Application.CreateForm(TFormUser, FormUser);
  Application.CreateForm(TFormPermissao, FormPermissao);
  Application.CreateForm(TFormAccessLog, FormAccessLog);
  Application.Run;
end.
