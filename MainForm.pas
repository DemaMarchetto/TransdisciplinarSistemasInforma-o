unit MainForm;

interface

uses
  Vcl.Forms, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, System.Classes, Vcl.Menus;

type
  TFormMain = class(TForm)
    DBGrid1: TDBGrid;
    ButtonRefresh: TButton;
    BtnUsuarios: TButton;
    BtnPermissoes: TButton;
    BtnAcessos: TButton;
    Label1: TLabel;
    procedure ButtonRefreshClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnUsuariosClick(Sender: TObject);
    procedure BtnPermissoesClick(Sender: TObject);
    procedure BtnAcessosClick(Sender: TObject);
  private
  public
  end;

var
  FormMain: TFormMain;

implementation

{$R *.dfm}

uses DataModule, UserForm, PermissaoForm, AccessLogForm;

procedure TFormMain.ButtonRefreshClick(Sender: TObject);
begin
  try
    dm.FDQueryUsuario.Close;
    dm.FDQueryUsuario.Open;
  except
    on E: Exception do
      ShowMessage('Erro ao atualizar dados: ' + E.Message);
  end;
end;

procedure TFormMain.BtnAcessosClick(Sender: TObject);
begin
  FormAccessLog.Show;
end;

procedure TFormMain.BtnPermissoesClick(Sender: TObject);
begin
  FormPermissao.Show;
end;

procedure TFormMain.BtnUsuariosClick(Sender: TObject);
begin
  FormUser.Show;
end;

procedure TFormMain.FormCreate(Sender: TObject);
begin
  DBGrid1.DataSource := dm.DataSourceUsuario;
end;

end.
