object formCadastroProdutos: TformCadastroProdutos
  Left = 633
  Top = 270
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Produtos'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object Label1: TLabel
    Left = 24
    Top = 24
    Width = 248
    Height = 35
    Caption = 'Cadastro de Produtos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 24
    Top = 99
    Width = 141
    Height = 21
    Caption = 'Nome do Produto:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 24
    Top = 171
    Width = 84
    Height = 21
    Caption = 'Fabricante:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 24
    Top = 251
    Width = 134
    Height = 21
    Caption = 'Data de Validade:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object TLabel
    Left = 24
    Top = 323
    Width = 187
    Height = 21
    Caption = 'Quantidade em Estoque:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBNavigator1: TDBNavigator
    Left = 296
    Top = 25
    Width = 304
    Height = 41
    DataSource = DM.dsProduto
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
    TabOrder = 0
  end
  object DBEdit1: TDBEdit
    Left = 24
    Top = 126
    Width = 248
    Height = 23
    DataField = 'nome'
    DataSource = DM.dsProduto
    TabOrder = 1
  end
  object DBEdit2: TDBEdit
    Left = 24
    Top = 198
    Width = 248
    Height = 23
    DataField = 'fabricante'
    DataSource = DM.dsProduto
    TabOrder = 2
  end
  object DBEdit3: TDBEdit
    Left = 24
    Top = 278
    Width = 246
    Height = 23
    DataField = 'validade'
    DataSource = DM.dsProduto
    MaxLength = 10
    TabOrder = 3
  end
  object DBEdit4: TDBEdit
    Left = 24
    Top = 350
    Width = 248
    Height = 23
    DataField = 'estoque_atual'
    DataSource = DM.dsProduto
    ReadOnly = True
    TabOrder = 4
  end
  object DBGrid1: TDBGrid
    Left = 296
    Top = 99
    Width = 305
    Height = 326
    DataSource = DM.dsProduto
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'nome'
        Title.Caption = 'NOME DO PRODUTO'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Segoe UI'
        Title.Font.Style = [fsBold]
        Visible = True
      end>
  end
end
