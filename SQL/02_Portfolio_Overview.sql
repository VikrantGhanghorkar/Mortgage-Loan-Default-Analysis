--Understand the loan portfolio
--01  How many loan records are in the dataset?
SELECT 
	COUNT(ID) AS total_records,
	COUNT(DISTINCT ID) AS unique_total_records
FROM LoanDefault;


--02  How many loans are defaulted, and what percentage is that?
SELECT 
	COUNT(*) AS total_loans,
    SUM(CASE WHEN STATUS = 'Default' THEN 1 ELSE 0 END) AS defaulted_loans,
	CAST(100.0 * SUM(CASE WHEN STATUS = 'Default' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS default_percentage
FROM LoanDefault;


--03  What is the overall loan amount in this portfolio?
SELECT 
	SUM(loan_amount) AS total_loan_amount,
	ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM LoanDefault;


--04  Do defaulted loans look different from non-defaulted loans in amount and term?
SELECT Status,
	count(Status) AS total_loan_count, 
	ROUND(AVG(loan_amount), 2) AS avg_loan_amount, 
	ROUND(AVG(term), 2) AS avg_term
FROM LoanDefault
GROUP BY Status;