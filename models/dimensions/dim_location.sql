WITH locations AS (
    SELECT DISTINCT
        TRIM(city) AS city,
        TRIM(host_country) AS host_country
    FROM {{ ref('int_results') }}
    WHERE city IS NOT NULL
      AND TRIM(city) <> ''
      AND host_country IS NOT NULL
      AND TRIM(host_country) <> ''
)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY host_country, city
    ) AS location_id,
    city,
    host_country
FROM locations