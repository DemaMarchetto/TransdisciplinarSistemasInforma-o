object dm: Tdm
  Left = 192
  Top = 88
  Caption = 'dm'
  object FDConnection1: TFDConnection
    LoginPrompt = False
    Params.Strings = (
      'DriverID=Ora'
    )
    VendorLib = ''
  end
  object FDQueryUsuario: TFDQuery
    Name = 'FDQueryUsuario'
  end
  object DataSourceUsuario: TDataSource
    DataSet = FDQueryUsuario
  end
  object FDQueryPermissao: TFDQuery
    Name = 'FDQueryPermissao'
  end
  object DataSourcePermissao: TDataSource
    DataSet = FDQueryPermissao
  end
  object FDQueryLogin: TFDQuery
    Name = 'FDQueryLogin'
  end
  object DataSourceLogin: TDataSource
    DataSet = FDQueryLogin
  end
end
