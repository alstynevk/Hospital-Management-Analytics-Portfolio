# Hospital Management Analytics Portfolio

End-to-end GitHub-ready analytics project using **MS SQL Server, Excel and Power BI**. Dataset is fully synthetic: 1,200 fictional patients, 1,200 admissions and 20 fictional doctors. No real patient information is included.

## Business objective
Analyze hospital utilization, department workload, length of stay, readmissions, room mix, billing and insurance coverage.

## Repository map
- `data/` source CSV tables
- `sql/` schema, 30 SQL analysis queries, stored procedure and data-quality checks
- `excel/` workbook with three source tabs and KPI formula summary
- `powerbi/` DAX measures and build guide
- `screenshots/` generated PNG dashboard, SQL-result and Excel-summary previews
- `docs/` data dictionary and illustrative findings

## SQL Server setup
Run `sql/01_database_schema.sql` in SSMS. Import CSVs from `data/` into dbo.Patients, dbo.Doctors and dbo.Admissions (match column order). Run data-quality checks and analysis queries. Create and test stored procedure from `03_stored_procedures.sql`.

## Excel and Power BI
Open `excel/Hospital_Analytics.xlsx`. For Power BI, follow `powerbi/Power_BI_Build_Guide.md` and add measures from the DAX file. Suggested report pages: Executive Overview, Clinical Operations, Patient Profile and Financial Performance.

## Screenshots
The PNGs are generated report mockups from the synthetic dataset, **not captures from SSMS or Power BI Desktop**. Open the project in those applications and replace/add authentic application screenshots before presenting it as an executed tool-based project.

## Portfolio skills
SQL Server DDL, joins, aggregation, CASE, CTEs, window functions, stored procedures, data validation, Excel formulas, Power Query, star-schema relationships, DAX and dashboard design.

**Ethics:** All records and results are fictional. Do not interpret the simulated readmission flag as a clinical measure or present the figures as real hospital statistics.
