-- CivicPulse: Area Dimension Table
-- Grain: One row per distinct service area.
-- Source: Accepted tickets in the tickets table.

CREATE OR REPLACE TABLE dim_area AS

WITH normalized_areas AS (
    SELECT DISTINCT
        COALESCE(
            NULLIF(UPPER(TRIM(CAST(AREA AS VARCHAR))), ''),
            'UNALLOCATED'
        ) AS area_name
    FROM tickets
)

SELECT
    ROW_NUMBER() OVER (ORDER BY area_name)::INTEGER AS area_id,
    area_name
FROM normalized_areas;
