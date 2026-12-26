WITH date_series AS (
    SELECT
        CAST(day AS DATE) AS full_date
    FROM generate_series(
        DATE '1872-01-01',
        DATE '2026-12-31',
        INTERVAL '1 day'
    ) AS dates(day)
)

SELECT
    CAST(STRFTIME(full_date, '%Y%m%d') AS INTEGER) AS date_id,
    full_date,
    EXTRACT(YEAR FROM full_date) AS year,
    EXTRACT(MONTH FROM full_date) AS month,
    EXTRACT(DAY FROM full_date) AS day,
    STRFTIME(full_date, '%B') AS month_name,
    STRFTIME(full_date, '%A') AS day_name,
    EXTRACT(QUARTER FROM full_date) AS quarter,
    CAST(FLOOR(EXTRACT(YEAR FROM full_date) / 10) * 10 AS INTEGER) AS decade
FROM date_series
