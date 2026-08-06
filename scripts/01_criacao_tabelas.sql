-- Criação das tabelas do projeto de análise de risco de crédito
-- Estrutura relacional: clientes (1) -> (N) emprestimos

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    genero VARCHAR(30),
    faixa_idade VARCHAR(10),
    renda DECIMAL(12,2),
    score_credito INT,
    regiao VARCHAR(20),
    tipo_credito VARCHAR(10),
    solvencia_credito VARCHAR(10)
);

CREATE TABLE emprestimos (
    id_emprestimo INT PRIMARY KEY,
    id_cliente INT,
    ano INT,
    tipo_emprestimo VARCHAR(10),
    finalidade VARCHAR(10),
    valor_emprestimo DECIMAL(12,2),
    taxa_juros DECIMAL(6,3),
    prazo_meses INT,
    valor_imovel DECIMAL(12,2),
    ltv DECIMAL(6,2),
    status_default INT,
    dtir DECIMAL(6,2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);