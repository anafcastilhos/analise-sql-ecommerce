-- ============================================================
-- BLOCO 5: INDICAÇÕES E CUPONS
-- ============================================================

-- Pergunta 11: Quantas indicações cada cliente fez, e quanto de crédito gerou?
SELECT
    id_cliente_indicador,
    COUNT(id_indicacao) AS QtdIndicacoes,
    SUM(credito_gerado) AS CreditoGerado
FROM indicacoes
GROUP BY id_cliente_indicador;

-- Pergunta 12: Valor total de cupons emitidos e quantos clientes distintos receberam
SELECT
    SUM(valor) AS TotalCupons,
    COUNT(DISTINCT id_cliente) AS QtdClientes
FROM cupons_boas_vindas;

-- Pergunta 13: Quais clientes indicados converteram em compradores?
SELECT DISTINCT t1.id_cliente_indicado
FROM indicacoes AS t1
JOIN pedidos AS t2 ON t1.id_cliente_indicado = t2.id_cliente;
