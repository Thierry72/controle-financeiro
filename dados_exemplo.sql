-- =====================================================================
-- dados_exemplo.sql
-- Dados FICTÍCIOS para demonstrar o projeto Controle Financeiro.
--
-- Perfil: pessoa com salário mensal (com aumento em junho), freelances
-- ocasionais, aluguel reajustado em julho, viagem de férias em julho,
-- imprevistos (conserto do notebook em março) e 13º salário no fim do ano.
-- Período: dezembro/2025 a novembro/2026.
--
-- ATENÇÃO: o TRUNCATE abaixo apaga TODAS as transações já cadastradas
-- e reinicia os ids em 1. Rodar o script de novo recria os mesmos dados.
-- Execute o script INTEIRO de uma vez (as variáveis @... valem só na
-- mesma execução).
-- =====================================================================

USE controle_financeiro;

TRUNCATE TABLE transacoes;

-- Busca o id de cada categoria pelo nome, sem depender da ordem de criação
SET @alimentacao   = (SELECT id FROM categorias WHERE nome = 'Alimentação'   AND tipo = 'Despesa');
SET @transporte    = (SELECT id FROM categorias WHERE nome = 'Transporte'    AND tipo = 'Despesa');
SET @moradia       = (SELECT id FROM categorias WHERE nome = 'Moradia'       AND tipo = 'Despesa');
SET @saude         = (SELECT id FROM categorias WHERE nome = 'Saúde'         AND tipo = 'Despesa');
SET @educacao      = (SELECT id FROM categorias WHERE nome = 'Educação'      AND tipo = 'Despesa');
SET @lazer         = (SELECT id FROM categorias WHERE nome = 'Lazer'         AND tipo = 'Despesa');
SET @contas        = (SELECT id FROM categorias WHERE nome = 'Contas'        AND tipo = 'Despesa');
SET @vestuario     = (SELECT id FROM categorias WHERE nome = 'Vestuário'     AND tipo = 'Despesa');
SET @outros_d      = (SELECT id FROM categorias WHERE nome = 'Outros'        AND tipo = 'Despesa');
SET @salario       = (SELECT id FROM categorias WHERE nome = 'Salário'       AND tipo = 'Receita');
SET @freelance     = (SELECT id FROM categorias WHERE nome = 'Freelance'     AND tipo = 'Receita');
SET @investimentos = (SELECT id FROM categorias WHERE nome = 'Investimentos' AND tipo = 'Receita');
SET @presentes     = (SELECT id FROM categorias WHERE nome = 'Presentes'     AND tipo = 'Receita');
SET @outros_r      = (SELECT id FROM categorias WHERE nome = 'Outros'        AND tipo = 'Receita');

INSERT INTO transacoes (tipo, descricao, valor, data, categoria_id) VALUES

