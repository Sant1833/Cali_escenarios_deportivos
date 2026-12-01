-- ============================================================================
-- Analytical SQL Queries: Sports Facility Coverage in Santiago de Cali
-- Author: Santiago Andrés García Sánchez
-- Compatible with: MySQL 8.0+ / PostgreSQL / SQLite
-- ============================================================================

-- 1. Coverage Rate per 10,000 Inhabitants, Ranking, and Deficit Classification
WITH base_cobertura AS (
    SELECT
        territorio_id,
        nombre_territorio,
        tipo_zona, -- 'Comuna' o 'Corregimiento'
        poblacion_total,
        COUNT(escenario_id) AS total_escenarios,
        ROUND((COUNT(escenario_id) * 10000.0) / NULLIF(poblacion_total, 0), 2) AS tasa_por_10k_hab
    FROM escenarios_cali_limpio
    GROUP BY territorio_id, nombre_territorio, tipo_zona, poblacion_total
),
metricas_ciudad AS (
    SELECT
        AVG(tasa_por_10k_hab) AS promedio_ciudad
    FROM base_cobertura
)
SELECT
    b.nombre_territorio,
    b.tipo_zona,
    b.poblacion_total,
    b.total_escenarios,
    b.tasa_por_10k_hab,
    ROUND(m.promedio_ciudad, 2) AS promedio_ciudad,
    ROUND(b.tasa_por_10k_hab - m.promedio_ciudad, 2) AS brecha_vs_promedio,
    RANK() OVER (PARTITION BY b.tipo_zona ORDER BY b.tasa_por_10k_hab DESC) AS ranking_zona,
    CASE
        WHEN b.tasa_por_10k_hab < (m.promedio_ciudad * 0.6) THEN 'Déficit Crítico'
        WHEN b.tasa_por_10k_hab BETWEEN (m.promedio_ciudad * 0.6) AND m.promedio_ciudad THEN 'Cobertura Media'
        ELSE 'Cobertura Óptima'
    END AS estado_cobertura
FROM base_cobertura b
CROSS JOIN metricas_ciudad m
ORDER BY b.tipo_zona, b.tasa_por_10k_hab ASC;

-- 2. Infrastructure Mix by Facility Type and Share of Total
SELECT
    tipo_escenario,
    COUNT(*) AS cantidad,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS porcentaje_total
FROM escenarios_cali_limpio
GROUP BY tipo_escenario
ORDER BY cantidad DESC;

-- 3. Top 5 Most Underserved High-Population Comunas (Priority Investment Targets)
SELECT
    nombre_territorio,
    poblacion_total,
    COUNT(escenario_id) AS total_escenarios,
    ROUND((COUNT(escenario_id) * 10000.0) / poblacion_total, 2) AS tasa_por_10k_hab
FROM escenarios_cali_limpio
WHERE tipo_zona = 'Comuna'
  AND poblacion_total >= 80000
GROUP BY nombre_territorio, poblacion_total
ORDER BY tasa_por_10k_hab ASC
LIMIT 5;
