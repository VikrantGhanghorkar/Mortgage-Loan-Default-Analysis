--Understand loan and property characteristics
--11  Which loan-purpose codes are most common, and which have the highest default rates?
CREATE OR ALTER VIEW loan_purpose_codes_analysis AS
SELECT
	ISNULL(loan_purpose, 'Not recorded') AS loan_purpose_codes,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY loan_purpose;

GO

SELECT 
	*,
	RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM loan_purpose_codes_analysis;

/* FINDING:
Loan purpose code P2 has the highest observed default rate at 33.08%, compared with 22.97% to 25.88% for
the other purpose codes.*/


--12  Do default rates differ across loan types and credit-worthiness codes?
SELECT
	loan_type AS loan_type_codes,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY loan_type;

SELECT
	Credit_Worthiness AS credit_worthiness_codes,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY Credit_Worthiness;

--13  Do property use, construction type or number of units show different default rates?
SELECT 
	occupancy_type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY occupancy_type;

SELECT 
	construction_type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY construction_type;

SELECT
	total_units,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY total_units
ORDER BY default_rate DESC;


SELECT 
	occupancy_type,
	construction_type,
	total_units,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	occupancy_type,
	construction_type,
	total_units
ORDER BY default_rate DESC;



--14  Do loan-limit category and security type show different default rates?
SELECT 
	loan_limit,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	loan_limit;

SELECT
	Security_Type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	Security_Type;

SELECT 
	loan_limit,
	Security_Type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	loan_limit,
	Security_Type;


--15  Do special loan features show different default rates?
SELECT 
	ISNULL(Neg_ammortization, 'Not recorded') AS Neg_ammortization,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	Neg_ammortization;

SELECT
	interest_only,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	interest_only;

SELECT
	lump_sum_payment,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	lump_sum_payment;

SELECT 
	ISNULL(Neg_ammortization, 'Not recorded') AS Neg_ammortization,
	interest_only,
	lump_sum_payment,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	Neg_ammortization,
	interest_only,
	lump_sum_payment;


--16  Does the credit reporting source relate to different observed default rates?
SELECT 
	credit_type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	credit_type;

SELECT 
	co_applicant_credit_type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	co_applicant_credit_type;


SELECT 
	credit_type,
	co_applicant_credit_type,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY
	credit_type,
	co_applicant_credit_type;
