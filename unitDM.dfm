object DM: TDM
  Height = 438
  Width = 640
  object conexao: TFDConnection
    Params.Strings = (
      'Database=estoquefarmacia'
      'User_Name=postgres'
      'Password=1234'
      'DriverID=PG')
    Connected = True
    LoginPrompt = False
    Left = 64
    Top = 48
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files (x86)\PostgreSQL\psqlODBC\bin\libpq'
    Left = 64
    Top = 120
  end
  object tbProduto: TFDTable
    Active = True
    IndexFieldNames = 'id'
    Connection = conexao
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'produto'
    Left = 200
    Top = 48
    object tbProdutoid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
    end
    object tbProdutonome: TWideStringField
      FieldName = 'nome'
      Origin = 'nome'
      Size = 200
    end
    object tbProdutofabricante: TWideStringField
      FieldName = 'fabricante'
      Origin = 'fabricante'
      Size = 200
    end
    object tbProdutovalidade: TDateField
      FieldName = 'validade'
      Origin = 'validade'
      EditMask = '##/##/####;1;_'
    end
    object tbProdutoestoque_atual: TIntegerField
      FieldName = 'estoque_atual'
      Origin = 'estoque_atual'
    end
  end
  object tbMovimentacao: TFDTable
    Active = True
    BeforeDelete = tbMovimentacaoBeforeDelete
    AfterScroll = tbMovimentacaoAfterScroll
    IndexFieldNames = 'id'
    Connection = conexao
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'movimentacao'
    Left = 320
    Top = 48
  end
  object tbMovProduto: TFDTable
    Active = True
    AfterPost = tbMovProdutoAfterPost
    BeforeDelete = tbMovProdutoBeforeDelete
    AfterDelete = tbMovProdutoAfterDelete
    IndexFieldNames = 'id_movimentacao'
    MasterSource = dsMovimentacao
    MasterFields = 'id'
    Connection = conexao
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'movimentacao_produto'
    Left = 440
    Top = 48
    object tbMovProdutoid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
    end
    object tbMovProdutoid_movimentacao: TIntegerField
      FieldName = 'id_movimentacao'
      Origin = 'id_movimentacao'
    end
    object tbMovProdutoid_produto: TIntegerField
      FieldName = 'id_produto'
      Origin = 'id_produto'
    end
    object tbMovProdutoquantidade: TIntegerField
      FieldName = 'quantidade'
      Origin = 'quantidade'
    end
    object tbMovProdutonomeProduto: TStringField
      FieldKind = fkLookup
      FieldName = 'nomeProduto'
      LookupDataSet = tbProduto
      LookupKeyFields = 'id'
      LookupResultField = 'nome'
      KeyFields = 'id_produto'
      Size = 50
      Lookup = True
    end
  end
  object dsProduto: TDataSource
    DataSet = tbProduto
    Left = 200
    Top = 120
  end
  object dsMovimentacao: TDataSource
    DataSet = tbMovimentacao
    Left = 320
    Top = 120
  end
  object dsMovProduto: TDataSource
    DataSet = tbMovProduto
    Left = 440
    Top = 120
  end
  object sqlAumentaEstoque: TFDCommand
    Connection = conexao
    CommandText.Strings = (
      'UPDATE produto '
      '       SET estoque_atual = estoque_atual + :pQtd '
      ' WHERE id = :pId')
    ParamData = <
      item
        Name = 'pQtd'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'pID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    Left = 64
    Top = 200
  end
  object sqlDiminuiEstoque: TFDCommand
    Connection = conexao
    CommandText.Strings = (
      'UPDATE produto '
      '       SET estoque_atual = estoque_atual - :pQtd '
      ' WHERE id = :pId'
      '')
    ParamData = <
      item
        Name = 'pQtd'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'pId'
        DataType = ftInteger
        ParamType = ptInput
      end>
    Left = 64
    Top = 272
  end
  object sqlMovimentacoes: TFDQuery
    Active = True
    Connection = conexao
    SQL.Strings = (
      'select * from movimentacao')
    Left = 320
    Top = 200
    ParamData = <
      item
        Name = 'pDataInicial'
        ArrayType = atArray
        DataType = ftDateTime
        FDDataType = dtDateTime
        ParamType = ptInput
      end
      item
        Name = 'pDataFinal'
        ArrayType = atArray
        DataType = ftDateTime
        FDDataType = dtDateTime
        ParamType = ptInput
      end>
  end
  object dsSqlMovimentacoes: TDataSource
    DataSet = sqlMovimentacoes
    Left = 320
    Top = 272
  end
  object sqlMovProduto: TFDQuery
    Active = True
    IndexFieldNames = 'id_movimentacao'
    MasterSource = dsSqlMovimentacoes
    MasterFields = 'id'
    Connection = conexao
    SQL.Strings = (
      'SELECT * FROM movimentacao_produto')
    Left = 440
    Top = 200
    object sqlMovProdutoquantidade: TIntegerField
      FieldName = 'quantidade'
      Origin = 'quantidade'
    end
    object sqlMovProdutoid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlMovProdutoid_movimentacao: TIntegerField
      FieldName = 'id_movimentacao'
      Origin = 'id_movimentacao'
    end
    object sqlMovProdutoid_produto: TIntegerField
      FieldName = 'id_produto'
      Origin = 'id_produto'
    end
    object sqlMovProdutonomeProduto: TStringField
      FieldKind = fkLookup
      FieldName = 'nomeProduto'
      LookupDataSet = tbProduto
      LookupKeyFields = 'id'
      LookupResultField = 'nome'
      KeyFields = 'id_produto'
      Size = 50
      Lookup = True
    end
  end
  object dsSqlMovProduto: TDataSource
    DataSet = sqlMovProduto
    Left = 440
    Top = 272
  end
end
