object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = 'Aplicação Exemplo - FireDAC + Oracle'
  ClientHeight = 420
  ClientWidth = 700
  object DBGrid1: TDBGrid
    Left = 8
    Top = 40
    Width = 684
    Height = 328
    TabOrder = 0
  end
  object ButtonRefresh: TButton
    Left = 8
    Top = 8
    Width = 75
    Caption = 'Atualizar'
    OnClick = ButtonRefreshClick
  end
  object BtnUsuarios: TButton
    Left = 96
    Top = 8
    Width = 100
    Caption = 'Usuários'
    OnClick = BtnUsuariosClick
  end
  object BtnPermissoes: TButton
    Left = 204
    Top = 8
    Width = 100
    Caption = 'Permissões'
    OnClick = BtnPermissoesClick
  end
  object BtnAcessos: TButton
    Left = 312
    Top = 8
    Width = 120
    Caption = 'Registros Acesso'
    OnClick = BtnAcessosClick
  end
  object Label1: TLabel
    Left = 440
    Top = 12
    Width = 200
    Caption = 'Lista de Usuários'
  end
end
