CREATE DATABASE IF NOT EXISTS controle_financeiro;
USE controle_financeiro;

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipo ENUM('Receita', 'Despesa') NOT NULL,
    UNIQUE (nome, tipo)
);

CREATE TABLE transacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo ENUM('Receita', 'Despesa') NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data DATE NOT NULL,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

INSERT INTO categorias (nome, tipo) VALUES
('Alimentação', 'Despesa'), ('Transporte', 'Despesa'), ('Moradia', 'Despesa'),
('Saúde', 'Despesa'), ('Educação', 'Despesa'), ('Lazer', 'Despesa'),
('Contas', 'Despesa'), ('Vestuário', 'Despesa'), ('Outros', 'Despesa'),
('Salário', 'Receita'), ('Freelance', 'Receita'), ('Investimentos', 'Receita'),
('Presentes', 'Receita'), ('Outros', 'Receita');

CREATE VIEW v_transacoes AS
SELECT t.id, t.tipo, t.descricao, t.valor, t.data, c.nome AS categoria
FROM transacoes t
JOIN categorias c ON c.id = t.categoria_id;