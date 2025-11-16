unit LoginForm;

interface

uses
  Vcl.Forms, Vcl.StdCtrls, System.Classes, Vcl.Controls, Vcl.Dialogs;

type
  TFormLogin = class(TForm)
    EditUser: TEdit;
    EditPass: TEdit;
    BtnLogin: TButton;
    BtnCancel: TButton;
    Label1: TLabel;
    Label2: TLabel;
    procedure BtnLoginClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
  public
  end;

var
  FormLogin: TFormLogin;

implementation

{$R *.dfm}

uses DataModule, MainForm;

procedure TFormLogin.BtnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TFormLogin.BtnLoginClick(Sender: TObject);
begin
  // Autenticação simples usando FDQuery
  with dm.FDQueryUsuario do
  begin
    Close;
    SQL.Text :=
      'select *' + sLineBreak +
      '  from usuario u' + sLineBreak +
      ' where u.email = :email' + sLineBreak +
      '   and u.senha = :senha';
    ParamByName('email').AsString := EditUser.Text;
    ParamByName('senha').AsString := EditPass.Text;
    Open;
    if not IsEmpty then
    begin
      ShowMessage('Login OK. Bem-vindo, ' + FieldByName('NOME').AsString);
      FormMain.Show;
      Close;
    end
    else
      ShowMessage('Login falhou. Verifique usuário/senha.');
  end;
end;

procedure TFormLogin.FormCreate(Sender: TObject);
begin
  EditPass.PasswordChar := '*';
end;

end.
