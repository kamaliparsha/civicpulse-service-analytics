-- CivicPulse: Calendar Dimension Table

CREATE OR REPLACE TABLE dim_calendar AS
SELECT
    CAST(calendar_date AS DATE) AS date_key,
    EXTRACT(YEAR FROM calendar_date) AS year,
    EXTRACT(QUARTER FROM calendar_date) AS quarter,
    EXTRACT(MONTH FROM calendar_date) AS month,
    STRFTIME(calendar_date, '%B') AS month_name,
    EXTRACT(DAY FROM calendar_date) AS day,
    STRFTIME(calendar_date, '%A') AS day_name,
    EXTRACT(WEEK FROM calendar_date) AS week_number,
    CASE
        WHEN EXTRACT(DOW FROM calendar_date) IN (0, 6)
        THEN TRUE
        ELSE FALSE
    END AS is_weekend
FROM GENERATE_SERIES(
    DATE '2025-11-01',
    DATE '2026-10-31',
    INTERVAL 1 DAY
) AS dates(calendar_date);
