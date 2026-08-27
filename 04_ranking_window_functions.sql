-- ============================================================
-- BLOCO 4: RANKING E WINDOW FUNCTIONS
-- ============================================================

-- Pergunta 9: Ranking de clientes por valor total gasto
WITH total_gasto AS (
    SELECT
        t1.id_cliente,
        t1.nome,
        SUM(t3.quantidade * t4.preco) AS TotalGasto
    FROM clientes AS t1
    JOIN pedidos AS t2 ON t1.id_cliente = t2.id_cliente
    JOIN itens_pedido AS t3 ON t2.id_pedido = t3.id_pedido
    JOIN produtos AS t4 ON t3.id_produto = t4.id_produto
    GROUP BY t1.id_cliente, t1.nome
)
SELECT
    nome,
    TotalGasto,
    RANK() OVER (ORDER BY TotalGasto DESC) AS Posicao
FROM total_gasto;

-- Pergunta 10: Qual foi o pedido de maior valor de cada cliente?
WITH total_pedido AS (
    SELECT
        t2.id_cliente,
        t1.nome,
        t3.id_pedido,
        SUM(t3.quantidade * t4.preco) AS ValorPedido
    FROM clientes AS t1
    JOIN pedidos AS t2 ON t1.id_cliente = t2.id_cliente
    JOIN itens_pedido AS t3 ON t2.id_pedido = t3.id_pedido
    JOIN produtos AS t4 ON t3.id_produto = t4.id_produto
    GROUP BY t2.id_cliente, t1.nome, t3.id_pedido
),
ranking_pedidos AS (
    SELECT
        nome,
        id_pedido,
        ValorPedido,
        RANK() OVER (PARTITION BY id_cliente ORDER BY ValorPedido DESC) AS Posicao
    FROM total_pedido
)
SELECT nome, id_pedido, ValorPedido
FROM ranking_pedidos
WHERE Posicao = 1;
