/*
    Source-to-cleaned header mapping:
      dtir1 -> dtir
      co-applicant_credit_type -> co_applicant_credit_type
    This script profiles the cleaned dbo.LoanDefault table. Keep the original
    source headers in dbo.LoanDefault_Raw.
*/

--Data Quality Review
/*   Q-01  How much information is missing from each of the 34 columns?
   CALCULATE  For every column in dbo.LoanDefault, calculate the total record count, 
   non-NULL count, NULL count and missing-value percentage. Produce one result row 
   per column and sort from the highest missing percentage to the lowest.   */


SELECT 
    'ID' AS column_name,
    COUNT(*) AS total_record_count,
    COUNT(ID) AS non_null_count,
    COUNT(*) - COUNT(ID) AS null_count,
    CAST(100.0 * (COUNT(*) - COUNT(ID)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM dbo.LoanDefault
UNION ALL
SELECT 'year', COUNT(*), COUNT(year), COUNT(*) - COUNT(year), 
       CAST(100.0 * (COUNT(*) - COUNT(year)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'loan_limit', COUNT(*), COUNT(loan_limit), COUNT(*) - COUNT(loan_limit), 
       CAST(100.0 * (COUNT(*) - COUNT(loan_limit)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Gender', COUNT(*), COUNT(Gender), COUNT(*) - COUNT(Gender), 
       CAST(100.0 * (COUNT(*) - COUNT(Gender)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'approv_in_adv', COUNT(*), COUNT(approv_in_adv), COUNT(*) - COUNT(approv_in_adv), 
       CAST(100.0 * (COUNT(*) - COUNT(approv_in_adv)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'loan_type', COUNT(*), COUNT(loan_type), COUNT(*) - COUNT(loan_type), 
       CAST(100.0 * (COUNT(*) - COUNT(loan_type)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'loan_purpose', COUNT(*), COUNT(loan_purpose), COUNT(*) - COUNT(loan_purpose), 
       CAST(100.0 * (COUNT(*) - COUNT(loan_purpose)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Credit_Worthiness', COUNT(*), COUNT(Credit_Worthiness), COUNT(*) - COUNT(Credit_Worthiness), 
       CAST(100.0 * (COUNT(*) - COUNT(Credit_Worthiness)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'open_credit', COUNT(*), COUNT(open_credit), COUNT(*) - COUNT(open_credit), 
       CAST(100.0 * (COUNT(*) - COUNT(open_credit)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'business_or_commercial', COUNT(*), COUNT(business_or_commercial), COUNT(*) - COUNT(business_or_commercial), 
       CAST(100.0 * (COUNT(*) - COUNT(business_or_commercial)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'loan_amount', COUNT(*), COUNT(loan_amount), COUNT(*) - COUNT(loan_amount), 
       CAST(100.0 * (COUNT(*) - COUNT(loan_amount)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'rate_of_interest', COUNT(*), COUNT(rate_of_interest), COUNT(*) - COUNT(rate_of_interest), 
       CAST(100.0 * (COUNT(*) - COUNT(rate_of_interest)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Interest_rate_spread', COUNT(*), COUNT(Interest_rate_spread), COUNT(*) - COUNT(Interest_rate_spread), 
       CAST(100.0 * (COUNT(*) - COUNT(Interest_rate_spread)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Upfront_charges', COUNT(*), COUNT(Upfront_charges), COUNT(*) - COUNT(Upfront_charges), 
       CAST(100.0 * (COUNT(*) - COUNT(Upfront_charges)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'term', COUNT(*), COUNT(term), COUNT(*) - COUNT(term), 
       CAST(100.0 * (COUNT(*) - COUNT(term)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Neg_ammortization', COUNT(*), COUNT(Neg_ammortization), COUNT(*) - COUNT(Neg_ammortization), 
       CAST(100.0 * (COUNT(*) - COUNT(Neg_ammortization)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'interest_only', COUNT(*), COUNT(interest_only), COUNT(*) - COUNT(interest_only), 
       CAST(100.0 * (COUNT(*) - COUNT(interest_only)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'lump_sum_payment', COUNT(*), COUNT(lump_sum_payment), COUNT(*) - COUNT(lump_sum_payment), 
       CAST(100.0 * (COUNT(*) - COUNT(lump_sum_payment)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'property_value', COUNT(*), COUNT(property_value), COUNT(*) - COUNT(property_value), 
       CAST(100.0 * (COUNT(*) - COUNT(property_value)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'construction_type', COUNT(*), COUNT(construction_type), COUNT(*) - COUNT(construction_type), 
       CAST(100.0 * (COUNT(*) - COUNT(construction_type)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'occupancy_type', COUNT(*), COUNT(occupancy_type), COUNT(*) - COUNT(occupancy_type), 
       CAST(100.0 * (COUNT(*) - COUNT(occupancy_type)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Secured_by', COUNT(*), COUNT(Secured_by), COUNT(*) - COUNT(Secured_by), 
       CAST(100.0 * (COUNT(*) - COUNT(Secured_by)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'total_units', COUNT(*), COUNT(total_units), COUNT(*) - COUNT(total_units), 
       CAST(100.0 * (COUNT(*) - COUNT(total_units)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'income', COUNT(*), COUNT(income), COUNT(*) - COUNT(income), 
       CAST(100.0 * (COUNT(*) - COUNT(income)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'credit_type', COUNT(*), COUNT(credit_type), COUNT(*) - COUNT(credit_type), 
       CAST(100.0 * (COUNT(*) - COUNT(credit_type)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Credit_Score', COUNT(*), COUNT(Credit_Score), COUNT(*) - COUNT(Credit_Score), 
       CAST(100.0 * (COUNT(*) - COUNT(Credit_Score)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'co_applicant_credit_type', COUNT(*), COUNT([co_applicant_credit_type]), COUNT(*) - COUNT([co_applicant_credit_type]), 
       CAST(100.0 * (COUNT(*) - COUNT([co_applicant_credit_type])) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'age', COUNT(*), COUNT(age), COUNT(*) - COUNT(age), 
       CAST(100.0 * (COUNT(*) - COUNT(age)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'submission_of_application', COUNT(*), COUNT(submission_of_application), COUNT(*) - COUNT(submission_of_application), 
       CAST(100.0 * (COUNT(*) - COUNT(submission_of_application)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'LTV', COUNT(*), COUNT(LTV), COUNT(*) - COUNT(LTV), 
       CAST(100.0 * (COUNT(*) - COUNT(LTV)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Region', COUNT(*), COUNT(Region), COUNT(*) - COUNT(Region), 
       CAST(100.0 * (COUNT(*) - COUNT(Region)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Security_Type', COUNT(*), COUNT(Security_Type), COUNT(*) - COUNT(Security_Type), 
       CAST(100.0 * (COUNT(*) - COUNT(Security_Type)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'Status', COUNT(*), COUNT(Status), COUNT(*) - COUNT(Status), 
       CAST(100.0 * (COUNT(*) - COUNT(Status)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
UNION ALL
SELECT 'dtir', COUNT(*), COUNT(dtir), COUNT(*) - COUNT(dtir), 
       CAST(100.0 * (COUNT(*) - COUNT(dtir)) / COUNT(*) AS DECIMAL(5,2)) FROM dbo.LoanDefault
ORDER BY missing_percentage DESC;








