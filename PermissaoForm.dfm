object FormPermissao: TFormPermissao
  Left = 0
  Top = 0
  Caption = 'Permissões'
  ClientHeight = 300
  ClientWidth = 400
  object DBGridPerm: TDBGrid
    Left = 8
    Top = 8
    Width = 384
    Height = 232
    TabOrder = 0
  end
  object BtnNewPerm: TButton
    Left = 8
    Top = 248
    Width = 75
    Caption = 'Novo'
    OnClick = BtnNewPermClick
  end
  object BtnDeletePerm: TButton
    Left = 88
    Top = 248
    Width = 75
    Caption = 'Excluir'
    OnClick = BtnDeletePermClick
  end
end
