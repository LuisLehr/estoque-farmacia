unit unitConsultaMovimentacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TformConsultaMovimentacao = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    edtDataInicial: TMaskEdit;
    edtDataFinal: TMaskEdit;
    Label2: TLabel;
    Label3: TLabel;
    btnConsultar: TButton;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Label4: TLabel;
    lblTotal: TLabel;
    procedure btnConsultarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formConsultaMovimentacao: TformConsultaMovimentacao;

implementation

{$R *.dfm}

uses unitDM;

// CRIANDO A LOGICA AO CLICAR NO BOTÃO DE CONSULTAR MOVIMENTAÇÕES
procedure TformConsultaMovimentacao.btnConsultarClick(Sender: TObject);
begin

  // Fechando e limpando a query da unidade de consulta ao banco para podermos editar a query
  DM.sqlMovimentacoes.Close;
  DM.sqlMovimentacoes.SQL.Clear;

  // Passando uma nova query para o sqlMovimentacoes
  DM.sqlMovimentacoes.SQL.Text := 'SELECT * FROM movimentacao WHERE Date(data_hora) BETWEEN :pDataInicial AND :pDataFinal';

  // Atribuindo valores para os parametros da query
  DM.sqlMovimentacoes.ParamByName('pDataInicial').Value := StrToDate(edtDataInicial.Text);
  DM.sqlMovimentacoes.ParamByName('pDataFinal').Value := StrToDate(edtDataFinal.Text);

  DM.sqlMovimentacoes.Open;

  lblTotal.Caption := IntToStr(DM.sqlMovimentacoes.RecordCount);

end;

// Recarregando as tabelas ao abrir o form para puxar sempre as atualizações atualizadas
procedure TformConsultaMovimentacao.FormShow(Sender: TObject);
begin
  DM.sqlMovimentacoes.Refresh;
  DM.sqlMovProduto.Refresh;
  lblTotal.Caption := IntToStr(DM.sqlMovimentacoes.RecordCount);
end;

end.
