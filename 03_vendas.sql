-- ============================================================
-- BLOCO 3: VENDAS
-- ============================================================

-- Pergunta 5: Qual o valor total gasto por cada cliente?
SELECT
    t1.id_cliente,
    t1.nome,
    SUM(t3.quantidade * t4.preco) AS TotalGasto
FROM clientes AS t1
JOIN pedidos AS t2 ON t1.id_cliente = t2.id_cliente
JOIN itens_pedido AS t3 ON t2.id_pedido = t3.id_pedido
JOIN produtos AS t4 ON t3.id_produto = t4.id_produto
GROUP BY t1.id_cliente, t1.nome;

-- Pergunta 6: Qual o produto mais vendido em quantidade?
SELECT
    t2.nome_produto,
    SUM(t1.quantidade) AS QtdVendida
FROM itens_pedido AS t1
JOIN produtos AS t2 ON t1.id_produto = t2.id_produto
GROUP BY t2.id_produto
ORDER BY QtdVendida DESC;

-- Pergunta 7: Qual categoria de produto gerou mais receita total?
SELECT
    t2.categoria,
    SUM(t1.quantidade * t2.preco) AS Receita
FROM itens_pedido AS t1
JOIN produtos AS t2 ON t1.id_produto = t2.id_produto
GROUP BY t2.categoria
ORDER BY Receita DESC
LIMIT 1;

-- Pergunta 8: Qual o ticket médio por pedido?
WITH total_pedido AS (
    SELECT
        t1.id_pedido,
        SUM(t1.quantidade * t2.preco) AS ValorPedido
    FROM itens_pedido AS t1
    JOIN produtos AS t2 ON t1.id_produto = t2.id_produto
    GROUP BY t1.id_pedido
)
SELECT ROUND(AVG(ValorPedido), 2) AS TicketMedio
FROM total_pedido;
