# SQL scripts

Run these scripts in the `LoanDefaultDB` database after creating `dbo.LoanDefault_Raw` and `dbo.LoanDefault`. The cleaned analysis table is the main source used by the queries.

| File | Purpose |
|---|---|
| `01_Data_Quality.sql` | Profiles NULL counts and missing percentages across all 34 fields. |
| `02_Portfolio_Overview.sql` | Establishes record counts, default counts/rate, and loan amount/term summaries. |
| `03_Borrower_Analysis.sql` | Compares observed default rates across borrower groups such as credit score, income, DTI, LTV, age and gender. |
| `04_Loan_And_Property_Analysis.sql` | Compares loan purpose/type, property, loan-limit, security and loan-feature categories. |
| `05_Geographical_Analysis.sql` | Compares regional outcomes and selected application/business classifications. |
| `06_Missing_Values_And_Data_Profiling.sql` | Compares missing versus available records and profiles numerical ranges. |

## Source-to-cleaned column names

The analysis scripts target the cleaned `dbo.LoanDefault` table. In that table, raw source column `dtir1` is named `dtir`, and `co-applicant_credit_type` is named `co_applicant_credit_type`. The raw reference table `dbo.LoanDefault_Raw` should preserve the original CSV headers. Create the cleaned table with these standardised names before running the scripts.
