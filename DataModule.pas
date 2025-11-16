unit DataModule;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Phys, FireDAC.Comp.Client, FireDAC.Phys.Oracle, FireDAC.VCLUI.Wait,
  FireDAC.DApt, FireDAC.Comp.DataSet, Data.DB;

type
  Tdm = class(TDataModule)
    FDConnection1: TFDConnection;
    FDQueryUsuario: TFDQuery;
    DataSourceUsuario: TDataSource;
    FDQueryPermissao: TFDQuery;
    DataSourcePermissao: TDataSource;
    FDQueryLogin: TFDQuery;
    DataSourceLogin: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
  public
  end;

var
  dm: Tdm;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure Tdm.DataModuleCreate(Sender: TObject);
begin
  FDConnection1.Params.Clear;
  FDConnection1.DriverName := 'Ora';
  FDConnection1.Params.Add('Server=//localhost:1521/ORCLPDB1');
  FDConnection1.Params.Add('User_Name=SEU_USUARIO');
  FDConnection1.Params.Add('Password=SUA_SENHA');

  try
    FDConnection1.Open;
  except
    on E: Exception do
      raise Exception.Create('Falha ao conectar ao Oracle: ' + E.Message);
  end;

  FDQueryUsuario.Connection := FDConnection1;
  FDQueryUsuario.SQL.Text :=
    'select *' + sLineBreak +
    '  from usuario u';
  FDQueryUsuario.Open;

  FDQueryPermissao.Connection := FDConnection1;
  FDQueryPermissao.SQL.Text :=
    'select *' + sLineBreak +
    '  from permissao p';
  FDQueryPermissao.Open;

  FDQueryLogin.Connection := FDConnection1;
  FDQueryLogin.SQL.Text :=
    'select *' + sLineBreak +
    '  from login_usuario l, usuario u' + sLineBreak +
    ' where l.id_usuario = u.id_usuario';
  FDQueryLogin.Open;
end;

end.
