# Mortgage Loan Portfolio & Default Risk Analysis

An end-to-end data analytics portfolio project using **Microsoft Excel, SQL Server and Power BI** to examine a historical mortgage-loan dataset, assess data quality, compare observed default rates across borrower and loan groups, and communicate the results through a two-page interactive dashboard.

> **Scope:** Descriptive analysis of 148,670 historical loan records from 2019. This is not a predictive model and does not establish causation.

## Project snapshot

| Metric | Result |
|---|---:|
| Loan records | 148,670 |
| Distinct loan IDs | 148,670 |
| Defaulted records | 36,639 |
| Non-defaulted records | 112,031 |
| Observed default rate | **24.64%** |
| Total loan amount | **$49.23 billion** |
| Average loan amount | **$331,117.74** |

The default-rate calculation uses a documented working assumption: **source Status 1 = Default and 0 = Non-default**. The original codebook was not definitively verified, so this mapping is disclosed as an assumption.

## Excel preparation

An Excel workpaper named `Loan_Default_Analysis.xlsx` was used in the preparation stage. It preserves a raw-data worksheet, a separate cleaned working worksheet, a 34-field data dictionary and a code-mapping worksheet. The raw worksheet was retained as a reference; verified category codes were converted to readable labels only in the cleaned copy, while undocumented codes were kept as neutral codes.

**Public-sharing note:** The source licence for this dataset has not been established. This GitHub package therefore excludes the raw CSV, derived row-level files, Excel workpaper, and PBIX (which may embed source records). Do not upload the PBIX or any record-level data until the source terms explicitly permit redistribution. The report screenshots and analytical documentation are included.

### Source-to-cleaned field-name standardisation

The raw CSV headers `dtir1` and `co-applicant_credit_type` are standardised as `dtir` and `co_applicant_credit_type` in the cleaned `dbo.LoanDefault` analysis table. The raw reference table `dbo.LoanDefault_Raw` retains the original names; SQL queries, cleaned profile files and DAX use the cleaned names. A header comparison found these are the only two field-name changes; the other 32 source headers are unchanged. The raw `dtir1` and cleaned `dtir` profiles agree on 124,549 non-NULL records, a minimum of 5, a maximum of 61 and a mean of 37.73. Preserve this mapping when rebuilding the cleaned table.

## Business questions and findings

The analysis examines portfolio size, outcome composition, default-rate differences across borrower and loan characteristics, data completeness and groups that deserve further investigation. The pre-approval/application-submission comparison (Question 18 in the working stakeholder brief) was intentionally skipped.

Key findings include:

- The overall observed default rate is **24.64%** (36,639 of 148,670 records).
- The monthly-income group below $4,000 has an observed default rate of **34.58%**, compared with **20.27%** for the group above $9,000.
- The DTI-above-50 group has an observed default rate of **42.74%** in the SQL analysis. The Not recorded DTI group is also unusually high at **67.62%** and is treated as a data-quality signal.
- The LTV-above-90 group has an observed default rate of **22.96%**, compared with **13.92%** for the 60-or-below group.
- Loan-purpose code P2 has the highest observed default rate among the four codes (**33.08%**), but its business meaning is undocumented.
- North-East has the highest regional rate (**30.45%**) but only 1,235 records; North has the lowest (**22.51%**) and the largest volume.
- Credit-score groups show relatively similar observed default rates (about **24.29% to 25.17%**).

These are descriptive associations in this dataset, not evidence that the characteristics caused default or predictions of future outcomes.

## Dashboard

### Page 1 - Loan Portfolio Overview

![Loan Portfolio Overview](assets/page1_dashboard.png)

Four portfolio KPI cards, a Default/Non-default composition donut, loan volume by region, observed default rate by region, and Region/Gender slicers.

### Page 2 - Borrower & Loan Risk Analysis

![Borrower and Loan Risk Analysis](assets/page2_dashboard.png)

The updated Page 2 capture shows an observed default rate of **42.74%** for the DTI-above-50 group (3,692 of 8,639 loans) and **20.27%** for borrowers earning above $9,000. The footer now agrees with the chart at 20.27%. A DTI value of exactly 50 is retained in the `40-50` group, consistent with the SQL `CASE` and DAX `DTI Group` definitions. Formula-editor captures for both corrected calculated columns are included in `PowerBI/Screenshots/`. See `PowerBI/Validation_Note.md` for the reconciliation and PBIX release check.

Observed default-rate comparisons across credit-score, monthly-income, DTI, LTV and age groups, plus a loan-purpose matrix. Missing categories are distinguished visually.

## Data quality

A completeness profile was produced for all 34 columns in the cleaned analysis table. It identified **218,794 missing cells across 5,054,780 possible cells (4.33% overall)**. The fields with the largest missing counts include:

| Column | Missing records | Missing % |
|---|---:|---:|
| Upfront_charges | 39,642 | 26.66% |
| Gender | 37,659 | 25.33% |
| Interest_rate_spread | 36,639 | 24.64% |
| rate_of_interest | 36,439 | 24.51% |
| dtir | 24,121 | 16.22% |
| property_value | 15,098 | 10.16% |
| LTV | 15,098 | 10.16% |
| income | 9,150 | 6.15% |

