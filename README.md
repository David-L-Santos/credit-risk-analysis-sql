# Análise de risco de crédito utilizando SQL

Projeto de análise de dados com SQL utilizando como DBMS o MySQL, simulando uma análise de risco de crédito assim como um analista realizaria em uma instituição financeira.

## Sobre o projeto

Escolhi esse dataset pois meu principal objetivo é trabalhar como um analista em um banco, portanto simulei o tipo de pergunta que poderia aparecer no meu dia a dia na área: clientes com mais chances de não pagar, região com maior risco e o quanto pode pesar financeiramente.

## Dataset

- Fonte: [Loan Default Dataset (Kaggle)](https://www.kaggle.com/datasets/yasserh/loan-default-dataset)
- Volume: 148.670 registros de empréstimos
- Principais campos: renda do solicitante, score de crédito, valor do empréstimo, taxa de juros, região, e status de inadimplência (default)

## Estrutura do banco de dados

Para praticar modelagem relacional, os dados foram normalizados em duas tabelas:

clientes (id_cliente, genero, faixa_idade, renda, score_credito, regiao, ...)
para emprestimos (id_emprestimo, id_cliente FK, valor_emprestimo, taxa_juros, finalidade, status_default, ...)
Relacionamento: um cliente pode ter vários empréstimos (1 para N)

## Principais queries

**1. Percentual de default por região**

```sql
SELECT c.regiao, 
       SUM(e.status_default) / COUNT(*) * 100 AS percentual_default
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
GROUP BY c.regiao
HAVING percentual_default > 20;
```

Isso identifica regiões com uma taxa de inadimplência acima de 20%.

**2. Comparação de risco por faixa de score de crédito**

Score abaixo de 600:

```sql
SELECT COUNT(*) AS total_clientes,
       SUM(e.status_default) / COUNT(*) * 100 AS percentual_default
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
WHERE c.score_credito < 600;
```

Score 600 ou acima:

```sql
SELECT COUNT(*) AS total_clientes,
       SUM(e.status_default) / COUNT(*) * 100 AS percentual_default
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
WHERE c.score_credito >= 600;
```

Agora fizemos uma comparação de taxa com clientes com score baixo e score alto, também com o total de clientes por grupo.

**3. Participação de cada região no total emprestado**

```sql
SELECT c.regiao,
       SUM(e.valor_emprestimo) / (SELECT SUM(valor_emprestimo) FROM emprestimos) * 100 AS percentual_do_total
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
GROUP BY c.regiao
ORDER BY percentual_do_total DESC
```

O resultado mostra a porcentagem do empréstimo para cada região, assim descobrindo qual região concentra a maior quantidade de total emprestado.

**4. Valor de empréstimo comparado à média da própria região (subquery correlacionada)**

```sql
SELECT c.id_cliente, c.regiao, e.valor_emprestimo,
    (SELECT AVG(e2.valor_emprestimo)
     FROM clientes c2
     JOIN emprestimos e2 ON c2.id_cliente = e2.id_cliente
     WHERE c2.regiao = c.regiao) AS media_regiao
FROM clientes c
JOIN emprestimos e ON c.id_cliente = e.id_cliente
LIMIT 20;
```

Nesse caso, temos o valor de cada empréstimo comparado à média de sua região, o que ajuda a identificar clientes com empréstimos bem acima ou abaixo do padrão regional.

**5. Regiões com maior volume total emprestado**

```sql
SELECT * FROM (
    SELECT c.regiao, SUM(e.valor_emprestimo) AS total_regiao
    FROM clientes c
    JOIN emprestimos e ON c.id_cliente = e.id_cliente
    GROUP BY c.regiao
) AS resumo_regiao
WHERE total_regiao > 5000000000;
```

Comparamos as regiões e analisamos qual região tem o valor do empréstimo maior que 5 bilhões.

## O que aprendi

Com essas análises iniciais, pude perceber diferenças entre cada cliente, comparando o nível de score, valor de empréstimo e analisando qual cliente tende a ter prejuízos com o banco. Além disso, pude desenvolver meu aprendizado de SQL, podendo futuramente aplicar em uma tarefa de alguma empresa, fico feliz com a minha evolução e pretendo trazer mais projetos daqui em diante.

## Autor

David Lucas - [GitHub](https://github.com/David-L-Santos)
