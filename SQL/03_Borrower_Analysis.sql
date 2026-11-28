--Understand borrower characteristics
--05  Do loans with lower credit scores have higher default rates?
CREATE OR ALTER VIEW credit_score_group_status as
SELECT 
	CASE
		WHEN Credit_Score < 600 THEN 'Below 600'
		WHEN Credit_Score BETWEEN 600 AND 699 THEN '600-699'
		WHEN Credit_Score BETWEEN 700 AND 799 THEN '700-799'
		ELSE '800 or above'
	END AS credit_score_group,
	COUNT(ID) AS loan_count,
	SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
	CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2)) AS default_rate
 FROM LoanDefault
 GROUP BY
	CASE
		WHEN Credit_Score < 600 THEN 'Below 600'
		WHEN Credit_Score BETWEEN 600 AND 699 THEN '600-699'
		WHEN Credit_Score BETWEEN 700 AND 799 THEN '700-799'
		ELSE '800 or above'
	END;

GO

SELECT * FROM credit_score_group_status
ORDER BY credit_score_group;

SELECT 
    *,
    RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM credit_score_group_status;

/* FINDING:
Default rates across the four credit score groups are relatively similar, ranging from 24.29% to 25.17%.
The 800 or above group has the highest observed rate.
Credit score alone does not show a strong distinction in observed default rates in this dataset. */


--06  Does default rate differ across monthly income groups?
CREATE OR ALTER VIEW default_rate_across_income_groups as 
SELECT 
	CASE
		WHEN income IS NULL THEN 'Not recorded'
		WHEN income < 4000 THEN 'Below $4000'
		WHEN income < 6000 THEN '$4000-$6000'
		WHEN income <= 9000 THEN '$6000-$9000'
		ELSE 'Above $9000'
	END AS monthly_income_group,
	COUNT(ID) AS total_loan_count,
	SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
	CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2)) AS default_rate
FROM LoanDefault
GROUP BY
	CASE
		WHEN income IS NULL THEN 'Not recorded'
		WHEN income < 4000 THEN 'Below $4000'
		WHEN income < 6000 THEN '$4000-$6000'
		WHEN income <= 9000 THEN '$6000-$9000'
		ELSE 'Above $9000'
	END;

GO

SELECT 
    *,
    RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM default_rate_across_income_groups;
 

/* FINDING:
The below $4,000 income group has the highest observed default rate among recorded income groups at 34.58%.
The rate declines across the higher income categories.
Lower monthly income appears associated with higher observed default rates in this portfolio. */


--07  Do borrowers with higher debt-to-income ratios show different default rates?
CREATE OR ALTER VIEW dtir_default_analysis as
SELECT
	CASE
		WHEN dtir IS NULL THEN 'Not recorded'
		WHEN dtir < 30 THEN 'Below 30'
		WHEN dtir < 40 THEN '30-40'
		WHEN dtir <= 50 THEN '40-50'
		ELSE 'Above 50'
	END AS debt_to_income_ratio_group,
	COUNT(ID) AS total_loan_count,
	SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
	CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2)) AS default_rate
FROM LoanDefault
GROUP BY
	CASE
		WHEN dtir IS NULL THEN 'Not recorded'
		WHEN dtir < 30 THEN 'Below 30'
		WHEN dtir < 40 THEN '30-40'
		WHEN dtir <= 50 THEN '40-50'
		ELSE 'Above 50'
	END;

GO

SELECT 
    *,
    RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM dtir_default_analysis;


/* FINDING:
Borrowers with a DTIR above 50 have an observed default rate of 42.74%, higher than the other recorded DTI groups.
The Not recorded group also has a high rate of 67.62%.
The unusually high rate among records with missing DTIr should be treated as a data-quality concern. */


--08  Do loans with higher loan-to-value ratios show different default rates?
CREATE OR ALTER VIEW ltv_default_analysis AS
SELECT 
    CASE
		WHEN LTV IS NULL THEN 'Not recorded'
        WHEN LTV <= 60 THEN '60 or below'
        WHEN LTV > 60 AND LTV <= 80 THEN 'above 60 to 80'
        WHEN LTV > 80 AND LTV <= 90 THEN 'above 80 to 90'
		ELSE 'above 90'
    END AS loan_to_value_ratio_group,
    COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY 
    CASE 
        WHEN LTV IS NULL THEN 'Not recorded'
        WHEN LTV <= 60 THEN '60 or below'
        WHEN LTV > 60 AND LTV <= 80 THEN 'above 60 to 80'
        WHEN LTV > 80 AND LTV <= 90 THEN 'above 80 to 90'
		ELSE 'above 90'
    END;

GO

SELECT 
    *,
    RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM ltv_default_analysis;


/* FINDING:
Loans with an LTV above 90 show a default rate of 22.96%. The Not recorded group has a rate of 99.99%, with
15,096 defaults among 15,098 records.
The exceptionally high default rate among records missing LTV requires data validation before drawing
any borrower-risk conclusion. */



--09  Does default rate vary across the age groups in the dataset?
CREATE OR ALTER VIEW age_default_analysis AS
SELECT 
	ISNULL(age, 'Not recorded') AS customer_age_group,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY age;

GO

SELECT 
    *,
    RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM age_default_analysis;


/* FINDING:
The above 74 age group has an observed default rate of 30.01%, followed by the below 25 group at 28.95%.
The Not recorded group shows 100%, but contains only 200 records, These deserve further investigation, 
but the small size of some groups could be considered. */ 



--10  What does the gender breakdown show?
WITH gender_wise_loan_analysis AS(
SELECT 
	ISNULL(Gender, 'Not recorded') AS gender_group,
	COUNT(*) AS loan_count,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS default_count,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_rate
FROM LoanDefault
GROUP BY Gender
)
SELECT 
	*,
	RANK() OVER(ORDER BY default_rate DESC) AS rank_of_default_rate
FROM gender_wise_loan_analysis;