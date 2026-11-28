--Check data quality
--20  Are missing values concentrated among defaulted or non-defaulted loans?
CREATE OR ALTER VIEW status_available_missing_analysis AS
SELECT
    'rate_of_interest' AS column_name,
    CASE WHEN rate_of_interest IS NULL THEN 'Missing' ELSE 'Available' END AS value_status,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) AS defaulted_loans,
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2)) AS default_rate
FROM LoanDefault
GROUP BY
    CASE WHEN rate_of_interest IS NULL THEN 'Missing' ELSE 'Available' END
UNION ALL
SELECT
    'Interest_rate_spread',
    CASE WHEN Interest_rate_spread IS NULL THEN 'Missing' ELSE 'Available' END,
    COUNT(*),
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END),
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2))
FROM LoanDefault
GROUP BY
    CASE WHEN Interest_rate_spread IS NULL THEN 'Missing' ELSE 'Available' END
UNION ALL
SELECT
    'Upfront_charges',
    CASE WHEN Upfront_charges IS NULL THEN 'Missing' ELSE 'Available' END,
    COUNT(*),
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END),
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2))
FROM LoanDefault
GROUP BY
    CASE WHEN Upfront_charges IS NULL THEN 'Missing' ELSE 'Available' END
UNION ALL
SELECT
    'income',
    CASE WHEN income IS NULL THEN 'Missing' ELSE 'Available' END,
    COUNT(*),
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END),
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2))
FROM LoanDefault
GROUP BY
    CASE WHEN income IS NULL THEN 'Missing' ELSE 'Available' END
UNION ALL
SELECT
    'property_value',
    CASE WHEN property_value IS NULL THEN 'Missing' ELSE 'Available' END,
    COUNT(*),
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END),
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2))
FROM LoanDefault
GROUP BY
    CASE WHEN property_value IS NULL THEN 'Missing' ELSE 'Available' END
UNION ALL
SELECT
    'LTV',
    CASE WHEN LTV IS NULL THEN 'Missing' ELSE 'Available' END,
    COUNT(*),
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END),
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2))
FROM LoanDefault
GROUP BY
    CASE WHEN LTV IS NULL THEN 'Missing' ELSE 'Available' END
UNION ALL
SELECT
    'dtir',
    CASE WHEN dtir IS NULL
         THEN 'Missing' ELSE 'Available' END,
    COUNT(*),
    SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END),
    CAST(100.0 * SUM(CASE WHEN Status = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(6,2))
FROM LoanDefault
GROUP BY
    CASE WHEN dtir IS NULL THEN 'Missing' ELSE 'Available' END

GO

SELECT *
FROM status_available_missing_analysis
ORDER BY column_name, value_status;

/* FINDING:
The comparison shows that missing values are associated with very high observed default rates in several important columns.
36,439 records with missing rate_of_interest and all 36,639 records with missing Interest_rate_spread are recorded as defaults under the project's working Status mapping.

The missing Upfront Charges group has a default rate of 92.04%.

Missing LTV and Property Value groups also show default rates of approximately 99.99%. In contrast, the missing income group
has a lower default rate of 13.54%, compared with 25.37% for records with available income.

INTERPRETATION:
Missing information does not show the same pattern across all columns. The unusually high default rates among records missing
interest rate, interest rate spread, LTV and property value should be investigated before using these fields for business
decisions. The results may indicate a data-recording issue. We cannot conclude that missing information
caused the defaults. */


--21  Are there unusual or potentially incorrect values in the important numeric columns?
CREATE OR ALTER VIEW data_credibility_check AS
SELECT 
    'loan_amount' AS column_name,
    MIN(loan_amount) AS minimum_amount,
    MAX(loan_amount) AS maximum_amount,
    ROUND(AVG(loan_amount), 2) AS average_amount
FROM LoanDefault
UNION ALL
SELECT 
    'income',
    MIN(income),
    MAX(income),
    ROUND(AVG(income), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'rate_of_interest',
    MIN(rate_of_interest),
    MAX(rate_of_interest),
    ROUND(AVG(rate_of_interest), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'property_value',
    MIN(property_value),
    MAX(property_value),
    ROUND(AVG(property_value), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'Credit_Score',
    MIN(Credit_Score),
    MAX(Credit_Score),
    ROUND(AVG(Credit_Score), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'LTV',
    MIN(LTV),
    MAX(LTV),
    ROUND(AVG(LTV), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'dtir',
    MIN(dtir),
    MAX(dtir),
    ROUND(AVG(dtir), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'term',
    MIN(term),
    MAX(term),
    ROUND(AVG(term), 2)
FROM LoanDefault
UNION ALL
SELECT 
    'Upfront_charges',
    MIN(Upfront_charges),
    MAX(Upfront_charges),
    ROUND(AVG(Upfront_charges), 2)
FROM LoanDefault;

GO

SELECT * FROM data_credibility_check;

/* FINDING:
The numerical profiling shows some unusually high values in the dataset. 
LTV has a maximum recorded value of 7,831.25, which is particularly unusual and requires further investigation.
The maximum loan amount is $3,576,500, while the maximum property value is $16,508,000. 
Income also ranges from 0 to $578,580, and upfront charges reach $60,000.
Credit scores range from 500 to 900, while loan terms range from 96 to 360 months. 

INTERPRETATION:
The extreme values in LTV, income, loan amount, property value and upfront charges should be checked further to determine
whether they are genuine observations or possible data errors.
*/