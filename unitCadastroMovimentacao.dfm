object formCadastroMovimentacao: TformCadastroMovimentacao
  Left = 633
  Top = 270
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Movimenta'#231#245'es'
  ClientHeight = 518
  ClientWidth = 1334
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 16
    Top = 24
    Width = 335
    Height = 37
    Caption = 'Gerenciar Movimenta'#231#245'es'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblTipoMov: TLabel
    Left = 16
    Top = 75
    Width = 154
    Height = 21
    Caption = 'Tipo de Movimento:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblData: TLabel
    Left = 16
    Top = 149
    Width = 94
    Height = 21
    Caption = 'Data e Hora:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblReponsavel: TLabel
    Left = 16
    Top = 221
    Width = 99
    Height = 21
    Caption = 'Respons'#225'vel:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 16
    Top = 293
    Width = 101
    Height = 21
    Caption = 'Observa'#231#245'es:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblProdutos: TLabel
    Left = 936
    Top = 24
    Width = 357
    Height = 37
    Caption = 'Produtos da Movimenta'#231#227'o'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 936
    Top = 136
    Width = 142
    Height = 21
    Caption = 'Escolha o Produto:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 1178
    Top = 136
    Width = 94
    Height = 21
    Caption = 'Quantidade:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 936
    Top = 476
    Width = 138
    Height = 21
    Caption = 'Total de Produtos:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblTotalProdutos: TLabel
    Left = 1088
    Top = 476
    Width = 18
    Height = 21
    Caption = '00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object comboMovEstoque: TDBComboBox
    Left = 16
    Top = 102
    Width = 169
    Height = 23
    Style = csDropDownList
    DataField = 'tipo'
    DataSource = DM.dsMovimentacao
    Items.Strings = (
      'Entrada no Estoque'
      'Sa'#237'da do Estoque')
    TabOrder = 0
  end
  object dbDataHora: TDBEdit
    Left = 16
    Top = 176
    Width = 335
    Height = 23
    DataField = 'data_hora'
    DataSource = DM.dsMovimentacao
    TabOrder = 1
  end
  object dbResponsavel: TDBEdit
    Left = 16
    Top = 248
    Width = 335
    Height = 23
    DataField = 'responsavel'
    DataSource = DM.dsMovimentacao
    TabOrder = 2
  end
  object memoObs: TDBMemo
    Left = 16
    Top = 320
    Width = 335
    Height = 177
    DataField = 'observacao'
    DataSource = DM.dsMovimentacao
    TabOrder = 3
  end
  object DBNavigator1: TDBNavigator
    Left = 408
    Top = 24
    Width = 450
    Height = 37
    DataSource = DM.dsMovimentacao
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
    TabOrder = 4
    OnClick = DBNavigator1Click
  end
  object DBGrid1: TDBGrid
    Left = 408
    Top = 79
    Width = 457
    Height = 418
    DataSource = DM.dsMovimentacao
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'tipo'
        Title.Caption = 'TIPO'
        Width = 132
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'data_hora'
        Title.Caption = 'DATA E HORA'
        Width = 126
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'responsavel'
        Title.Caption = 'RESPONS'#193'VEL'
        Visible = True
      end>
  end
  object DBNavigator2: TDBNavigator
    Left = 936
    Top = 67
    Width = 355
    Height = 50
    DataSource = DM.dsMovProduto
    VisibleButtons = [nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
    TabOrder = 6
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 936
    Top = 163
    Width = 201
    Height = 23
    DataField = 'id_produto'
    DataSource = DM.dsMovProduto
    KeyField = 'id'
    ListField = 'nome'
    ListSource = DM.dsProduto
    TabOrder = 7
  end
  object DBEdit1: TDBEdit
    Left = 1178
    Top = 163
    Width = 114
    Height = 23
    DataField = 'quantidade'
    DataSource = DM.dsMovProduto
    TabOrder = 8
  end
  object DBGrid2: TDBGrid
    Left = 936
    Top = 192
    Width = 357
    Height = 273
    DataSource = DM.dsMovProduto
    TabOrder = 9
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'nomeProduto'
        Title.Caption = 'PRODUTO'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Title.Caption = 'QUANTIDADE'
        Visible = True
      end>
  end
end
