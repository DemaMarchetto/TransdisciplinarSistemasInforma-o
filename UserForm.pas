unit UserForm;

interface

uses
  Vcl.Forms, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, System.Classes, Vcl.Controls;

type
  TFormUser = class(TForm)
    DBGridUsers: TDBGrid;
    BtnNew: TButton;
    BtnEdit: TButton;
    BtnDelete: TButton;
    procedure BtnNewClick(Sender: TObject);
    procedure BtnEditClick(Sender: TObject);
    procedure BtnDeleteClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
  public
  end;

var
  FormUser: TFormUser;

implementation

{$R *.dfm}

uses DataModule;

procedure TFormUser.BtnDeleteClick(Sender: TObject);
begin
  if not dm.FDQueryUsuario.IsEmpty then
  begin
    if MessageDlg('Excluir usuário selecionado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      dm.FDQueryUsuario.Delete;
      dm.FDConnection1.Commit;
    end;
  end;
end;

procedure TFormUser.BtnEditClick(Sender: TObject);
begin
  if not dm.FDQueryUsuario.IsEmpty then
  begin
    dm.FDQueryUsuario.Edit;
    // Em app real abriríamos um formulário de edição; aqui usamos inline para simplificar
    ShowMessage('Edite os campos no grid e pressione Atualizar no form principal.');
  end;
end;

procedure TFormUser.BtnNewClick(Sender: TObject);
begin
  dm.FDQueryUsuario.Append;
  dm.FDQueryUsuario.FieldByName('ID_USUARIO').AsInteger := dm.FDQueryUsuario.RecordCount + 100; // Exemplo simples
  dm.FDQueryUsuario.FieldByName('NOME').AsString := 'Novo Usuário';
  dm.FDQueryUsuario.Post;
  dm.FDConnection1.Commit;
end;

procedure TFormUser.FormCreate(Sender: TObject);
begin
  DBGridUsers.DataSource := dm.DataSourceUsuario;
end;

end.
