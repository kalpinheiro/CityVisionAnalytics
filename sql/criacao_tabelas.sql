-- Agência
CREATE TABLE dim_agency(
	agency_key INT IDENTITY(1,1) PRIMARY KEY,
	agency VARCHAR(100) NOT NULL UNIQUE,
	agency_name VARCHAR(100) NOT NULL
);

INSERT INTO dim_agency(agency, agency_name)
SELECT DISTINCT agency, agency_name
FROM stg_nyc311;

SELECT *
FROM dim_agency;

-- Problemas
CREATE TABLE dim_complaint(
	complaint_key INT IDENTITY(1,1) PRIMARY KEY,
	complaint_type VARCHAR(100) NOT NULL,
	descriptor VARCHAR(100) NULL,
	location_type VARCHAR(100) NULL,
	CONSTRAINT UQ_dim_complaint
		UNIQUE (complaint_type, descriptor, location_type)
	);

INSERT INTO dim_complaint(complaint_type, descriptor, location_type)
SELECT DISTINCT complaint_type, descriptor, location_type
FROM stg_nyc311;

SELECT * 
FROM dim_complaint

-- Localização
CREATE TABLE dim_location(
	location_key INT IDENTITY(1,1) PRIMARY KEY,
	borough VARCHAR(100) NOT NULL, 
	city VARCHAR(100) NULL, 
	community_board VARCHAR(100) NOT NULL,
	CONSTRAINT UQ_dim_location
		UNIQUE (borough, city, community_board)
	);

INSERT INTO dim_location(borough, city, community_board)
SELECT DISTINCT borough, city, community_board
FROM stg_nyc311;

SELECT * 
FROM dim_location
ORDER BY location_key;

-- Fato
CREATE TABLE fact_service_request(
	unique_key BIGINT PRIMARY KEY,
	created_date DATETIME2 NOT NULL,
	closed_date DATETIME2 NULL,
	status VARCHAR(100) NOT NULL,
	resolution_time_seconds INT NULL,

	agency_key INT NOT NULL,
	complaint_key INT NOT NULL,
	location_key INT NOT NULL,

	CONSTRAINT FK_fact_agency
		FOREIGN KEY (agency_key)
		REFERENCES dim_agency (agency_key),

	CONSTRAINT FK_fact_complaint
		FOREIGN KEY (complaint_key)
		REFERENCES dim_complaint (complaint_key),

	CONSTRAINT FK_fact_location
		FOREIGN KEY (location_key)
		REFERENCES dim_location (location_key)
	);

SELECT COUNT(*) AS sem_agencia
FROM dbo.stg_nyc311 s
LEFT JOIN dbo.dim_agency d
ON s.agency = d.agency
WHERE d.agency_key IS NULL;

SELECT COUNT(*) AS sem_complaint
FROM dbo.stg_nyc311 s
LEFT JOIN dbo.dim_complaint d
    ON s.complaint_type = d.complaint_type
    AND (
        s.descriptor = d.descriptor
        OR (s.descriptor IS NULL AND d.descriptor IS NULL)
    )
    AND (
        s.location_type = d.location_type
        OR (s.location_type IS NULL AND d.location_type IS NULL)
    )
WHERE d.complaint_key IS NULL;

SELECT COUNT(*) AS sem_location
FROM dbo.stg_nyc311 s
LEFT JOIN dbo.dim_location d
    ON s.borough = d.borough
    AND (
        s.city = d.city
        OR (s.city IS NULL AND d.city IS NULL)
    )
    AND s.community_board = d.community_board
WHERE d.location_key IS NULL;

INSERT INTO fact_service_request(
	unique_key,
	created_date,
	closed_date,
	status,
	resolution_time_seconds,
	agency_key,
	complaint_key,
	location_key
)
SELECT 
	s.unique_key,
	s.created_date,
	s.closed_date,
	s.status,
	s.resolution_time_seconds,
	a.agency_key,
	c.complaint_key,
	l.location_key
FROM stg_nyc311 AS s
INNER JOIN dim_agency AS a 
	ON s.agency = a.agency
INNER JOIN dim_complaint AS c 
	ON s.complaint_type = c.complaint_type
	AND (
		s.descriptor = c.descriptor
		OR (s.descriptor IS NULL AND c.descriptor IS NULL)
	)
	AND (
		s.location_type = c.location_type
		OR (s.location_type IS NULL AND c.location_type IS NULL)
	)
INNER JOIN dim_location AS l
	ON s.borough = l.borough
	AND (
		s.city = l.city
		OR (s.city IS NULL AND l.city IS NULL)
	)
	AND s.community_board = l.community_board;


-- unique keys duplicadas
SELECT COUNT(*) AS qtd
FROM fact_service_request
GROUP BY unique_key
HAVING COUNT(*) > 1;

-- unique keys NULL
SELECT COUNT(*)
FROM fact_service_request
WHERE unique_key IS NULL;

-- Toda agency_key da fato deve existir na dim_agency.
SELECT COUNT(*) AS QTD
FROM fact_service_request AS F
LEFT JOIN dim_agency AS A
	ON F.agency_key = A.agency_key
	WHERE A.agency_key is NULL;

-- Toda complaint_key deve existir na dim_complaint.
SELECT COUNT(*) AS QTD
FROM fact_service_request AS F
LEFT JOIN dim_complaint AS C
	ON F.complaint_key = C.complaint_key
	WHERE C.complaint_key is NULL;

-- Toda location_key deve existir na dim_location.
SELECT COUNT(*) AS QTD
FROM fact_service_request AS F
LEFT JOIN dim_location AS L
	ON F.location_key = L.location_key
	WHERE L.location_key IS NULL;

-- created_date não pode ser NULL.
SELECT COUNT(*) AS QTD_NULL
FROM fact_service_request
WHERE created_date IS NULL;

-- closed_date pode ser NULL.
SELECT COUNT(*) AS QTD_NULL
FROM fact_service_request
WHERE closed_date IS NULL;

-- resolution_time_seconds pode ser NULL, mas não pode ser negativo.
SELECT COUNT(*)
FROM fact_service_request
WHERE resolution_time_seconds < 0





