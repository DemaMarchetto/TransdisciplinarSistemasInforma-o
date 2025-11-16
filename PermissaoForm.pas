unit PermissaoForm;

interface

uses
  Vcl.Forms, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, System.Classes;

type
  TFormPermissao = class(TForm)
    DBGridPerm: TDBGrid;
    BtnNewPerm: TButton;
    BtnDeletePerm: TButton;
    procedure FormCreate(Sender: TObject);
    procedure BtnNewPermClick(Sender: TObject);
    procedure BtnDeletePermClick(Sender: TObject);
  private
  public
  end;

var
  FormPermissao: TFormPermissao;

implementation

{$R *.dfm}

uses DataModule;

procedure TFormPermissao.BtnDeletePermClick(Sender: TObject);
begin
  if not dm.FDQueryPermissao.IsEmpty then
  begin
    if MessageDlg('Excluir permissão?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      dm.FDQueryPermissao.Delete;
      dm.FDConnection1.Commit;
    end;
  end;
end;

procedure TFormPermissao.BtnNewPermClick(Sender: TObject);
begin
  dm.FDQueryPermissao.Append;
  dm.FDQueryPermissao.FieldByName('ID_PERMISSAO').AsInteger := dm.FDQueryPermissao.RecordCount + 10;
  dm.FDQueryPermissao.FieldByName('TIPO_PERMISSAO').AsString := 'NOVO';
  dm.FDQueryPermissao.Post;
  dm.FDConnection1.Commit;
end;

procedure TFormPermissao.FormCreate(Sender: TObject);
begin
  DBGridPerm.DataSource := dm.DataSourcePermissao;
end;

end.
