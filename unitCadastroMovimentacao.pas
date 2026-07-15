unit unitCadastroMovimentacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Buttons;

type
  TformCadastroMovimentacao = class(TForm)
    Label1: TLabel;
    comboMovEstoque: TDBComboBox;
    lblTipoMov: TLabel;
    dbDataHora: TDBEdit;
    dbResponsavel: TDBEdit;
    memoObs: TDBMemo;
    lblData: TLabel;
    lblReponsavel: TLabel;
    Label2: TLabel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    lblProdutos: TLabel;
    DBNavigator2: TDBNavigator;
    DBLookupComboBox1: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit1: TDBEdit;
    DBGrid2: TDBGrid;
    Label5: TLabel;
    lblTotalProdutos: TLabel;
    procedure DBNavigator1Click(Sender: TObject; Button: TNavigateBtn);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formCadastroMovimentacao: TformCadastroMovimentacao;

implementation

{$R *.dfm}

uses unitDM;

procedure TformCadastroMovimentacao.DBNavigator1Click(Sender: TObject;
  Button: TNavigateBtn);
begin
  if Button = nbInsert then
    begin
      DM.tbMovimentacao.FieldByName('data_hora').Value := Now;
    end;
end;

// CALCULANDO O TOTAL DE PRODUTOS AO ABRIR O FORM
procedure TformCadastroMovimentacao.FormShow(Sender: TObject);
begin
  DM.calculaTotais;
end;

end.
