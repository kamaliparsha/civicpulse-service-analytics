-- CivicPulse: Category Dimension Table
-- Grain: One row per distinct normalized issue category.
-- Source: Accepted tickets stored in the DuckDB tickets table.

CREATE OR REPLACE TABLE dim_category AS

WITH normalized_categories AS (
    SELECT DISTINCT
        UPPER(TRIM(CAST(ISSUE AS VARCHAR))) AS category_name
    FROM tickets
    WHERE ISSUE IS NOT NULL
      AND TRIM(CAST(ISSUE AS VARCHAR)) <> ''
      AND UPPER(TRIM(CAST(ISSUE AS VARCHAR))) <> 'TEST'
)

SELECT
    ROW_NUMBER() OVER (ORDER BY category_name)::INTEGER AS category_id,
    category_name
FROM normalized_categories;
