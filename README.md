# Sistema de Gestão e Previsão de Gastos em Viagens Corporativas

## 📋 Visão Geral

Sistema completo para gerenciamento, análise e previsão de gastos em viagens corporativas, envolvendo modelagem de banco de dados PostgreSQL, processo ETL, análise exploratória (EDA) e modelo preditivo de machine learning.

Este projeto simula um sistema de controle de viagens corporativas com capacidade preditiva, utilizando PostgreSQL para modelagem, consultas e relatórios, e Python para gerar dados fictícios realistas, realizar ETL, análise exploratória e desenvolvimento de modelos de machine learning avançados.

![Python](https://img.shields.io/badge/Python-3.10-blue?logo=python) ![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-yellow?logo=pandas) ![XGBoost](https://img.shields.io/badge/Model-XGBoost-green?logo=xgboost) ![CatBoost](https://img.shields.io/badge/Model-CatBoost-orange?logo=catboost) ![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-blue?logo=postgresql) ![License](https://img.shields.io/badge/License-MIT-lightgrey)

## 🏗️ Estrutura do Projeto
```
project/
├── data/
│ ├── raw/ # Dados brutos
│ ├── processed/ # Dados processados
│ └── models/ # Modelos treinados
├── src/
│ ├── database/ # Configuração do banco
│ │ ├── 01_create_schema_and_tables.sql
│ │ ├── 02_insert_sample_data.sql
│ │ └── 03_reporting_gastos_mensais.sql
│ ├── etl/ # Scripts de ETL
│ │ └── gerar_dados_faker.py
│ ├── eda/ # Análise exploratória
│ │ └── analysis.py
│ └── ml/ # Modelo de machine learning
│ └── train_model.py
├── notebooks/ # Experimentos com diferentes modelos
├── docs/
│ └── README.md
└── requirements.txt # Dependências do projeto
```

## 📊 Modelagem de Dados

**Tabelas no PostgreSQL:**

- **funcionarios** - Informações dos colaboradores
  - `id_funcionario, nome, cargo, departamento`

- **viagens** - Detalhes das viagens corporativas
  - `id_viagem, id_funcionario, destino, data_ida, data_volta, motivo`

- **gastos** - Registro de despesas das viagens
  - `id_gasto, id_viagem, tipo_gasto, valor, data_gasto`

- **transportes** - Informações de transporte das viagens
  - `id_transporte, id_viagem, tipo_transporte, custo`

**Relacionamentos:**
- `funcionarios` → `viagens` (1:N)
- `viagens` → `gastos` (1:N)
- `viagens` → `transportes` (1:N)

## ⚙️ Pré-requisitos

- Python 3.10+
- PostgreSQL

**Bibliotecas Python:**

```bash
pip install pandas numpy scikit-learn matplotlib seaborn faker psycopg2 sqlalchemy xgboost catboost jupyter
```

## 🚀 Como Executar

#### 1. Configuração do Banco de Dados
```bash
# Criar banco de dados no PostgreSQL
CREATE DATABASE controle_viagens;
```

#### 2. Executar Scripts SQL
```sql
-- Executar no pgAdmin4 ou via linha de comando:
\i src/database/01_create_schema_and_tables.sql
\i src/database/02_insert_sample_data.sql
\i src/database/03_reporting_gastos_mensais.sql
```

#### 3. Popular com Dados Fakes (ETL)
```bash
python src/etl/gerar_dados_faker.py
```

#### 4. Análise Exploratória (EDA)
```bash
python src/eda/analysis.py
```

#### 5. Treinar Modelo de Machine Learning
```bash
python src/ml/train_model.py
```

#### 6. Explorar Notebooks de Experimentação
```bash
jupyter notebook notebooks/
```

## 🧪 Metodologia de Machine Learning

#### 1. ETL & Data Cleaning
- Tratamento de valores ausentes e inconsistências.
- Criação de variáveis derivadas (ex: `duracao_viagem`, `log_valor_gasto`).
- Encoding de variáveis categóricas.
- Consolidação de dados das tabelas `gastos` e `transportes`.

#### 2. Exploração de Dados (EDA)
- Análise de distribuição de gastos totais por viagem.
- Identificação de padrões por cargo, departamento e destino.
- Correlação entre custo de transporte, motivo da viagem e gasto final.
- Análise temporal dos gastos.

#### 3. Modelagem Preditiva
- **Modelos testados:**
  - 🔹 XGBoost Regressor
  - 🔹 CatBoost Regressor (melhor resultado)
- Tuning de hiperparâmetros.
- Transformação logarítmica no target para reduzir variância.
- Feature engineering com dados consolidados das quatro tabelas.

## 📈 Resultados dos Modelos Preditivos

| Modelo | MAE ↓ | RMSE ↓ | Observações |
| :--- | :--- | :--- | :--- |
| XGBoost | ~740 | ~822 | Base inicial |
| CatBoost v1 | ~384 | ~434 | Melhor performance |
| CatBoost v2 (log-target) | ~380 | ~443 | Versão estável |
| **CatBoost tuned** | **~6.07** | **~7.78** | **Com log + tuning avançado** |

#### 🔑 Insights Principais:
O CatBoost com transformação logarítmica no target entregou o melhor equilíbrio entre erro e estabilidade.

**Principais variáveis explicativas:**
- Departamento do funcionário
- Motivo da viagem
- Tipo de gasto predominante
- Destino da viagem
- Cargo do funcionário
- Custo de transporte
- Duração da viagem (`data_volta` - `data_ida`)

## 📊 Funcionalidades

#### ETL (Extract, Transform, Load)
- Geração de dados realistas com Python Faker para todas as tabelas.
- Transformação e limpeza de dados.
- Carga automatizada para PostgreSQL.
- Consolidação de dados de múltiplas tabelas.

#### Análise Exploratória (EDA)
- Estatísticas descritivas dos gastos totais por viagem.
- Identificação de padrões e outliers.
- Visualizações de tendências temporais.
- Análise de gastos por departamento/categoria/destino.
- Correlação entre tipo de transporte e gastos totais.

#### Relatórios Avançados
- Total gasto por funcionário/mês (combinando `gastos` + `transportes`).
- Média departamental de gastos.
- Média móvel de 3 meses.
- Flag indicando se o gasto está acima da média do departamento.
- Ranking de gastos por departamento.

#### Modelo Preditivo de Machine Learning
- Previsão de gastos futuros em viagens corporativas.
- Identificação de padrões anômalos.
- Classificação de viagens por categoria de custo.
- Análise de fatores que mais impactam os gastos.

## 🔍 Exemplos de Consultas SQL

#### Relatório de Gastos Consolidados por Viagem
```sql
SELECT 
    v.id_viagem,
    f.nome as funcionario,
    f.departamento,
    v.destino,
    v.motivo,
    v.data_ida,
    v.data_volta,
    (v.data_volta - v.data_ida) as duracao_dias,
    t.tipo_transporte,
    t.custo as custo_transporte,
    SUM(g.valor) as total_gastos,
    (t.custo + SUM(g.valor)) as custo_total_viagem
FROM viagens v
JOIN funcionarios f ON v.id_funcionario = f.id_funcionario
JOIN transportes t ON v.id_viagem = t.id_viagem
JOIN gastos g ON v.id_viagem = g.id_viagem
GROUP BY v.id_viagem, f.nome, f.departamento, v.destino, v.motivo, 
         v.data_ida, v.data_volta, t.tipo_transporte, t.custo
ORDER BY custo_total_viagem DESC;
```

#### Gastos Mensais por Departamento
```sql
SELECT 
    f.departamento,
    DATE_TRUNC('month', v.data_ida) as mes,
    COUNT(v.id_viagem) as quantidade_viagens,
    SUM(t.custo + g.total_gastos) as total_gastos_mes
FROM viagens v
JOIN funcionarios f ON v.id_funcionario = f.id_funcionario
JOIN transportes t ON v.id_viagem = t.id_viagem
JOIN (
    SELECT id_viagem, SUM(valor) as total_gastos
    FROM gastos
    GROUP BY id_viagem
) g ON v.id_viagem = g.id_viagem
GROUP BY f.departamento, DATE_TRUNC('month', v.data_ida)
ORDER BY mes, total_gastos_mes DESC;
```

## 🎯 Próximas Etapas
- [ ] Avaliar outros modelos (LightGBM, Redes Neurais)
- [ ] Deploy com Streamlit para prever gastos de novas viagens
- [ ] Dashboard em Power BI integrando previsões
- [ ] Sistema de alertas para gastos anômalos
- [ ] Integração com API de preços de passagens e hospedagens
- [ ] Desenvolvimento de API REST para consultas preditivas

## 📜 Licença
Este projeto está sob a licença MIT. Sinta-se à vontade para usar, modificar e compartilhar 🚀

## 👥 Autor
**Marcos Ramos (Marcão Delas)**
<br>
📍 Salvador - BA
<br>
🔗 [LinkedIn](https://www.linkedin.com/in/marcosorreia/) | [Portfólio](https://sites.google.com/view/marcoscorreia/projetos)

## 📞 Contato
Para dúvidas ou mais informações, consulte a documentação específica de cada módulo ou entre em contato através do LinkedIn.
```

**Dica:** No GitHub, use a aba **"Preview"** para visualizar como o arquivo ficará antes de salvar ("Commit changes"). Assim, você pode confirmar se os ícones e toda a formatação estão corretos.

---
**Sugestões de próximos passos:**

*   Se ainda não funcionar, posso te ajudar a depurar o problema. Você poderia me mandar um print de como está aparecendo?
*   Posso te ajudar a criar um arquivo `.gitignore` para evitar que arquivos desnecessários (como os de cache do Python) sejam enviados ao seu repositório.
*   Podemos começar a trabalhar em uma das "Próximas Etapas" que você listou, como o deploy com Streamlit.
