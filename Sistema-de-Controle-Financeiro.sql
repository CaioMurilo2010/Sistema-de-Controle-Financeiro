CREATE TABLE contas (
    id_conta SERIAL PRIMARY KEY,
    nome_conta VARCHAR(100) NOT NULL,
    tipo_conta VARCHAR(50) NOT NULL
);

CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL,
    limite_mensal NUMERIC(10, 2)
);

CREATE TABLE transacoes (
    id_transacao SERIAL PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    tipo_movimento VARCHAR(20) NOT NULL,
    valor NUMERIC(10, 2) NOT NULL,
    data_movimento DATE NOT NULL,
    id_conta INTEGER REFERENCES contas(id_conta),
    id_categoria INTEGER REFERENCES categorias(id_categoria)
);

INSERT INTO contas (nome_conta, tipo_conta) VALUES
    ('Nubank', 'Corrente'),
    ('Carteira Física', 'Carteira'),
    ('Reserva Inter', 'Poupança');

INSERT INTO categorias (nome_categoria, limite_mensal) VALUES
    ('Salário', 0.00),
    ('Alimentação', 1000.00),
    ('Moradia', 1500.00),
    ('Lazer', 400.00),
    ('Transporte', 500.00);

INSERT INTO transacoes (descricao, tipo_movimento, valor, data_movimento, id_conta, id_categoria) VALUES
    ('Salário Empresa', 'Receita', 3800.00, '2026-12-01', 1, 1),
    ('Aluguel Apartamento', 'Despesa', 1200.00, '2026-12-02', 1, 3),
    ('Supermercado Semanal', 'Despesa', 450.50, '2026-12-03', 1, 2);
	
SELECT * FROM transacoes;

SELECT descricao, valor, tipo_movimento FROM transacoes WHERE tipo_movimento = 'Despesa';

SELECT * FROM transacoes WHERE descricao LIKE '%Supermercado%';

SELECT descricao, valor FROM transacoes ORDER BY valor DESC;

UPDATE transacoes SET valor = 500.00 WHERE id_transacao = 3;

DELETE FROM transacoes WHERE id_transacao = 2;

SELECT SUM(valor) AS total_geral FROM transacoes;

SELECT AVG(valor) AS media_valores FROM transacoes;

SELECT MIN(valor) AS menor_valor FROM transacoes;

SELECT MAX(valor) AS maior_valor FROM transacoes;