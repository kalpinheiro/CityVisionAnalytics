-- Agência
SELECT agency, agency_name, COUNT(*) AS quantidade
FROM stg_nyc311
GROUP BY agency, agency_name
ORDER BY quantidade DESC;

-- Reclamações
SELECT
    COUNT(DISTINCT complaint_type) AS tipos_reclamacao,
    COUNT(DISTINCT descriptor) AS descritores,
    COUNT(DISTINCT location_type) AS tipos_localizacao
FROM stg_nyc311;

-- Localização
SELECT 
    COUNT(DISTINCT borough) AS boroughs,
    COUNT(DISTINCT city) AS cidades,
    COUNT(DISTINCT community_board) AS community_boards
FROM stg_nyc311;

-- Datas 
SELECT 
    MIN(created_date) AS primeira_criacao,
    MAX(created_date) AS ultima_criacao,
    MIN(closed_date) AS primeiro_fechamento,
    MAX(closed_date) AS ultimo_fechamento
FROM stg_nyc311

-- Registros com fechamento para depois de Junho
SELECT COUNT(*) AS fechamentos_futuros
FROM dbo.stg_nyc311
WHERE closed_date > '2026-06-30 23:59:53';

-- Status desses registros com fechamento após Junho
SELECT
    status,
    COUNT(*) AS quantidade
FROM dbo.stg_nyc311
WHERE closed_date > '2026-06-30 23:59:53'
GROUP BY status
ORDER BY quantidade DESC;

SELECT
    unique_key,
    created_date,
    closed_date,
    status,
    agency,
    complaint_type,
    descriptor,
    resolution_time_seconds
FROM dbo.stg_nyc311
WHERE closed_date > GETDATE();

-- Deletando registros onde o fechamento passou de Junho
DELETE FROM dbo.stg_nyc311
WHERE closed_date > '2026-06-30 23:59:59';

SELECT
    COUNT(*) AS total_registros,
    MAX(closed_date) AS ultima_data_fechamento
FROM dbo.stg_nyc311;

SELECT TOP 5 *
FROM stg_nyc311