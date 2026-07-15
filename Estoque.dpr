program Estoque;

uses
  Vcl.Forms,
  unitPrincipal in 'unitPrincipal.pas' {formPrincipal},
  unitCadastroProdutos in 'unitCadastroProdutos.pas' {formCadastroProdutos},
  unitCadastroMovimentacao in 'unitCadastroMovimentacao.pas' {formCadastroMovimentacao},
  unitConsultaMovimentacao in 'unitConsultaMovimentacao.pas' {formConsultaMovimentacao},
  unitDM in 'unitDM.pas' {DM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TformPrincipal, formPrincipal);
  Application.CreateForm(TformCadastroProdutos, formCadastroProdutos);
  Application.CreateForm(TformCadastroMovimentacao, formCadastroMovimentacao);
  Application.CreateForm(TformConsultaMovimentacao, formConsultaMovimentacao);
  Application.CreateForm(TDM, DM);
  Application.Run;
end.
