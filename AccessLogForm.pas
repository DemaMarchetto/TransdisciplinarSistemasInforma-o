unit AccessLogForm;

interface

uses
  Vcl.Forms, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, System.Classes;

type
  TFormAccessLog = class(TForm)
    DBGridLog: TDBGrid;
    BtnRefresh: TButton;
    procedure FormCreate(Sender: TObject);
    procedure BtnRefreshClick(Sender: TObject);
  private
  public
  end;

var
  FormAccessLog: TFormAccessLog;

implementation

{$R *.dfm}

uses DataModule;

procedure TFormAccessLog.BtnRefreshClick(Sender: TObject);
begin
  dm.FDQueryLogin.Close;
  dm.FDQueryLogin.Open;
end;

procedure TFormAccessLog.FormCreate(Sender: TObject);
begin
  DBGridLog.DataSource := dm.DataSourceLogin;
end;

end.
