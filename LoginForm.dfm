object FormLogin: TFormLogin
  Left = 192
  Top = 122
  Caption = 'Login'
  ClientHeight = 140
  ClientWidth = 300
  object Label1: TLabel
    Left = 16
    Top = 16
    Caption = 'Email'
  end
  object EditUser: TEdit
    Left = 80
    Top = 12
    Width = 200
  end
  object Label2: TLabel
    Left = 16
    Top = 48
    Caption = 'Senha'
  end
  object EditPass: TEdit
    Left = 80
    Top = 44
    Width = 200
  end
  object BtnLogin: TButton
    Left = 80
    Top = 80
    Caption = 'Entrar'
    OnClick = BtnLoginClick
  end
  object BtnCancel: TButton
    Left = 168
    Top = 80
    Caption = 'Cancelar'
    OnClick = BtnCancelClick
  end
end
