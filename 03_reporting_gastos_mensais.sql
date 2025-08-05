-- 03_reporting_gastos_mensais.sql
-- Query "master" com CTEs:
-- - total gasto por funcionário por mês (últimos 12 meses)
-- - média departamental por mês
-- - média móvel 3 meses
-- - flag acima_da_media e rank no departamento

SET search_path TO controle_viagens_schema, public;

WITH gastos_mensais AS (
    SELECT
        f.id_funcionario,
        f.nome,
        f.departamento,
        date_trunc('month', g.data_gasto)::date AS mes,
        SUM(g.valor) AS total_gasto
    FROM controle_viagens_schema.funcionarios f
    JOIN controle_viagens_schema.viagens v ON f.id_funcionario = v.id_funcionario
    JOIN controle_viagens_schema.gastos g ON v.id_viagem = g.id_viagem
    WHERE g.data_gasto >= date_trunc('month', current_date) - INTERVAL '11 months'
    GROUP BY f.id_funcionario, f.nome, f.departamento, mes
),
media_departamento AS (
    SELECT
        departamento,
        mes,
        ROUND(AVG(total_gasto)::numeric, 2) AS media_dept
    FROM gastos_mensais
    GROUP BY departamento, mes
),
gastos_com_flags AS (
    SELECT
        gm.*,
        md.media_dept,
        CASE WHEN gm.total_gasto > md.media_dept THEN true ELSE false END AS acima_da_media,
        RANK() OVER (PARTITION BY gm.departamento, gm.mes ORDER BY gm.total_gasto DESC) AS rank_departamento,
        AVG(gm.total_gasto) OVER (
            PARTITION BY gm.id_funcionario 
            ORDER BY gm.mes 
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS media_movel_3_meses
    FROM gastos_mensais gm
    JOIN media_departamento md ON gm.departamento = md.departamento AND gm.mes = md.mes
)
SELECT
    id_funcionario,
    nome,
    departamento,
    mes,
    ROUND(total_gasto::numeric, 2) AS total_gasto,
    media_dept,
    ROUND(media_movel_3_meses::numeric, 2) AS media_movel_3_meses,
    acima_da_media,
    rank_departamento
FROM gastos_com_flags
ORDER BY mes DESC, rank_departamento
LIMIT 100;
