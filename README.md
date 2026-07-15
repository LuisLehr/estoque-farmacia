# Estoque Farmácia

Sistema desktop desenvolvido em Delphi/VCL para controle de estoque de uma farmácia, com cadastro de produtos, registro de movimentações (entrada e saída) e consulta de movimentações por período.

## Sobre o projeto

O Estoque Farmácia foi criado como um exercício prático de Delphi, FireDAC e PostgreSQL, simulando um cenário real de controle de estoque. A aplicação permite cadastrar produtos, registrar movimentações de entrada e saída vinculadas a múltiplos produtos, e consultar o histórico de movimentações filtrando por período de datas.

O estoque de cada produto é atualizado automaticamente conforme as movimentações são cadastradas, editadas ou excluídas, mantendo o saldo sempre consistente.

## Funcionalidades

- Cadastro, edição e exclusão de produtos (nome, fabricante, validade e estoque atual).
- Registro de movimentações do tipo "Entrada no Estoque" ou "Saída do Estoque".
- Vínculo de múltiplos produtos a uma mesma movimentação, com quantidade individual.
- Atualização automática do estoque do produto ao inserir, editar ou excluir um item de movimentação.
- Bloqueio de exclusão de uma movimentação que ainda possua produtos vinculados.
- Cálculo automático do total de produtos movimentados em tempo real.
- Consulta de movimentações filtrando por data inicial e final.
- Contagem do total de movimentações encontradas na consulta.
- Menu principal com navegação entre cadastro de produtos, gerenciamento de movimentações e consulta de movimentações.

## Tecnologias utilizadas

- [Delphi](https://www.embarcadero.com/products/delphi) - Linguagem e IDE utilizadas no desenvolvimento.
- [VCL](https://docwiki.embarcadero.com/RADStudio/en/VCL_Overview) - Framework de interface utilizado na aplicação.
- [FireDAC](https://docwiki.embarcadero.com/RADStudio/en/FireDAC) - Camada de acesso a dados utilizada para conexão com o PostgreSQL.
- [PostgreSQL](https://www.postgresql.org/) - Banco de dados utilizado para armazenar produtos e movimentações.
- Driver PostgreSQL `libpq.dll`
- Aplicação desktop Windows

## Estrutura do projeto

```text
Estoque Farmacia/
|-- Estoque.dpr                    # Arquivo principal da aplicacao
|-- Estoque.dproj                  # Projeto Delphi
|-- unitPrincipal.pas              # Menu principal e navegacao entre telas
|-- unitPrincipal.dfm
|-- unitCadastroProdutos.pas       # Tela de cadastro de produtos
|-- unitCadastroProdutos.dfm
|-- unitCadastroMovimentacao.pas   # Tela de gerenciamento de movimentacoes
|-- unitCadastroMovimentacao.dfm
|-- unitConsultaMovimentacao.pas   # Tela de consulta de movimentacoes por periodo
|-- unitConsultaMovimentacao.dfm
|-- unitDM.pas                     # DataModule com componentes de banco e regras de negocio
|-- unitDM.dfm                     # Configuracao visual do DataModule
`-- Banco de Dados/
    `-- CREATE TABLES.SQL          # Script de criacao do banco e das tabelas
```

## Como funciona

### Cadastro de produtos

A tela de cadastro de produtos permite incluir, editar e excluir produtos diretamente em uma grade (`DBGrid`), com campos de nome, fabricante, validade e estoque atual.

### Gerenciamento de movimentações

Cada movimentação possui um tipo (entrada ou saída), data/hora, responsável e observação. A cada produto adicionado a uma movimentação, o sistema:

- soma a quantidade ao total de produtos da movimentação;
- atualiza o campo `estoque_atual` do produto correspondente, somando em caso de entrada e subtraindo em caso de saída;
- reverte automaticamente essa conta caso o item seja excluído da movimentação.

O sistema também impede a exclusão de uma movimentação enquanto ela ainda tiver produtos vinculados, evitando inconsistência no saldo de estoque.

### Consulta de movimentações

Na tela de consulta, o usuário informa uma data inicial e uma data final. O sistema monta uma consulta SQL parametrizada filtrando pela data da movimentação (`data_hora`) dentro do intervalo informado, exibindo o resultado em grade e o total de movimentações encontradas.

## Banco de dados

O projeto utiliza uma conexão FireDAC com PostgreSQL. As tabelas principais são:

```text
PRODUTO
MOVIMENTACAO
MOVIMENTACAO_PRODUTO
```

Campos utilizados:

- **produto**: `id`, `nome`, `fabricante`, `validade`, `estoque_atual`.
- **movimentacao**: `id`, `tipo`, `data_hora`, `responsavel`, `observacao`.
- **movimentacao_produto**: `id`, `id_movimentacao`, `id_produto`, `quantidade` — tabela associativa entre `movimentacao` e `produto`, com chaves estrangeiras para ambas.

O script de criação está disponível em `Banco de Dados/CREATE TABLES.SQL`.

A configuração atual do DataModule aponta para um banco local de estudos:

```text
Database: estoquefarmacia
Server: localhost
Driver: PostgreSQL
```

> Observação: em um ambiente real, dados de conexão e senha devem ser mantidos fora do código-fonte ou substituídos por configurações externas.

## Motivação

Este projeto foi desenvolvido para estudo prático de Delphi, FireDAC e PostgreSQL, explorando conceitos como consultas parametrizadas, atualização de dados relacionados entre tabelas mestre-detalhe, e regras de negócio aplicadas em eventos de dataset (`AfterPost`, `BeforeDelete`, `AfterDelete`, `AfterScroll`).

## Possíveis evoluções

- Mover as configurações de banco para um arquivo externo.
- Adicionar validação para impedir movimentações com estoque insuficiente.
- Criar tratamento de erro mais detalhado para falhas de conexão ou consultas sem resultado.
- Adicionar filtro por tipo de movimentação e por produto na tela de consulta.
- Adicionar relatório de produtos próximos da validade.
- Melhorar a apresentação visual da interface.
- Adicionar logs de movimentações realizadas.

## Status

Projeto funcional em ambiente local, criado para estudo de Delphi, FireDAC e PostgreSQL.

## Autor

* **Luis Henrique Lehr** - *Desenvolvimento*