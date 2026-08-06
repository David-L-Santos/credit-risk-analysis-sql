-- Análise de risco de crédito: principais queries

-- 1. Percentual de default por região (regiões acima de 20%)
SELECT c.regiao, 
       SUM(e.status_default) / COUNT(*) * 100 AS percentual_default
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
GROUP BY c.regiao
HAVING percentual_default > 20;

-- 2. Comparação de risco por faixa de score de crédito
SELECT COUNT(*) AS total_clientes,
       SUM(e.status_default) / COUNT(*) * 100 AS percentual_default
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
WHERE c.score_credito < 600;

SELECT COUNT(*) AS total_clientes,
       SUM(e.status_default) / COUNT(*) * 100 AS percentual_default
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
WHERE c.score_credito >= 600;

-- 3. Participação de cada região no total emprestado
SELECT c.regiao,
       SUM(e.valor_emprestimo) / (SELECT SUM(valor_emprestimo) FROM emprestimos) * 100 AS percentual_do_total
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
GROUP BY c.regiao;

-- 4. Valor de empréstimo comparado à média da própria região (subquery correlacionada)
SELECT c.id_cliente, c.regiao, e.valor_emprestimo,
    (SELECT AVG(e2.valor_emprestimo)
     FROM clientes c2
     JOIN emprestimos e2 ON c2.id_cliente = e2.id_cliente
     WHERE c2.regiao = c.regiao) AS media_regiao
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
LIMIT 20;

-- 5. Regiões com maior volume total emprestado (acima de 5 bilhões)
SELECT * FROM (
    SELECT c.regiao, SUM(e.valor_emprestimo) AS total_regiao
    FROM clientes c
    JOIN emprestimos e ON c.id_cliente = e.id_cliente
    GROUP BY c.regiao
) AS resumo_regiao
WHERE total_regiao > 5000000000;