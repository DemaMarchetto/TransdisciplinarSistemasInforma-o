object FormUser: TFormUser
  Left = 0
  Top = 0
  Caption = 'Gerenciar Usuários'
  ClientHeight = 400
  ClientWidth = 600
  object DBGridUsers: TDBGrid
    Left = 8
    Top = 8
    Width = 584
    Height = 336
    TabOrder = 0
  end
  object BtnNew: TButton
    Left = 8
    Top = 352
    Width = 75
    Caption = 'Novo'
    OnClick = BtnNewClick
  end
  object BtnEdit: TButton
    Left = 88
    Top = 352
    Width = 75
    Caption = 'Editar'
    OnClick = BtnEditClick
  end
  object BtnDelete: TButton
    Left = 168
    Top = 352
    Width = 75
    Caption = 'Excluir'
    OnClick = BtnDeleteClick
  end
end