-- ---------------------------- 2025-12 ----------------------------
('Receita', 'Salário', 3800.00, '2025-12-05', @salario),
('Receita', '13º salário (2ª parcela)', 1900.00, '2025-12-19', @salario),
('Receita', 'Rendimento CDB', 74.32, '2025-12-28', @investimentos),
('Receita', 'Presente de Natal', 200.00, '2025-12-25', @presentes),
('Despesa', 'Aluguel', 1200.00, '2025-12-07', @moradia),
('Despesa', 'Conta de luz', 152.40, '2025-12-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2025-12-12', @contas),
('Despesa', 'Academia', 109.90, '2025-12-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2025-12-15', @lazer),
('Despesa', 'Mercado', 468.35, '2025-12-04', @alimentacao),
('Despesa', 'Compras da ceia de Natal', 612.80, '2025-12-23', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2025-12-02', @transporte),
('Despesa', 'Presentes de Natal', 540.00, '2025-12-18', @outros_d),
('Despesa', 'Tênis', 289.90, '2025-12-13', @vestuario),
('Despesa', 'Passagem de ônibus (viagem)', 320.00, '2025-12-27', @transporte),
('Despesa', 'Hospedagem de fim de ano', 460.00, '2025-12-29', @lazer),

-- ---------------------------- 2026-01 ----------------------------
('Receita', 'Salário', 3800.00, '2026-01-05', @salario),
('Receita', 'Rendimento CDB', 81.15, '2026-01-28', @investimentos),
('Despesa', 'Aluguel', 1200.00, '2026-01-07', @moradia),
('Despesa', 'Conta de luz', 168.75, '2026-01-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-01-12', @contas),
('Despesa', 'Academia', 109.90, '2026-01-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-01-15', @lazer),
('Despesa', 'Mercado', 412.60, '2026-01-03', @alimentacao),
('Despesa', 'Mercado', 178.45, '2026-01-19', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-01-02', @transporte),
('Despesa', 'Cinema', 64.00, '2026-01-17', @lazer),
('Despesa', 'Farmácia', 87.30, '2026-01-22', @saude),
('Despesa', 'Pizza com amigos', 118.00, '2026-01-24', @alimentacao),

-- ---------------------------- 2026-02 ----------------------------
('Receita', 'Salário', 3800.00, '2026-02-05', @salario),
('Receita', 'Rendimento CDB', 79.40, '2026-02-27', @investimentos),
('Receita', 'Freelance - site para cliente', 650.00, '2026-02-14', @freelance),
('Despesa', 'Aluguel', 1200.00, '2026-02-07', @moradia),
('Despesa', 'Conta de luz', 171.20, '2026-02-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-02-12', @contas),
('Despesa', 'Academia', 109.90, '2026-02-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-02-15', @lazer),
('Despesa', 'Mercado', 398.70, '2026-02-03', @alimentacao),
('Despesa', 'Mercado', 165.20, '2026-02-18', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-02-02', @transporte),
('Despesa', 'Carnaval - bloquinho e bebidas', 230.00, '2026-02-14', @lazer),
('Despesa', 'Curso online de Excel', 197.00, '2026-02-09', @educacao),
('Despesa', 'Restaurante', 86.50, '2026-02-21', @alimentacao),

-- ---------------------------- 2026-03 ----------------------------
('Receita', 'Salário', 3800.00, '2026-03-05', @salario),
('Receita', 'Rendimento CDB', 88.76, '2026-03-27', @investimentos),
('Despesa', 'Aluguel', 1200.00, '2026-03-07', @moradia),
('Despesa', 'Conta de luz', 158.90, '2026-03-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-03-12', @contas),
('Despesa', 'Academia', 109.90, '2026-03-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-03-15', @lazer),
('Despesa', 'Mercado', 431.15, '2026-03-04', @alimentacao),
('Despesa', 'Mercado', 142.80, '2026-03-20', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-03-02', @transporte),
('Despesa', 'Conserto do notebook', 1150.00, '2026-03-16', @outros_d),
('Despesa', 'Consulta odontológica', 220.00, '2026-03-11', @saude),
('Despesa', 'Uber', 36.40, '2026-03-22', @transporte),
('Despesa', 'Show de música', 180.00, '2026-03-28', @lazer),

-- ---------------------------- 2026-04 ----------------------------
('Receita', 'Salário', 3800.00, '2026-04-05', @salario),
('Receita', 'Rendimento CDB', 92.10, '2026-04-28', @investimentos),
('Receita', 'Freelance - landing page', 900.00, '2026-04-17', @freelance),
('Despesa', 'Aluguel', 1200.00, '2026-04-07', @moradia),
('Despesa', 'Conta de luz', 139.65, '2026-04-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-04-12', @contas),
('Despesa', 'Academia', 109.90, '2026-04-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-04-15', @lazer),
('Despesa', 'Mercado', 455.90, '2026-04-03', @alimentacao),
('Despesa', 'Mercado', 188.35, '2026-04-18', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-04-02', @transporte),
('Despesa', 'Ovos de Páscoa', 126.00, '2026-04-04', @alimentacao),
('Despesa', 'Jaqueta', 259.90, '2026-04-12', @vestuario),
('Despesa', 'Restaurante', 92.00, '2026-04-25', @alimentacao),

-- ---------------------------- 2026-05 ----------------------------
('Receita', 'Salário', 3800.00, '2026-05-05', @salario),
('Receita', 'Rendimento CDB', 97.55, '2026-05-28', @investimentos),
('Receita', 'Freelance - manutenção de site', 480.00, '2026-05-20', @freelance),
('Despesa', 'Aluguel', 1200.00, '2026-05-07', @moradia),
('Despesa', 'Conta de luz', 121.30, '2026-05-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-05-12', @contas),
('Despesa', 'Academia', 109.90, '2026-05-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-05-15', @lazer),
('Despesa', 'Mercado', 402.25, '2026-05-04', @alimentacao),
('Despesa', 'Mercado', 171.60, '2026-05-19', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-05-02', @transporte),
('Despesa', 'Presente Dia das Mães', 189.90, '2026-05-09', @outros_d),
('Despesa', 'Livros técnicos', 143.80, '2026-05-13', @educacao),
('Despesa', 'Farmácia', 63.20, '2026-05-23', @saude),
('Despesa', 'Cinema', 58.00, '2026-05-30', @lazer),

-- ---------------------------- 2026-06 (aumento de salário) ----------------------------
('Receita', 'Salário', 4200.00, '2026-06-05', @salario),
('Receita', 'Rendimento CDB', 103.20, '2026-06-28', @investimentos),
('Despesa', 'Aluguel', 1200.00, '2026-06-07', @moradia),
('Despesa', 'Conta de luz', 112.85, '2026-06-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-06-12', @contas),
('Despesa', 'Academia', 109.90, '2026-06-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-06-15', @lazer),
('Despesa', 'Mercado', 438.40, '2026-06-03', @alimentacao),
('Despesa', 'Mercado', 156.75, '2026-06-18', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-06-02', @transporte),
('Despesa', 'Festa junina', 96.00, '2026-06-20', @lazer),
('Despesa', 'Restaurante', 128.50, '2026-06-13', @alimentacao),
('Despesa', 'Casaco', 219.90, '2026-06-21', @vestuario),
('Despesa', 'Curso online de SQL', 247.00, '2026-06-24', @educacao),
('Despesa', 'Uber', 47.30, '2026-06-27', @transporte),

-- ---------------------------- 2026-07 (reajuste do aluguel e viagem de férias) ----------------------------
('Receita', 'Salário', 4200.00, '2026-07-05', @salario),
('Receita', 'Rendimento CDB', 109.88, '2026-07-28', @investimentos),
('Despesa', 'Aluguel', 1290.00, '2026-07-07', @moradia),
('Despesa', 'Conta de luz', 109.40, '2026-07-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-07-12', @contas),
('Despesa', 'Academia', 109.90, '2026-07-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-07-15', @lazer),
('Despesa', 'Mercado', 421.30, '2026-07-03', @alimentacao),
('Despesa', 'Mercado', 133.95, '2026-07-19', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-07-02', @transporte),
('Despesa', 'Passagens aéreas (férias)', 980.00, '2026-07-08', @transporte),
('Despesa', 'Hospedagem nas férias', 1350.00, '2026-07-14', @lazer),
('Despesa', 'Passeios na viagem', 420.00, '2026-07-18', @lazer),
('Despesa', 'Restaurantes na viagem', 390.00, '2026-07-21', @alimentacao),
('Despesa', 'Protetor solar e farmácia', 74.60, '2026-07-06', @saude),

-- ---------------------------- 2026-08 ----------------------------
('Receita', 'Salário', 4200.00, '2026-08-05', @salario),
('Receita', 'Rendimento CDB', 115.40, '2026-08-28', @investimentos),
('Receita', 'Freelance - sistema de cadastro', 1100.00, '2026-08-22', @freelance),
('Despesa', 'Aluguel', 1290.00, '2026-08-07', @moradia),
('Despesa', 'Conta de luz', 118.20, '2026-08-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-08-12', @contas),
('Despesa', 'Academia', 109.90, '2026-08-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-08-15', @lazer),
('Despesa', 'Mercado', 447.85, '2026-08-03', @alimentacao),
('Despesa', 'Mercado', 162.30, '2026-08-17', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-08-02', @transporte),
('Despesa', 'Presente Dia dos Pais', 149.90, '2026-08-08', @outros_d),
('Despesa', 'Mensalidade do curso de inglês', 189.00, '2026-08-10', @educacao),
('Despesa', 'Hamburgueria', 84.90, '2026-08-23', @alimentacao),

-- ---------------------------- 2026-09 ----------------------------
('Receita', 'Salário', 4200.00, '2026-09-05', @salario),
('Receita', 'Rendimento CDB', 121.07, '2026-09-28', @investimentos),
('Receita', 'Venda de monitor usado', 350.00, '2026-09-14', @outros_r),
('Despesa', 'Aluguel', 1290.00, '2026-09-07', @moradia),
('Despesa', 'Conta de luz', 127.60, '2026-09-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-09-12', @contas),
('Despesa', 'Academia', 109.90, '2026-09-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-09-15', @lazer),
('Despesa', 'Mercado', 409.50, '2026-09-03', @alimentacao),
('Despesa', 'Mercado', 174.20, '2026-09-19', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-09-02', @transporte),
('Despesa', 'Mensalidade do curso de inglês', 189.00, '2026-09-10', @educacao),
('Despesa', 'Camisa social', 139.90, '2026-09-12', @vestuario),
('Despesa', 'Churrasco com amigos', 215.00, '2026-09-20', @alimentacao),
('Despesa', 'Uber', 52.60, '2026-09-26', @transporte),
('Despesa', 'Cinema', 62.00, '2026-09-27', @lazer),

-- ---------------------------- 2026-10 ----------------------------
('Receita', 'Salário', 4200.00, '2026-10-05', @salario),
('Receita', 'Rendimento CDB', 127.93, '2026-10-28', @investimentos),
('Receita', 'Freelance - landing page', 750.00, '2026-10-16', @freelance),
('Despesa', 'Aluguel', 1290.00, '2026-10-07', @moradia),
('Despesa', 'Conta de luz', 141.95, '2026-10-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-10-12', @contas),
('Despesa', 'Academia', 109.90, '2026-10-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-10-15', @lazer),
('Despesa', 'Mercado', 436.10, '2026-10-03', @alimentacao),
('Despesa', 'Mercado', 149.85, '2026-10-18', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-10-02', @transporte),
('Despesa', 'Mensalidade do curso de inglês', 189.00, '2026-10-10', @educacao),
('Despesa', 'Presente Dia das Crianças', 120.00, '2026-10-09', @outros_d),
('Despesa', 'Farmácia', 71.40, '2026-10-21', @saude),
('Despesa', 'Show de música', 220.00, '2026-10-24', @lazer),

-- ---------------------------- 2026-11 ----------------------------
('Receita', 'Salário', 4200.00, '2026-11-05', @salario),
('Receita', '13º salário (1ª parcela)', 2100.00, '2026-11-27', @salario),
('Receita', 'Rendimento CDB', 134.60, '2026-11-27', @investimentos),
('Receita', 'Freelance - ajustes em sistema', 520.00, '2026-11-13', @freelance),
('Despesa', 'Aluguel', 1290.00, '2026-11-07', @moradia),
('Despesa', 'Conta de luz', 156.30, '2026-11-10', @contas),
('Despesa', 'Internet fibra', 99.90, '2026-11-12', @contas),
('Despesa', 'Academia', 109.90, '2026-11-06', @saude),
('Despesa', 'Assinaturas de streaming', 55.90, '2026-11-15', @lazer),
('Despesa', 'Mercado', 452.75, '2026-11-03', @alimentacao),
('Despesa', 'Mercado', 168.40, '2026-11-17', @alimentacao),
('Despesa', 'Recarga bilhete único', 180.00, '2026-11-02', @transporte),
('Despesa', 'Mensalidade do curso de inglês', 189.00, '2026-11-10', @educacao),
('Despesa', 'Black Friday - fone de ouvido', 349.90, '2026-11-27', @outros_d),
('Despesa', 'Restaurante', 105.00, '2026-11-21', @alimentacao),
('Despesa', 'Consulta de rotina', 250.00, '2026-11-19', @saude);

-- Conferência rápida: quantidade de linhas e período dos dados (deve aparecer 177 transações, de 2025-12-02 a 2026-11-27)
SELECT COUNT(*) AS total_transacoes, MIN(data) AS primeira_data, MAX(data) AS ultima_data
FROM transacoes;