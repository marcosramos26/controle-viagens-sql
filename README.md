# 📊 Controle de Viagens Corporativas

Este projeto simula um **sistema de controle de viagens corporativas**, utilizando **PostgreSQL** para modelagem, consultas e relatórios, e **Python + Faker** para gerar dados fictícios realistas em grande volume.

O objetivo é demonstrar:
- Modelagem de banco de dados relacional
- Criação de queries SQL avançadas (CTEs, funções de janela, agregações)
- Integração Python → PostgreSQL
- Simulação de cenários corporativos próximos à realidade

**Tecnologias utilizadas:**
- PostgreSQL
- Python 3
- Biblioteca Faker
- pgAdmin4

---

## 📂 Arquivos do projeto

- **01_create_schema_and_tables.sql** → Cria o *schema* e as tabelas:
  - `funcionarios`
  - `viagens`
  - `gastos`
  Inclui as chaves primárias e estrangeiras para garantir integridade referencial.

- **02_insert_sample_data.sql** → Insere um conjunto pequeno de dados fictícios para testes rápidos.

- **03_reporting_gastos_mensais.sql** → Gera um relatório avançado usando CTEs:
  - Total gasto por funcionário/mês
  - Média departamental
  - Média móvel de 3 meses
  - Flag indicando se o gasto está acima da média
  - Ranking no departamento

- **gerar_dados_faker.py** → Script Python que:
  - Gera até centenas de milhares de registros fictícios com dados próximos à realidade
  - Conecta diretamente ao PostgreSQL
  - Insere os dados nas tabelas já criadas

---

## 🚀 Guia de uso

1️⃣ **Configurar banco no PostgreSQL**  
   - Criar um banco de dados chamado `controle_viagens`  
   - Abrir o **pgAdmin4** e conectar ao banco

2️⃣ **Criar estrutura das tabelas**  
   - Executar o arquivo **01_create_schema_and_tables.sql**

3️⃣ **Popular o banco de dados**  
   - Para testes rápidos, execute **02_insert_sample_data.sql**  
   - Para dados massivos:
     1. Abra **gerar_dados_faker.py**
     2. Ajuste `dbname`, `user`, `password`, `host` e `port` com suas credenciais
     3. Rode no terminal:
        ```bash
        python gerar_dados_faker.py
        ```

4️⃣ **Gerar relatórios**  
   - Execute **03_reporting_gastos_mensais.sql** para obter o relatório completo

---

📌 **Dica:** Para cargas muito grandes, você pode adaptar o script Python para gerar um `.csv` e depois usar:
```sql
COPY nome_tabela FROM 'caminho_arquivo.csv' DELIMITER ',' CSV HEADER;
