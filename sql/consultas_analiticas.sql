-- Análise de volume por tipo de reclamação
SELECT TOP 10 D.complaint_type, COUNT(F.unique_key) AS QTD
FROM fact_service_request F
INNER JOIN dim_complaint D
	On F.complaint_key = D.complaint_key
GROUP BY D.complaint_type
ORDER BY QTD DESC

-- Quais agências concentram a maior quantidade de chamados?
SELECT TOP 10 D.agency AS Agência, COUNT(F.unique_key) QTD
FROM fact_service_request F
INNER JOIN dim_agency D
	ON F.agency_key = D.agency_key
GROUP BY D.agency
ORDER BY QTD DESC

-- Tempo médio de resolução por tipo de reclamação
SELECT C.complaint_type,
	AVG(F.resolution_time_seconds / 86400.0) AS MEDIA_DIAS,
    COUNT(F.unique_key) AS QTD_SOLICITACOES
FROM fact_service_request F
INNER JOIN dim_complaint C
    ON F.complaint_key = C.complaint_key
WHERE F.resolution_time_seconds IS NOT NULL
GROUP BY C.complaint_type
HAVING COUNT(F.unique_key) >= 1000
ORDER BY MEDIA_DIAS DESC;

-- Volume de solicitações por região
SELECT L.borough, COUNT(F.unique_key) AS QTD
FROM fact_service_request F
INNER JOIN dim_location L
    ON F.location_key = L.location_key
WHERE L.borough IS NOT NULL
    AND L.borough <> 'Unspecified'
GROUP BY L.borough
ORDER BY QTD DESC;

-- Evolução mensal das solicitações
SELECT MONTH(created_date) AS Mes, COUNT(unique_key) AS QTD
FROM fact_service_request
GROUP BY MONTH(created_date)
ORDER BY MES ASC;




