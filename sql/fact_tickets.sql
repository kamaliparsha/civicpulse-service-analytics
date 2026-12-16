-- CivicPulse: Fact Tickets Table
-- Grain: One row per accepted ticket record in the tickets table.
-- Source: Accepted ticket records stored in DuckDB tickets.

CREATE OR REPLACE TABLE fact_tickets AS

WITH parsed_tickets AS (
    SELECT
        *,
        COALESCE(
            TRY_STRPTIME(TRIM(CAST(CREATED AS VARCHAR)), '%d-%m-%Y %H:%M'),
            TRY_STRPTIME(TRIM(CAST(CREATED AS VARCHAR)), '%Y-%m-%dT%H:%M:%S'),
            TRY_STRPTIME(TRIM(CAST(CREATED AS VARCHAR)), '%Y-%m-%dT%H:%M:%S.%f'),
            TRY_STRPTIME(TRIM(CAST(CREATED AS VARCHAR)), '%d/%m/%y %I:%M %p')
        ) AS created_timestamp
    FROM tickets
)

SELECT
    t.TICKET_ID AS ticket_id,
    t.source_file,
    t.source_row_number,
    CAST(t.created_timestamp AS DATE) AS created_date,
    cal.date_key,
    cat.category_id,
    area.area_id,
    t.STATE AS ticket_state,
    t.VIA AS channel,
    t.CUST_ID AS customer_id,
    t.PLAN AS plan,
    t.REASON_CODE AS reason_code

FROM parsed_tickets t

LEFT JOIN dim_calendar cal
    ON cal.date_key = CAST(t.created_timestamp AS DATE)

LEFT JOIN dim_category cat
    ON cat.category_name = UPPER(TRIM(CAST(t.ISSUE AS VARCHAR)))

LEFT JOIN dim_area area
    ON area.area_name = COALESCE(
        NULLIF(UPPER(TRIM(CAST(t.AREA AS VARCHAR))), ''),
        'UNALLOCATED'
    );
