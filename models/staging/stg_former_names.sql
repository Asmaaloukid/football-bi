
WITH source AS (
    SELECT *
    FROM {{ source('raw', 'former_names') }}
),

cleaned AS (
    SELECT
        TRIM(current) AS current_name,
        TRIM(former) AS former_name,
        TRY_CAST(start_date AS DATE) AS start_date,
        TRY_CAST(end_date AS DATE) AS end_date
    FROM source
)

SELECT *
FROM cleaned
