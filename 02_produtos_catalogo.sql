-- ============================================================
-- BLOCO 2: PRODUTOS E CATÁLOGO
-- ============================================================

-- Pergunta 3: Qual a distribuição de produtos por categoria e faixa de preço?
SELECT
    categoria,
    faixa_preco,
    COUNT(id_produto) AS QtdProdutos
FROM produtos
GROUP BY categoria, faixa_preco;

-- Pergunta 4: Qual o preço médio dos produtos por categoria?
SELECT
    categoria,
    ROUND(AVG(preco), 2) AS MediaPrecos
FROM produtos
GROUP BY categoria;
