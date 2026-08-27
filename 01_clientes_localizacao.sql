-- ============================================================
-- BLOCO 1: CLIENTES E LOCALIZAÇÃO
-- ============================================================

-- Pergunta 1: Quantos clientes existem em cada cidade?
SELECT
    cidade,
    COUNT(id_cliente) AS QtdClientes
FROM clientes
GROUP BY cidade;

-- Pergunta 2: Quais são as cidades com mais clientes cadastrados?
SELECT
    cidade,
    COUNT(id_cliente) AS QtdClientes
FROM clientes
GROUP BY cidade
ORDER BY QtdClientes DESC
LIMIT 3;
