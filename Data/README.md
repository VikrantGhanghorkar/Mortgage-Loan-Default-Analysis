# Dataset and supporting data profiles

The project dataset is `Loan_Default.csv`, listed on the [Zenodo record](https://doi.org/10.5281/zenodo.17833064). The record describes the file as originally published on Kaggle. Expected source characteristics: **148,670 records, 34 columns**, with `year` containing 2019 only.

## Excel preparation workpaper

The initial preparation stage used the local Excel workbook `Loan_Default_Analysis.xlsx`. It preserves the source data in `Raw_Data.xlsx`, contains a separate `Cleaned_Data` worksheet, and includes `Data_Dictionary` and `Code_Mapping` worksheets. The workbook and its three-sheet purpose are documented in [`Excel/README.md`](Excel/README.md).

## Supporting files in this folder

- `Missing_Value_Profile.csv` — one row per cleaned-table column, with non-NULL count, NULL count and missing percentage.
- `Numeric_Profile.csv` — non-NULL counts and min/max/average statistics for numerical fields reviewed in Question 21.

The completeness profile is based on the cleaned analysis table. It includes 37,659 Gender NULLs because the explicit source category `Sex Not Available` was converted to NULL in the cleaned table; the source category was retained in the raw reference.
