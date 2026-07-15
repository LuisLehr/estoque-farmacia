unit unitPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls;

type
  TformPrincipal = class(TForm)
    Menu: TMainMenu;
    Sistema1: TMenuItem;
    Sair1: TMenuItem;
    Cadastros1: TMenuItem;
    CadastrodeProduto1: TMenuItem;
    Movimentaes1: TMenuItem;
    GerenciarMovimentaes1: TMenuItem;
    CosultarMovimentaes1: TMenuItem;
    Label1: TLabel;
    procedure Sair1Click(Sender: TObject);
    procedure CadastrodeProduto1Click(Sender: TObject);
    procedure GerenciarMovimentaes1Click(Sender: TObject);
    procedure CosultarMovimentaes1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formPrincipal: TformPrincipal;

implementation

{$R *.dfm}

uses unitCadastroMovimentacao, unitCadastroProdutos, unitConsultaMovimentacao,
  unitDM;

procedure TformPrincipal.CadastrodeProduto1Click(Sender: TObject);
begin
  formCadastroProdutos.ShowModal;
end;

procedure TformPrincipal.CosultarMovimentaes1Click(Sender: TObject);
begin
  formConsultaMovimentacao.ShowModal;
end;

procedure TformPrincipal.GerenciarMovimentaes1Click(Sender: TObject);
begin
  formCadastroMovimentacao.ShowModal;
end;

procedure TformPrincipal.Sair1Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
