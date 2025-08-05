-- 02_insert_sample_data.sql
-- Pequeno conjunto de dados de exemplo para testar as queries.
-- Para populações grandes (ex.: 300k+ linhas), use o script Python com Faker.

SET search_path TO controle_viagens_schema, public;

-- Funcionários (exemplo)
INSERT INTO funcionarios (nome, cargo, departamento) VALUES
('Marcos Ramos', 'Analista de Dados', 'Inteligência de Mercado'),
('Ana Souza', 'Gerente de Projetos', 'Gestão'),
('Carlos Lima', 'Consultor Sênior', 'Financeiro'),
('Beatriz Alves', 'Coordenadora', 'Tecnologia'),
('Pedro Fernandes', 'Assistente', 'RH');

-- Viagens (exemplo)
INSERT INTO viagens (id_funcionario, destino, data_ida, data_volta, motivo) VALUES
(1, 'São Paulo', '2025-07-10', '2025-07-13', 'Reunião com cliente X'),
(2, 'Rio de Janeiro', '2025-06-05', '2025-06-06', 'Evento Gestão'),
(3, 'Brasília', '2025-05-20', '2025-05-22', 'Consultoria fiscal'),
(1, 'Salvador', '2025-02-12', '2025-02-14', 'Treinamento'),
(4, 'Belo Horizonte', '2025-03-01', '2025-03-03', 'Implementação');

-- Gastos (exemplo)
INSERT INTO gastos (id_viagem, tipo_gasto, valor, data_gasto) VALUES
(1, 'Transporte', 450.00, '2025-07-10'),
(1, 'Hospedagem', 1200.00, '2025-07-10'),
(1, 'Alimentação', 220.50, '2025-07-11'),
(2, 'Alimentação', 180.00, '2025-06-05'),
(3, 'Transporte', 700.00, '2025-05-20'),
(4, 'Hospedagem', 600.00, '2025-02-12'),
(5, 'Transporte', 300.00, '2025-03-01');

-- Transportes (exemplo)
INSERT INTO transportes (id_viagem, tipo_transporte, custo) VALUES
(1, 'Avião', 450.00),
(3, 'Carro Alugado', 700.00),
(5, 'Ônibus', 300.00);

-- Commit opcional se estiver rodando em ambiente que exige
-- (pgAdmin geralmente comita automaticamente)
