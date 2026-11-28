--Geography and application details
--17  Which regions have the highest and lowest observed default rates?
WITH RegionDefaults as (
	SELECT 
	Region,
	COUNT(*) AS loan_count,
	SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
	CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY Region
)
SELECT 
	Region,
	loan_count,
	default_count,
	default_rate,
	RANK() OVER(ORDER BY default_rate DESC) AS default_rank
FROM RegionDefaults;

/* FINDING:
North-East has the highest observed regional default rate at 30.45%, while North has the lowest at 22.51%.
The North-East result should be interpreted cautiously because it contains substantially fewer loans than
the other regions. */


--19  Do open-credit and business/commercial classifications show different default rates?
SELECT 
	open_credit,
	COUNT(*) AS loan_count,
	SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,		
	CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY open_credit;

SELECT 
	business_or_commercial,
	COUNT(*) AS loan_count,
	SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,		
	CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY business_or_commercial;