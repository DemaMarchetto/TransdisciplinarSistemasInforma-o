object FormAccessLog: TFormAccessLog
  Left = 0
  Top = 0
  Caption = 'Registros de Acesso'
  ClientHeight = 400
  ClientWidth = 600
  object DBGridLog: TDBGrid
    Left = 8
    Top = 8
    Width = 584
    Height = 344
    TabOrder = 0
  end
  object BtnRefresh: TButton
    Left = 8
    Top = 360
    Width = 75
    Caption = 'Atualizar'
    OnClick = BtnRefreshClick
  end
end
