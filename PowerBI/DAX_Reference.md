# Power BI DAX reference

This file records the measures and calculated-column logic used by the report. The category boundaries below are aligned to the SQL analysis. Keep these conditions consistent across SQL and Power BI.

The DAX uses the cleaned SQL table `dbo.LoanDefault`. Its `dtir` field is standardised from source `dtir1`; the source `co-applicant_credit_type` header is standardised as `co_applicant_credit_type` in the cleaned table.

## Core measures

```dax
Total Loans =
COUNTROWS(LoanDefault)

Defaulted Loans =
CALCULATE(
    COUNTROWS(LoanDefault),
    LoanDefault[Status] = "Default"
)

Non-Defaulted Loans =
CALCULATE(
    COUNTROWS(LoanDefault),
    LoanDefault[Status] = "Non-default"
)

Default Rate =
DIVIDE([Defaulted Loans], [Total Loans], 0)
```

Format `Default Rate` as a percentage. These measures respond to the current visual and slicer filter context.

## Grouping calculated columns

### Credit Score Group

```dax
Credit Score Group =
SWITCH(
    TRUE(),
    ISBLANK(LoanDefault[Credit_Score]), "Not recorded",
    LoanDefault[Credit_Score] < 600, "Below 600",
    LoanDefault[Credit_Score] < 700, "600-699",
    LoanDefault[Credit_Score] < 800, "700-799",
    "800 or above"
)
```

### Monthly Income Group

```dax
Monthly Income Group =
SWITCH(
    TRUE(),
    ISBLANK(LoanDefault[income]), "Not recorded",
    LoanDefault[income] < 4000, "Below $4000",
    LoanDefault[income] < 6000, "$4000-$6000",
    LoanDefault[income] <= 9000, "$6000-$9000",
    "Above $9000"
)
```

Boundary interpretation: values below $4,000 are `Below $4000`; $4,000 to below $6,000 are `$4000-$6000`; $6,000 through $9,000 inclusive are `$6000-$9000`; values strictly greater than $9,000 are `Above $9000`. The updated Page 2 screenshot displays 20.27% for `Above $9000`, and its footer now uses the same value.

### DTI Group

```dax
DTI Group =
SWITCH(
    TRUE(),
    ISBLANK(LoanDefault[dtir]), "Not recorded",
    LoanDefault[dtir] < 30, "Below 30",
    LoanDefault[dtir] < 40, "30-40",
    LoanDefault[dtir] <= 50, "40-50",
    "Above 50"
)
```

The `40-50` group includes 50; `Above 50` means strictly greater than 50. This boundary is important because the source has records with a DTI value exactly equal to 50.

### LTV Group

```dax
LTV Group =
SWITCH(
    TRUE(),
    ISBLANK(LoanDefault[LTV]), "Not recorded",
    LoanDefault[LTV] <= 60, "60 or below",
    LoanDefault[LTV] <= 80, "Above 60 to 80",
    LoanDefault[LTV] <= 90, "Above 80 to 90",
    "Above 90"
)
```

### Age display label

```dax
Age Group =
COALESCE(LoanDefault[age], "Not recorded")
```

## Why calculated columns and measures are both used

- Calculated columns assign each loan record to a category (for example, an income band). They can be placed on chart axes, in legends and in slicers.
- Measures calculate results such as loan counts and default rates in the current filter context. They are used as KPI values and chart values.
- SQL `CASE WHEN` logic is translated into DAX `SWITCH(TRUE(), ...)`; SQL `IS NULL` checks are translated into DAX `ISBLANK()`.
- SQL aggregation and filtering patterns are commonly represented by DAX functions such as `COUNTROWS`, `CALCULATE` and `DIVIDE`.