# Power BI report

`Loan_Default_Analysis.pbix` contains the two-page interactive report:

1. **Loan Portfolio Overview** - portfolio KPIs, loan-status composition, regional loan volume and observed default rate, plus Region and Gender slicers.
2. **Borrower & Loan Risk Analysis** - observed default-rate comparisons across credit score, income, DTI, LTV and age groups, plus a loan-purpose matrix.

## Refreshing the report

1. Open the PBIX file in Power BI Desktop.
2. Update the SQL Server data source to your own SQL Server instance and `LoanDefaultDB` database.
3. Confirm that the source table is `dbo.LoanDefault`.
4. Refresh the model.
5. Compare the KPI totals and group-level results with the SQL scripts before publishing.

See [DAX_Reference.md](DAX_Reference.md) for the DAX measures, calculated columns and SQL-aligned grouping boundaries.



