object DM: TDM
  Height = 480
  Width = 640
  object conBanco: TFDConnection
    Params.Strings = (
      'ConnectionDef=MySQL')
    Connected = True
    LoginPrompt = False
    Left = 40
    Top = 88
  end
  object qryConsulta: TFDQuery
    Connection = conBanco
    Left = 152
    Top = 16
  end
  object PhysMySQLdrvrLnk: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Program Files (x86)\MySQL\MySQL Server 5.7\lib\libmysql.dll'
    Left = 40
    Top = 16
  end
  object xWtCsr: TFDGUIxWaitCursor
    Provider = 'Console'
    Left = 40
    Top = 160
  end
  object qryPedidosProdutos: TFDQuery
    Connection = conBanco
    SQL.Strings = (
      'Select *'
      'From pedidosprodutos '
      'Where 1=0')
    Left = 384
    Top = 16
  end
  object tblPedidosProdutos: TFDTable
    Connection = conBanco
    Left = 256
    Top = 16
  end
  object tblProdutosPedido: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 256
    Top = 88
  end
  object dsProdutosPedido: TDataSource
    DataSet = tblProdutosPedido
    Left = 256
    Top = 160
  end
  object dsConsulta: TDataSource
    DataSet = qryConsulta
    Left = 152
    Top = 88
  end
  object qryDadosGerais: TFDQuery
    Connection = conBanco
    SQL.Strings = (
      'Select *'
      'From dadosgerais '
      'Where 1=0')
    Left = 384
    Top = 88
  end
end