Missing numeric values were retained as NULL rather than replaced with zero or averages. The cleaned Gender field converts the explicit source category `Sex Not Available` to NULL; this accounts for the 37,659 Gender NULLs in the cleaned table.

All records missing `rate_of_interest` (36,439) and `Interest_rate_spread` (36,639) are labelled Default under the working outcome mapping. The missing `property_value` and `LTV` groups each show a 99.99% observed default rate. These are reported as unusual dataset patterns and limitations, not as evidence that missingness caused default.

## Tools and skills

- **Excel:** raw/clean worksheet workflow, data dictionary, code mapping and initial preparation.
- **SQL Server:** data-quality profiling, aggregation, conditional grouping, views, CTEs, window ranking, numeric profiling and business-question analysis.
- **Power BI:** Import-mode model, calculated grouping columns, reusable DAX measures, slicers, KPI cards, charts, matrix and page navigation.
- **DAX:** `COUNTROWS`, `CALCULATE`, `DIVIDE`, `SWITCH`, `TRUE`, `ISBLANK` and `COALESCE`.

## Repository structure

```text
Loan-Default-Analysis/
├── README.md
├── SQL/
│   ├── README.md
│   ├── 01_Data_Quality.sql
│   ├── 02_Portfolio_Overview.sql
│   ├── 03_Borrower_Analysis.sql
│   ├── 04_Loan_And_Property_Analysis.sql
│   ├── 05_Geographical_Analysis.sql
│   └── 06_Missing_Values_And_Data_Profiling.sql
├── PowerBI/
│   ├── README.md
│   ├── DAX_Reference.md
│   ├── Loan_Default_Analysis.pbix
│   └── Screenshots/
├── Documentation/
│   ├── Project_Report.pdf
│   └── Stakeholder_Findings_Recommendations.pdf
├── Data/
│   ├── README.md
│   ├── Missing_Value_Profile.csv
│   ├── Numeric_Profile.csv
│   └── Excel/
│       └── README.md  # explains the local Excel workpaper; workbook is not in the public package pending licence confirmation
└── assets/
    ├── page1_dashboard.png
    └── page2_dashboard.png
```

## Reproducing the analysis

1. Obtain `Loan_Default.csv` from the [Zenodo dataset record](https://doi.org/10.5281/zenodo.17833064). Check the record's **Rights** section before redistributing the CSV, an Excel workbook containing its rows, or a PBIX that embeds the records.
2. Create a SQL Server database. Import the original file as `dbo.LoanDefault_Raw` and prepare/import the cleaned analysis table as `dbo.LoanDefault` using the documented transformations and outcome assumption.
3. If permitted by the source terms, use `Loan_Default_Analysis.xlsx` as the Excel preparation workpaper. Its worksheets document raw data, the cleaned copy, field definitions and code mappings.
4. Select the database context in SSMS and run the six scripts in the `SQL/` folder.
5. The PBIX is intentionally omitted from this public package pending confirmation of the source dataset redistribution licence. If you hold a licence-cleared local PBIX, update its SQL Server data source, refresh, and validate KPI and grouped results against SQL before deciding whether it can be shared.
6. See `PowerBI/DAX_Reference.md` for the report's measures and SQL-aligned group definitions. Review `PowerBI/Validation_Note.md` and reconcile any differences before publishing the PBIX and screenshots.

## Important limitations

- The dataset contains 2019 records only; year-over-year trends cannot be analysed.
- The source Status mapping (1 = Default, 0 = Non-default) is a documented working assumption, not a confirmed original codebook definition.
- The exact meanings of `loan_type`, `loan_purpose` and `Credit_Worthiness` codes are undocumented; codes are retained as recorded.
- The cleaned Gender field maps `Sex Not Available` to NULL, combining that explicit category with any truly blank values.
- The LTV maximum is 7,831.25 as recorded, an extreme value that warrants validation; it was not removed merely for being extreme.
- Descriptive group differences do not prove causation and are not individual default predictions.

## Stakeholder findings

See [`Documentation/Stakeholder_Findings_Recommendations.pdf`](Documentation/Stakeholder_Findings_Recommendations.pdf) for the concise stakeholder-facing summary of the strongest findings, priority groups, data-quality cautions and recommended follow-up actions. The SQL question brief used during the project is a working document and is not included as a final stakeholder deliverable.

## Source and data availability

El Sayad, I. (2025). *Loan Default Data* [Data set]. Zenodo. [https://doi.org/10.5281/zenodo.17833064](https://doi.org/10.5281/zenodo.17833064). The record describes the file as originally published on Kaggle.

**Redistribution note:** Zenodo explains that permission to reuse a specific record depends on the licence shown in that record's Rights section; Zenodo does not own the content uploaded by users. The licence for this particular dataset was not established from the record details reviewed for this project. The raw CSV and the Excel workbook containing record-level copies are therefore not included in this public package pending verification. See the [Zenodo reuse FAQ](https://support.zenodo.org/help/en-gb/2-content/21-can-i-get-permission-to-use-a-specific-record) and the [dataset record](https://zenodo.org/records/17833064).
