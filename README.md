# Análise de Dados com SQL Puro — Loja de E-commerce

Projeto final de encerramento do módulo de SQL do meu estudo de análise de dados. O objetivo foi responder a um conjunto de perguntas de negócio usando **apenas SQL** (sem Python, sem Excel), aplicando desde agregações simples até window functions.

## 🎯 Objetivo

Simular a análise de dados de uma loja fictícia, cobrindo comportamento de clientes, desempenho de produtos, vendas e um programa de indicação/cupons — extraindo insights de negócio direto do banco de dados relacional.

## 🗂️ Estrutura do banco de dados

O banco é composto por 6 tabelas:

| Tabela | Descrição |
|---|---|
| `clientes` | id_cliente, nome, cidade, estado, faixa_cliente |
| `produtos` | id_produto, nome_produto, categoria, preco, faixa_preco |
| `pedidos` | id_pedido, id_cliente, data_pedido |
| `itens_pedido` | id_item, id_pedido, id_produto, quantidade |
| `indicacoes` | id_indicacao, id_cliente_indicador, id_cliente_indicado, credito_gerado |
| `cupons_boas_vindas` | id_cupom, id_cliente, valor |

**Observações sobre a qualidade dos dados**, identificadas durante a análise:
- Todos os clientes cadastrados são do estado do RS, e a coluna `faixa_cliente` está nula em 100% dos registros — por isso as perguntas de segmentação por estado/faixa foram substituídas por segmentação por cidade.
- A tabela `cupons_boas_vindas` referencia `id_cliente` (6 e 7) que não existem na tabela `clientes` (que só vai até o id 5) — uma inconsistência de integridade referencial que vale ser sinalizada em um cenário real.

## ❓ Perguntas de negócio respondidas

**Clientes e localização**
1. Quantos clientes existem em cada cidade?
2. Quais são as cidades com mais clientes cadastrados?

**Produtos e catálogo**
3. Qual a distribuição de produtos por categoria e faixa de preço?
4. Qual o preço médio dos produtos por categoria?

**Vendas**
5. Qual o valor total gasto por cada cliente?
6. Qual o produto mais vendido em quantidade?
7. Qual categoria de produto gerou mais receita total?
8. Qual o ticket médio por pedido?

**Ranking e window functions**
9. Ranking de clientes por valor total gasto.
10. Qual foi o pedido de maior valor de cada cliente?

**Indicações e cupons**
11. Quantas indicações cada cliente fez, e quanto de crédito gerou?
12. Qual o valor total de cupons de boas-vindas emitidos e quantos clientes distintos receberam?
13. Quais clientes indicados converteram em compradores (fizeram pelo menos um pedido)?

## 🛠️ Técnicas de SQL demonstradas

- Agregações (`COUNT`, `SUM`, `AVG`) com `GROUP BY`
- `JOIN` entre múltiplas tabelas (2 a 4 tabelas por consulta)
- `ORDER BY` + `LIMIT` para rankings simples
- **CTEs** (`WITH`) para organizar cálculos intermediários (ex: total por pedido antes de calcular médias)
- **Window functions**: `RANK() OVER (ORDER BY ...)` e `RANK() OVER (PARTITION BY ... ORDER BY ...)`
- Cruzamento de tabelas para identificar conversão (indicação → pedido)

## 📁 Arquivos do projeto

- `01_clientes_localizacao.sql` — perguntas 1 e 2
- `02_produtos_catalogo.sql` — perguntas 3 e 4
- `03_vendas.sql` — perguntas 5 a 8
- `04_ranking_window_functions.sql` — perguntas 9 e 10
- `05_indicacoes_cupons.sql` — perguntas 11 a 13

## 💡 Principais insights

- O produto mais vendido em quantidade foi o **Mouse Gamer** (5 unidades), mas a categoria **Computadores** foi a que gerou mais receita total, puxada por itens de ticket alto (notebooks).
- O ticket médio por pedido ficou em torno de **R$ 1.556**, com forte variação entre pedidos (de ~R$ 160 a mais de R$ 3.500).
- Os 3 clientes indicados através do programa de indicações converteram em compradores, sugerindo que a indicação tem boa taxa de conversão nessa amostra (embora pequena).

---
*Projeto desenvolvido como parte do meu cronograma de estudos em análise de dados.*
