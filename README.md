\# Análise de risco de crédito utilizando SQL



Projeto de análise de dados com SQL utilizando como DBMS o MYSQL, simulando uma análise de risco de crédito assim como um analista realizaria em uma instituição financeira



\## Sobre o projeto



Escolhi esse dataset pois meu principal objetivo é trabalhar como um analista em um banco, portanto simulei o tipo de pergunta que poderia aparecer no meu dia a dia na área: clientes com mais chances de não pagar, região com maior risco e o quanto pode pesar financeiramente.

\## Dataset



\- \*\*Fonte:\*\* \[Loan Default Dataset (Kaggle)](https://www.kaggle.com/datasets/yasserh/loan-default-dataset)

\- \*\*Volume:\*\* 148.670 registros de empréstimos

\- \*\*Principais campos:\*\* renda do solicitante, score de crédito, valor do empréstimo, taxa de juros, região, e status de inadimplência (default)



\## Estrutura do banco de dados



Para praticar modelagem relacional, os dados foram normalizados em duas tabelas:

clientes (id\_cliente, genero, faixa\_idade, renda, score\_credito, regiao, ...)

↓ 1:N 

emprestimos (id\_emprestimo, id\_cliente \[FK], valor\_emprestimo, taxa\_juros, finalidade, status\_default, ...)



\## Principais queries



\*\*1. Percentual de default por região\*\*

```sql

SELECT c.regiao, 

&#x20;      SUM(e.status\_default) / COUNT(\*) \* 100 AS percentual\_default

FROM clientes c

JOIN emprestimos e ON c.id\_cliente = e.id\_cliente

GROUP BY c.regiao

HAVING percentual\_default > 20;

```

Isso identifica regiões com uma taxa de inadimplência acima de 20%.



\*\*2. Comparação de risco por faixa de score de crédito\*\*

Score abaixo de 600:

```sql

SELECT COUNT(\*) AS total\_clientes,

&#x20;      SUM(e.status\_default) / COUNT(\*) \* 100 AS percentual\_default

FROM clientes c

JOIN emprestimos e ON c.id\_cliente = e.id\_cliente

WHERE c.score\_credito < 600;

```

Score 600 ou acima:

```sql

SELECT COUNT(\*) AS total\_clientes,

&#x20;      SUM(e.status\_default) / COUNT(\*) \* 100 AS percentual\_default

FROM clientes c

JOIN emprestimos e ON c.id\_cliente = e.id\_cliente

WHERE c.score\_credito >= 600;

```

Agora fizemos uma comparação de taxa com clientes com score baixo e score alto, também com o total de clientes

por grupo



&#x20;\*\*3. Participação de cada região no total emprestado\*\*

```sql

SELECT c.regiao,

&#x20;      SUM(e.valor\_emprestimo) / (SELECT SUM(valor\_emprestimo) FROM emprestimos) \* 100 AS percentual\_do\_total

FROM clientes c

JOIN emprestimos e ON c.id\_cliente = e.id\_cliente

GROUP BY c.regiao;

```

O resultado mostra a porcentagem do empréstimo para cada região, assim descobrindo qual região concentra a maior quantidade de total emprestado



\*\*4. Valor de empréstimo comparado à média da própria região (subquery correlacionada)\*\*

```sql

SELECT c.id\_cliente, c.regiao, e.valor\_emprestimo,

&#x20;   (SELECT AVG(e2.valor\_emprestimo)

&#x20;    FROM clientes c2

&#x20;    JOIN emprestimos e2 ON c2.id\_cliente = e2.id\_cliente

&#x20;    WHERE c2.regiao = c.regiao) AS media\_regiao

FROM clientes c

JOIN emprestimos e ON c.id\_cliente = e.id\_cliente

LIMIT 20;

```

Nesse caso, temos o valor do empréstimo e a média do valor para cada região, também auxiliando a pesquisa de qual região tende a procurar mais empréstimo



\*\*5. Regiões com maior volume total emprestado\*\*

```sql

SELECT \* FROM (

&#x20;   SELECT c.regiao, SUM(e.valor\_emprestimo) AS total\_regiao

&#x20;   FROM clientes c

&#x20;   JOIN emprestimos e ON c.id\_cliente = e.id\_cliente

&#x20;   GROUP BY c.regiao

) AS resumo\_regiao

WHERE total\_regiao > 5000000000;

```

Comparamos as regiões e analisamos qual região tem o valor do empréstimo maior que 5 bilhões.



\## O que aprendi



Com essas análises iniciais, pude perceber diferenças entre cada cliente, comparando o nível de score, valor de empréstimo e analisando qual cliente tende a ter prejuízos com o banco. Além disso, pude desenvolver meu aprendizado de SQL, podendo futuramente aplicar em uma tarefa de alguma empresa, fico feliz com a minha evolução e pretendo trazer mais projetos daqui em diante.



