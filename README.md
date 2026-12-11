# Global Layoffs Data Cleaning in MySQL

My first end-to-end SQL project: cleaning a raw dataset of company layoffs worldwide so it is ready for analysis.

## Dataset
`layoffs` table: company, location, industry, total_laid_off, percentage_laid_off, date, stage, country, funds_raised_millions.

## What I did
1. **Protected the raw data** by copying it into staging tables before making changes.
2. **Removed duplicates** using `ROW_NUMBER()` inside a CTE.
3. **Standardized values**: trimmed company names, merged "Crypto" industry variants, fixed country names.
4. **Fixed dates**: converted text dates with `STR_TO_DATE` and changed the column to `DATE`.
5. **Handled missing values**: filled blank industries with a self-join and removed rows with no layoff figures.
6. **Tidied up** by dropping helper columns.

## SQL skills practiced
SELECT, WHERE, GROUP BY / HAVING, JOINs (inner, left, right, self), UNION, CASE, string functions, window functions (ROW_NUMBER, RANK, DENSE_RANK), CTEs, temp tables, stored procedures, triggers and events.

## Next step
Exploratory analysis of the cleaned data: layoffs by year, industry, country and company stage.
