unit unitDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Phys.PGDef, FireDAC.Phys.PG, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, VCL.Dialogs;

type
  TDM = class(TDataModule)
    conexao: TFDConnection;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    tbProduto: TFDTable;
    tbMovimentacao: TFDTable;
    tbMovProduto: TFDTable;
    dsProduto: TDataSource;
    dsMovimentacao: TDataSource;
    dsMovProduto: TDataSource;
    sqlAumentaEstoque: TFDCommand;
    sqlDiminuiEstoque: TFDCommand;
    sqlMovimentacoes: TFDQuery;
    dsSqlMovimentacoes: TDataSource;
    tbProdutoid: TIntegerField;
    tbProdutonome: TWideStringField;
    tbProdutofabricante: TWideStringField;
    tbProdutovalidade: TDateField;
    tbProdutoestoque_atual: TIntegerField;
    tbMovProdutoid: TIntegerField;
    tbMovProdutoid_movimentacao: TIntegerField;
    tbMovProdutoid_produto: TIntegerField;
    tbMovProdutoquantidade: TIntegerField;
    tbMovProdutonomeProduto: TStringField;
    sqlMovProduto: TFDQuery;
    dsSqlMovProduto: TDataSource;
    sqlMovProdutoquantidade: TIntegerField;
    sqlMovProdutoid: TIntegerField;
    sqlMovProdutoid_movimentacao: TIntegerField;
    sqlMovProdutoid_produto: TIntegerField;
    sqlMovProdutonomeProduto: TStringField;
    procedure tbMovProdutoAfterPost(DataSet: TDataSet);
    procedure tbMovProdutoAfterDelete(DataSet: TDataSet);
    procedure calculaTotais;
    procedure tbMovimentacaoAfterScroll(DataSet: TDataSet);
    procedure tbMovProdutoBeforeDelete(DataSet: TDataSet);
    procedure tbMovimentacaoBeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses unitCadastroMovimentacao;

{$R *.dfm}

// PROCEDURE QUE CALCULA OS PRODUTOS TOTAIS
procedure TDM.calculaTotais;

// DECLARANDO VARIAVEIS
var
  totais : Integer;

begin

  // VERIFICANDO SE A TABLEA tbMovProduto JA ESTA NO MODO DE NAVEGAÇÃO (PRONTA PARA USAR)
  if tbMovProduto.State in [dsBrowse] then
  begin

    // INDO PARA O PRIMEIRO REGISTRO DA TABELA
    tbMovProduto.First;

    // ENQUANTO NÃO CHEGAR NO ULTIMO REGISTRO DA TABELA (END OF FILE)
    while not tbMovProduto.Eof do
    begin
      totais := totais + tbMovProduto.FieldByName('quantidade').Value;
      tbMovProduto.Next;
    end;

    formCadastroMovimentacao.lblTotalProdutos.Caption := IntToStr(totais);

  end;
end;

// CALCULANDO O TOTAL DE PRODUTOS AO TROCAR DE MOVIMENTO
procedure TDM.tbMovimentacaoAfterScroll(DataSet: TDataSet);
begin
  calculaTotais;
end;

// EXIBINDO MENSAGEM DE AVISO CASO O USUARIO TENTE DELETAR O MOVIMENTO INTEIRO SEM DELETAR OS PRODUTOS DO MOVIMENTO ANTES
procedure TDM.tbMovimentacaoBeforeDelete(DataSet: TDataSet);
begin
  if tbMovProduto.RecordCount > 0 then
    begin
      ShowMessage('Existem produtos cadastrados nessa movimentação. Exclua-os primeiro!');
      abort;
    end;

end;

// CALCULANDO O TOTAL DE PRODUTOS AO DELETAR UM MOVIMENTO
procedure TDM.tbMovProdutoAfterDelete(DataSet: TDataSet);
begin
  calculaTotais;
end;

// CALCULANDO O TOTAL DE PRODUTOS AO INSERIR UM MOVIMENTO E ATUALIZANDO O VALOR DE ESTOQUE DO PRODUTO
procedure TDM.tbMovProdutoAfterPost(DataSet: TDataSet);
begin
  calculaTotais;

  if (tbMovimentacao.FieldByName('tipo').Value = 'Entrada no Estoque') then
  begin
    sqlAumentaEstoque.ParamByName('pId').Value := tbMovProduto.FieldByName('id_produto').Value;
    sqlAumentaEstoque.ParamByName('pQtd').Value := tbMovProduto.FieldByName('quantidade').Value;
    sqlAumentaEstoque.Execute;
    tbProduto.Refresh;
  end;

  if (tbMovimentacao.FieldByName('tipo').Value = 'Saída do Estoque') then
  begin
    sqlDiminuiEstoque.ParamByName('pId').Value := tbMovProduto.FieldByName('id_produto').Value;
    sqlDiminuiEstoque.ParamByName('pQtd').Value := tbMovProduto.FieldByName('quantidade').Value;
    sqlDiminuiEstoque.Execute;
    tbProduto.Refresh;
  end;

end;

// CALCULANDO O TOTAL DE PRODUTOS AO INSERIR UM MOVIMENTO E ATUALIZANDO O VALOR DE ESTOQUE DO PRODUTO
procedure TDM.tbMovProdutoBeforeDelete(DataSet: TDataSet);
begin
  calculaTotais;

  if (tbMovimentacao.FieldByName('tipo').Value = 'Entrada no Estoque') then
  begin
    sqlDiminuiEstoque.ParamByName('pId').Value := tbMovProduto.FieldByName('id_produto').Value;
    sqlDiminuiEstoque.ParamByName('pQtd').Value := tbMovProduto.FieldByName('quantidade').Value;
    sqlDiminuiEstoque.Execute;
    tbProduto.Refresh;
  end;

  if (tbMovimentacao.FieldByName('tipo').Value = 'Saída do Estoque') then
  begin
    sqlAumentaEstoque.ParamByName('pId').Value := tbMovProduto.FieldByName('id_produto').Value;
    sqlAumentaEstoque.ParamByName('pQtd').Value := tbMovProduto.FieldByName('quantidade').Value;
    sqlAumentaEstoque.Execute;
    tbProduto.Refresh;
  end;
end;

end.
