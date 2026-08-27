# Análise de Dados com SQL Puro

Esse é o projeto de encerramento do módulo de SQL do meu cronograma de estudos em análise de dados. A ideia foi pegar um banco de dados de uma loja fictícia e responder um conjunto de perguntas de negócio usando só SQL, sem Python nem Excel.

## Objetivo

Analisar clientes, produtos, vendas e um programa de indicação/cupons de uma loja, tirando insights direto do banco relacional.

## Sobre o banco de dados

São 6 tabelas:

| Tabela | O que tem |
|---|---|
| `clientes` | id_cliente, nome, cidade, estado, faixa_cliente |
| `produtos` | id_produto, nome_produto, categoria, preco, faixa_preco |
| `pedidos` | id_pedido, id_cliente, data_pedido |
| `itens_pedido` | id_item, id_pedido, id_produto, quantidade |
| `indicacoes` | id_indicacao, id_cliente_indicador, id_cliente_indicado, credito_gerado |
| `cupons_boas_vindas` | id_cupom, id_cliente, valor |

Duas coisas que notei nos dados ao longo da análise: todos os clientes cadastrados são do RS e a coluna `faixa_cliente` está vazia em todas as linhas, então troquei as perguntas que dependiam disso por perguntas sobre cidade. Também reparei que a tabela `cupons_boas_vindas` tem `id_cliente` que não existe na tabela `clientes` — uma inconsistência nos dados que vale registrar.

## Perguntas respondidas

**Clientes e localização**
1. Quantos clientes existem em cada cidade?
2. Quais são as cidades com mais clientes?

**Produtos**
3. Como os produtos se distribuem por categoria e faixa de preço?
4. Qual o preço médio por categoria?

**Vendas**
5. Quanto cada cliente gastou no total?
6. Qual o produto mais vendido em quantidade?
7. Qual categoria gerou mais receita?
8. Qual o ticket médio por pedido?

**Ranking**
9. Ranking dos clientes por valor total gasto.
10. Qual foi o pedido de maior valor de cada cliente?

**Indicações e cupons**
11. Quantas indicações cada cliente fez e quanto de crédito gerou com isso?
12. Quanto foi emitido em cupons de boas-vindas e para quantos clientes distintos?
13. Os clientes indicados chegaram a comprar depois?

## O que usei de SQL

Agregações com GROUP BY, JOIN entre várias tabelas, CTEs pra organizar cálculos em etapas, e window functions (RANK com ORDER BY e PARTITION BY) pros rankings.

## Arquivos

- `01_clientes_localizacao.sql`
- `02_produtos_catalogo.sql`
- `03_vendas.sql`
- `04_ranking_window_functions.sql`
- `05_indicacoes_cupons.sql`

## Algumas coisas que percebi

O Mouse Gamer foi o produto mais vendido em quantidade, mas quem mais faturou foi a categoria Computadores, por causa do preço mais alto dos notebooks. O ticket médio ficou perto de R$ 1.556, com bastante variação entre pedidos. E os 3 clientes que entraram pelo programa de indicação acabaram comprando depois.
