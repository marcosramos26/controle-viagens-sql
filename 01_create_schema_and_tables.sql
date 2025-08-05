-- 01_create_schema_and_tables.sql
-- Cria schema específico e todas as tabelas + índices recomendados

-- Use o banco controle_viagens antes de executar este script.
-- Ex: no pgAdmin selecione o banco controle_viagens e execute o script.

-- Cria um schema dedicado (opcional)
CREATE SCHEMA IF NOT EXISTS controle_viagens_schema AUTHORIZATION postgres;

-- Ajusta search_path para facilitar (opcional)
SET search_path TO controle_viagens_schema, public;

-- Tabela Funcionarios
CREATE TABLE IF NOT EXISTS controle_viagens_schema.funcionarios (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(100),
    departamento VARCHAR(100)
);

-- Tabela Viagens
CREATE TABLE IF NOT EXISTS controle_viagens_schema.viagens (
    id_viagem SERIAL PRIMARY KEY,
    id_funcionario INT NOT NULL,
    destino VARCHAR(150) NOT NULL,
    data_ida DATE NOT NULL,
    data_volta DATE NOT NULL,
    motivo TEXT,
    CONSTRAINT fk_viagens_funcionario FOREIGN KEY (id_funcionario)
        REFERENCES controle_viagens_schema.funcionarios (id_funcionario)
        ON DELETE RESTRICT
);

-- Tabela Gastos
CREATE TABLE IF NOT EXISTS controle_viagens_schema.gastos (
    id_gasto SERIAL PRIMARY KEY,
    id_viagem INT NOT NULL,
    tipo_gasto VARCHAR(60) NOT NULL,
    valor NUMERIC(12,2) NOT NULL,
    data_gasto DATE NOT NULL,
    CONSTRAINT fk_gastos_viagem FOREIGN KEY (id_viagem)
        REFERENCES controle_viagens_schema.viagens (id_viagem)
        ON DELETE CASCADE
);

-- Tabela Transportes
CREATE TABLE IF NOT EXISTS controle_viagens_schema.transportes (
    id_transporte SERIAL PRIMARY KEY,
    id_viagem INT NOT NULL,
    tipo_transporte VARCHAR(80) NOT NULL,
    custo NUMERIC(12,2) NOT NULL,
    CONSTRAINT fk_transportes_viagem FOREIGN KEY (id_viagem)
        REFERENCES controle_viagens_schema.viagens (id_viagem)
        ON DELETE CASCADE
);

-- Índices recomendados para performance (joins e filtros por data)
CREATE INDEX IF NOT EXISTS idx_viagens_id_funcionario
    ON controle_viagens_schema.viagens (id_funcionario);

CREATE INDEX IF NOT EXISTS idx_gastos_id_viagem
    ON controle_viagens_schema.gastos (id_viagem);

CREATE INDEX IF NOT EXISTS idx_gastos_data_gasto
    ON controle_viagens_schema.gastos (data_gasto);

CREATE INDEX IF NOT EXISTS idx_transportes_id_viagem
    ON controle_viagens_schema.transportes (id_viagem);

-- Índice composto se houver muitas queries por departamento+mes (opcional)
-- CREATE INDEX IF NOT EXISTS idx_gastos_depto_data ON controle_viagens_schema.gastos (data_gasto);
